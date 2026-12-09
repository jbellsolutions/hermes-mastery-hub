# 07 — Webhooks (event-driven agent runs)

*Targets Hermes v1.0.0. Source: `website/docs/user-guide/messaging/webhooks.md` and `gateway/platforms/webhook.py` at tag v1.0.0. Verify with `hermes webhook --help`.*

Webhooks let external services (GitHub, Stripe, CI, monitoring, IoT, form backends) trigger a
Hermes agent run by POSTing an event to a URL. This is how a business agent reacts to the
world instead of waiting to be asked — e.g. a Stripe `payment_intent.succeeded` event pings
Telegram and updates the CRM automatically.

## Enable it first

```bash
hermes webhook list         # says "not enabled"? set it up:
hermes gateway setup        # enable webhooks, set port + HMAC secret
```
Or config:
```yaml
platforms:
  webhook:
    enabled: true
    extra: { host: "0.0.0.0", port: 8644, secret: "strong-secret" }
```
Verify: `curl http://localhost:8644/health` → `{"status":"ok"}`.

## Create a subscription

```bash
hermes webhook subscribe <name> \
  --prompt "Template using {payload.fields}" \
  --events "event1,event2" \
  --skills "skill1,skill2" \
  --deliver telegram --deliver-chat-id "12345" \
  --secret "optional-custom-secret"
```
Prompts support `{dot.notation}` into the JSON payload (`{issue.title}`,
`{data.object.amount}`). Returns the URL + HMAC secret to paste into the service.

## Business-relevant patterns

**Stripe payment events → Telegram alert:**
```bash
hermes webhook subscribe stripe-payments \
  --events "payment_intent.succeeded,payment_intent.payment_failed" \
  --prompt "Payment {data.object.status}: {data.object.amount} cents from {data.object.receipt_email}" \
  --deliver telegram --deliver-chat-id "-100123456789"
```

**Direct delivery (no LLM, zero cost)** — forward a verbatim notification:
```bash
hermes webhook subscribe new-lead \
  --deliver telegram --deliver-chat-id "123456789" --deliver-only \
  --prompt "New website lead: {lead.name} — {lead.email} — {lead.message}"
```
`--deliver-only` makes the rendered prompt the literal message body. Use it for form-backend
lead notifications, monitoring alerts, and inter-agent pings.

## Security & ops

- Each subscription gets an HMAC-SHA256 secret; signatures validated on every POST.
- **Generic senders must sign with V2 (1.0):** send `X-Webhook-Signature-V2` plus `X-Webhook-Timestamp`; the signature
  is the HMAC-SHA256 hex digest of `<timestamp>.<body>`, and the timestamp (Unix seconds) must be within 300 seconds of
  the server clock. The old body-only `X-Webhook-Signature` header is **rejected, and the gateway answers 404** (the same
  as an unknown route, even from loopback), so a sender that suddenly gets 404s is almost certainly still on V1. Rotate a
  route's secret when you move it off V1. GitHub (`X-Hub-Signature-256`), GitLab (`X-Gitlab-Token`), Linear
  (`Linear-Signature`) and Standard Webhooks headers still work.
- **Pin the scheme per route** with `signature: generic|github|gitlab|linear` (`hermes webhook subscribe --signature ...`;
  new subscriptions default to `generic`). A pinned route accepts only the scheme its sender uses.
- With one multiplexed gateway, bind a route to an agent with `--route-profile`; it is then reachable at
  `/p/<profile>/webhooks/<name>`. Webhooks can also trigger a cron job (`cron_job`).
- Subscriptions persist to `~/.hermes/webhook_subscriptions.json` (hot-reloaded).
- For local dev, expose the port with a tunnel (ngrok/cloudflared).
- Test without the real service: `hermes webhook test <name> --payload '{"k":"v"}'` (it signs the way the route's pin expects).
- A webhook turn is unattended: by default it cannot run `gh pr merge`, `gh release`, `gh api` writes, or push to `main`/`master`.

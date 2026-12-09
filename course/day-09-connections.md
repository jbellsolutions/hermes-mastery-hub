# Day 9 — Connections: MCP, plugins, logins

**Goal:** each agent connected to exactly the tools its job needs: nothing more, and no password ever in chat.

## Learn
- [`../reference/18-plugins-mcp-and-extension-map.md`](../reference/18-plugins-mcp-and-extension-map.md): skill vs MCP vs plugin vs hook.
- [`../reference/08-native-mcp.md`](../reference/08-native-mcp.md)
- 1.0 gives MCP one screen: `/mcp` (or `hermes mcp` with no arguments) lists every server, turns single tools on and off live, reconnects, and signs in and out. Desktop's **Connections** page does the same.
- **Hermes Market** is the in-app plugin and skill catalog (2,900+ entries). The tiers are *official* (Nous), *verified* (built by the vendor whose product it connects) and *community*. Read what a plugin is allowed to do before you enable it.
- **Logins:** the browser fills saved logins from the Hermes vault, Bitwarden or 1Password, and the model never sees the password. One-time codes go into a private form only you can open.

## Do
1. Fill in the connections column of [`../team/CONNECTIONS.md`](../team/CONNECTIONS.md) for your stack (email, calendar, CRM, payments, social, docs).
2. Connect each tool on **its owner agent only**, for example:
   ```bash
   hermes -p ops mcp add stripe --url <your-stripe-mcp-url> --auth oauth
   ```
   Then open `/mcp` in that agent's chat and switch off every tool the job doesn't need (for example, read-only for `research`).
3. Install one plugin from Hermes Market on the agent that needs it, and read its permissions first. Prefer *official* or *verified*.
4. Save one website login to the vault with `hermes vault add` (or Settings → Passwords & Logins). Have the agent that uses that site log in through the in-app browser.
5. Leave Tool Search on (the default). With many MCP servers, tools then load on demand instead of filling every prompt.

## Check
- Each agent can do its job's read action (for example, `inbox` lists today's emails) and is refused, or asks, for anything outside its lane.
- No password, API key or one-time code appears in any transcript (`/history`).

## Artifact
A completed `CONNECTIONS.md`: who holds which keys, and why.

# 23 — X and community signal (2026-10-26 → 2026-12-25)

*What the Hermes maintainers and Nous Research are saying in public, what the community is building and complaining
about, and what that implies for direction. Research date 2026-12-25. Read-only pulls; nothing was posted, liked or
followed.*

## Sources and method

- **X/Twitter**, read through the logged-in web API (read-only): timelines of **@NousResearch** (152 posts back to
  2026-10-24), **@Teknium** (240 posts back to 2026-11-25, plus a `from:Teknium hermes` search for
  2026-10-26 → 2026-11-26), **@theemozilla** (Nous CTO; 39 posts), **@yeahfortommy** (Nous, Portal/partnerships; 100
  posts back to 2026-10-29). Filtered for Hermes/agent topics. Pulled 2026-12-25.
- Every post is cited as `x.com/<handle>/status/<id>` with its UTC date. Long posts are truncated by the API at ~280
  characters; where a quote ends with "…" the rest was not readable.
- **GitHub**: `gh issue list -R NousResearch/hermes-agent` sorted by comments, and by comments for issues created since
  2026-12-20 (2026-12-25). `gh` caps comment counts at 100, so "100" means "100 or more". GitHub **Discussions are
  disabled** on the repo (`hasDiscussionsEnabled=false`, GraphQL, 2026-12-25); community talk happens on the Nous
  Discord (referenced at x.com/Teknium/status/2128337249112863123), which this pass could not read.
- Handles checked that do **not** work: `@Teknium1` (the handle in older notes; errors), `@HermesAgent` (no posts).
  `@hermes_agent` returned 15 posts on a first pull, then hit a rate limit (HTTP 429); it was not verified as an
  official account and is not used here.
- Everything below marked **Reading:** is this hub's interpretation, not a maintainer statement.

## 1. Release and product announcements (maintainers' own words)

| Date (UTC) | Who | What they said | Link |
|---|---|---|---|
| 2026-11-05 | @NousResearch | v0.23.0 "The Hearth Release": Desktop in a browser tab, one gateway for every conversation, /Rewind, group chats with automatic routing, spend limits for paid tools | x.com/NousResearch/status/2118479744979079669 |
| 2026-11-04 | @NousResearch | "Plugins, connectors, and skills for Hermes Agent are now unified in a single marketplace" (Hermes Marketplace) | x.com/NousResearch/status/2118058453415371119 |
| 2026-11-09 | @NousResearch | Hermes Cloud agents open in a browser tab with the same interface as Desktop; "runs 24/7 in its own container, so it can handle scheduled jobs…" | x.com/NousResearch/status/2119851439904510217 |
| 2026-11-19 | @NousResearch | Partnership with Microsoft: "Hermes Enterprise now works inside Microsoft Teams, the Microsoft Store and Azure" | x.com/NousResearch/status/2123535954946257096 |
| 2026-11-26 | @NousResearch | Official Obsidian connector: "control your Obsidian vault as a shared knowledge base… Your notes stay local" | x.com/NousResearch/status/2125989568721637578 |
| 2026-12-03 | @NousResearch | Official OpenShell plugin runs Hermes inside an NVIDIA OpenShell sandbox, beta on Windows 11, macOS, Linux; switch per profile from the Sandbox page | x.com/NousResearch/status/2128613249595699212 |
| 2026-12-03 | @Teknium | OpenShell "provides egress firewalls by domain and webpage, command control, file system access controls" | x.com/Teknium/status/2128613878980563118 |
| 2026-12-08 | @NousResearch | "We're officially out of beta: Hermes Agent 1.0.0 is here!"; redesigned Desktop and Webapp across local, remote servers and Hermes Cloud | x.com/NousResearch/status/2130395444509323555 |
| 2026-12-08 | @Teknium | v1.0 "saves users a lot of money with advanced cache maintenance, a ton of enhancements for cloud users…" | x.com/Teknium/status/2130397664890245569 |
| 2026-12-09 | @NousResearch | Gemini 4 via Google AI Ultra plan in partnership with Google; new Gmail connector can "read, search, draft, and send emails" | x.com/NousResearch/status/2130794072285553120 |
| 2026-12-09 | @NousResearch | "hermes agent dot com" (the domain move; see ref 21) | x.com/NousResearch/status/2130683095703757097 |
| 2026-12-10 | @NousResearch | Proof Finder, a Hermes plugin for autonomous math research, runs on Linux, macOS and Windows (WSL) with any model | x.com/NousResearch/status/2131143940719903039 |
| 2026-12-10 | @Teknium | "Over 7,300 of you have contributed to the repo… Making us now the 5th most contributed OS…" | x.com/Teknium/status/2130865776689369567 |
| 2026-12-16 | @Teknium | "The Mobile App is HERE!" | x.com/Teknium/status/2133247203464618271 |
| 2026-12-16 | @Teknium | Every new mobile sign-up gets a 7-day free trial of the $20 plan (cloud agent, captcha-breaking browser, premium search/scrape, image, video, inference) | x.com/Teknium/status/2133283605011165217 |
| 2026-12-18 | @Teknium | "Too many of you got on the mobile app haha. We should have capacity for a lot more now" | x.com/Teknium/status/2133826414176772503 |
| 2026-12-23 | @NousResearch | v1.1.0 "The Marquee Release": direct and edit videos, one agent on multiple computers, faster computer use and voice chat, share projects across agents, Plugin SDK (beta), copy local agents to Hermes Cloud | x.com/NousResearch/status/2135839714569867529 |
| 2026-12-23 | @Teknium | "Hermes Agent 1.1 is out… video editing, multi device operations for your agent, huge speedups for computer use" | x.com/Teknium/status/2135852845815738806 |
| 2026-12-24 | @Teknium | "Mobile and Desktop app much faster and more optimized in 1.1!" | x.com/Teknium/status/2135922007615434947 |
| 2026-12-24 | @NousResearch | "Hermes Agent everywhere" (mobile/desktop/cloud positioning) | x.com/NousResearch/status/2136133192197591102 |
| 2026-12-25 | @NousResearch | Weekly limits reset for all Nous Portal subscribers | x.com/NousResearch/status/2136577944524915026 |

## 2. Roadmap hints (things said *before* they shipped)

| Date | Who | Hint | Status by 2026-12-25 |
|---|---|---|---|
| 2026-11-10 | @Teknium (RT by Nous) | "Yes we are redesigning the desktop (and now, web) UX :) 1-2 week ETA" (x.com/NousResearch/status/2120263069582692750) | Shipped in v1.0.0 (2026-12-08) |
| 2026-11-23 | @Teknium | "A bots market is coming to the Hermes Market :)" (x.com/Teknium/status/2124935332655513840) | Not seen in v1.1.1 release notes **(open)** |
| 2026-11-25 | @Teknium (RT by Nous) | A checklist: "Desktop Redesign / Google ___ / Mobile App / Proactivity / Bots Market ____" (x.com/NousResearch/status/2125463867727683939) | Desktop ✓ (v1.0.0), Google ✓ (Gemini/Ultra + Gmail, 12-09), Mobile ✓ (12-16), Proactivity partial (proactive cron suggestions in v1.1.0, ref 21 §4), Bots Market **open** |
| 2026-11-28 | @Teknium | "Next release Hermes will let you know if your cache is currently warm or not" (x.com/Teknium/status/2126799586220241308) | v1.0 "advanced cache maintenance" (x.com/Teknium/status/2130397664890245569); v1.1.1 adds a prompt-cache-miss explainer [RN1.1.1] |
| 2026-12-11 | @Teknium | "Working on a ton of live voice mode improvements… Realtime grok and gemini voices coming" (x.com/Teknium/status/2131344308678857013, …/2131344848083132697) | Shipped in v1.1.0 Voice Chat (ref 21 §8) |
| 2026-12-19 | @Teknium | "It'll get a lot easier to hook up your local agents to the mobile app soon - @mark_s and the team are working on something nice" (x.com/Teknium/status/2134229115662377379) | Partly: v1.1.1 fixed sign-in; easier local hookup **open** |
| 2026-12-20 | @Teknium | Computer use "3x faster and 50% cheaper… live in the next release" (x.com/Teknium/status/2134731864401404342); Hermes doing auto-research on its own CUA overhaul (x.com/Teknium/status/2134480667404832810) | Shipped in v1.1.0 (grouped steps, ref 21 §8) |
| 2026-12-21 | @Teknium | "In the next update… everything you could have done on Higgsfield with Seedance 2.5 through Nous Portal subscription" (x.com/Teknium/status/2135065859672740346) | Shipped as v1.1.0 video direction (paid Portal or own `FAL_KEY`) |
| 2026-12-25 | `main` commits | "Hermes Light" desktop package built and published on canaries with self-update (`48fac1f6ef`, `ec79feca61`) | Unreleased; expect in v1.2.0 |

**Reading:** the cadence is "Teknium previews on X → lands on `main` within days → curated in the next minor release".
Watching @Teknium is the fastest early-warning signal for behaviour changes; the release notes are the authoritative
record.

## 3. Tips and usage patterns the maintainers push

- **Real phone control via ADB:** "Hermes with a decent model can control every app on your android phone super easily
  and well. Opens up a LOT of potential for things that even browser use cant access" (2026-12-18,
  x.com/Teknium/status/2133861374656954547).
- **Many machines, one agent:** Teknium runs "2 sparks 1 linux desktop 1 windows desktop and a mac mini for my Hermes to
  use to load balance" (2026-12-22, x.com/Teknium/status/2135479097476415666). This is the v1.1.0 `hermes machines`
  feature (ref 21 §7).
- **Swarms:** "Swarm" / "Swarmin all day swarmin all night" (2026-12-18, x.com/Teknium/status/2133916047371858109,
  …/2133894763384614956); Nous plans "massive swarms of Hermes Agents" on an NVIDIA Vera CPU DevKit (2026-11-24,
  x.com/NousResearch/status/2125321517064171629).
- **Advanced delegation plugin:** "Gonna cook with the advanced delegation plugin" (2026-12-13,
  x.com/Teknium/status/2132048702412091623); Nous announced it 2026-10-26 as letting the orchestrator "pick a different
  model or profile for each subagent from routes you set up" (x.com/NousResearch/status/2114753914939863260).
- **Model switching is a feature:** "Hermes makes it super easy to switch to any model you want, local, api,
  subscription" (2026-12-21, x.com/Teknium/status/2134916489593712980). Video: "just ask it to enable your videogen tool"
  (2026-12-17, x.com/Teknium/status/2133668384940400665).
- **Try features early on the main channel:** Kling 4.5 "will be out with the next release soon or jump to main channel
  to access now" (2026-12-15, x.com/Teknium/status/2132939600171814996); Desktop beta via Settings → About → "Every commit"
  channel (2026-12-03, x.com/Teknium/status/2128337515845398820). **Reading:** do this on a test machine only; the main
  channel is where the delegation spend ceiling was added and removed within a day (ref 21 §5).
- **Feedback etiquette:** Teknium asks for "specific (not broad/general/vague/impossible to address pls) feedback" on
  Discord or X (2026-12-03, x.com/Teknium/status/2128337249112863123).

## 4. Positioning and philosophy

- "Hermes is the anti-brainrot agent… agentic tools should empower people… instead of removing their agency"
  (2026-12-17, x.com/NousResearch/status/2133630763287634321).
- "Using an agent that can change its models or code at any time without telling you is like building on quicksand"
  (2026-11-08, x.com/NousResearch/status/2119573404990771238). **Reading:** a direct argument for pinning; it also
  applies to Hermes itself, given plugin auto-update is on by default (ref 21 §2).
- "At Nous, we build open source harnesses so anyone can chain together models, tools, and verifiers instead of waiting
  on a closed lab" (2026-12-10, x.com/NousResearch/status/2131143945644376161).
- Telemetry: "We delayed it as long as we could and only added it when we really felt we were doing a disservice to the
  community by not having a clear picture…" (@theemozilla, 2026-11-25, x.com/theemozilla/status/2125623715165565126);
  Teknium: "We do have telemetry, you just have to opt in in hermes and the desktop app" (2026-11-25,
  x.com/Teknium/status/2125545476145795199). Matches `telemetry.shared_metrics.enabled: false` at v1.1.1 (ref 21 §2).
- Free vs paid, in response to a "now its paywalled" complaint: "Anyone, anywhere, can download Hermes and run it. Local
  models, any api in the world, or with our free tier plan… we built Hermes Agent subscriptions that offer a fully
  managed solution…" (@yeahfortommy, 2026-12-23, x.com/yeahfortommy/status/2135744744206512460).

## 5. Commercial direction (Nous Portal)

- Plans now include a cloud agent with daily and weekly limits instead of monthly credits (2026-10-27,
  x.com/NousResearch/status/2115120531611787323). The usage window "restarts 24h after the user's first message"
  (2026-11-10, x.com/yeahfortommy/status/2120229299668300198).
- Steady stream of free/discounted models in Portal (Qwen4-Max free 5 days, 2026-11-18,
  x.com/NousResearch/status/2123135537087181191; Hy4 flash free two weeks, 2026-11-16,
  x.com/NousResearch/status/2122411675412463689; GPT-6.3 Astra 20% off, 2026-12-15,
  x.com/yeahfortommy/status/2132970179126591585). Portal's search tier (pplx fast) is free on every plan including Free
  (RT 2026-12-23, x.com/Teknium/status/2135662118792040909).
- Enterprise: Microsoft Teams/Store/Azure (2026-11-19, above).
- Browser backend: "Hermes with Nous Portal uses @browser_use" (2026-11-30, x.com/Teknium/status/2127431477457834275).

**Reading:** Nous monetises through Portal (inference, hosted tools, cloud agents), not the harness. For Justin that
means the open-source core stays usable with any provider, but many "it just works" features (video, captcha-breaking
browser, free STT, push relay) assume a Portal subscription. Budget for one Portal seat per always-on agent or plan
the BYO-key path explicitly.

## 6. Community: hackathon and builders

**Plugin Hackathon** (started 2026-11-04, "runs for 7 days, with $20,000 in cash prizes",
x.com/NousResearch/status/2118094256438936062; submissions closed 2026-11-12 with "nearly 1,000 entries",
x.com/NousResearch/status/2120715518243987685; agents scored every entry, five community judges ranked finalists). Winners announced 2026-11-20, thread x.com/NousResearch/status/2123882430620733742:

| Place | Plugin | Catalog entry at v1.1.1 (see ref 22) |
|---|---|---|
| 1 | Foreman (@PedValme) | `foreman` 0.1.0, deterministic commit/push/PR gate |
| 2 | Housemate | `housemate` 0.1.0, room speakers |
| 3 | Plan Mode | `plan-mode` 1.7.0 (1,278 stars) |
| 4 | Seedguard | `seedguard` 0.1.2, secret firewall |
| 5 | Ariadne | `ariadne` 0.2.0, record/replay sessions |
| 6 | Mandate | `mandate` 0.1.0, learned least-privilege for cron |
| 7 | safe-swap | `safe-swap` 1.0.0 |
| 8 | Promise Keeper | `promise-keeper` 0.2.0 |
| 9 | Hermes Canvas | `hermes-canvas` 0.1.0 |
| 10 | Hermes Gadget SDK | `gadget` 0.7.0, ESP32 devices |

Other signals: the catalog "surpassed 1000 community made plugins" on 2026-11-08 (x.com/Teknium/status/2119304709936693727,
RT by Nous); it is 3,334 at v1.1.1 (ref 22). Notable builders the maintainers amplify: @adolandev (Hermes Office,
Gadget SDK; x.com/Teknium/status/2130824617313059017), @mark_s (official Security plugin, mobile hookup work;
x.com/NousResearch/status/2119501958981857543), @witcheer and @tonbistudio (guides/demos, RTs by @Teknium/@NousResearch).

**Reading:** safety/verification plugins took 6 of the top 8 places. The community's centre of gravity is "make the
agent provably safe to leave alone", which is Justin's use case.

## 7. GitHub: what's open and argued about (2026-12-25)

Repo: 276,237 stars, 63,402 forks (`gh api repos/NousResearch/hermes-agent`, 2026-12-25). Discussions disabled.

**Most-commented open issues** (`gh issue list --search "sort:comments-desc"`):

| Issue | Opened | Comments | Theme | Why Justin cares |
|---|---|---|---|---|
| #24770 Native multi-provider memory routing | 2026-05-13 | 100+ | One external memory provider at a time; labelled **wontfix** | Don't plan on two memory providers per agent; route shared memory through one provider or MCP |
| #143379 RFC: doc-chain substrate | 2026-10-23 | 100+ | Read/governance/compaction design for documents | Long-doc agents; watch, not act |
| #143547 Unified gateway: open post-merge problems | 2026-10-23 | 92 | Bugs after the one-gateway merge (#106742) across cron, Desktop sessions, profiles | Multi-profile gateway is the setup Justin runs; read before each upgrade |
| #78647 Godfile eradication | 2026-08-04 | 82 | Large refactor (residual ~2K tasks) | Internal imports keep moving; use the SDK, not internals |
| #127665 Desktop renders one reply twice | 2026-09-29 | 60 | Desktop streaming | Cosmetic |
| #127647 Desktop idle resource burn | 2026-09-29 | 48 | CPU/GPU/memory on macOS | Always-on Mac hosts |
| #97681 Let Bots collaborate across gateways | 2026-08-29 | 40 | Cross-gateway bot collaboration, needs-decision | Multi-machine teams |
| #64231 Lifecycle-event catalog and hook taxonomy | 2026-07-14 | 33 | Plugin hooks consolidation | Plugin authors |
| #23717 RFC: Pluggable SessionDB (Postgres/MySQL) | 2026-05-11 | 32 | SQLite-only sessions, needs-decision | Fleet-wide session analytics |
| #158538 Proactivity in Hermes | 2026-11-21 | 31 | Proactive agent design | The Jarvis pattern; v1.1.0 shipped the first slice (proactive cron) |

**Hot since 2026-12-20** (post-v1.1.0 regressions): #174894 secondary-profile plugin host can't import dependencies (17);
#175915 Desktop "black panel" (14); #174125 desktop build SIGILL on pre-AVX x86-64 CPUs (10); #176036 a message sent
while `/stop` or `/new` is finishing is lost (9); #174565 Android mobile rejects `login_id` after self-hosted sign-in,
"v1.0.8 works" (7; the v1.1.1 mobile fix targets this class); #175396 Desktop plugin enable decision lost after update
(6); #173409 Portal ZDR-policy 404 retried instead of falling back (6).

**Reading:** v1.1.x is feature-rich but freshly regressed in multi-profile plugins and Desktop. For Justin's fleet:
upgrade one secondary profile first and test plugins on it (because of #174894), and keep a v1.0.8/v1.1.1 rollback path.

## 8. What to watch next

1. **v1.2.0 release notes** (the v1.1.1 notes say curated notes return with v1.2.0): Hermes Light, follow-through prompt
   block, delegation queue removal (ref 21 §12).
2. **Bots Market** (promised 2026-11-23, not shipped).
3. **Easier local-agent ↔ mobile hookup** (@mark_s, 2026-12-19).
4. **Old internal plugin imports removed in v1.3.0** (ref 21 §9). Port anything using `hermes_state` etc. to `hermes_sdk`.
5. **Dashboard removal** (deprecated; ref 21 §10).

A weekly re-pull recipe for this file is in [`../maintenance/WEEKLY_UPDATE_CHECK.md`](../maintenance/WEEKLY_UPDATE_CHECK.md).

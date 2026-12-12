---
title: "I built a Windows browser your AI agent can drive — visibly, with your approval"
published: false
description: "Matcha Search blocks trackers before they load and lets AI agents work in your real browser window — highlighted actions, in-browser approval, stop anytime."
tags: browsers, privacy, ai, showdev
canonical_url: https://powerss1.github.io/matcha-search-releases/
---

# A browser you can watch your agent use

Most browser automation happens in a headless window you never see. I wanted the opposite: an agent that works in a real browser tab, in front of you, and stops to ask before anything sensitive.

That's why I built **Matcha Search** — a privacy-first browser for Windows (WPF + WebView2) with a local **Agent Bridge**.

## Privacy defaults that are actually defaults

- No telemetry SDK, no accounts, no sync
- Trackers matched at **network level** (109k+ EasyList/EasyPrivacy rules) before the request leaves the browser
- DNS-over-HTTPS and HTTPS-only on by default; per-site shield pause
- Updates verify a published SHA-256 manifest (`latest.json`) before anything is applied
- Per-user installer (no admin) + portable ZIP

## The Agent Bridge

The bridge listens on `127.0.0.1` only, protected by a per-launch random token. AI agents (Claude Code, Qoder, Codex, OpenClaw — anything that loads skills) drive it through a tiny zero-dependency Node CLI:

```
your agent ──► matcha.mjs ──► 127.0.0.1 bridge ──► your Matcha window
```

- Every action **highlights the target element** in the page
- Sensitive actions (submit, pay, send, delete, upload, sign-in, password/card fields) **pause for your in-browser approval** — the agent cannot approve itself
- Press **Stop agent** and the session ends; the agent must not reconnect uninvited

The skill (Markdown instructions + the CLI) is Apache-2.0:

- Repo: https://github.com/Powerss1/matcha-agent-skill
- ClawHub: https://clawhub.ai/powerss1/skills/matcha-agent (`clawhub install matcha-agent`)
- Browser + downloads: https://powerss1.github.io/matcha-search-releases/

## Try it

1. Install Matcha Search, enable **Settings → Privacy → AI agent control**
2. Install the skill into your agent's skills folder
3. Ask: *"Open example.com in Matcha and summarize the page."*
4. Watch it happen — and approve anything sensitive yourself.

I'd love feedback on the bridge protocol (newline-delimited JSON over loopback TCP) and on the privacy defaults. What would you want an agent-driven browser to refuse to do without asking?

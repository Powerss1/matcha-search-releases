# Matcha Search

[![Latest release](https://img.shields.io/github/v/release/Powerss1/matcha-search-releases?style=flat-square&color=1f8f5f)](https://github.com/Powerss1/matcha-search-releases/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Powerss1/matcha-search-releases/total?style=flat-square)](https://github.com/Powerss1/matcha-search-releases/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-blue?style=flat-square)](https://powerss1.github.io/matcha-search-releases/)
[![Stars](https://img.shields.io/github/stars/Powerss1/matcha-search-releases?style=flat-square)](https://github.com/Powerss1/matcha-search-releases/stargazers)

**Matcha Search is a privacy-first browser for Windows.** No telemetry, no accounts, no sync. Trackers are blocked at network level before they load; DNS is encrypted, transport is HTTPS-only, and updates are verified against a published SHA-256.

- **Site & downloads:** https://powerss1.github.io/matcha-search-releases/
- **Latest release:** https://github.com/Powerss1/matcha-search-releases/releases/latest

## Install

```powershell
# winget (once the community manifest lands)
winget install --id Powerss1.MatchaSearch -e
```

Or download the installer or the portable ZIP from the [latest release](https://github.com/Powerss1/matcha-search-releases/releases/latest) and verify the SHA-256 shown on the site (PowerShell: `Get-FileHash .\MatchaSearch-setup-x64-<version>.exe -Algorithm SHA256`).

Every release publishes `latest.json` (version, URL, size, SHA-256), which the in-app updater checks before applying an update.

## AI agents: matcha-agent skill

Matcha Search can be driven visibly by AI agents through its local, loopback-only **Agent Bridge**: your assistant (Claude Code, Qoder, Codex, OpenClaw, …) opens tabs, clicks, fills and screenshots inside *your* Matcha window — actions are highlighted, sensitive steps pause for your in-browser approval, and you can stop the agent at any time.

- Skill repo: https://github.com/Powerss1/matcha-agent-skill
- ClawHub: https://clawhub.ai/powerss1/skills/matcha-agent

Enable **Settings → Privacy → AI agent control** in Matcha Search, then ask your assistant to open a page in Matcha.

## Notes

Public download packages for Matcha Search. The source repository is private; this repo publishes signed-update manifests and binaries only.

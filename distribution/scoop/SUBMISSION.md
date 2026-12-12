# Scoop submission notes

Target bucket: **Extras** (https://github.com/ScoopInstaller/Extras) — Main is curated to very popular packages; a new privacy browser belongs in Extras first.

## How to submit

1. Fork `ScoopInstaller/Extras`.
2. Copy `matcha-search.json` into `bucket/`.
3. Run the bucket's validator: `scoop validate bucket\matcha-search.json` (or the repo CI).
4. Open a PR titled `matcha-search: Add version 1.1.15` using the Extras PR template; link the v1.1.15 release and the site.

## Pre-flight checks done (2026-12-12)

- [x] URL resolves: `MatchaSearch-setup-x64-1.1.15.exe` on GitHub Releases (v1.1.15)
- [x] SHA-256 matches release digest `db068a0b…`
- [x] Homepage live (200) with privacy description
- [x] license field set (Proprietary — closed-source binaries)
- [ ] Installer silent flags: verify `/VERYSILENT` against the actual setup (Inno/NSIS?) before submitting; adjust `installer.script` if needed
- [ ] `checkver`/`autoupdate` regex against `latest.json` asset naming

Portable alternative: point `url` at `MatchaSearch-win-x64-1.1.15.zip` with hash `28c6fc77…`, `pre_install` extract to `$dir`, shortcut to `MatchaSearch.exe` — simpler and flag-independent; keep as fallback if the silent install misbehaves.

# Chocolatey submission notes

Package id: `matchasearch` (vote/publish at https://community.chocolatey.org)

## Build & publish

```powershell
cd distribution\chocolatey
choco pack matchasearch.nuspec
choco push matchasearch.1.1.15.nupkg --source https://push.chocolatey.org/
```

Requires a Chocolatey account/API key (user-owned credential — not stored in this repo).

## Pre-flight checks done (2026-12-12)

- [x] Installer URL resolves on GitHub Releases v1.1.15
- [x] SHA-256 checksum matches release digest
- [x] Homepage/project URLs live
- [ ] Verify silent-install flags against the actual setup vendor before pushing
- [ ] Moderation review: community feed packages are virus-scanned; keep version bumps in lockstep with GitHub releases

Note: Chocolatey's embedded-binary policy prefers not embedding the 47 MB installer; remote download via `Install-ChocolateyPackage` (as drafted) is the compliant route.

# BHAU AI — Official Updates

This repository hosts update metadata for the BHAU AI desktop application.

## Update manifest

`latest.json` describes the current stable version, installer URL, SHA-256 checksum, and release notes. The application must verify the installer checksum before running it.

## Security

- Never commit `credentials/`, OAuth `token.json`, `client_secret.json`, API keys, `.env` files, or other secrets.
- Do not upload the project virtual environment, temporary build folders, or raw application data.
- Publish installers only as GitHub Release assets and set the exact HTTPS asset URL and SHA-256 in `latest.json`.
- Keep the stable Inno Setup AppId unchanged so upgrades install over the existing application.

No public installer release has been published yet.


## Project maintenance snapshot — 22 Dec 2026

The verified dashboard build procedure and PowerShell helper are now recorded here:

- [Dashboard update notes and commands](docs/2026-12-22-dashboard-update.md)
- [Local backup and rebuild script](scripts/rebuild-bhau-ai.ps1)

The PowerShell helper operates on the local project folder and keeps the previous packaged application as a dated backup. It copies any existing credentials locally only; it does not upload them.

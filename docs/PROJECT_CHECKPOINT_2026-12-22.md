# BHAU AI — Project checkpoint (22 December 2026)

## Verified milestone

The refreshed PySide6 / Qt WebEngine dashboard was compiled into the Windows app and tested on the user's PC on 22 December 2026.

Verified by the user:
- Updated dashboard EXE opens.
- Existing bot EXE is present alongside the dashboard.
- Dashboard CPU/RAM gauges and interface open.
- Start/Stop bot integration works.
- Existing bot integration was retained; bot logic was not intentionally changed.

## Local project layout

- Project root: `C:\Users\Admin\BHAU_AI`
- Dashboard source: `dashboard\app.py`
- Bot source: `bhau_bot.py`
- Packaged dashboard: `dist\BHAU AI\BHAU AI.exe`
- Packaged bot: `dist\BHAU AI\BHAU_AI_Bot\BHAU_AI_Bot.exe`

## PowerShell: create a dated backup before changes

Run from the project root:

```powershell
Copy-Item .\dashboard\app.py .\dashboard\app_backup_$(Get-Date -Format yyyyMMdd_HHmmss).py
Copy-Item ".\dist\BHAU AI" ".\dist\BHAU AI_BACKUP_$(Get-Date -Format yyyyMMdd_HHmmss)" -Recurse -Force
```

## PowerShell: compile and run the dashboard

```powershell
python -m py_compile .\dashboard\app.py
python .\dashboard\app.py
```

## PowerShell: rebuild the dashboard EXE

Run from the project root after the source has passed the compile check:

```powershell
python -m PyInstaller --noconfirm --clean --onedir --windowed --name "BHAU AI" dashboard\app.py
```

Then restore the existing bot package into the new dashboard output:

```powershell
Copy-Item ".\dist\BHAU AI_BACKUP_22DEC\BHAU_AI_Bot" ".\dist\BHAU AI\BHAU_AI_Bot" -Recurse -Force
```

Verify both executables:

```powershell
Test-Path ".\dist\BHAU AI\BHAU AI.exe"
Test-Path ".\dist\BHAU AI\BHAU_AI_Bot\BHAU_AI_Bot.exe"
```

Launch:

```powershell
Start-Process ".\dist\BHAU AI\BHAU AI.exe"
```

## GitHub backup and security

This repository is also used for updater metadata. The repository's `.gitignore` intentionally excludes `.venv/`, `build/`, `dist/`, `credentials/`, `token.json`, `client_secret.json`, `.env`, logs, and local databases.

Before pushing the actual project source from the Windows PC, review `git status --short` and confirm no secrets, OAuth tokens, API keys, personal data, or generated build files are staged. Do not force-push or overwrite existing history. Commit source files and documentation; publish a packaged installer separately as a GitHub Release asset only after checking its contents.

## Next session

Continue from this verified 22 December 2026 dashboard + bot integration baseline. Preserve the working bot logic and make incremental, backed-up changes.

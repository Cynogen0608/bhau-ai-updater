# BHAU AI — 22 December 2026 dashboard update

## Verified working baseline

On 2026-12-22, the user confirmed that the updated desktop dashboard launches and that the integrated bot controls work.

- Project folder: `C:\\Users\\Admin\\BHAU_AI`
- Dashboard source: `dashboard\\app.py`
- Bot source: `bhau_bot.py`
- Dashboard build output: `dist\\BHAU AI\\BHAU AI.exe`
- Existing bot executable: `dist\\BHAU AI\\BHAU_AI_Bot\\BHAU_AI_Bot.exe`
- Build tool: PyInstaller, `--onedir --windowed`
- UI stack: PySide6 + Qt WebEngine + Qt WebChannel
- Dashboard pages: Overview, AI Core, Live Activity, System Logs, Settings
- Monitoring: CPU and RAM; GPU telemetry may show N/A if NVIDIA telemetry is unavailable
- Integration: dashboard Start/Stop controls launch and stop the existing bot process; live logs are displayed.

## PowerShell commands used for the successful update

Run these from the project root, with the project's virtual environment activated:

```powershell
# 1. Back up the previous packaged application
Copy-Item ".\\dist\\BHAU AI" ".\\dist\\BHAU AI_BACKUP_22DEC" -Recurse -Force

# 2. Build the updated dashboard
python -m PyInstaller --noconfirm --clean --onedir --windowed --name "BHAU AI" dashboard\\app.py

# 3. Restore the existing bot executable folder into the new build
Copy-Item ".\\dist\\BHAU AI_BACKUP_22DEC\\BHAU_AI_Bot" ".\\dist\\BHAU AI\\BHAU_AI_Bot" -Recurse -Force

# 4. Restore local credentials only if they existed in the previous package.
# Never upload credentials to GitHub.
if (Test-Path ".\\dist\\BHAU AI_BACKUP_22DEC\\credentials") {
    Copy-Item ".\\dist\\BHAU AI_BACKUP_22DEC\\credentials" ".\\dist\\BHAU AI\\credentials" -Recurse -Force
}

# 5. Verify both executables
Test-Path ".\\dist\\BHAU AI\\BHAU AI.exe"
Test-Path ".\\dist\\BHAU AI\\BHAU_AI_Bot\\BHAU_AI_Bot.exe"

# 6. Launch the updated app
Start-Process ".\\dist\\BHAU AI\\BHAU AI.exe"
```

## Development checks

```powershell
python -m py_compile .\\dashboard\\app.py
python .\\dashboard\\app.py
```

## Backup and security rules

- Preserve the existing bot logic and OAuth/API configuration unless a change is explicitly requested.
- Keep a dated local backup before rebuilding.
- Do not commit `credentials/`, `token.json`, `client_secret.json`, API keys, `.env`, virtual environments, or private user data.
- Keep the full local project and build output backed up locally. This repository is the updater/maintenance repository; this note records the verified build procedure, not a complete source-code archive.
- The current stable update manifest remains unchanged until a tested installer is published as a GitHub Release asset with its exact URL and SHA-256.

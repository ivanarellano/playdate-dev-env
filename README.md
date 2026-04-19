# playdate-dev-env

Windows Playdate development environment setup for distributed use across multiple PCs.
Works with VS Code + Git. Designed to be cloned once per machine.

## Requirements

Before running the bootstrap, install these manually:

| Tool | Download |
|---|---|
| Playdate SDK | https://play.date/dev/ - install to `C:\PlaydateSDK` |
| Visual C++ Redistributable | https://aka.ms/vs/17/release/vc_redist.x64.exe - required for `pdc.exe` |
| VS Code | https://code.visualstudio.com |
| Git | https://git-scm.com |

> **Tip:** If `pdc.exe` is missing after installing the SDK, install or reinstall the Visual C++ Redistributable above, then re-run the SDK installer.

## Running PowerShell Scripts

Windows blocks unsigned scripts by default. To run any `.ps1` file in this repo:

1. Open **PowerShell as Administrator** — Start menu → search "PowerShell" → right-click → **Run as administrator**
2. Navigate to the script's folder, then run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\script-name.ps1
   ```

The `-ExecutionPolicy Bypass` flag allows the script to run without changing any permanent system settings.

`build.ps1` (in your game repo) does **not** need Administrator — a regular PowerShell terminal is fine.

---

## First-Time Setup (each machine)

1. Clone this repo:
   ```
   git clone https://github.com/YOU/playdate-dev-env.git
   cd playdate-dev-env
   ```

2. Open PowerShell as Administrator, navigate to the folder, and run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\bootstrap-playdate.ps1
   ```

3. Restart your terminal.

That's it. Both machines will have identical environments.

---

## Per-Game Setup

For each new game repo, copy these two files in:

| File | Purpose |
|---|---|
| `build.ps1` | Build script — run from game repo root |
| `game.gitignore.template` | Rename to `.gitignore` in your game repo |

### Build your game

```powershell
# From your game repo root:
.\build.ps1                  # compile Source/ -> MyGame.pdx
.\build.ps1 CoolGame         # custom output name
.\build.ps1 CoolGame -Run    # build + open Simulator
```

---

## Daily Workflow

```bash
# Start of session
git pull

# After editing
.\build.ps1 MyGame -Run

# Ship your changes
git add -A
git commit -m "feat: add crank mechanic"
git push
```

---

## Files in This Repo

```
playdate-dev-env/
├── bootstrap-playdate.ps1     # Run once per machine
├── build.ps1                  # Copy into each game repo
├── game.gitignore.template    # Copy + rename to .gitignore in game repos
├── .vscode/
│   └── extensions.json        # Recommended VS Code extensions
└── README.md
```

## Updating

Pull this repo on any machine to get the latest scripts:
```
git pull
```
Then re-run `bootstrap-playdate.ps1` if the SDK path or extensions have changed.

# playdate-dev-env

Windows Playdate development environment setup for distributed use across multiple PCs.
Works with VS Code + Git. Designed to be cloned once per machine.

## Requirements

Before running the bootstrap, install these manually:

| Tool | Download |
|---|---|
| Playdate SDK | https://play.date/dev/ — install to `C:\PlaydateSDK` |
| VS Code | https://code.visualstudio.com |
| Git | https://git-scm.com |

## First-Time Setup (each machine)

1. Clone this repo:
   ```
   git clone https://github.com/YOU/playdate-dev-env.git
   cd playdate-dev-env
   ```

2. Run the bootstrap (PowerShell as Administrator):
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

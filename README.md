# AI Harness Scorecard

> **Grade your AI project's safety and governance in one click.**
> Checks 31 best-practice rules and returns a letter grade (A → F).

<div align="right">
  <a href="./README.md">🇺🇸 English</a> &nbsp;|&nbsp; <a href="./README.ko.md">🇰🇷 한국어</a>
</div>

[![GitHub Marketplace](https://img.shields.io/badge/GitHub%20Actions-AI%20Harness%20Scorecard-blue?logo=github)](https://github.com/marketplace/actions/ai-harness-scorecard)
[![Python](https://img.shields.io/badge/Python-3.10%2B-yellow?logo=python)](https://www.python.org/downloads/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0078D4?logo=windows)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green)](./LICENSE)

---

## What is this?

**AI Harness Scorecard** is a free Windows tool that scans any Git repository and scores it on **31 AI-governance checks**. It tells you whether your project has proper safeguards for AI-generated code — things like architecture documentation, branch protection, required code reviews, and audit trails.

You do **not** need to be a developer to use it. Just double-click a file and follow the on-screen instructions.

---

## Who is this for?

| Person | How it helps |
|---|---|
| Developer / Engineer | Quickly audit a repo before shipping AI features |
| Team Lead / Manager | Verify governance standards across projects |
| Non-technical user | One-click scan — no commands needed |
| AI vibe-coder | Check if your AI-generated project passes safety rules |

---

## Grading System

After scanning, you receive a letter grade:

| Grade | Label | Meaning |
|---|---|---|
| **A** | EXCELLENT | Strong safeguards. AI code is well-protected. |
| **B** | GOOD | Good foundation. Some gaps remain. |
| **C** | FAIR | Basic practices. Not enough for safe AI scaling. |
| **D** | WEAK | Big gaps. AI code may have hidden problems. |
| **F** | VERY BAD | No safeguards. AI output completely unaudited. |

---

## Quick Start (No technical knowledge needed)

### Step 1 — Install Python (one time only)

1. Go to **https://www.python.org/downloads/**
2. Click the big yellow **"Download Python"** button
3. Run the installer
4. **IMPORTANT:** On the first screen, check the box that says **"Add Python to PATH"**
5. Click **Install Now** and wait for it to finish

### Step 2 — Install the tool

1. Open the folder that contains `INSTALL.bat`, `RUN.bat`, and `UNINSTALL.bat`
2. Double-click **`INSTALL.bat`**
3. Wait 1–3 minutes while it downloads and installs
4. When asked **"Open RUN.bat now?"** — type `Y` and press Enter

### Step 3 — Run a scan

1. Double-click **`RUN.bat`**
2. Choose what you want to scan:
   - **Option 1** — Scan this very folder (instant, no internet)
   - **Option 2** — Scan any folder on your computer
   - **Option 3** — Scan any public GitHub repository (paste the URL)
3. Read your grade on screen

That's it. No commands, no setup files to edit.

---

## Features

### Scanning

| Option | Description |
|---|---|
| **1 · Grade THIS folder** | Scans the folder where RUN.bat lives. Works offline. |
| **2 · Grade a LOCAL folder** | You type any folder path on your computer. |
| **3 · Grade a GITHUB REPO** | Paste a GitHub URL — tool clones it, scans it, deletes the copy. |

### Reports

| Option | Output file | Format |
|---|---|---|
| **5 · Save Markdown report** | `scorecard-report.md` | Human-readable document |
| **6 · Save JSON report** | `scorecard-report.json` | Machine-readable data |
| **7 · Generate badge** | `scorecard-badge.json` | For your GitHub README |

### Auto-Fix

**Option 8** creates missing template files so your project can pass the checks:

| File created | Check it satisfies |
|---|---|
| `ARCHITECTURE.md` | Architecture + Module Boundary checks |
| `CLAUDE.md` | Agent Instructions + AI Norms checks |
| `docs/adr/001-*.md` | Architecture Decision Records check |
| `CONTRIBUTING.md` | Small Batch Enforcement check |

> **Important:** Edit these files after creation to reflect your real project.

### GitHub Login (optional)

**Option 4** lets you log in with a GitHub Personal Access Token.

Logging in unlocks extra checks that only work via the GitHub API:
- Branch protection rules enabled?
- Required code reviews configured?
- GitHub Actions CI pipeline active?

Without a token, only local file checks run (still 20+ checks).

---

## Installation

### Requirements

| Requirement | Minimum version | How to check |
|---|---|---|
| Windows | 10 or 11 | Already on your PC |
| Python | 3.10 or newer | `python --version` in Command Prompt |
| Git *(optional)* | Any version | Needed only for GitHub URL scanning |

### Install steps

```
1. Double-click INSTALL.bat
2. Wait 1–3 minutes
3. Done
```

If installation fails, right-click `INSTALL.bat` → **Run as Administrator**.

### Verify installation

Run `RUN.bat` → Option **9** → Option **1** to see the installed version.

---

## GitHub Token Setup (optional but recommended)

A GitHub token enables branch protection and CI checks.

1. Go to **https://github.com/settings/tokens**
2. Click **Generate new token (classic)**
3. Name it: `AI Harness Scorecard`
4. Check these boxes:
   - `repo` (Full control of repositories)
   - `read:org` (Read org and team membership)
5. Click **Generate token** — copy the token (starts with `ghp_`)
6. In `RUN.bat` → Option **4** → Option **1** → paste your token

Token is saved at: `%USERPROFILE%\.ai_harness_token`

> **Security:** Keep this file private. Never share your token with anyone.

---

## CLI Commands (for advanced users)

If you prefer the command line over the menu:

```bash
# Grade current folder
ai-harness-scorecard assess .

# Grade with GitHub token
ai-harness-scorecard assess . --github-token ghp_XXXXXX

# Save Markdown report
ai-harness-scorecard assess . --format markdown -o report.md

# Save JSON report
ai-harness-scorecard assess . --format json

# Generate badge file
ai-harness-scorecard assess . --badge badge.json
```

---

## Folder Structure

```
ai-harness-scorecard/
├── INSTALL.bat          ← Run this first (one time only)
├── RUN.bat              ← Main program — run this every time
├── UNINSTALL.bat        ← Removes everything cleanly
├── README.md            ← This file (English)
├── README.ko.md         ← This file (Korean)
├── LICENSE              ← License terms
│
└── (generated after scanning)
    ├── scorecard-report.md      ← Markdown report
    ├── scorecard-report.json    ← JSON report
    └── scorecard-badge.json     ← Badge for GitHub README
```

---

## Uninstalling

1. Double-click **`UNINSTALL.bat`**
2. Type `Y` and press Enter to confirm
3. The tool removes:
   - The `ai-harness-scorecard` Python package
   - Your saved GitHub token (`%USERPROFILE%\.ai_harness_token`)
   - All report files in this folder

---

## Updating

`RUN.bat` → Option **9** → Option **2** → automatically downloads the latest version.

---

## Troubleshooting

### "Python is not installed"
Install Python from https://www.python.org/downloads/ — **check "Add Python to PATH"** during install.

### "ai-harness-scorecard not found"
You need to run `INSTALL.bat` first before using `RUN.bat`.

### Installation failed
Right-click `INSTALL.bat` → **Run as Administrator**.

### "Could not clone the repository"
- Check the GitHub URL is correct (e.g. `https://github.com/username/reponame`)
- Make sure Git is installed: https://git-scm.com/download/win
- Private repos require Git credentials or a GitHub token

### Token not accepted
Make sure it starts with `ghp_` or `github_pat_`. Tokens are case-sensitive.

### Report shows wrong grade
Run the scan again after editing the auto-fixed template files. Empty templates count as present but may not fully satisfy all checks.

---

## Operational Notes

- **Token security:** `%USERPROFILE%\.ai_harness_token` is stored as plain text. Do not store it in shared drives or commit it to Git.
- **Temp files:** During scanning, the tool writes small helper scripts to `%TEMP%\ais_*.py`. These are deleted on exit.
- **GitHub URL scanning:** A temporary clone is created in `%TEMP%\ais_clone_XXXX` and deleted immediately after the scan.
- **No data is sent anywhere** except to GitHub's API (only when a token is provided and GitHub URL checks are requested).
- **Offline use:** Options 1 and 2 (local folder scans) work without any internet connection.
- **Admin rights:** Not required for normal use. Only needed if standard install fails due to system Python restrictions.

---

## Related Links

- GitHub Actions Marketplace: https://github.com/marketplace/actions/ai-harness-scorecard
- Upstream package: https://github.com/markmishaev76/ai-harness-scorecard
- Python download: https://www.python.org/downloads/
- Git download: https://git-scm.com/download/win

---

## License

MIT License — Copyright (c) 2025 SoDam AI Studio

See [LICENSE](./LICENSE) for full terms.

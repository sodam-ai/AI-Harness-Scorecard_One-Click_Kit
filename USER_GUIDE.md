# AI Harness Scorecard — Complete Beginner's Guide

> This guide is written for people who are **almost completely new to computers, smartphones, messengers, and AI**.
> It's okay if you don't know a word — everything is **spelled out** below.
> Just follow it one line at a time, top to bottom. Don't skip steps.

<div align="right">
  <a href="./README.md">🇺🇸 English README</a> &nbsp;|&nbsp; <a href="./README.ko.md">🇰🇷 한국어 README</a> &nbsp;|&nbsp; <a href="./사용설명서.md">🇰🇷 한국어 가이드</a>
</div>

---

## 📖 How to read this guide (please read first)

- Read it **in order**: 1 → 2 → 3 … Skipping around may get you stuck.
- Don't panic if you see **English on screen** — this guide tells you "if you see this message, do this."
- Stuck? Jump to [**14. Troubleshooting**](#14-troubleshooting-all-errors) and [**15. FAQ**](#15-frequently-asked-questions-faq).
- **This program is safe.** It will not delete or break your files. See [13. Safety & Privacy](#13-safety--privacy-dont-worry).

### Table of Contents

| # | Title | One line |
|---|---|---|
| 1 | [What does this program do?](#1-what-does-this-program-do) | Explained with an analogy |
| 2 | [Words to know first (glossary)](#2-words-to-know-first-glossary) | Plain-language meanings |
| 3 | [Prerequisites checklist](#3-prerequisites-checklist) | What you need before starting |
| 4 | [Step 1 · Install the required program (Python)](#4-step-1--install-the-required-program-python) | Just once |
| 5 | [Step 2 · Download this kit](#5-step-2--download-this-kit) | Getting the files |
| 6 | [Step 3 · Install (INSTALL.bat)](#6-step-3--install-installbat) | First install |
| 7 | [Step 4 · Run (RUN.bat)](#7-step-4--run-runbat) | The main screen |
| 8 | [Menus 0–9 explained](#8-menus-0-to-9-explained-nothing-left-out) | What each button does |
| 9 | [Real usage scenarios (workflows)](#9-real-usage-scenarios-workflows) | Follow along |
| 10 | [How to read your grade](#10-how-to-read-your-grade) | A–F meaning |
| 11 | [GitHub token (optional)](#11-creating-a-github-token-optional) | More precise checks |
| 12 | [Where files & docs live](#12-where-files--docs-live) | Location summary |
| 13 | [Safety & privacy](#13-safety--privacy-dont-worry) | Don't worry |
| 14 | [Troubleshooting](#14-troubleshooting-all-errors) | When you're stuck |
| 15 | [FAQ](#15-frequently-asked-questions-faq) | Common questions |
| 16 | [Update & uninstall](#16-update--uninstall) | Updating / removing |
| 17 | [Command reference (advanced, optional)](#17-command-reference-advanced-optional) | Optional |

---

## 1. What does this program do?

These days it's common to ask **AI (artificial intelligence) to write code (a program's blueprint) for you**.
But AI-generated code can be **risky if you use it without review** — code no human has ever checked slips in.

**AI Harness Scorecard** automatically checks whether your project (work folder) is **"ready to handle AI code safely,"**
and gives it a **report-card grade from A to F**, like a school report card. It's free.

> 🏥 **Analogy:** It's just like a medical check-up.
> At the clinic they measure your height, weight, and blood pressure to give you a "health score," right?
> This program **inspects your project folder** and gives it a "safety score."
> It only inspects — it **never touches your body (files).**

Examples of what it checks:
- Is there a project description (architecture document)?
- Is there a rules file for AI (e.g. `CLAUDE.md`)?
- Is there a lock (branch protection) so code can't be changed carelessly?
- Are changes required to be reviewed by someone else?

It runs a total of **31 checks**. (Details later. For now, "a check-up tool that makes a report card" is enough.)

---

## 2. Words to know first (glossary)

Words that show up on screen often. **You don't have to memorize them.** Come back here when you're unsure.

| Word | Plain meaning |
|---|---|
| **Folder** | A drawer that holds files. Yellow folder icon. |
| **Double-click** | Click the left mouse button **twice quickly**. Opens a file. |
| **Right-click** | Press the **right** mouse button once. A menu appears. |
| **.bat file** | A Windows "auto-run file" that runs commands when double-clicked — like our `INSTALL.bat`. |
| **Black window / console / Command Prompt** | A black screen with only text. Looks like a hacker movie, but here it just **shows progress as text**. Don't be scared. |
| **Python** | The "engine" this program needs to run. Install it once, like an engine in a car. |
| **Git** | A tool that copies code repositories from the internet. Needed **only when scanning a GitHub URL**. Not needed for your own folders. |
| **Repository / repo** | A folder holding a project's files. Short for "Git repository." |
| **GitHub** | A website where developers store and share code. Addresses look like `https://github.com/name/project`. |
| **URL / link / address** | An internet address starting with `https://`. |
| **Token** | A **secret pass** that tells GitHub "this is really me." Like a long password. (Optional) |
| **Grade** | The result shown as A–F. A is best, F is worst. |
| **Report** | A file that saves the check results. |
| **Install** | Preparing a program so your computer can use it. |
| **PATH** | The "road" Windows uses to find where programs are. One checkbox during Python install (see Step 1). |
| **Enter** | The big ↵ key. Means "confirm / run." |
| **Y / N** | Yes / No. `Y` + Enter = "yes," `N` = "no." |

> 💡 On screen: `[OK]` = it worked. `[ERROR]` = something went wrong. `[WARNING]` = be careful.

---

## 3. Prerequisites checklist

Before starting, check that you have these.

| Item | Required? | Notes |
|---|---|---|
| 💻 **Windows PC** | ✅ Required | Windows 10 or 11. (You're probably already using it.) |
| 🌐 **Internet** | ✅ For install | Needed only for the first install. After that, your-folder scans work offline. |
| 🐍 **Python** | ✅ Required | Install in [Step 1](#4-step-1--install-the-required-program-python). Just once. |
| 🔧 **Git** | ⬜ Optional | Only to **scan a GitHub URL**. Not needed for your own folders. |
| 🔑 **GitHub token** | ⬜ Optional | Only if you want more precise checks. See [Section 11](#11-creating-a-github-token-optional). |

> ✅ = must have / ⬜ = nice to have

**Easiest way to start:** install only Python → scanning your own folders works right away. Add Git/token later if needed.

---

## 4. Step 1 · Install the required program (Python)

> 🐍 **Python is this program's "engine." Install it once and you never have to again.**
> If Python is already installed, you can skip this step. (Unsure? Just follow along — it'll skip itself if already present.)

### Follow these steps

1. Open a web browser (Edge, Chrome, etc.) and go to:
   **https://www.python.org/downloads/**
2. Click the big yellow **"Download Python 3.xx.x"** button. (The number can differ; 3.10 or higher is fine.)
3. **Double-click** the downloaded installer (usually at the bottom of the screen or in your "Downloads" folder).
4. ⚠️ **This is the most important part!** On the first install screen, at the bottom,
   check the box ☑ **"Add Python to PATH"** (or "Add python.exe to PATH").
   - If you don't check this, you'll later get a "Python is not installed" error.
   - Forgot? Just run the installer again, check it, and reinstall.
5. Click **"Install Now"** → wait until it finishes (1–2 minutes).
6. When you see **"Setup was successful,"** click **Close**.

✅ Engine ready! Move to the next step.

> 🔍 **To verify (optional):** press the `Windows` key, type `cmd`, press Enter → in the black window type `python --version` and Enter.
> If you see a number like `Python 3.10.x`, it worked. (If not, just continue anyway.)

---

## 5. Step 2 · Download this kit

> If you're already looking at this `USER_GUIDE.md` file, you've **already downloaded the kit**.
> In that case, skip to [Step 3](#6-step-3--install-installbat).
> Only follow below if you haven't downloaded it yet, or are setting up on another PC.

### Option A — Download as ZIP (easiest, no Git needed)

1. Open the kit's GitHub page: **https://github.com/sodam-ai/AI-Harness-Scorecard_One-Click_Kit**
2. Click the green **"Code"** button → **"Download ZIP."**
3. Right-click the ZIP file → **"Extract All"** (or "Extract").
4. If you see `INSTALL.bat`, `RUN.bat`, etc. inside the extracted folder, it worked.

> 📁 **Recommended location:** extract to an **easy-to-find place** like your `Desktop` or `Documents`.
> A short, simple path is safer than a very deep path with spaces.

### Option B — Get it with Git (if you have Git)

In the black window (Command Prompt):
```
git clone https://github.com/sodam-ai/AI-Harness-Scorecard_One-Click_Kit.git
```

---

## 6. Step 3 · Install (INSTALL.bat)

> 🎯 **You do this only once.** After installing, just run [Step 4 (RUN.bat)](#7-step-4--run-runbat) from then on.

### Follow these steps

1. Open the kit folder. You'll see `INSTALL.bat`, `RUN.bat`, `UNINSTALL.bat`.
2. **Double-click** `INSTALL.bat`.
3. A black window opens and installs in 4 steps. (This window is normal. Don't close it.)
   - `[Step 1 of 4] Looking for Python...` → finding Python
   - `[Step 2 of 4] Checking pip...` → checking the install tool
   - `[Step 3 of 4] Choosing install method...` → picking method (GitHub if Git is present, otherwise zip)
   - `[Step 4 of 4] Installing...` → actually installing (**takes 1–3 minutes. Please wait.**)
4. When you see `INSTALLATION COMPLETE.`, it worked.
5. When asked **"Open RUN.bat now?"** → type `Y` and press Enter.
   - The main program opens immediately.
   - If you just press Enter, the window closes; later, double-click `RUN.bat` yourself.

### ⚠️ If you see `[ERROR] Installation failed.`

1. Check that you're connected to the internet. (Install needs internet.)
2. Right-click `INSTALL.bat` → **"Run as Administrator"** and try again.
3. Still stuck? See [14. Troubleshooting](#14-troubleshooting-all-errors).

> 🏢 **What is "Run as Administrator"?** It's a mode where Windows asks "should I give this program higher permissions?"
> If a security prompt like "Do you want to allow this app to make changes?" appears, click **"Yes."** It's safe.

---

## 7. Step 4 · Run (RUN.bat)

> 🚀 **This is the main program you use every day.** Double-click `RUN.bat` whenever you want to scan.

Double-clicking `RUN.bat` shows the **main menu**:

```
 ============================================================
  AI HARNESS SCORECARD  -  MAIN MENU
 ============================================================
   Version : (installed version)
   GitHub  : Not logged in  (scans check local files only)
 ============================================================

  ---- GRADE Checks ----
   1.  Grade THIS folder         (this folder - no internet needed)
   2.  Grade a LOCAL folder      (scan another folder on your PC)
   3.  Grade a GITHUB REPO       (paste a GitHub URL to scan)

  ---- GITHUB Login ----
   4.  GitHub Login / Logout     (login adds more checks)

  ---- SAVE Reports ----
   5.  Save Markdown report      (save report as .md)
   6.  Save JSON data report     (save report as .json)
   7.  Generate badge file       (make a README badge)

  ---- FIX ISSUES ----
   8.  AUTO-FIX: Create missing template files  (auto-create missing files)

  ---- TOOL ----
   9.  Version / Update / Help   (version / update / help)

   0.  Exit                      (quit)
 ============================================================

   Type a number (0-9) and press ENTER:
```

### Usage is really simple

👉 **Type the number you want and press Enter.**

For example:
- Want to scan this kit folder now → press `1` and Enter
- Want to quit → press `0` and Enter

Exactly what each number does is explained next in [Section 8](#8-menus-0-to-9-explained-nothing-left-out).

> 💡 **First time? Start with `1`.** It scans the kit folder itself so you can safely see what a scorecard looks like.

---

## 8. Menus 0 to 9 explained (nothing left out)

### 🔢 1 · Grade THIS folder

- **What it does:** scans **the very folder** that contains `RUN.bat`.
- **When to use:** for the quickest test run. Great for practice.
- **Internet:** not needed (offline OK).
- **Flow:** `1` Enter → "SCANNING STARTED" → checks 31 items → shows results and **grade (A–F)** → Enter returns to the menu.

### 🔢 2 · Grade a LOCAL folder

- **What it does:** scans **any folder** on your computer.
- **When to use:** to scan another project folder you made.
- **Flow:** `2` Enter → asks "Folder path:" → type the **full path** of the folder and Enter.
  - 📌 **Easy way to enter a path:** open the folder in File Explorer, click the address bar (the path at top), copy it, and paste.
  - Or **drag** the folder into the black window — the path is often filled in automatically.
  - Example path: `C:\Users\YourName\Documents\MyProject`
- **Error:** a wrong path shows `[ERROR] Folder not found`. Check spelling and try again.

### 🔢 3 · Grade a GITHUB REPO (scan by URL)

- **What it does:** briefly **copies a GitHub project to your computer → scans it → auto-deletes the copy.**
- **What you need:** internet + **Git installed** (you'll be guided if Git is missing).
- **When to use:** to scan someone's (or your own) GitHub project.
- **Flow:** `3` Enter → "Paste GitHub URL" → type the URL and Enter → clone (download) → scan → results → temp copy deleted.
  - Example: `https://github.com/username/projectname`
- **Note:** public repos can be file-scanned without a token. Private repos need Git login or a token.
- **Error:** `Could not clone` means a URL typo / Git not installed / internet issue / private repo.

### 🔢 4 · GitHub Login / Logout

- **What it does:** registers or removes a GitHub **token (pass).**
- **Why:** logging in adds checks only verifiable online:
  - Branch protection (locks so code can't be changed carelessly)
  - Required code reviews
  - Whether GitHub Actions (an automated check pipeline) is set up
- **Optional?** Yes! Without login, **local file checks (20+)** still work fine. The token is **optional**.
- **How to make a token:** see [Section 11](#11-creating-a-github-token-optional) in detail.
- **Flow:** `4` Enter → choose `1` (login) or `2` (logout) → for login, paste your token.

### 🔢 5 · Save Markdown report

- **What it does:** saves the results as **`scorecard-report.md`**, a **human-readable document file.**
- **Saved in:** this kit folder.
- **How to open:** any text editor or Markdown viewer.
- **When to use:** to keep results or show someone.

### 🔢 6 · Save JSON data report

- **What it does:** saves the results as **`scorecard-report.json`**, a **data file for programs.**
- **When to use:** to read results from another program or automation. (For normal users, the Markdown report (5) is easier.)

### 🔢 7 · Generate badge file

- **What it does:** makes **`scorecard-badge.json`**, a small **score badge** you can put on a GitHub project's front page (README).
- **When to use:** to show off a badge like "This project: safety grade A!"
- **On-screen tip:** afterward it also shows `git add` → `commit` → `push` instructions.

### 🔢 8 · AUTO-FIX (auto-create missing files) — ⭐ raise your score

- **What it does:** **auto-creates as templates (blank forms)** the files that are **required but missing** to pass checks.
- **Files created:**

  | File created | Check it satisfies |
  |---|---|
  | `ARCHITECTURE.md` | Architecture + Module Boundary checks |
  | `CLAUDE.md` | AI Agent Instructions + AI Norms checks |
  | `docs/adr/001-initial-setup.md` | Architecture Decision Records (ADR) check |
  | `CONTRIBUTING.md` | Small-batch (small PRs) enforcement check |

- **When to use:** when your grade is low (e.g. **D or F**) and you want to raise it quickly.
- **Flow:** `8` Enter → `1` (this folder) or `2` (another folder) → confirm (`Y`) → files created.
- ⚠️ **Very important:** auto-created files are **blank templates.**
  Be sure to **open them and fill them in to match your real project.** Empty forms make the score meaningless.
- **Existing files are not touched.** (It never overwrites your files. Safe.)

### 🔢 9 · Version / Update / Help

- `1` → check the installed version
- `2` → update to the latest version (internet needed)
- `3` → show all commands and help
- `0` → back to the main menu

### 🔢 0 · Exit

- Quits and closes the window. It also cleans up temp files made during scanning.

---

## 9. Real usage scenarios (workflows)

> Below are "in this situation, do this" walkthroughs.

### 🅰️ Scenario A — "I just want a quick score for my project folder"

1. Double-click `RUN.bat`
2. Press `2` and Enter (scan another folder)
3. Paste the folder path and Enter
4. Read the **grade (A–F)** on screen → done!

> If your folder is this kit folder, press `1` instead of `2` — it's faster.

### 🅱️ Scenario B — "I want to grade a project on GitHub"

1. (No Git? Install it first from https://git-scm.com/download/win)
2. Double-click `RUN.bat` → `3` Enter
3. Paste the GitHub URL and Enter
4. Auto clone → scan → read results → copy auto-deleted

### 🅲 Scenario C — "My score is low. I want to raise it"

1. `RUN.bat` → `8` Enter (AUTO-FIX)
2. Choose `1` (this folder) or `2` (another) → confirm with `Y`
3. **Open** the created `ARCHITECTURE.md`, `CLAUDE.md`, etc. and **fill them in for your real project**
4. Scan again with `1` (or `2`) → confirm the score went up

### 🅳 Scenario D — "I want to save results to a file and share with my team"

1. `RUN.bat` → `5` Enter (Markdown report)
2. A `scorecard-report.md` file appears in this folder
3. Send that file by email or messenger — done

---

## 10. How to read your grade

When a scan finishes, you see a **Grade Summary** like this:

```
   Score  : 78.5 / 100   (higher is better)
   Grade  : B  -  GOOD
   Visual : [################....]
   Result : Good foundation. Some gaps remain.
```

| Grade | Label | Meaning (plain words) |
|---|---|---|
| **A** | EXCELLENT | Strong safeguards. AI code is well protected. 👍 |
| **B** | GOOD | Good foundation. A few gaps remain. |
| **C** | FAIR | Basics are there, but not enough for heavy AI use. |
| **D** | WEAK | Big gaps. AI code may have hidden problems. ⚠️ |
| **F** | VERY BAD | No safeguards. AI output hasn't been reviewed at all. 🚨 |

Below that, a **Category Breakdown** shows which areas are weak.
Low score? Improve it with AUTO-FIX (menu 8) — see [Scenario C](#-scenario-c--my-score-is-low-i-want-to-raise-it).

> 💡 **The score isn't meant to scare you — it's a map showing where to improve.** Don't panic at an F. Fill things in one by one and it goes up.

---

## 11. Creating a GitHub token (optional)

> 🔑 **The token is "optional."** If you only scan your own folders, you **don't need it.**
> Make one only if you also want to check **online settings** like branch protection, code reviews, and CI.

### What is a token?

A **long, password-like pass** that proves to GitHub "I really own this account." It starts with `ghp_`.

### How to make one (about 2 minutes)

1. Go to **https://github.com/settings/tokens** (GitHub login required)
2. Click **"Generate new token (classic)."**
3. In **Name**, type a recognizable name, e.g. `AI Harness Scorecard`
4. Check **two permission boxes:**
   - ☑ `repo` (full control of repositories)
   - ☑ `read:org` (read org/team membership)
5. Click **"Generate token"** at the bottom.
6. **Copy the long string starting with `ghp_`** shown on screen.
   - ⚠️ Once you close this screen, you **can't see it again.** Copy it now.

### Register the token in this program

1. `RUN.bat` → `4` Enter → `1` (login) Enter
2. **Paste** the copied token and Enter
3. When you see `[OK] GitHub token saved successfully.`, you're done
4. Now scans `1`/`2`/`3` run the **full check.**

### Where the token is stored, and security

- Saved at: `%USERPROFILE%\.ai_harness_token`
  (usually `C:\Users\YourName\.ai_harness_token`)
- ⚠️ This file is stored **in plain text.** **Never share it or upload it to the internet.**
- Done using it? Remove it with `4` → `2` (logout), or "Revoke" the token in GitHub settings.

---

## 12. Where files & docs live

### Files that come with the kit from the start

```
AI-Harness-Scorecard_One-Click_Kit\
├── INSTALL.bat       ← ① Run once at the very beginning (install)
├── RUN.bat           ← ② The main program you run every time
├── UNINSTALL.bat     ← ③ To remove everything cleanly
├── README.md         ← English README (summary)
├── README.ko.md      ← Korean README (summary)
├── USER_GUIDE.md     ← 📘 This document (full beginner guide, English)
├── 사용설명서.md      ← 📘 Full beginner guide (Korean)
├── .gitignore        ← List of local-only files kept out of Git
└── LICENSE           ← License terms (Apache License 2.0)
```

### Files created when you scan/save (in this folder)

```
├── scorecard-report.md     ← Markdown report saved by menu 5
├── scorecard-report.json   ← JSON report saved by menu 6
└── scorecard-badge.json    ← Badge made by menu 7
```

### Things created elsewhere on your computer

| What | Where | Notes |
|---|---|---|
| GitHub token | `%USERPROFILE%\.ai_harness_token` | After menu 4 login. Plain text. |
| Temp helper files | `%TEMP%\ais_*.py` | Created briefly during a scan, auto-deleted on exit |
| Temp clone | `%TEMP%\ais_clone_NNNN` | Created briefly for GitHub scans, deleted right away |
| The real scan engine | Inside your Python folder | The `ai-harness-scorecard` package (installed via pip) |

> `%USERPROFILE%` = usually `C:\Users\YourName`; `%TEMP%` = the standard Windows temp folder. These are built-in Windows path placeholders. This kit needs no `.env` setup of its own.

---

## 13. Safety & privacy (don't worry)

- ✅ **It only reads your files.** It does **not change or delete** the contents of the scanned folder. (Menu 8 AUTO-FIX only **adds new files that don't exist**; it never overwrites existing ones.)
- ✅ **It does not send your data anywhere.** The only exception is connecting to **GitHub's official servers (API)** when **you provide a token and request a GitHub scan.**
- ✅ **Works without internet.** Menus 1 & 2 (your own folders) run fully offline.
- ✅ **Temp files clean themselves up.** Scan temp files and GitHub clones auto-delete when done.
- ⚠️ **Only the token needs care.** The token file (`.ai_harness_token`) is plain text — don't share it or leave it on a shared PC. (It's in `.gitignore` so it can't be committed by accident.)
- ✅ **Admin rights are normally not needed.** Use "Run as Administrator" only if a normal install fails.
- ℹ️ **Transparency:** during a scan, `RUN.bat` writes small helper scripts (grade summary, AUTO-FIX) to the Windows temp folder and deletes them on exit. Nothing is sent externally. (Some antivirus tools are sensitive to `.bat` files creating temp files, but the behavior stays local.)

---

## 14. Troubleshooting (all errors)

Organized by the **English message** on screen. Find your situation and follow it.

### ❗ "Python is not installed"
- **Cause:** Python is missing, or **"Add Python to PATH" wasn't checked** during install.
- **Fix:** go back to [Step 1](#4-step-1--install-the-required-program-python) and (re)install Python, **making sure to check "Add Python to PATH."** Restarting your PC afterward makes it more reliable.

### ❗ "ai-harness-scorecard not found"
- **Cause:** you haven't run `INSTALL.bat` yet.
- **Fix:** double-click `INSTALL.bat` to finish installing, then run `RUN.bat`.

### ❗ "Installation failed"
- **Fix in order:**
  1. Check your internet connection (install needs internet)
  2. Right-click `INSTALL.bat` → **Run as Administrator**
  3. Wait a bit (the server may be busy) and retry
  4. Still stuck? Try reinstalling via menu 9 → 2 (update)

### ❗ "Could not clone the repository" — when using menu 3
- **Possible causes:**
  - URL typo → confirm it looks like `https://github.com/user/repo`
  - **Git not installed** → install from https://git-scm.com/download/win and retry
  - Internet problem
  - Private repo without access → token / Git login needed

### ❗ "Git is not installed" — when using menu 3
- **Fix:** install Git from https://git-scm.com/download/win and **restart the program.** (Menus 1 & 2 work without Git.)

### ❗ "Folder not found" — when using menu 2
- **Cause:** the path you typed has a typo or doesn't exist.
- **Fix:** **copy-paste** the path from File Explorer's address bar, or **drag** the folder into the window.

### ❗ Token rejected / "Token does not start with ghp_"
- **Fix:** make sure the token starts with `ghp_` or `github_pat_`. Tokens are **case-sensitive**; avoid leading/trailing spaces. If unsure, create a new one in [Section 11](#11-creating-a-github-token-optional).

### ❗ Score seems oddly low / doesn't change
- **Cause:** you only have **blank templates** from AUTO-FIX (menu 8) without filling them in, or you didn't **scan again** after changes.
- **Fix:** fill in the created files and **re-scan with menu 1 (or 2).** GitHub-setting checks only count after token login (menu 4).

### ❗ The black window shows garbled text (broken characters)
- This program is mostly English, so it's usually fine; even if text looks broken, **functionality is unaffected.** Continue.

### ❗ The window closed too fast to read
- `INSTALL.bat`/`RUN.bat` usually pause and wait, but if one just closes → open the black window (Command Prompt) first, then drag the `.bat` into it to run, so you can read all messages.

> Not listed here? Also check [15. FAQ](#15-frequently-asked-questions-faq).

---

## 15. Frequently Asked Questions (FAQ)

**Q. Can I use it with no coding knowledge at all?**
A. Yes. Just press a number and Enter. Follow this guide.

**Q. Will my files be deleted or broken?**
A. No. Scans **read only**. Menu 8 AUTO-FIX only **adds files that don't exist** and never touches existing ones.

**Q. Do I really need internet?**
A. Only for **installing** and for **GitHub URL scans (menu 3) / updates**. Your-folder scans (1 & 2) work offline.

**Q. Does it cost money?**
A. It's free. (Apache License 2.0)

**Q. Does it work on Mac or phones?**
A. This kit (.bat) is **Windows-only**. On Mac/Linux you can use the scan engine (`ai-harness-scorecard`) directly via commands, but this double-click kit is for Windows.

**Q. Do I need a GitHub account?**
A. No. Your-folder scans (1 & 2) need no account. GitHub URL scans (3) work without an account for public repos. Only the token (4) needs an account.

**Q. It says "31 checks" — how many run without a token?**
A. Without a token, **local file checks (20+)** run. **Web-setting checks** like branch protection, CI, and reviews are added when you provide a token.

**Q. Where can I see the results again?**
A. If you save with menu 5/6, they stay in this folder as `scorecard-report.md`/`.json`. Without saving, results only show on screen.

**Q. My company's security software blocks running .bat files.**
A. That may be company policy. Ask your administrator, or use it on a personal PC.

---

## 16. Update & uninstall

### Update to the latest version

1. `RUN.bat` → `9` Enter → `2` Enter
2. It automatically downloads and updates to the latest version. (Internet needed.)
3. When you see `[OK] Update complete.`, you're done.

### Uninstall (remove) completely

1. Double-click `UNINSTALL.bat`
2. Type `Y` and Enter to confirm
3. The following are cleanly removed:
   - the scan engine (the `ai-harness-scorecard` package)
   - your saved GitHub token
   - report files in this folder (`scorecard-report.md`, etc.)
4. When you see `UNINSTALL COMPLETE.`, you're done.

> The kit folder itself (`INSTALL.bat`, etc.) stays. To remove the whole folder, delete it in File Explorer.

---

## 17. Command reference (advanced, optional)

> 🧑‍💻 Only for those who want to use **commands directly** instead of the menu. Regular users can rely on [menus 7–9](#8-menus-0-to-9-explained-nothing-left-out).

```bash
# Grade the current folder
ai-harness-scorecard assess .

# Grade with a GitHub token (including web settings)
ai-harness-scorecard assess . --github-token ghp_XXXXXX

# Save as a Markdown report
ai-harness-scorecard assess . --format markdown -o report.md

# Save as a JSON report
ai-harness-scorecard assess . --format json

# Make a badge file
ai-harness-scorecard assess . --badge badge.json

# Show help
ai-harness-scorecard --help
```

---

## 🙋 Finally

- Stuck? Re-read [14. Troubleshooting](#14-troubleshooting-all-errors) and [15. FAQ](#15-frequently-asked-questions-faq).
- For your first try, practice gently with **`1` (grade this folder)**. Nothing breaks, so click freely.
- Slowly, one line at a time. Anyone can do this. 🙂

---

**License:** Apache License 2.0 — Copyright 2025 SoDam AI Studio
This kit (the installer/runner scripts and documentation) is a **Windows launcher and guide** made by SoDam AI Studio.
The actual scan engine, the open-source package [`ai-harness-scorecard`](https://github.com/markmishaev76/ai-harness-scorecard), is subject to its own author's license. See [LICENSE](./LICENSE) for full terms.

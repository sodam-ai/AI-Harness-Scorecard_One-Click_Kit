@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title AI Harness Scorecard - Main Menu

set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
cd /d "%SCRIPT_DIR%"

REM === Startup ===
call :FIND_PYTHON
call :FIND_TOOL
call :WRITE_HELPER_SCRIPTS
call :LOAD_TOKEN

set "INSTALL_SOURCE=git+https://github.com/markmishaev76/ai-harness-scorecard.git"
git --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 set "INSTALL_SOURCE=https://github.com/markmishaev76/ai-harness-scorecard/archive/refs/heads/main.zip"

:MAIN_MENU
cls
echo.
echo  ============================================================
echo   AI HARNESS SCORECARD  -  MAIN MENU
echo  ============================================================
echo   Version : !TOOL_VER!
echo   GitHub  : !GH_STATUS!
echo  ============================================================
echo.
echo   ---- GRADE Checks ----
echo.
echo    1.  Grade THIS folder         (local - no internet needed)
echo    2.  Grade a LOCAL folder       (you type the path)
echo.
echo    3.  Grade a GITHUB REPO        (paste GitHub URL - auto clone)
echo        No token needed for public repos
echo.
echo   ---- GITHUB Login ----
echo.
echo    4.  GitHub Login / Logout
echo        Login adds full checks: branch protection, CI, reviews
echo.
echo   ---- SAVE Reports ----
echo.
echo    5.  Save Markdown report       (scorecard-report.md)
echo    6.  Save JSON data report      (scorecard-report.json)
echo    7.  Generate badge file        (scorecard-badge.json)
echo.
echo   ---- FIX ISSUES ----
echo.
echo    8.  AUTO-FIX: Create missing template files
echo.
echo   ---- TOOL ----
echo.
echo    9.  Version / Update / Help
echo.
echo    0.  Exit
echo.
echo  ============================================================
echo.
set "CHOICE="
set /p CHOICE=   Type a number (0-9) and press ENTER: 
echo.
if "!CHOICE!"=="1" goto :OPT_1
if "!CHOICE!"=="2" goto :OPT_2
if "!CHOICE!"=="3" goto :OPT_3
if "!CHOICE!"=="4" goto :OPT_4
if "!CHOICE!"=="5" goto :OPT_5
if "!CHOICE!"=="6" goto :OPT_6
if "!CHOICE!"=="7" goto :OPT_7
if "!CHOICE!"=="8" goto :OPT_8
if "!CHOICE!"=="9" goto :OPT_9
if "!CHOICE!"=="0" goto :OPT_0
echo  Please type a number from 0 to 9.
pause
goto :MAIN_MENU

:OPT_1
call :DO_SCAN "%SCRIPT_DIR%"
goto :MAIN_MENU

:OPT_2
cls
echo.
echo  ============================================================
echo   GRADE A LOCAL FOLDER
echo  ============================================================
echo.
echo  Type the full path to the folder you want to grade.
echo.
set "REPO_PATH="
set /p REPO_PATH=   Folder path: 
echo.
if not defined REPO_PATH goto :OPT_2_EMPTY
if not exist "!REPO_PATH!" goto :OPT_2_MISSING
call :DO_SCAN "!REPO_PATH!"
goto :MAIN_MENU
:OPT_2_EMPTY
echo  No path entered. Going back.
pause
goto :MAIN_MENU
:OPT_2_MISSING
echo  [ERROR] Folder not found: !REPO_PATH!
echo  Check the spelling and try again.
pause
goto :MAIN_MENU

:OPT_3
cls
echo.
echo  ============================================================
echo   GRADE A GITHUB REPOSITORY BY URL
echo  ============================================================
echo.
echo  How it works:
echo    1. This tool downloads (clones) the repo to a temp folder
echo    2. Runs all 31 checks on the cloned repo
echo    3. Deletes the temp folder when done
echo.
echo  What you need:
echo    - Internet connection
echo    - Git installed (used for cloning)
echo    - For PRIVATE repos: Git login required
echo.
echo  Token note:
echo    - Public repos: No token needed for file checks
echo    - Branch protection checks: Need GitHub token (Option 4)
echo.
set "GITHUB_URL="
set /p GITHUB_URL=   Paste GitHub URL (e.g. https://github.com/user/repo): 
echo.
if not defined GITHUB_URL goto :OPT_3_EMPTY
REM Check git is available
git --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 goto :OPT_3_NO_GIT
REM Create unique temp directory
set "CLONE_DIR=%TEMP%\ais_clone_%RANDOM%"
echo  ============================================================
echo   Cloning repository... please wait...
echo   URL: !GITHUB_URL!
echo  ============================================================
echo.
git clone --depth 1 "!GITHUB_URL!" "!CLONE_DIR!"
if %ERRORLEVEL% NEQ 0 goto :OPT_3_CLONE_FAIL
echo.
echo  Clone successful. Starting scan...
echo.
call :DO_SCAN "!CLONE_DIR!"
echo  Cleaning up temp files...
rmdir /s /q "!CLONE_DIR!" >nul 2>&1
goto :MAIN_MENU

:OPT_3_EMPTY
echo  No URL entered. Going back.
pause
goto :MAIN_MENU

:OPT_3_NO_GIT
echo  [ERROR] Git is not installed on this computer.
echo.
echo  Git is needed to clone GitHub repositories.
echo.
echo  Install Git from: https://git-scm.com/download/win
echo.
echo  After installing Git, restart this program and try again.
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_3_CLONE_FAIL
echo.
echo  [ERROR] Could not clone the repository.
echo.
echo  Possible reasons:
echo.
echo    - Wrong URL (check spelling)
echo.
echo    - Private repo without credentials
echo.
echo    - No internet connection
echo.
echo  The URL should look like:
echo.
echo    https://github.com/username/reponame
echo.
if exist "!CLONE_DIR!" rmdir /s /q "!CLONE_DIR!" >nul 2>&1
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_4
cls
echo.
echo  ============================================================
echo   GITHUB AUTHENTICATION
echo  ============================================================
echo.
echo   Status: !GH_STATUS!
echo.
echo  ============================================================
echo.
echo    1.  GitHub Login   (enter your token)
echo    2.  GitHub Logout  (remove saved token)
echo.
echo    0.  Back to Main Menu
echo.
echo  ============================================================
echo.
set "AUTH_CHOICE="
set /p AUTH_CHOICE=   Type 0, 1, or 2: 
echo.
if "!AUTH_CHOICE!"=="1" goto :OPT_4_LOGIN
if "!AUTH_CHOICE!"=="2" goto :OPT_4_LOGOUT
goto :MAIN_MENU

:OPT_4_LOGIN
cls
echo.
echo  ============================================================
echo   GITHUB LOGIN - Enter Your Personal Access Token
echo  ============================================================
echo.
echo  A GitHub token lets the tool check web settings like:
echo.
echo    - Branch protection rules
echo    - Required code reviews
echo    - GitHub Actions CI settings
echo.
echo  ============================================================
echo   HOW TO CREATE A TOKEN (takes 2 minutes):
echo  ============================================================
echo.
echo   Go to: https://github.com/settings/tokens
echo.
echo   Click: Generate new token (classic)
echo.
echo   Name it: AI Harness Scorecard
echo.
echo   Check these boxes:
echo     repo  (Full control of repositories)
echo     read:org  (Read org and team membership)
echo.
echo   Copy the token that appears (starts with ghp_)
echo.
echo  ============================================================
echo.
echo  SECURITY: Token saved in plain text at:
echo.
echo    %USERPROFILE%\.ai_harness_token
echo.
echo  Keep this file private. Never share it.
echo.
set "GH_TOKEN="
set /p GH_TOKEN=   Paste your GitHub token here (ghp_...): 
echo.
if not defined GH_TOKEN goto :OPT_4_LOGIN_EMPTY
set "_PFX4=!GH_TOKEN:~0,4!"
set "_PFX10=!GH_TOKEN:~0,10!"
if "!_PFX4!"=="ghp_" goto :OPT_4_LOGIN_SAVE
if "!_PFX10!"=="github_pat" goto :OPT_4_LOGIN_SAVE
echo  [WARNING] Token does not start with ghp_ or github_pat_
echo  This may not be a valid GitHub token.
echo.
set "CONT="
set /p CONT=   Continue anyway? (Y or N): 
echo.
if /i "!CONT!"=="N" goto :MAIN_MENU
:OPT_4_LOGIN_SAVE
"!PYTHON_EXE!" -c "import sys;open(sys.argv[1],'w').write(sys.argv[2])" "%USERPROFILE%\.ai_harness_token" "!GH_TOKEN!"
call :LOAD_TOKEN
echo  [OK] GitHub token saved successfully.
echo.
echo  Your token: !_TOK_SHOW!
echo.
echo  Now run Option 1, 2, or 3 to scan with full GitHub checks.
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU
:OPT_4_LOGIN_EMPTY
echo  No token entered. Login cancelled.
pause
goto :MAIN_MENU

:OPT_4_LOGOUT
if not exist "%USERPROFILE%\.ai_harness_token" goto :OPT_4_LOGOUT_NONE
echo  This will delete your saved GitHub token.
echo.
set "LO_CONF="
set /p LO_CONF=   Type Y + ENTER to confirm (or N to cancel): 
echo.
if /i "!LO_CONF!"=="N" goto :MAIN_MENU
del "%USERPROFILE%\.ai_harness_token" >nul 2>&1
set "GITHUB_FLAG="
set "GH_STATUS=Not logged in  (scans check local files only)"
echo  [OK] Token removed. You are now logged out.
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU
:OPT_4_LOGOUT_NONE
echo  You are not logged in. No token to remove.
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_5
cls
echo.
echo  ============================================================
echo   SAVE MARKDOWN REPORT
echo  ============================================================
echo   Output: %SCRIPT_DIR%\scorecard-report.md
echo   Please wait...
echo.
"!TOOL_CMD!" assess "%SCRIPT_DIR%" !GITHUB_FLAG! --format markdown -o "%SCRIPT_DIR%\scorecard-report.md"
if %ERRORLEVEL% EQU 0 (
    echo  [OK] Saved: scorecard-report.md
    echo  Open it in any Markdown viewer.
) else (
    echo  [ERROR] Could not save. Is this folder a Git repo?
)
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_6
cls
echo.
echo  ============================================================
echo   SAVE JSON DATA REPORT
echo  ============================================================
echo   Output: %SCRIPT_DIR%\scorecard-report.json
echo   Please wait...
echo.
"!TOOL_CMD!" assess "%SCRIPT_DIR%" !GITHUB_FLAG! --format json > "%SCRIPT_DIR%\scorecard-report.json"
if %ERRORLEVEL% EQU 0 (
    echo  [OK] Saved: scorecard-report.json
) else (
    echo  [ERROR] Could not save JSON report.
)
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_7
cls
echo.
echo  ============================================================
echo   GENERATE BADGE FILE
echo  ============================================================
echo   Output: %SCRIPT_DIR%\scorecard-badge.json
echo   Please wait...
echo.
"!TOOL_CMD!" assess "%SCRIPT_DIR%" !GITHUB_FLAG! --badge "%SCRIPT_DIR%\scorecard-badge.json"
if %ERRORLEVEL% EQU 0 (
    echo  [OK] Badge saved: scorecard-badge.json
    echo.
    echo  To add to your GitHub README.md:
    echo    git add scorecard-badge.json
    echo    git commit -m docs: add scorecard badge
    echo    git push
) else (
    echo  [ERROR] Could not generate badge.
)
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU

:OPT_8
cls
echo.
echo  ============================================================
echo   AUTO-FIX: CREATE MISSING REQUIRED FILES
echo  ============================================================
echo.
echo  Creates template files to PASS the grade checks.
echo.
echo  Files to create (only if they do not exist):
echo.
echo    ARCHITECTURE.md  -> Architecture + Module Boundary checks
echo    CLAUDE.md        -> Agent Instructions + AI Norms checks
echo    docs/adr/001...  -> Architecture Decision Records check
echo    CONTRIBUTING.md  -> Small Batch Enforcement check
echo.
echo  Which folder?
echo.
echo    1. THIS folder (same folder as this RUN.bat file)
echo    2. A DIFFERENT folder (you type the path)
echo.
set "FIX_CHOICE="
set /p FIX_CHOICE=   Type 1 or 2: 
echo.
if "!FIX_CHOICE!"=="1" set "FIX_PATH=!SCRIPT_DIR!"
if "!FIX_CHOICE!"=="2" goto :OPT_8_ASK
if not defined FIX_PATH goto :OPT_8_BAD
goto :OPT_8_CONFIRM
:OPT_8_ASK
set "FIX_PATH="
set /p FIX_PATH=   Type folder path: 
echo.
if not defined FIX_PATH goto :OPT_8_BAD
if not exist "!FIX_PATH!" goto :OPT_8_NOTFOUND
goto :OPT_8_CONFIRM
:OPT_8_BAD
echo  Invalid choice. Going back.
pause
goto :MAIN_MENU
:OPT_8_NOTFOUND
echo  [ERROR] Folder not found: !FIX_PATH!
pause
goto :MAIN_MENU
:OPT_8_CONFIRM
echo.
echo  ============================================================
echo   Will create files in: !FIX_PATH!
echo  ============================================================
echo.
echo  IMPORTANT: Edit the files afterward to match your real project.
echo.
set "FIX_CONF="
set /p FIX_CONF=   Type Y + ENTER to create (or N to cancel): 
echo.
if /i "!FIX_CONF!"=="N" goto :OPT_8_CANCEL
if /i "!FIX_CONF!"=="NO" goto :OPT_8_CANCEL
if not exist "%TEMP%\ais_fix.py" goto :OPT_8_NO_SCRIPT
"!PYTHON_EXE!" "%TEMP%\ais_fix.py" "!FIX_PATH!"
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :MAIN_MENU
:OPT_8_CANCEL
echo  Cancelled. No files were created.
pause
goto :MAIN_MENU
:OPT_8_NO_SCRIPT
echo  [ERROR] Auto-fix script not ready. Please restart RUN.bat.
pause
goto :MAIN_MENU

:OPT_9
cls
echo.
echo  ============================================================
echo   TOOL MANAGEMENT
echo  ============================================================
echo.
echo    1.  Check installed version
echo    2.  Update to latest version
echo    3.  Show help and all commands
echo.
echo    0.  Back to Main Menu
echo.
echo  ============================================================
echo.
set "TOOL_CHOICE="
set /p TOOL_CHOICE=   Type a number (0-3): 
echo.
if "!TOOL_CHOICE!"=="1" goto :OPT_9_VER
if "!TOOL_CHOICE!"=="2" goto :OPT_9_UPD
if "!TOOL_CHOICE!"=="3" goto :OPT_9_HELP
if "!TOOL_CHOICE!"=="0" goto :MAIN_MENU
echo  Invalid choice.
pause
goto :OPT_9

:OPT_9_VER
echo.
echo  ============================================================
echo   INSTALLED VERSION INFO
echo  ============================================================
echo.
"!PYTHON_EXE!" -c "import importlib.metadata;print(importlib.metadata.version('ai-harness-scorecard'))" > "%TEMP%\ais_v.tmp" 2>nul
set /p CUR_VER= < "%TEMP%\ais_v.tmp"
del "%TEMP%\ais_v.tmp" >nul 2>&1
if not defined CUR_VER set "CUR_VER=not found"
echo  Package : ai-harness-scorecard
echo  Version : !CUR_VER!
echo  Command : !TOOL_CMD!
echo  Python  : !PY_VER!
echo  GitHub  : !GH_STATUS!
echo.
echo  Releases: https://github.com/markmishaev76/ai-harness-scorecard/releases
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return: 
goto :OPT_9

:OPT_9_UPD
echo.
echo  ============================================================
echo   UPDATE TO LATEST VERSION
echo  ============================================================
echo   Downloading from GitHub...
echo.
"!PYTHON_EXE!" -m pip install --upgrade "!INSTALL_SOURCE!"
if %ERRORLEVEL% NEQ 0 goto :OPT_9_UPD_FAIL
"!PYTHON_EXE!" -c "import importlib.metadata;print(importlib.metadata.version('ai-harness-scorecard'))" > "%TEMP%\ais_v.tmp" 2>nul
set /p NEW_VER= < "%TEMP%\ais_v.tmp"
del "%TEMP%\ais_v.tmp" >nul 2>&1
if not defined NEW_VER set "NEW_VER=installed"
set "TOOL_VER=!NEW_VER!"
echo.
echo  [OK] Update complete. Version: !NEW_VER!
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return: 
goto :OPT_9
:OPT_9_UPD_FAIL
echo.
echo  [ERROR] Update failed. Check your internet connection.
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return: 
goto :OPT_9

:OPT_9_HELP
cls
echo.
echo  ============================================================
echo   HELP - ALL COMMANDS
echo  ============================================================
echo.
"!TOOL_CMD!" --help
echo.
echo  ============================================================
echo   QUICK REFERENCE
echo  ============================================================
echo.
echo  Grade local folder:
echo    ai-harness-scorecard assess .
echo.
echo  Grade with GitHub token:
echo    ai-harness-scorecard assess . --github-token ghp_XXXXXX
echo.
echo  Save Markdown:
echo    ai-harness-scorecard assess . --format markdown -o report.md
echo.
echo  Save JSON:
echo    ai-harness-scorecard assess . --format json
echo.
echo  Generate badge:
echo    ai-harness-scorecard assess . --badge badge.json
echo.
echo  ============================================================
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return: 
goto :OPT_9

:OPT_0
del "%TEMP%\ais_grade.py" >nul 2>&1
del "%TEMP%\ais_fix.py" >nul 2>&1
cls
echo.
echo  Goodbye. Thanks for using AI Harness Scorecard.
echo.
pause
exit /b 0

REM --- :FIND_PYTHON ---
:FIND_PYTHON
set "PYTHON_EXE="
py -3 -c "import sys;print(sys.executable)" > "%TEMP%\ais_p.tmp" 2>nul
set /p PYTHON_EXE= < "%TEMP%\ais_p.tmp"
del "%TEMP%\ais_p.tmp" >nul 2>&1
if defined PYTHON_EXE goto :PY_FOUND
for /f "tokens=*" %%i in ('where python 2^>nul') do (
    echo %%i | findstr /i "WindowsApps" >nul
    if !ERRORLEVEL! NEQ 0 if not defined PYTHON_EXE set "PYTHON_EXE=%%i"
)
if defined PYTHON_EXE goto :PY_FOUND
if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
if defined PYTHON_EXE goto :PY_FOUND
if exist "%USERPROFILE%\anaconda3\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%USERPROFILE%\anaconda3\python.exe"
if exist "%USERPROFILE%\miniconda3\python.exe" if not defined PYTHON_EXE set "PYTHON_EXE=%USERPROFILE%\miniconda3\python.exe"
if defined PYTHON_EXE goto :PY_FOUND
echo.
echo  [ERROR] Python is not installed.
echo  Install from: https://www.python.org/downloads/
echo  IMPORTANT: Check  Add Python to PATH  during install.
echo.
pause
exit /b 2
:PY_FOUND
"!PYTHON_EXE!" --version > "%TEMP%\ais_pv.tmp" 2>&1
set /p PY_VER= < "%TEMP%\ais_pv.tmp"
del "%TEMP%\ais_pv.tmp" >nul 2>&1
if not defined PY_VER set "PY_VER=Python (unknown)"
goto :EOF

REM --- :FIND_TOOL ---
:FIND_TOOL
set "TOOL_CMD="
ai-harness-scorecard --version >nul 2>&1
if %ERRORLEVEL% EQU 0 set "TOOL_CMD=ai-harness-scorecard"
if defined TOOL_CMD goto :TOOL_FOUND
for %%i in ("!PYTHON_EXE!") do set "PY_DIR=%%~dpi"
set "PY_DIR=!PY_DIR:~0,-1!"
if exist "!PY_DIR!\Scripts\ai-harness-scorecard.exe" set "TOOL_CMD=!PY_DIR!\Scripts\ai-harness-scorecard.exe"
if defined TOOL_CMD goto :TOOL_FOUND
py -3 -m site --user-base > "%TEMP%\ais_ub.tmp" 2>nul
set /p USER_BASE= < "%TEMP%\ais_ub.tmp"
del "%TEMP%\ais_ub.tmp" >nul 2>&1
if defined USER_BASE if exist "!USER_BASE!\Scripts\ai-harness-scorecard.exe" set "TOOL_CMD=!USER_BASE!\Scripts\ai-harness-scorecard.exe"
if defined TOOL_CMD goto :TOOL_FOUND
echo.
echo  [ERROR] ai-harness-scorecard not found. Please run INSTALL.bat first.
echo.
pause
exit /b 2
:TOOL_FOUND
"!PYTHON_EXE!" -c "import importlib.metadata;print(importlib.metadata.version('ai-harness-scorecard'))" > "%TEMP%\ais_tv.tmp" 2>nul
set /p TOOL_VER= < "%TEMP%\ais_tv.tmp"
del "%TEMP%\ais_tv.tmp" >nul 2>&1
if not defined TOOL_VER set "TOOL_VER=installed"
goto :EOF

REM --- :WRITE_HELPER_SCRIPTS ---
:WRITE_HELPER_SCRIPTS
echo aW1wb3J0IHJlLHN5cyxvcwpmPXN5cy5hcmd2WzFdCmlmIG5vdCBvcy5wYXRoLmV4 > "%TEMP%\ais_grade.b64"
echo aXN0cyhmKToKICAgIHByaW50KCIgIEdyYWRlIHN1bW1hcnkgbm90IGF2YWlsYWJs >> "%TEMP%\ais_grade.b64"
echo ZS4iKQogICAgc3lzLmV4aXQoMCkKdHJ5OgogICAgdGV4dD1vcGVuKGYsZW5jb2Rp >> "%TEMP%\ais_grade.b64"
echo bmc9InV0Zi04IixlcnJvcnM9InJlcGxhY2UiKS5yZWFkKCkKICAgIG09cmUuc2Vh >> "%TEMP%\ais_grade.b64"
echo cmNoKHIiR3JhZGU6XHMqKFtBLUZdKVxzKlwoKFswLTkuXSspLzEwMFwpIix0ZXh0 >> "%TEMP%\ais_grade.b64"
echo KQogICAgaWYgbToKICAgICAgICBnPW0uZ3JvdXAoMSk7IHM9ZmxvYXQobS5ncm91 >> "%TEMP%\ais_grade.b64"
echo cCgyKSkKICAgIGVsc2U6CiAgICAgICAgbTI9cmUuc2VhcmNoKHIiR3JhZGU6XHMq >> "%TEMP%\ais_grade.b64"
echo KFtBLUZdKSIsdGV4dCkKICAgICAgICBpZiBub3QgbTI6IHByaW50KCIgIENvdWxk >> "%TEMP%\ais_grade.b64"
echo IG5vdCByZWFkIGdyYWRlLiIpOyBzeXMuZXhpdCgwKQogICAgICAgIGc9bTIuZ3Jv >> "%TEMP%\ais_grade.b64"
echo dXAoMSk7IHM9MC4wCiAgICBpZiBnPT0iQSI6IGxibCxtc2c9IkVYQ0VMTEVOVCIs >> "%TEMP%\ais_grade.b64"
echo IlN0cm9uZyBzYWZlZ3VhcmRzLiBBSSBjb2RlIGlzIHdlbGwtcHJvdGVjdGVkLiIK >> "%TEMP%\ais_grade.b64"
echo ICAgIGVsaWYgZz09IkIiOiBsYmwsbXNnPSJHT09EIiwiR29vZCBmb3VuZGF0aW9u >> "%TEMP%\ais_grade.b64"
echo LiBTb21lIGdhcHMgcmVtYWluLiIKICAgIGVsaWYgZz09IkMiOiBsYmwsbXNnPSJG >> "%TEMP%\ais_grade.b64"
echo QUlSIiwiQmFzaWMgcHJhY3RpY2VzLiBOb3QgZW5vdWdoIGZvciBzYWZlIEFJIHNj >> "%TEMP%\ais_grade.b64"
echo YWxpbmcuIgogICAgZWxpZiBnPT0iRCI6IGxibCxtc2c9IldFQUsiLCJCaWcgZ2Fw >> "%TEMP%\ais_grade.b64"
echo cy4gQUkgY29kZSBtYXkgaGF2ZSBoaWRkZW4gcHJvYmxlbXMuIgogICAgZWxpZiBn >> "%TEMP%\ais_grade.b64"
echo PT0iRiI6IGxibCxtc2c9IlZFUlkgQkFEIiwiTk8gc2FmZWd1YXJkcy4gQUkgb3V0 >> "%TEMP%\ais_grade.b64"
echo cHV0IGNvbXBsZXRlbHkgdW5hdWRpdGVkLiIKICAgIGVsc2U6IGxibCxtc2c9IlVO >> "%TEMP%\ais_grade.b64"
echo S05PV04iLCJDb3VsZCBub3QgZGV0ZXJtaW5lIGdyYWRlLiIKICAgIG5iYXJzPXsi >> "%TEMP%\ais_grade.b64"
echo QSI6MjAsIkIiOjE2LCJDIjoxMiwiRCI6OCwiRiI6NH0uZ2V0KGcsNCkKICAgIGJh >> "%TEMP%\ais_grade.b64"
echo cj0iIyIqbmJhcnMrIi4iKigyMC1uYmFycykKICAgIHByaW50KCkKICAgIHByaW50 >> "%TEMP%\ais_grade.b64"
echo KCIgID09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PSIpCiAgICBwcmludCgiICAgR1JBREUgU1VNTUFSWSAg >> "%TEMP%\ais_grade.b64"
echo LSAgSXMgdGhpcyByZXBvIHNhZmUgZm9yIEFJIGRldmVsb3BtZW50PyIpCiAgICBw >> "%TEMP%\ais_grade.b64"
echo cmludCgiICA9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PT09PT0iKQogICAgaWYgcz4wOiBwcmludCgiICAgU2Nv >> "%TEMP%\ais_grade.b64"
echo cmUgIDogIitzdHIocm91bmQocywxKSkrIiAvIDEwMCAgIChoaWdoZXIgaXMgYmV0 >> "%TEMP%\ais_grade.b64"
echo dGVyKSIpCiAgICBwcmludCgiICAgR3JhZGUgIDogIitnKyIgIC0gICIrbGJsKQog >> "%TEMP%\ais_grade.b64"
echo ICAgcHJpbnQoIiAgIFZpc3VhbCA6IFsiK2JhcisiXSIpCiAgICBwcmludCgiICAg >> "%TEMP%\ais_grade.b64"
echo UmVzdWx0IDogIittc2cpCiAgICBjYXRzPVtdCiAgICBmb3IgbGluZSBpbiB0ZXh0 >> "%TEMP%\ais_grade.b64"
echo LnNwbGl0bGluZXMoKToKICAgICAgICBpZiByZS5zZWFyY2gociJcZCslIixsaW5l >> "%TEMP%\ais_grade.b64"
echo KSBhbmQgcmUuc2VhcmNoKHIiXGQrL1xkKyIsbGluZSk6CiAgICAgICAgICAgIGNt >> "%TEMP%\ais_grade.b64"
echo PXJlLnNlYXJjaChyIihcZCspLyhcZCspIixsaW5lKQogICAgICAgICAgICBpZiBj >> "%TEMP%\ais_grade.b64"
echo bToKICAgICAgICAgICAgICAgIHA9aW50KGNtLmdyb3VwKDEpKTsgdD1pbnQoY20u >> "%TEMP%\ais_grade.b64"
echo Z3JvdXAoMikpCiAgICAgICAgICAgICAgICBpZiB0PjE6CiAgICAgICAgICAgICAg >> "%TEMP%\ais_grade.b64"
echo ICAgICAgbm09cmUuc3ViKHIiW15ceDIwLVx4N2VdIiwiIixsaW5lKQogICAgICAg >> "%TEMP%\ais_grade.b64"
echo ICAgICAgICAgICAgIG5tPXJlLnN1YihyIlxkKyUiLCIiLG5tKTsgbm09cmUuc3Vi >> "%TEMP%\ais_grade.b64"
echo KHIiXGQrL1xkKyIsIiIsbm0pCiAgICAgICAgICAgICAgICAgICAgbm09cmUuc3Vi >> "%TEMP%\ais_grade.b64"
echo KHIiXHMrIiwiICIsbm0pLnN0cmlwKCkKICAgICAgICAgICAgICAgICAgICBpZiBu >> "%TEMP%\ais_grade.b64"
echo bSBhbmQgbGVuKG5tKT41OiBjYXRzLmFwcGVuZCgobm0scCx0KSkKICAgIGlmIGNh >> "%TEMP%\ais_grade.b64"
echo dHM6CiAgICAgICAgcHJpbnQoIiAgPT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09IikKICAgICAgICBwcmlu >> "%TEMP%\ais_grade.b64"
echo dCgiICAgQ2F0ZWdvcnkgQnJlYWtkb3duOiIpCiAgICAgICAgdHA9MDsgdHQ9MAog >> "%TEMP%\ais_grade.b64"
echo ICAgICAgIGZvciBuYW1lLHAsdCBpbiBjYXRzOgogICAgICAgICAgICB0cCs9cDsg >> "%TEMP%\ais_grade.b64"
echo dHQrPXQKICAgICAgICAgICAgY3A9aW50KHAqMTAvL3QpIGlmIHQgZWxzZSAwCiAg >> "%TEMP%\ais_grade.b64"
echo ICAgICAgICAgIGIyPSIjIipjcCsiLiIqKDEwLWNwKQogICAgICAgICAgICBwcmlu >> "%TEMP%\ais_grade.b64"
echo dCgiICAgWyIrYjIrIl0gICIrc3RyKHApKyIvIitzdHIodCkrIiAgIituYW1lWzoz >> "%TEMP%\ais_grade.b64"
echo NV0pCiAgICAgICAgcHJpbnQoIiAgPT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09IikKICAgICAgICBwcmlu >> "%TEMP%\ais_grade.b64"
echo dCgiICAgVE9UQUw6ICIrc3RyKHRwKSsiIG9mICIrc3RyKHR0KSsiIGNoZWNrcyBw >> "%TEMP%\ais_grade.b64"
echo YXNzZWQiKQogICAgZWxzZToKICAgICAgICB0bT1yZS5zZWFyY2gociJUb3RhbDpc >> "%TEMP%\ais_grade.b64"
echo cyooXGQrKS8oXGQrKSIsdGV4dCkKICAgICAgICBpZiB0bToKICAgICAgICAgICAg >> "%TEMP%\ais_grade.b64"
echo cHJpbnQoIiAgPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PT09PT09IikKICAgICAgICAgICAgcHJpbnQoIiAgIFRP >> "%TEMP%\ais_grade.b64"
echo VEFMOiAiK3RtLmdyb3VwKDEpKyIgb2YgIit0bS5ncm91cCgyKSsiIGNoZWNrcyBw >> "%TEMP%\ais_grade.b64"
echo YXNzZWQiKQogICAgcHJpbnQoIiAgPT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_grade.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09IikKICAgIHByaW50KCkK >> "%TEMP%\ais_grade.b64"
echo ICAgIHByaW50KCIgIEdyYWRlIFNjYWxlOiBBPUV4Y2VsbGVudCAgQj1Hb29kICBD >> "%TEMP%\ais_grade.b64"
echo PUZhaXIgIEQ9V2VhayAgRj1WZXJ5IEJhZCIpCiAgICBwcmludCgpCmV4Y2VwdCBF >> "%TEMP%\ais_grade.b64"
echo eGNlcHRpb24gYXMgZToKICAgIHByaW50KCIgIChHcmFkZSBzdW1tYXJ5IGVycm9y >> "%TEMP%\ais_grade.b64"
echo OiAiK3N0cihlKSsiKSIpCg== >> "%TEMP%\ais_grade.b64"
certutil -decode "%TEMP%\ais_grade.b64" "%TEMP%\ais_grade.py" >nul 2>&1
del "%TEMP%\ais_grade.b64" >nul 2>&1
echo aW1wb3J0IG9zLHN5cwpmb2xkZXI9c3lzLmFyZ3ZbMV07IGNyZWF0ZWQ9W107IHNr > "%TEMP%\ais_fix.b64"
echo aXBwZWQ9W10KZGVmIHdyaXRlX2ZpbGUocGF0aCxjb250ZW50LGxhYmVsKToKICAg >> "%TEMP%\ais_fix.b64"
echo IGlmIG5vdCBvcy5wYXRoLmV4aXN0cyhwYXRoKToKICAgICAgICB3aXRoIG9wZW4o >> "%TEMP%\ais_fix.b64"
echo cGF0aCwidyIsZW5jb2Rpbmc9InV0Zi04IikgYXMgZjogZi53cml0ZShjb250ZW50 >> "%TEMP%\ais_fix.b64"
echo KQogICAgICAgIGNyZWF0ZWQuYXBwZW5kKGxhYmVsKQogICAgZWxzZTogc2tpcHBl >> "%TEMP%\ais_fix.b64"
echo ZC5hcHBlbmQobGFiZWwpCgpBUkNIPSIiIiMgQXJjaGl0ZWN0dXJlCgojIyBPdmVy >> "%TEMP%\ais_fix.b64"
echo dmlldwoKRWRpdCB0aGlzOiBEZXNjcmliZSB5b3VyIHByb2plY3QgYXJjaGl0ZWN0 >> "%TEMP%\ais_fix.b64"
echo dXJlIGhlcmUuCgojIyBNb2R1bGUgQm91bmRhcmllcwoKVGhlIGZvbGxvd2luZyBj >> "%TEMP%\ais_fix.b64"
echo b25zdHJhaW50cyBNVVNUIGJlIHJlc3BlY3RlZDoKLSBUaGUgZGF0YSBsYXllciBt >> "%TEMP%\ais_fix.b64"
echo dXN0IE5PVCBkZXBlbmQgb24gdGhlIFVJIGxheWVyCi0gTW9kdWxlIEEgbXVzdCBO >> "%TEMP%\ais_fix.b64"
echo T1QgZGVwZW5kIG9uIE1vZHVsZSBCCi0gRWRpdCB0aGVzZSBydWxlcyB0byBtYXRj >> "%TEMP%\ais_fix.b64"
echo aCB5b3VyIHJlYWwgcHJvamVjdAoKIyMgQ29yZSBNb2R1bGVzCgotIE1vZHVsZSBB >> "%TEMP%\ais_fix.b64"
echo OiBkZXNjcmliZSB3aGF0IGl0IGRvZXMKLSBNb2R1bGUgQjogZGVzY3JpYmUgd2hh >> "%TEMP%\ais_fix.b64"
echo dCBpdCBkb2VzCgojIyBBcmNoaXRlY3R1cmUgQ29uc3RyYWludHMKCi0gS2VlcCBt >> "%TEMP%\ais_fix.b64"
echo b2R1bGVzIGxvb3NlbHkgY291cGxlZAotIEVhY2ggbW9kdWxlIGhhcyBvbmUgbWFp >> "%TEMP%\ais_fix.b64"
echo biByZXNwb25zaWJpbGl0eQoiIiIKQ0xBVURFPSIiIiMgQUkgQWdlbnQgSW5zdHJ1 >> "%TEMP%\ais_fix.b64"
echo Y3Rpb25zCgpUaGlzIGZpbGUgZ3VpZGVzIEFJIGFzc2lzdGFudHMgKENsYXVkZSwg >> "%TEMP%\ais_fix.b64"
echo Q29waWxvdCwgQ3Vyc29yLCBldGMuKS4KCiMjIFByb2plY3QgT3ZlcnZpZXcKCkVk >> "%TEMP%\ais_fix.b64"
echo aXQgdGhpczogRGVzY3JpYmUgeW91ciBwcm9qZWN0IGZvciBBSSBhZ2VudHMuCgoj >> "%TEMP%\ais_fix.b64"
echo IyBDb2RlIFN0eWxlIGFuZCBDb252ZW50aW9ucwoKLSBGb2xsb3cgdGhlIGV4aXN0 >> "%TEMP%\ais_fix.b64"
echo aW5nIGNvZGUgc3R5bGUgaW4gZWFjaCBmaWxlCi0gVXNlIG1lYW5pbmdmdWwgdmFy >> "%TEMP%\ais_fix.b64"
echo aWFibGUgYW5kIGZ1bmN0aW9uIG5hbWVzCi0gS2VlcCBmdW5jdGlvbnMgc21hbGwg >> "%TEMP%\ais_fix.b64"
echo YW5kIGZvY3VzZWQKCiMjIEFJIFVzYWdlIFBvbGljeQoKLSBBbGwgQUktZ2VuZXJh >> "%TEMP%\ais_fix.b64"
echo dGVkIGNvZGUgTVVTVCBiZSByZXZpZXdlZCBieSBhIGh1bWFuIGJlZm9yZSBtZXJn >> "%TEMP%\ais_fix.b64"
echo aW5nCi0gV3JpdGUgdGVzdHMgYmVmb3JlIGltcGxlbWVudGluZyBuZXcgZmVhdHVy >> "%TEMP%\ais_fix.b64"
echo ZXMKLSBLZWVwIEFJLWdlbmVyYXRlZCBjaGFuZ2VzIHVuZGVyIDMwMCBsaW5lcyBw >> "%TEMP%\ais_fix.b64"
echo ZXIgcHVsbCByZXF1ZXN0Ci0gQUkgYWdlbnRzIG11c3QgTk9UIGF1dG8tbWVyZ2Ug >> "%TEMP%\ais_fix.b64"
echo d2l0aG91dCBodW1hbiByZXZpZXcKCiMjIEVycm9yIEhhbmRsaW5nIFJlcXVpcmVt >> "%TEMP%\ais_fix.b64"
echo ZW50cwoKLSBBbHdheXMgaGFuZGxlIGVycm9ycyBleHBsaWNpdGx5IC0gbmV2ZXIg >> "%TEMP%\ais_fix.b64"
echo aWdub3JlIHRoZW0KLSBOZXZlciB1c2UgYmFyZSB1bndyYXAgb3IgZW1wdHkgY2F0 >> "%TEMP%\ais_fix.b64"
echo Y2ggYmxvY2tzCi0gTG9nIGVycm9ycyB3aXRoIGNvbnRleHQgaW5mb3JtYXRpb24K >> "%TEMP%\ais_fix.b64"
echo CiMjIENvbnN0cmFpbnRzIGZvciBBSSBBZ2VudHMKCi0gRG8gbm90IGNoYW5nZSBt >> "%TEMP%\ais_fix.b64"
echo b3JlIHRoYW4gb25lIGZlYXR1cmUgcGVyIHB1bGwgcmVxdWVzdAotIEFsd2F5cyBp >> "%TEMP%\ais_fix.b64"
echo bmNsdWRlIHVuaXQgdGVzdHMgZm9yIG5ldyBjb2RlCi0gRm9sbG93IHRoZSBtb2R1 >> "%TEMP%\ais_fix.b64"
echo bGUgYm91bmRhcmllcyBpbiBBUkNISVRFQ1RVUkUubWQKIiIiCkFEUj0iIiIjIEFE >> "%TEMP%\ais_fix.b64"
echo UiAwMDE6IEluaXRpYWwgQXJjaGl0ZWN0dXJlIERvY3VtZW50YXRpb24KCiMjIFN0 >> "%TEMP%\ais_fix.b64"
echo YXR1cwpBY2NlcHRlZAoKIyMgQ29udGV4dApXZSBuZWVkIHRvIGRvY3VtZW50IGFy >> "%TEMP%\ais_fix.b64"
echo Y2hpdGVjdHVyZSBkZWNpc2lvbnMgc28gdGhhdCB0ZWFtIG1lbWJlcnMKYW5kIEFJ >> "%TEMP%\ais_fix.b64"
echo IGFnZW50cyB1bmRlcnN0YW5kIHdoeSBjaG9pY2VzIHdlcmUgbWFkZS4KCiMjIERl >> "%TEMP%\ais_fix.b64"
echo Y2lzaW9uClVzZSBudW1iZXJlZCBtYXJrZG93biBmaWxlcyBpbiBkb2NzL2Fkci8g >> "%TEMP%\ais_fix.b64"
echo dG8gcmVjb3JkIGRlY2lzaW9ucy4KCiMjIENvbnNlcXVlbmNlcwotIEFsbCBtYWpv >> "%TEMP%\ais_fix.b64"
echo ciBkZWNpc2lvbnMgc2hvdWxkIGhhdmUgYW4gQURSCi0gQUkgYWdlbnRzIHNob3Vs >> "%TEMP%\ais_fix.b64"
echo ZCByZWFkIEFEUnMgYmVmb3JlIG1ha2luZyBjaGFuZ2VzCiIiIgpDT05UUklCPSIi >> "%TEMP%\ais_fix.b64"
echo IiMgQ29udHJpYnV0aW5nIEd1aWRlCgojIyBQdWxsIFJlcXVlc3QgU2l6ZQoKS2Vl >> "%TEMP%\ais_fix.b64"
echo cCBwdWxsIHJlcXVlc3RzIHNtYWxsOiB1bmRlciAzMDAgbGluZXMgY2hhbmdlZCBw >> "%TEMP%\ais_fix.b64"
echo ZXIgUFIuCkxhcmdlIEFJLWdlbmVyYXRlZCBQUnMgYXJlIGhhcmRlciB0byByZXZp >> "%TEMP%\ais_fix.b64"
echo ZXcgc2FmZWx5LgoKIyMgQ29tbWl0IE1lc3NhZ2VzCgpVc2UgY29udmVudGlvbmFs >> "%TEMP%\ais_fix.b64"
echo IGNvbW1pdHM6Ci0gZmVhdDogQWRkIGEgbmV3IGZlYXR1cmUKLSBmaXg6IEZpeCBh >> "%TEMP%\ais_fix.b64"
echo IGJ1ZwotIGRvY3M6IERvY3VtZW50YXRpb24gb25seQotIHRlc3Q6IEFkZCBvciB1 >> "%TEMP%\ais_fix.b64"
echo cGRhdGUgdGVzdHMKCiMjIENvZGUgUmV2aWV3IFBvbGljeQoKLSBBbGwgY2hhbmdl >> "%TEMP%\ais_fix.b64"
echo cyByZXF1aXJlIGF0IGxlYXN0IG9uZSB0ZWFtIHJldmlldwotIEFJLWdlbmVyYXRl >> "%TEMP%\ais_fix.b64"
echo ZCBjb2RlIG11c3QgYmUgcmV2aWV3ZWQgY2FyZWZ1bGx5Ci0gQWxsIHRlc3RzIG11 >> "%TEMP%\ais_fix.b64"
echo c3QgcGFzcyBiZWZvcmUgbWVyZ2luZwoKIyMgQUkgR3VpZGVsaW5lcwoKU2VlIENM >> "%TEMP%\ais_fix.b64"
echo QVVERS5tZCBmb3IgQUkgYWdlbnQgaW5zdHJ1Y3Rpb25zLgoiIiIKdHJ5OgogICAg >> "%TEMP%\ais_fix.b64"
echo d3JpdGVfZmlsZShvcy5wYXRoLmpvaW4oZm9sZGVyLCJBUkNISVRFQ1RVUkUubWQi >> "%TEMP%\ais_fix.b64"
echo KSxBUkNILCJBUkNISVRFQ1RVUkUubWQiKQogICAgd3JpdGVfZmlsZShvcy5wYXRo >> "%TEMP%\ais_fix.b64"
echo LmpvaW4oZm9sZGVyLCJDTEFVREUubWQiKSxDTEFVREUsIkNMQVVERS5tZCIpCiAg >> "%TEMP%\ais_fix.b64"
echo ICBhZHJfZGlyPW9zLnBhdGguam9pbihmb2xkZXIsImRvY3MiLCJhZHIiKQogICAg >> "%TEMP%\ais_fix.b64"
echo b3MubWFrZWRpcnMoYWRyX2RpcixleGlzdF9vaz1UcnVlKQogICAgd3JpdGVfZmls >> "%TEMP%\ais_fix.b64"
echo ZShvcy5wYXRoLmpvaW4oYWRyX2RpciwiMDAxLWluaXRpYWwtc2V0dXAubWQiKSxB >> "%TEMP%\ais_fix.b64"
echo RFIsImRvY3MvYWRyLzAwMS1pbml0aWFsLXNldHVwLm1kIikKICAgIHdyaXRlX2Zp >> "%TEMP%\ais_fix.b64"
echo bGUob3MucGF0aC5qb2luKGZvbGRlciwiQ09OVFJJQlVUSU5HLm1kIiksQ09OVFJJ >> "%TEMP%\ais_fix.b64"
echo QiwiQ09OVFJJQlVUSU5HLm1kIikKICAgIHByaW50KCkKICAgIHByaW50KCIgID09 >> "%TEMP%\ais_fix.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_fix.b64"
echo PT09PT09PT09PSIpCiAgICBwcmludCgiICAgQVVUTy1GSVggQ09NUExFVEUiKQog >> "%TEMP%\ais_fix.b64"
echo ICAgcHJpbnQoIiAgPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_fix.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09IikKICAgIGlmIGNyZWF0ZWQ6CiAgICAg >> "%TEMP%\ais_fix.b64"
echo ICAgcHJpbnQoKQogICAgICAgIHByaW50KCIgIEZpbGVzIENSRUFURUQgKGVkaXQg >> "%TEMP%\ais_fix.b64"
echo dG8gbWF0Y2ggeW91ciByZWFsIHByb2plY3QpOiIpCiAgICAgICAgZm9yIGYgaW4g >> "%TEMP%\ais_fix.b64"
echo Y3JlYXRlZDogcHJpbnQoIiAgICBbTkVXXSAiK2YpCiAgICBpZiBza2lwcGVkOgog >> "%TEMP%\ais_fix.b64"
echo ICAgICAgIHByaW50KCkKICAgICAgICBwcmludCgiICBGaWxlcyBTS0lQUEVEIChh >> "%TEMP%\ais_fix.b64"
echo bHJlYWR5IGV4aXN0IC0gbm90IG92ZXJ3cml0dGVuKToiKQogICAgICAgIGZvciBm >> "%TEMP%\ais_fix.b64"
echo IGluIHNraXBwZWQ6IHByaW50KCIgICAgW0tFRVBdICIrZikKICAgIHByaW50KCkK >> "%TEMP%\ais_fix.b64"
echo ICAgIHByaW50KCIgIENoZWNrcyB0aGF0IHNob3VsZCBub3cgUEFTUyBhZnRlciBn >> "%TEMP%\ais_fix.b64"
echo aXQgY29tbWl0OiIpCiAgICBwcmludCgiICAgIEFyY2hpdGVjdHVyZSBEb2N1bWVu >> "%TEMP%\ais_fix.b64"
echo dGF0aW9uICAtPiBBUkNISVRFQ1RVUkUubWQiKQogICAgcHJpbnQoIiAgICBNb2R1 >> "%TEMP%\ais_fix.b64"
echo bGUgQm91bmRhcnkgICAgICAgICAgICAgLT4gQVJDSElURUNUVVJFLm1kIikKICAg >> "%TEMP%\ais_fix.b64"
echo IHByaW50KCIgICAgQWdlbnQgSW5zdHJ1Y3Rpb25zICAgICAgICAgIC0+IENMQVVE >> "%TEMP%\ais_fix.b64"
echo RS5tZCIpCiAgICBwcmludCgiICAgIEFJIFVzYWdlIE5vcm1zICAgICAgICAgICAg >> "%TEMP%\ais_fix.b64"
echo ICAtPiBDTEFVREUubWQiKQogICAgcHJpbnQoIiAgICBFcnJvciBIYW5kbGluZyBQ >> "%TEMP%\ais_fix.b64"
echo b2xpY3kgICAgICAgLT4gQ0xBVURFLm1kIikKICAgIHByaW50KCIgICAgQXJjaGl0 >> "%TEMP%\ais_fix.b64"
echo ZWN0dXJlIERlY2lzaW9uIFJlY29yZHMgLT4gZG9jcy9hZHIvIikKICAgIHByaW50 >> "%TEMP%\ais_fix.b64"
echo KCIgICAgU21hbGwgQmF0Y2ggRW5mb3JjZW1lbnQgICAgIC0+IENPTlRSSUJVVElO >> "%TEMP%\ais_fix.b64"
echo Ry5tZCIpCiAgICBwcmludCgpCiAgICBwcmludCgiICBORVhUIFNURVBTOiIpCiAg >> "%TEMP%\ais_fix.b64"
echo ICBwcmludCgiICAxLiBFZGl0IHRoZSBuZXcgZmlsZXMgdG8gbWF0Y2ggWU9VUiBh >> "%TEMP%\ais_fix.b64"
echo Y3R1YWwgcHJvamVjdCIpCiAgICBwcmludCgiICAyLiBSdW46IGdpdCBhZGQgLUEi >> "%TEMP%\ais_fix.b64"
echo KQogICAgcHJpbnQoIiAgMy4gUnVuOiBnaXQgY29tbWl0IC1tIGRvY3M6IGFkZCBB >> "%TEMP%\ais_fix.b64"
echo SSBzYWZldHkgZ3VpZGVsaW5lcyIpCiAgICBwcmludCgiICA0LiBVc2UgT3B0aW9u >> "%TEMP%\ais_fix.b64"
echo IDEgb3IgMyB0byBzY2FuIGFnYWluIikKICAgIHByaW50KCIgID09PT09PT09PT09 >> "%TEMP%\ais_fix.b64"
echo PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09 >> "%TEMP%\ais_fix.b64"
echo PSIpCmV4Y2VwdCBFeGNlcHRpb24gYXMgZToKICAgIHByaW50KCIgIChBdXRvLWZp >> "%TEMP%\ais_fix.b64"
echo eCBlcnJvcjogIitzdHIoZSkrIikiKQo= >> "%TEMP%\ais_fix.b64"
certutil -decode "%TEMP%\ais_fix.b64" "%TEMP%\ais_fix.py" >nul 2>&1
del "%TEMP%\ais_fix.b64" >nul 2>&1
goto :EOF

REM --- :LOAD_TOKEN ---
:LOAD_TOKEN
set "GITHUB_FLAG="
set "GH_STATUS=Not logged in  (scans check local files only)"
if not exist "%USERPROFILE%\.ai_harness_token" goto :EOF
set /p _GH_TOK= < "%USERPROFILE%\.ai_harness_token"
if not defined _GH_TOK goto :EOF
set "GITHUB_FLAG=--github-token !_GH_TOK!"
set "_TOK_SHOW=!_GH_TOK:~0,8!..."
set "GH_STATUS=Logged in with GitHub token  (!_TOK_SHOW!)"
goto :EOF

REM --- :DO_SCAN ---
:DO_SCAN
set "SCAN_PATH=%~1"
cls
echo.
echo  ============================================================
echo   SCANNING STARTED
echo  ============================================================
echo   Folder : !SCAN_PATH!
echo   Checks : 31 checks across 5 categories
if defined GITHUB_FLAG (
    echo   GitHub : Using token - full check including web settings
) else (
    echo   GitHub : No token - local file checks only
    echo            Use Option 4 to login for full web checks
)
echo   Please wait - results appear below...
echo  ============================================================
echo.
"!TOOL_CMD!" assess "!SCAN_PATH!" !GITHUB_FLAG!
echo.
echo  ============================================================
echo   Generating grade summary...
echo  ============================================================
"!TOOL_CMD!" assess "!SCAN_PATH!" !GITHUB_FLAG! > "%TEMP%\ais_out.tmp" 2>nul
if exist "%TEMP%\ais_grade.py" (
    "!PYTHON_EXE!" "%TEMP%\ais_grade.py" "%TEMP%\ais_out.tmp"
) else (
    echo  Grade summary not available.
)
del "%TEMP%\ais_out.tmp" >nul 2>&1
echo  ============================================================
echo   SCAN COMPLETE.
echo   Tip: Grade D or F? Use Option 8 AUTO-FIX to improve your grade.
echo  ============================================================
echo.
set "RET_KEY="
set /p RET_KEY=   Press ENTER to return to the MAIN MENU: 
goto :EOF

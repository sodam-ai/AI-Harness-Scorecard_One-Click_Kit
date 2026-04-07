@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title AI Harness Scorecard - One-Click Installer

set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
cd /d "%SCRIPT_DIR%"
cls
echo.
echo  ============================================================
echo   AI HARNESS SCORECARD - ONE-CLICK INSTALLER
echo  ============================================================
echo.
echo   Grades your Git repo on 31 AI safety checks  (A to F)
echo   Can also scan any GitHub repository by URL
echo.
echo   Source: https://github.com/markmishaev76/ai-harness-scorecard
echo.
echo  ============================================================
echo.
echo  [Step 1 of 4]  Looking for Python...
call :FIND_PYTHON
echo  Found: !PY_VER!  [OK]
echo.
echo  [Step 2 of 4]  Checking pip...
"!PYTHON_EXE!" -m pip --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo  [ERROR] pip not available. Run: py -3 -m ensurepip --upgrade
    pause
    exit /b 2
)
echo  pip ready  [OK]
echo.
echo  [Step 3 of 4]  Choosing install method...
set "INSTALL_SOURCE="
git --version >nul 2>&1
if %ERRORLEVEL% EQU 0 set "INSTALL_SOURCE=git+https://github.com/markmishaev76/ai-harness-scorecard.git"
if defined INSTALL_SOURCE (
    echo  Git found. Installing from GitHub.  [OK]
) else (
    set "INSTALL_SOURCE=https://github.com/markmishaev76/ai-harness-scorecard/archive/refs/heads/main.zip"
    echo  Git not found. Using zip download.  [OK]
)
echo.
echo  [Step 4 of 4]  Installing AI Harness Scorecard...
echo  Please wait (may take 1 to 3 minutes)...
echo.
"!PYTHON_EXE!" -m pip install "!INSTALL_SOURCE!"
if %ERRORLEVEL% NEQ 0 goto :INSTALL_FAILED
echo.
echo  Verifying...
"!PYTHON_EXE!" -c "import importlib.metadata;print(importlib.metadata.version('ai-harness-scorecard'))" > "%TEMP%\ais_chk.tmp" 2>nul
set /p INST_VER= < "%TEMP%\ais_chk.tmp"
del "%TEMP%\ais_chk.tmp" >nul 2>&1
if not defined INST_VER set "INST_VER=installed"
echo  Version: !INST_VER!  [OK]
echo.
echo  ============================================================
echo   INSTALLATION COMPLETE.
echo  ============================================================
echo.
echo   RUN.bat is ready to use. It has all the features:
echo   - Grade local folders and GitHub repo URLs
echo   - GitHub login for full web checks (branch protection etc.)
echo   - Auto-fix to create missing required files
echo.
echo  ============================================================
echo.
set "OPEN_RUN="
set /p OPEN_RUN=   Open RUN.bat now? Type Y + ENTER (or just ENTER to close): 
echo.
if /i "!OPEN_RUN!"=="Y" start "AI Harness Scorecard" "%SCRIPT_DIR%\RUN.bat"
if /i "!OPEN_RUN!"=="YES" start "AI Harness Scorecard" "%SCRIPT_DIR%\RUN.bat"
exit /b 0

:INSTALL_FAILED
echo.
echo  [ERROR] Installation failed.
echo.
echo  Try: Right-click INSTALL.bat -> Run as Administrator
echo.
echo  GitHub: https://github.com/markmishaev76/ai-harness-scorecard
echo.
pause
exit /b 3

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

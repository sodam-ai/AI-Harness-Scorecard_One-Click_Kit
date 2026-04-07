@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title AI Harness Scorecard - Safe Uninstaller

set "SCRIPT_DIR=%~dp0"
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
cd /d "%SCRIPT_DIR%"
cls
echo.
echo  ============================================================
echo   AI HARNESS SCORECARD - SAFE UNINSTALLER
echo  ============================================================
echo.
echo   Removes the tool, your GitHub token, and report files.
echo.
echo  ============================================================
echo.
echo  Step 1 of 3: Looking for Python...
call :FIND_PYTHON
echo  Found: !PY_VER!  [OK]
echo.
echo  Step 2 of 3: Checking if installed...
"!PYTHON_EXE!" -m pip show ai-harness-scorecard >nul 2>&1
if %ERRORLEVEL% NEQ 0 goto :NOT_INSTALLED
"!PYTHON_EXE!" -c "import importlib.metadata;print(importlib.metadata.version('ai-harness-scorecard'))" > "%TEMP%\ais_v.tmp" 2>nul
set /p INST_VER= < "%TEMP%\ais_v.tmp"
del "%TEMP%\ais_v.tmp" >nul 2>&1
if not defined INST_VER set "INST_VER=unknown"
echo  Found: version !INST_VER!  [OK]
echo.
goto :ASK_CONFIRM

:NOT_INSTALLED
echo  Not installed. Nothing to remove.
echo.
pause
exit /b 0

:ASK_CONFIRM
echo  Step 3 of 3: Confirm removal.
echo.
echo  ============================================================
echo   This will remove:
echo   - ai-harness-scorecard (the tool)
echo   - Your saved GitHub token
echo   - Report files in this folder
echo  ============================================================
echo.
echo    Type Y + ENTER to remove everything.
echo    Type N + ENTER to cancel.
echo.
set "CONFIRM="
set /p CONFIRM=   Your choice (Y or N): 
echo.
if /i "!CONFIRM!"=="Y" goto :DO_UNINSTALL
if /i "!CONFIRM!"=="YES" goto :DO_UNINSTALL
echo  Cancelled. Nothing was removed.
echo.
pause
exit /b 0

:DO_UNINSTALL
echo  Removing ai-harness-scorecard...
echo.
"!PYTHON_EXE!" -m pip uninstall ai-harness-scorecard -y
if %ERRORLEVEL% NEQ 0 goto :UNINSTALL_FAILED
echo.
echo  Cleaning pip cache...
"!PYTHON_EXE!" -m pip cache purge >nul 2>&1
echo  Done.
echo.
echo  Removing saved GitHub token...
if exist "%USERPROFILE%\.ai_harness_token" ( del "%USERPROFILE%\.ai_harness_token" >nul 2>&1 & echo  Token removed. )
echo.
echo  Removing report files...
if exist "%SCRIPT_DIR%\scorecard-report.md" ( del "%SCRIPT_DIR%\scorecard-report.md" >nul 2>&1 & echo  Removed: scorecard-report.md )
if exist "%SCRIPT_DIR%\scorecard-report.json" ( del "%SCRIPT_DIR%\scorecard-report.json" >nul 2>&1 & echo  Removed: scorecard-report.json )
if exist "%SCRIPT_DIR%\scorecard-badge.json" ( del "%SCRIPT_DIR%\scorecard-badge.json" >nul 2>&1 & echo  Removed: scorecard-badge.json )
echo.
echo  ============================================================
echo   UNINSTALL COMPLETE. Everything removed.
echo  ============================================================
echo.
pause
exit /b 0

:UNINSTALL_FAILED
echo.
echo  [ERROR] Uninstall failed.
echo.
echo  Try: Right-click UNINSTALL.bat -> Run as Administrator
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

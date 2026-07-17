@echo off
setlocal

REM ==========================================================
REM Script:      Update_Requirements.bat
REM Version:     1.0.0
REM Author:      Kyle May
REM Created:     2026-07-17
REM Description: Writes installed packages from .venv to the
REM              project requirements.txt file.
REM ==========================================================

set "PROJECT_ROOT=%~dp0"
set "PYTHON=%PROJECT_ROOT%.venv\Scripts\python.exe"
set "REQUIREMENTS=%PROJECT_ROOT%requirements.txt"
set "TEMP_REQUIREMENTS=%TEMP%\requirements_%RANDOM%_%RANDOM%.txt"

if not exist "%PYTHON%" (
    echo ERROR: Virtual environment was not found.
    echo Expected: "%PYTHON%"
    echo Run Setup_Project.bat first.
    pause
    exit /b 1
)

"%PYTHON%" -m pip freeze --local > "%TEMP_REQUIREMENTS%"
if errorlevel 1 (
    del "%TEMP_REQUIREMENTS%" >nul 2>&1
    echo ERROR: Unable to read installed packages.
    pause
    exit /b 1
)

sort "%TEMP_REQUIREMENTS%" /o "%REQUIREMENTS%"
del "%TEMP_REQUIREMENTS%" >nul 2>&1

echo requirements.txt updated successfully:
echo "%REQUIREMENTS%"
pause
exit /b 0

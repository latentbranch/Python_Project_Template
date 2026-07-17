@echo off
setlocal

REM ==========================================================
REM Script:      Setup_Project.bat
REM Version:     1.0.0
REM Author:      Kyle May
REM Created:     2026-07-17
REM Description: Creates .venv and installs project packages.
REM ==========================================================

set "PROJECT_ROOT=%~dp0"
set "VENV=%PROJECT_ROOT%.venv"
set "PYTHON=%VENV%\Scripts\python.exe"
set "REQUIREMENTS=%PROJECT_ROOT%requirements.txt"

where py >nul 2>&1
if errorlevel 1 (
    echo ERROR: The Python launcher ^(py.exe^) was not found.
    echo Install Python and enable the Python launcher.
    pause
    exit /b 1
)

if not exist "%PYTHON%" (
    echo Creating virtual environment...
    py -m venv "%VENV%"
    if errorlevel 1 goto :failure
)

"%PYTHON%" -m pip install --upgrade pip
if errorlevel 1 goto :failure

if exist "%REQUIREMENTS%" (
    "%PYTHON%" -m pip install -r "%REQUIREMENTS%"
    if errorlevel 1 goto :failure
)

echo.
echo Project environment is ready.
pause
exit /b 0

:failure
echo.
echo Project setup failed.
pause
exit /b 1

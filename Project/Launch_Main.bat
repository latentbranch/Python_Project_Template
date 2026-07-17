@echo off
setlocal

REM ==========================================================
REM Script:      Launch_Main.bat
REM Version:     1.0.0
REM Author:      Kyle May
REM Created:     2026-07-17
REM Description: Launches main.py with the project virtual
REM              environment from any working directory.
REM ==========================================================

set "PROJECT_ROOT=%~dp0"
set "PYTHON=%PROJECT_ROOT%.venv\Scripts\python.exe"
set "MAIN=%PROJECT_ROOT%main.py"

if not exist "%MAIN%" (
    echo ERROR: main.py was not found.
    echo Expected: "%MAIN%"
    pause
    exit /b 1
)

if not exist "%PYTHON%" (
    echo ERROR: Virtual environment was not found.
    echo Expected: "%PYTHON%"
    echo.
    echo Create it with:
    echo     py -m venv .venv
    echo     .venv\Scripts\python.exe -m pip install -r requirements.txt
    pause
    exit /b 1
)

pushd "%PROJECT_ROOT%" || exit /b 1
"%PYTHON%" "%MAIN%"
set "EXIT_CODE=%ERRORLEVEL%"
popd

if not "%EXIT_CODE%"=="0" (
    echo.
    echo Application exited with code %EXIT_CODE%.
    pause
)

exit /b %EXIT_CODE%

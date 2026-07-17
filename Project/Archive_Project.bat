@echo off
setlocal

REM ==========================================================
REM Script:      Archive_Project.bat
REM Version:     1.0.0
REM Author:      Kyle May
REM Created:     2026-07-17
REM Description: Creates a timestamped ZIP in the parent folder
REM              while excluding private and generated content.
REM ==========================================================

set "PROJECT_ROOT=%~dp0"
if "%PROJECT_ROOT:~-1%"=="\" set "PROJECT_ROOT=%PROJECT_ROOT:~0,-1%"

for %%I in ("%PROJECT_ROOT%") do set "PROJECT_NAME=%%~nxI"
for %%I in ("%PROJECT_ROOT%\..") do set "PARENT_DIR=%%~fI"

for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format 'dd-MM-yyyy_HH-mm-ss'"') do set "STAMP=%%I"

if not defined STAMP (
    echo ERROR: Unable to generate an archive timestamp.
    pause
    exit /b 1
)

set "ARCHIVE=%PARENT_DIR%\%STAMP%_%PROJECT_NAME%_Archive.zip"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$source = [IO.Path]::GetFullPath('%PROJECT_ROOT%');" ^
  "$archive = [IO.Path]::GetFullPath('%ARCHIVE%');" ^
  "$tempRoot = Join-Path $env:TEMP ('ProjectArchive_' + [guid]::NewGuid());" ^
  "$copyRoot = Join-Path $tempRoot '%PROJECT_NAME%';" ^
  "$excludedDirectories = @('.git','.github','.idea','.mypy_cache','.pytest_cache','.ruff_cache','.venv','__pycache__','build','dist','logs','secret');" ^
  "$excludedFiles = @('.env','.env.local','*.log','*.pyc','*.pyo','*.tmp');" ^
  "try {" ^
  "  New-Item -ItemType Directory -Path $copyRoot -Force | Out-Null;" ^
  "  Get-ChildItem -LiteralPath $source -Force | Where-Object { $excludedDirectories -notcontains $_.Name } | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $copyRoot -Recurse -Force };" ^
  "  Get-ChildItem -LiteralPath $copyRoot -Directory -Recurse -Force | Where-Object { $excludedDirectories -contains $_.Name } | Remove-Item -Recurse -Force;" ^
  "  foreach ($pattern in $excludedFiles) { Get-ChildItem -LiteralPath $copyRoot -File -Recurse -Force -Filter $pattern | Remove-Item -Force };" ^
  "  Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
  "  if (Test-Path -LiteralPath $archive) { Remove-Item -LiteralPath $archive -Force };" ^
  "  [IO.Compression.ZipFile]::CreateFromDirectory($copyRoot, $archive, [IO.Compression.CompressionLevel]::Optimal, $true);" ^
  "}" ^
  "finally { if (Test-Path -LiteralPath $tempRoot) { Remove-Item -LiteralPath $tempRoot -Recurse -Force } }"

if errorlevel 1 (
    echo.
    echo ERROR: Project archive failed.
    pause
    exit /b 1
)

echo.
echo Archive created successfully:
echo "%ARCHIVE%"
pause
exit /b 0

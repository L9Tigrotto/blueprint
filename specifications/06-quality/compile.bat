@echo off
setlocal
cd /d "%~dp0"
for %%I in ("%~dp0.") do set "NAME=%%~nxI"
where typst >nul 2>&1
if errorlevel 1 (
  echo [ERROR] typst not on PATH
  exit /b 1
)
echo Compiling %NAME%...
typst compile --root .. main.typ "%NAME%.pdf"
if errorlevel 1 (
  echo [FAILED] %NAME%
  exit /b 1
)
echo [OK] %NAME%.pdf

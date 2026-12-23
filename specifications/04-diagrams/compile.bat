@echo off
setlocal
cd /d "%~dp0"
dir /s /b *.puml >nul 2>&1
if errorlevel 1 (
  echo [skip] no .puml files yet
  exit /b 0
)
if not exist exports mkdir exports
where plantuml >nul 2>&1
if errorlevel 1 (
  echo [ERROR] plantuml not found on PATH
  exit /b 1
)
echo Rendering .puml -^> exports\*.svg ...
plantuml -tsvg -o "%~dp0exports" "**/*.puml"
if errorlevel 1 (
  echo [FAILED] diagrams
  exit /b 1
)
echo [OK] exports\

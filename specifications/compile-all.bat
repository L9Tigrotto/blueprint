@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "FAILED="
if exist "04-diagrams\" (
  if exist "04-diagrams\compile.bat" (
    call "04-diagrams\compile.bat" || set "FAILED=1"
  ) else (
    echo [ERROR] 04-diagrams\ missing compile.bat
    set "FAILED=1"
  )
)
for /f "delims=" %%D in ('dir /b /ad /on 2^>nul ^| findstr /r "^[0-9][0-9]-"') do (
  if exist "%%D\main.typ" (
    if exist "%%D\compile.bat" (
      call "%%D\compile.bat" || set "FAILED=1"
    ) else (
      echo [ERROR] %%D\ has main.typ but missing compile.bat
      set "FAILED=1"
    )
  )
)
if defined FAILED (echo [DONE with ERRORS] see output above) else (echo [DONE] each stage PDF is in its own folder)
if defined FAILED exit /b 1

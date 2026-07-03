@echo off
setlocal
set "SCRIPT_DIR=%~dp0"

where pyw >nul 2>nul
if %ERRORLEVEL% EQU 0 (
  start "" pyw "%SCRIPT_DIR%logo_batch.py" %*
  exit /b 0
)

where pythonw >nul 2>nul
if %ERRORLEVEL% EQU 0 (
  start "" pythonw "%SCRIPT_DIR%logo_batch.py" %*
  exit /b 0
)

echo Python was not found. Please install Python 3 and ensure "pyw" or "pythonw" is on PATH.
pause
exit /b 1


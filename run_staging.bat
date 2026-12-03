@echo off
rem Starts the Demo Shop on http://localhost:8030 from the checked-out branch, reporting its commit at /api/version,
rem so Verixa's deployment check knows which pull request staging runs. SHOP_BUGS is passed through if set.
cd /d "%~dp0"
for /f %%c in ('git rev-parse HEAD') do set SHOP_COMMIT=%%c
echo Staging runs commit %SHOP_COMMIT% (branch:
git branch --show-current
echo ) bugs on: %SHOP_BUGS%
set PY=python
if exist "%~dp0..\Verixa\.venv\Scripts\python.exe" set PY=%~dp0..\Verixa\.venv\Scripts\python.exe
"%PY%" -m uvicorn app:app --app-dir shop --port 8030

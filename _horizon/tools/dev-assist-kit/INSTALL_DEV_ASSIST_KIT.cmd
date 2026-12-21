@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
    python "%~dp0install-dev-assist-kit.py" %*
) else (
    py -3 "%~dp0install-dev-assist-kit.py" %*
)
set "result=%errorlevel%"
if not "%result%"=="0" pause
exit /b %result%

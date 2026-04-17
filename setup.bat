@echo off
setlocal

REM ============================================================
REM  AI Fridays - Toolbox Installer
REM  Launcher: elevates then hands off to setup.ps1
REM ============================================================

if /i "%AI_FRIDAYS_NO_ELEVATE%"=="1" goto LAUNCH

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting admin privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:LAUNCH
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1"
exit /b %errorlevel%

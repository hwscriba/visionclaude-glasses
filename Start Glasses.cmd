@echo off
rem Double-click to start the Claude session your glasses talk to. Leave the window open.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0start-glasses.ps1" %*
pause

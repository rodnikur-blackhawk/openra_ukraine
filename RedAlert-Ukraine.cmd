@echo off
setlocal EnableExtensions DisableDelayedExpansion

if not exist "%~dp0RedAlert.exe" goto :missing
if not exist "%~dp0mods\ra-ukraine\mod.yaml" goto :missing
if not exist "%~dp0mods\ra-ukraine-content\mod.yaml" goto :missing

start "" /d "%~dp0." "%~dp0RedAlert.exe" Game.Mod=ra-ukraine
exit /b %errorlevel%

:missing
echo Extract the full mod archive into the OpenRA folder containing RedAlert.exe.
pause
exit /b 1

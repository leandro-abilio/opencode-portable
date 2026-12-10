@echo off
setlocal
set "ROOT=%~dp0"
set "PATH=%ROOT%bin;%PATH%"
set "XDG_CONFIG_HOME=%ROOT%config"
set "XDG_DATA_HOME=%ROOT%data"
set "XDG_CACHE_HOME=%ROOT%cache"
set "XDG_STATE_HOME=%ROOT%state"
if not exist "%ROOT%tmp" mkdir "%ROOT%tmp"
set "TEMP=%ROOT%tmp"
set "TMP=%ROOT%tmp"
if "%~1"=="" "%~dp0bin\opencode.exe" --standalone
if not "%~1"=="" "%~dp0bin\opencode.exe" %*

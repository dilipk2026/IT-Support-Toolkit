@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Remote Desktop (RDP) Status - IT Support Toolkit
color 03
cls

for %%I in ("%~dp0..") do set "ROOT_DIR=%%~fI"
set "LOGS_DIR=%ROOT_DIR%\Logs"
if not exist "%LOGS_DIR%" mkdir "%LOGS_DIR%" >nul 2>&1

set "DATESTAMP=%DATE%"
set "DATESTAMP=%DATESTAMP:/=-%"
set "DATESTAMP=%DATESTAMP:\=-%"
set "DATESTAMP=%DATESTAMP: =_%"
set "DATESTAMP=%DATESTAMP:,=%"
set "DATESTAMP=%DATESTAMP:.=-%"
set "TIMESTAMP=%TIME:~0,8%"
set "TIMESTAMP=%TIMESTAMP: =0%"
set "TIMESTAMP=%TIMESTAMP::=-%"
set "TIMESTAMP=%TIMESTAMP:.=-%"
set "LOGFILE=%LOGS_DIR%\remote_desktop_status_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\remote_desktop_status_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Remote Desktop (RDP) Status
echo   Category   : 09 - Remote Support
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks RDP enabled flag, NLA, TermService state, and listening port (read-only).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Remote Desktop (RDP) Status Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 09 - Remote Support >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Remote Desktop Services (TermService) ---
echo [%DATE% %TIME%] --- Remote Desktop Services (TermService) --- >> "%LOGFILE%"
sc query TermService > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- RDP Enabled (fDenyTSConnections: 0=Enabled, 1=Disabled) ---
echo [%DATE% %TIME%] --- RDP Enabled (fDenyTSConnections: 0=Enabled, 1=Disabled) --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- NLA Required (UserAuthentication: 1=Required) ---
echo [%DATE% %TIME%] --- NLA Required (UserAuthentication: 1=Required) --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v UserAuthentication > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- RDP Listening Port (Hex 0xd3d = 3389) ---
echo [%DATE% %TIME%] --- RDP Listening Port (Hex 0xd3d = 3389) --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v PortNumber > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Active Listeners on Port 3389 ---
echo [%DATE% %TIME%] --- Active Listeners on Port 3389 --- >> "%LOGFILE%"
netstat -ano | findstr ":3389" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Remote Desktop ^(RDP^) Status completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Remote Desktop ^(RDP^) Status was cancelled by user.
) else (
    echo   [NOTICE] Remote Desktop ^(RDP^) Status finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Remote Desktop (RDP) Status Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
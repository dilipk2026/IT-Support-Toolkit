@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Wi-Fi Interface and Driver Information - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\wifi_information_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\wifi_information_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Wi-Fi Interface and Driver Information
echo   Category   : 02 - Network Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays active wireless connection state, signal strength, SSID, and driver details.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Wi-Fi Interface and Driver Information Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 02 - Network Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- WLAN Interfaces ---
echo [%DATE% %TIME%] --- WLAN Interfaces --- >> "%LOGFILE%"
netsh wlan show interfaces > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- WLAN Drivers ---
echo [%DATE% %TIME%] --- WLAN Drivers --- >> "%LOGFILE%"
netsh wlan show drivers > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo [INFO] If no wireless interface exists, WLAN AutoConfig may report no wireless hardware.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Wi-Fi Interface and Driver Information completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Wi-Fi Interface and Driver Information was cancelled by user.
) else (
    echo   [NOTICE] Wi-Fi Interface and Driver Information finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Wi-Fi Interface and Driver Information Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
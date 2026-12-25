@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Microsoft 365 / Office Settings Check - IT Support Toolkit
color 09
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
set "LOGFILE=%LOGS_DIR%\office_settings_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\office_settings_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Microsoft 365 / Office Settings Check
echo   Category   : 14 - Microsoft 365
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks Office update settings, policy keys, and Outlook add-ins.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Microsoft 365 / Office Settings Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 14 - Microsoft 365 >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Click-to-Run Service ---
echo [%DATE% %TIME%] --- Click-to-Run Service --- >> "%LOGFILE%"
sc query ClickToRunSvc > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Office Policy Settings (HKLM) ---
echo [%DATE% %TIME%] --- Office Policy Settings (HKLM) --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Policies\Microsoft\office\16.0" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Office Updates Registry ---
echo [%DATE% %TIME%] --- Office Updates Registry --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled & reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdateUrl > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Office Add-ins (Outlook HKCU) ---
echo [%DATE% %TIME%] --- Office Add-ins (Outlook HKCU) --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\Office\Outlook\Addins" > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Microsoft 365 / Office Settings Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Microsoft 365 / Office Settings Check was cancelled by user.
) else (
    echo   [NOTICE] Microsoft 365 / Office Settings Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Microsoft 365 / Office Settings Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
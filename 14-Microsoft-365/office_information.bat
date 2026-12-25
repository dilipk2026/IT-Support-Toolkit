@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Microsoft 365 / Office Information - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\office_information_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\office_information_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Microsoft 365 / Office Information
echo   Category   : 14 - Microsoft 365
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays Click-to-Run Office version, channel, platform, and installed product IDs.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Microsoft 365 / Office Information Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 14 - Microsoft 365 >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Click-to-Run Configuration ---
echo [%DATE% %TIME%] --- Click-to-Run Configuration --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v VersionToReport & reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v Platform & reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v ProductReleaseIds & reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v AudienceId & reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdateChannel > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Click-to-Run Service (ClickToRunSvc) ---
echo [%DATE% %TIME%] --- Click-to-Run Service (ClickToRunSvc) --- >> "%LOGFILE%"
sc query ClickToRunSvc > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- MSI Office 16.0 Check (if applicable) ---
echo [%DATE% %TIME%] --- MSI Office 16.0 Check (if applicable) --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Office\16.0\Common\InstallRoot" /v Path > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Microsoft 365 / Office Information completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Microsoft 365 / Office Information was cancelled by user.
) else (
    echo   [NOTICE] Microsoft 365 / Office Information finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Microsoft 365 / Office Information Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
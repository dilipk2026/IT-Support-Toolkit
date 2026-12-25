@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Logged-In Users and Sessions - IT Support Toolkit
color 0D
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
set "LOGFILE=%LOGS_DIR%\logged_in_users_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\logged_in_users_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Logged-In Users and Sessions
echo   Category   : 06 - User and Account Management
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Shows active interactive/RDP sessions using quser and query session.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Logged-In Users and Sessions Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 06 - User and Account Management >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Active User Sessions (quser) ---
echo [%DATE% %TIME%] --- Active User Sessions (quser) --- >> "%LOGFILE%"
quser > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Session Details (query session) ---
echo [%DATE% %TIME%] --- Session Details (query session) --- >> "%LOGFILE%"
query session > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Workstation Active User (net config) ---
echo [%DATE% %TIME%] --- Workstation Active User (net config) --- >> "%LOGFILE%"
net config workstation | findstr /i /c:"User name" /c:"Computer name" /c:"Workstation domain" > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Logged-In Users and Sessions completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Logged-In Users and Sessions was cancelled by user.
) else (
    echo   [NOTICE] Logged-In Users and Sessions finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Logged-In Users and Sessions Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
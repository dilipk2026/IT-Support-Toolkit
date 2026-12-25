@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Restart Computer (Confirmed) - IT Support Toolkit
color 0C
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
set "LOGFILE=%LOGS_DIR%\restart_computer_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\restart_computer_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Restart Computer (Confirmed)
echo   Category   : 04 - System Maintenance
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Schedules a safe interactive computer restart with user confirmation. Never automatic.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Restart Computer (Confirmed) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 04 - System Maintenance >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo [WARNING] Save all open work before restarting!
echo           You can also abort a pending shutdown/restart here.
echo.
echo   [1] Restart after 60 seconds (recommended)
echo   [2] Restart immediately (0 seconds)
echo   [3] Abort a pending restart/shutdown (shutdown /a)
echo   [4] Cancel
echo.
set "ACT="
set /p "ACT=Choose option [1-4]: "
if "%ACT%"=="3" (
    shutdown /a > "%TMPFILE%" 2>&1
    set "EXITCODE=%ERRORLEVEL%"
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
    goto :FINISH
)
if not "%ACT%"=="1" if not "%ACT%"=="2" (
    set "EXITCODE=2"
    goto :FINISH
)
set "DELAY=60"
if "%ACT%"=="2" set "DELAY=0"
set "CONFIRM="
set /p "CONFIRM=Confirm restarting %COMPUTERNAME% in %DELAY% second(s)? (Type YES to continue, anything else to cancel): "
if /i not "%CONFIRM%"=="YES" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] User confirmed shutdown /r /t %DELAY% >> "%LOGFILE%"
shutdown /r /t %DELAY% /c "IT Support Toolkit requested restart."
set "EXITCODE=%ERRORLEVEL%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Restart Computer ^(Confirmed^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Restart Computer ^(Confirmed^) was cancelled by user.
) else (
    echo   [NOTICE] Restart Computer ^(Confirmed^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Restart Computer (Confirmed) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
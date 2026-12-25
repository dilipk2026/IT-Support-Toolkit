@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Open Computer Management - IT Support Toolkit
color 0E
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
set "LOGFILE=%LOGS_DIR%\computer_management_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\computer_management_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Open Computer Management
echo   Category   : 12 - Windows Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Launches Windows Computer Management console (compmgmt.msc).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Open Computer Management Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 12 - Windows Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo [%DATE% %TIME%] Launching compmgmt.msc >> "%LOGFILE%"
start "" compmgmt.msc
echo [INFO] Computer Management launched.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Open Computer Management completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Open Computer Management was cancelled by user.
) else (
    echo   [NOTICE] Open Computer Management finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Open Computer Management Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
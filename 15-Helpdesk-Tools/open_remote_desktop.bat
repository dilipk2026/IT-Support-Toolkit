@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Open Remote Desktop Connection - IT Support Toolkit
color 0F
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
set "LOGFILE=%LOGS_DIR%\open_remote_desktop_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\open_remote_desktop_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Open Remote Desktop Connection
echo   Category   : 15 - Helpdesk Tools
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Launches Microsoft Remote Desktop Client (mstsc.exe).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Open Remote Desktop Connection Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 15 - Helpdesk Tools >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo [%DATE% %TIME%] Launching mstsc.exe >> "%LOGFILE%"
start "" mstsc.exe
echo [INFO] Remote Desktop Connection launched.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Open Remote Desktop Connection completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Open Remote Desktop Connection was cancelled by user.
) else (
    echo   [NOTICE] Open Remote Desktop Connection finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Open Remote Desktop Connection Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
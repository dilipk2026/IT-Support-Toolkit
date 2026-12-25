@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Windows Disk Cleanup (cleanmgr) - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\disk_cleanup_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\disk_cleanup_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Windows Disk Cleanup (cleanmgr)
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Launches built-in Windows Disk Cleanup utility for safe interactive cleanup.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Windows Disk Cleanup (cleanmgr) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "DRIVE=C"
set /p "DRIVE=Enter drive letter to clean (default: C): "
set "DRIVE=%DRIVE:~0,1%"
if not exist "%DRIVE%:\" (
    echo [ERROR] Drive %DRIVE%: does not exist.
    set "EXITCODE=1"
    goto :FINISH
)
echo.
echo [INFO] Disk Cleanup will open interactively so you can review items before deleting.
set "CONFIRM="
set /p "CONFIRM=Launch Windows Disk Cleanup for drive %DRIVE%: (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] Launching cleanmgr /d %DRIVE% >> "%LOGFILE%"
start "" cleanmgr /d %DRIVE%
echo [INFO] cleanmgr.exe launched for drive %DRIVE%:.

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Windows Disk Cleanup ^(cleanmgr^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Windows Disk Cleanup ^(cleanmgr^) was cancelled by user.
) else (
    echo   [NOTICE] Windows Disk Cleanup ^(cleanmgr^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Windows Disk Cleanup (cleanmgr) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
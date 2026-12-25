@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Pending Reboot Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\pending_reboot_check_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\pending_reboot_check_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Pending Reboot Check
echo   Category   : 08 - Security and Antivirus
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks standard Windows registry indicators to see if a reboot is pending.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Pending Reboot Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 08 - Security and Antivirus >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "REBOOT_FLAG=0"
echo --- Checking Pending Reboot Indicators ---
echo [%DATE% %TIME%] Checking Pending Reboot Indicators >> "%LOGFILE%"

reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending" >nul 2>&1
if !errorlevel! equ 0 (
    echo [PENDING] Component Based Servicing RebootPending key found.
    echo [PENDING] CBS RebootPending >> "%LOGFILE%"
    set "REBOOT_FLAG=1"
) else (
    echo [OK] CBS RebootPending: Not set
)

reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired" >nul 2>&1
if !errorlevel! equ 0 (
    echo [PENDING] Windows Update RebootRequired key found.
    echo [PENDING] Windows Update RebootRequired >> "%LOGFILE%"
    set "REBOOT_FLAG=1"
) else (
    echo [OK] Windows Update RebootRequired: Not set
)

reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager" /v PendingFileRenameOperations >nul 2>&1
if !errorlevel! equ 0 (
    echo [PENDING] PendingFileRenameOperations exists ^(note: may be normal for installers/AV^).
    echo [PENDING] PendingFileRenameOperations present >> "%LOGFILE%"
    set "REBOOT_FLAG=1"
) else (
    echo [OK] PendingFileRenameOperations: Not set
)

reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\PackagesPending" >nul 2>&1
if !errorlevel! equ 0 (
    echo [PENDING] CBS PackagesPending key found.
    echo [PENDING] CBS PackagesPending >> "%LOGFILE%"
    set "REBOOT_FLAG=1"
) else (
    echo [OK] CBS PackagesPending: Not set
)

echo.
if "!REBOOT_FLAG!"=="1" (
    echo [SUMMARY] One or more pending reboot indicators were detected.
    echo [SUMMARY] Reboot indicators detected. >> "%LOGFILE%"
) else (
    echo [SUMMARY] No pending reboot indicators detected.
    echo [SUMMARY] No pending reboot indicators detected. >> "%LOGFILE%"
)

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Pending Reboot Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Pending Reboot Check was cancelled by user.
) else (
    echo   [NOTICE] Pending Reboot Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Pending Reboot Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
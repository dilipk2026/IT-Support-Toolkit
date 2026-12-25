@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Disk Health and Dirty Bit Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\disk_health_info_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\disk_health_info_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Disk Health and Dirty Bit Check
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks physical disk status, NTFS dirty bit, and chkntfs status (Admin for full details).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Disk Health and Dirty Bit Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Connected Disk Drives (PnP) ---
echo [%DATE% %TIME%] --- Connected Disk Drives (PnP) --- >> "%LOGFILE%"
pnputil /enum-devices /class DiskDrive /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Volume Dirty Bit and NTFS Health ---
echo [%DATE% %TIME%] --- Volume Dirty Bit and NTFS Health --- >> "%LOGFILE%"
net session >nul 2>&1
if %errorlevel% neq 0 goto :DH_NO_ADMIN
for %%D in (C D E F G H) do (
    if exist %%D:\ (
        echo [Drive %%D:]
        echo [Drive %%D:] >> "%LOGFILE%"
        fsutil dirty query %%D: > "%TMPFILE%" 2>&1
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        chkntfs %%D: > "%TMPFILE%" 2>&1
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        del /f /q "%TMPFILE%" >nul 2>&1
        echo.
    )
)
echo --- DiskPart Physical Disk Status ---
echo list disk | diskpart > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
goto :DH_EVENTS
:DH_NO_ADMIN
echo [INFO] Administrator privileges are required for fsutil dirty query, chkntfs, and DiskPart.
echo        Re-run as Administrator for full disk health checks.
echo [INFO] Skipped admin-only health checks. >> "%LOGFILE%"
:DH_EVENTS
echo --- Recent Disk/NTFS Events (System Log) ---
echo [%DATE% %TIME%] --- Recent Disk/NTFS Events (System Log) --- >> "%LOGFILE%"
wevtutil qe System /q:"*[System[(Provider[@Name='disk'] or Provider[@Name='Ntfs']) and (Level=1 or Level=2 or Level=3)]]" /c:10 /f:text /rd:true > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Disk Health and Dirty Bit Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Disk Health and Dirty Bit Check was cancelled by user.
) else (
    echo   [NOTICE] Disk Health and Dirty Bit Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Disk Health and Dirty Bit Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
@echo off
setlocal EnableExtensions DisableDelayedExpansion
title CHKDSK File System Scan - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\chkdsk_scan_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\chkdsk_scan_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   CHKDSK File System Scan
echo   Category   : 03 - Disk and Storage
echo   Elevation  : Yes (Administrator)
echo ================================================================================
echo   Description: Runs a read-only CHKDSK scan by default, with optional repair mode confirmation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === CHKDSK File System Scan Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Administrator privileges are required for this utility.
    echo         Right-click the script or toolkit and select "Run as administrator".
    echo [%DATE% %TIME%] [ERROR] Administrator privileges required. >> "%LOGFILE%"
    set "EXITCODE=1"
    goto :FINISH
)
set "DRIVE=C"
set /p "DRIVE=Enter drive letter to scan (default: C): "
set "DRIVE=%DRIVE:~0,1%"
if not exist "%DRIVE%:\" (
    echo [ERROR] Drive %DRIVE%: does not exist.
    set "EXITCODE=1"
    goto :FINISH
)
echo.
echo   [1] Read-only scan (chkdsk %DRIVE%:) - SAFE, no changes
echo   [2] Fix errors (chkdsk %DRIVE%: /f) - May schedule scan on next reboot
echo.
set "MODE="
set /p "MODE=Select scan mode [1-2, default 1]: "
if not defined MODE set "MODE=1"
if "%MODE%"=="2" goto :CHK_REPAIR
echo [%DATE% %TIME%] Running read-only chkdsk %DRIVE%: >> "%LOGFILE%"
chkdsk %DRIVE%: > "%TMPFILE%" 2>&1
set "EXITCODE=%ERRORLEVEL%"
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
goto :FINISH

:CHK_REPAIR
echo.
echo [WARNING] Repair mode modifies file system metadata. On system drive, it schedules
echo           a repair check on the next manual reboot. It will NOT reboot automatically.
set "C2="
set /p "C2=Confirm CHKDSK /f on %DRIVE%: (Type YES to continue): "
if /i not "%C2%"=="YES" (
    set "EXITCODE=2"
    goto :FINISH
)
echo [%DATE% %TIME%] Running chkdsk %DRIVE%: /f >> "%LOGFILE%"
chkdsk %DRIVE%: /f
set "EXITCODE=%ERRORLEVEL%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] CHKDSK File System Scan completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] CHKDSK File System Scan was cancelled by user.
) else (
    echo   [NOTICE] CHKDSK File System Scan finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === CHKDSK File System Scan Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
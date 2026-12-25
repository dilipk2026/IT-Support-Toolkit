@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Crash Dump and BSOD Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\crash_dump_check_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\crash_dump_check_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Crash Dump and BSOD Check
echo   Category   : 12 - Windows Troubleshooting
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks MEMORY.DMP, Minidump folder, CrashControl config, and recent BugCheck events.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Crash Dump and BSOD Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 12 - Windows Troubleshooting >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- CrashControl Registry Configuration ---
echo [%DATE% %TIME%] --- CrashControl Registry Configuration --- >> "%LOGFILE%"
reg query "HKLM\SYSTEM\CurrentControlSet\Control\CrashControl" /v CrashDumpEnabled & reg query "HKLM\SYSTEM\CurrentControlSet\Control\CrashControl" /v DumpFile & reg query "HKLM\SYSTEM\CurrentControlSet\Control\CrashControl" /v MinidumpDir > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Full Memory Dump Check ---
if exist "%SystemRoot%\MEMORY.DMP" (
    dir "%SystemRoot%\MEMORY.DMP" > "%TMPFILE%" 2>&1
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
) else (
    echo [OK] No %SystemRoot%\MEMORY.DMP found.
    echo [OK] No MEMORY.DMP found. >> "%LOGFILE%"
)
echo.
echo --- Minidump Folder Check ---
if exist "%SystemRoot%\Minidump" (
    dir "%SystemRoot%\Minidump" > "%TMPFILE%" 2>&1
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
) else (
    echo [OK] No %SystemRoot%\Minidump folder found.
    echo [OK] No Minidump folder found. >> "%LOGFILE%"
)
echo.
echo --- Recent BugCheck / Kernel-Power 41 Events ---
echo [%DATE% %TIME%] --- Recent BugCheck / Kernel-Power 41 Events --- >> "%LOGFILE%"
wevtutil qe System /q:"*[System[(EventID=41 or EventID=1001 or EventID=6008)]]" /c:15 /f:text /rd:true > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Crash Dump and BSOD Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Crash Dump and BSOD Check was cancelled by user.
) else (
    echo   [NOTICE] Crash Dump and BSOD Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Crash Dump and BSOD Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
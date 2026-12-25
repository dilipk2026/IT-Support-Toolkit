@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Recycle Bin Cleanup - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\recycle_bin_cleanup_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\recycle_bin_cleanup_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Recycle Bin Cleanup
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Empties the current user's Recycle Bin on the system drive after explicit confirmation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Recycle Bin Cleanup Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "USER_SID="
for /f "tokens=2" %%A in ('whoami /user /fo csv /nh 2^>nul') do set "USER_SID=%%~A"
if not defined USER_SID (
    for /f "tokens=2" %%A in ('whoami /user 2^>nul ^| findstr /i "S-1-"') do set "USER_SID=%%A"
)
if not defined USER_SID (
    echo [ERROR] Could not determine current user SID.
    set "EXITCODE=1"
    goto :FINISH
)
set "RB_PATH=%SystemDrive%\$Recycle.Bin\%USER_SID%"
echo Current User Recycle Bin Path: %RB_PATH%
if not exist "%RB_PATH%" (
    echo [INFO] Recycle Bin folder for current user does not exist or is already empty.
    goto :FINISH
)
echo.
echo --- Recycle Bin Summary ---
dir /a /s "%RB_PATH%" 2>&1 | findstr /i /c:"File(s)" /c:"Dir(s)" > "%TMPFILE%"
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
echo.
set "CONFIRM="
set /p "CONFIRM=Permanently empty the current user's Recycle Bin? (Type YES to continue, anything else to cancel): "
if /i not "%CONFIRM%"=="YES" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] Emptying %RB_PATH% >> "%LOGFILE%"
del /f /s /q /a "%RB_PATH%\*" >> "%LOGFILE%" 2>&1
for /d %%D in ("%RB_PATH%\*") do rd /s /q "%%D" >> "%LOGFILE%" 2>&1
echo [INFO] Recycle Bin cleanup completed (Windows metadata files may remain or regenerate).

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Recycle Bin Cleanup completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Recycle Bin Cleanup was cancelled by user.
) else (
    echo   [NOTICE] Recycle Bin Cleanup finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Recycle Bin Cleanup Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
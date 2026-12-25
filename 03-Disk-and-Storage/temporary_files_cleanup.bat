@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Temporary Files Cleanup - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\temporary_files_cleanup_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\temporary_files_cleanup_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Temporary Files Cleanup
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Removes obsolete files from user TEMP (and Windows TEMP if Admin) after confirmation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Temporary Files Cleanup Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo Targets for cleanup:
echo   1. User Temp    : %TEMP%
net session >nul 2>&1
set "IS_ADMIN=0"
if %errorlevel% equ 0 (
    set "IS_ADMIN=1"
    echo   2. Windows Temp : %SystemRoot%\Temp  [Admin detected]
) else (
    echo   2. Windows Temp : Skipped - requires Administrator
)
echo.
echo [SAFETY NOTE] No user Documents, Desktop, or Downloads files are touched.
echo.
set "CONFIRM="
set /p "CONFIRM=Delete temporary files in the listed folder(s)? (Type YES to continue, anything else to cancel): "
if /i not "%CONFIRM%"=="YES" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
if not defined TEMP goto :SKIP_USER_TEMP
if not exist "%TEMP%" goto :SKIP_USER_TEMP
echo --- Cleaning %TEMP% ---
echo [%DATE% %TIME%] Cleaning %TEMP% >> "%LOGFILE%"
del /f /s /q "%TEMP%\*" >> "%LOGFILE%" 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >> "%LOGFILE%" 2>&1
echo [INFO] User TEMP cleanup complete (in-use files were skipped safely).
:SKIP_USER_TEMP
if not "%IS_ADMIN%"=="1" goto :SKIP_WIN_TEMP
if not exist "%SystemRoot%\Temp" goto :SKIP_WIN_TEMP
echo --- Cleaning %SystemRoot%\Temp ---
echo [%DATE% %TIME%] Cleaning %SystemRoot%\Temp >> "%LOGFILE%"
del /f /s /q "%SystemRoot%\Temp\*" >> "%LOGFILE%" 2>&1
for /d %%D in ("%SystemRoot%\Temp\*") do rd /s /q "%%D" >> "%LOGFILE%" 2>&1
echo [INFO] Windows TEMP cleanup complete (in-use files were skipped safely).
:SKIP_WIN_TEMP

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Temporary Files Cleanup completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Temporary Files Cleanup was cancelled by user.
) else (
    echo   [NOTICE] Temporary Files Cleanup finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Temporary Files Cleanup Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
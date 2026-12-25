@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Storage and Disk Diagnostic Report - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\storage_report_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\storage_report_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Storage and Disk Diagnostic Report
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Generates a complete storage report with drive inventory, free space, and disk events.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Storage and Disk Diagnostic Report Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Logical Drives ---
echo [%DATE% %TIME%] --- Logical Drives --- >> "%LOGFILE%"
fsutil fsinfo drives > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Connected Disk Hardware ---
echo [%DATE% %TIME%] --- Connected Disk Hardware --- >> "%LOGFILE%"
pnputil /enum-devices /class DiskDrive /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Per-Drive Free Space ---
echo [%DATE% %TIME%] --- Per-Drive Free Space --- >> "%LOGFILE%"
for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist %%D:\ (
        echo [Drive %%D:]
        echo [Drive %%D:] >> "%LOGFILE%"
        vol %%D: > "%TMPFILE%" 2>&1
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        dir %%D:\ 2>&1 | findstr /i "bytes free" > "%TMPFILE%"
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        del /f /q "%TMPFILE%" >nul 2>&1
        echo.
    )
)
echo --- Recent Disk/NTFS Errors and Warnings ---
echo [%DATE% %TIME%] --- Recent Disk/NTFS Errors and Warnings --- >> "%LOGFILE%"
wevtutil qe System /q:"*[System[(Provider[@Name='disk'] or Provider[@Name='Ntfs']) and (Level=1 or Level=2 or Level=3)]]" /c:15 /f:text /rd:true > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
net session >nul 2>&1
if %errorlevel% neq 0 goto :SR_NO_ADMIN
echo --- DiskPart Summary [Admin] ---
(
    echo list disk
    echo list volume
) | diskpart > "%TMPFILE%" 2>&1
type "%TMPFILE%"
type "%TMPFILE%" >> "%LOGFILE%"
del /f /q "%TMPFILE%" >nul 2>&1
:SR_NO_ADMIN

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Storage and Disk Diagnostic Report completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Storage and Disk Diagnostic Report was cancelled by user.
) else (
    echo   [NOTICE] Storage and Disk Diagnostic Report finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Storage and Disk Diagnostic Report Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
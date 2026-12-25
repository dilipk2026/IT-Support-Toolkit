@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Disk Space Check - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\disk_space_check_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\disk_space_check_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Disk Space Check
echo   Category   : 03 - Disk and Storage
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Checks available free space across all mounted drives.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Disk Space Check Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 03 - Disk and Storage >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Mounted Logical Drives ---
echo [%DATE% %TIME%] --- Mounted Logical Drives --- >> "%LOGFILE%"
fsutil fsinfo drives > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
if %CMD_RC% neq 0 (
    echo [WARNING] Command returned exit code %CMD_RC%.
    echo [%DATE% %TIME%] [WARNING] Command returned exit code %CMD_RC%. >> "%LOGFILE%"
    if "%EXITCODE%"=="0" set "EXITCODE=%CMD_RC%"
)
echo.
echo --- Free Space Summary ---
echo [%DATE% %TIME%] --- Free Space Summary --- >> "%LOGFILE%"
for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist %%D:\ (
        echo [Drive %%D:]
        echo [Drive %%D:] >> "%LOGFILE%"
        vol %%D: 2>&1 | findstr /i "Volume" > "%TMPFILE%"
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        dir %%D:\ 2>&1 | findstr /i "bytes free" > "%TMPFILE%"
        type "%TMPFILE%"
        type "%TMPFILE%" >> "%LOGFILE%"
        del /f /q "%TMPFILE%" >nul 2>&1
        net session >nul 2>&1
        if !errorlevel! equ 0 (
            fsutil volume diskfree %%D: > "%TMPFILE%" 2>&1
            type "%TMPFILE%"
            type "%TMPFILE%" >> "%LOGFILE%"
            del /f /q "%TMPFILE%" >nul 2>&1
        )
        echo.
    )
)

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Disk Space Check completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Disk Space Check was cancelled by user.
) else (
    echo   [NOTICE] Disk Space Check finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Disk Space Check Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
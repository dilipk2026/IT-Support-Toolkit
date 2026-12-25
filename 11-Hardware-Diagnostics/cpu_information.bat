@echo off
setlocal EnableExtensions DisableDelayedExpansion
title CPU / Processor Information - IT Support Toolkit
color 0B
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
set "LOGFILE=%LOGS_DIR%\cpu_information_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\cpu_information_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   CPU / Processor Information
echo   Category   : 11 - Hardware Diagnostics
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Displays CPU model, vendor, architecture, logical processor count, and speed from Registry.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === CPU / Processor Information Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 11 - Hardware Diagnostics >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- Environment CPU Variables ---
echo Architecture         : %PROCESSOR_ARCHITECTURE%
echo Logical Processors   : %NUMBER_OF_PROCESSORS%
echo Processor Identifier : %PROCESSOR_IDENTIFIER%
echo Processor Level      : %PROCESSOR_LEVEL%
echo Processor Revision   : %PROCESSOR_REVISION%
echo Architecture         : %PROCESSOR_ARCHITECTURE% >> "%LOGFILE%"
echo Logical Processors   : %NUMBER_OF_PROCESSORS% >> "%LOGFILE%"
echo Processor Identifier : %PROCESSOR_IDENTIFIER% >> "%LOGFILE%"
echo.
echo --- Processor 0 Registry Details ---
echo [%DATE% %TIME%] --- Processor 0 Registry Details --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0" > "%TMPFILE%" 2>&1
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

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] CPU / Processor Information completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] CPU / Processor Information was cancelled by user.
) else (
    echo   [NOTICE] CPU / Processor Information finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === CPU / Processor Information Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
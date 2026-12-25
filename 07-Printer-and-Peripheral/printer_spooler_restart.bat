@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Restart Print Spooler Service - IT Support Toolkit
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
set "LOGFILE=%LOGS_DIR%\printer_spooler_restart_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\printer_spooler_restart_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Restart Print Spooler Service
echo   Category   : 07 - Printer and Peripheral
echo   Elevation  : Yes (Administrator)
echo ================================================================================
echo   Description: Safely stops and restarts the Windows Print Spooler service (Admin required).
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Restart Print Spooler Service Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 07 - Printer and Peripheral >> "%LOGFILE%"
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
set "CONFIRM="
set /p "CONFIRM=Restart the Windows Print Spooler service? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo --- Stopping Print Spooler ---
echo [%DATE% %TIME%] --- Stopping Print Spooler --- >> "%LOGFILE%"
net stop spooler > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Starting Print Spooler ---
echo [%DATE% %TIME%] --- Starting Print Spooler --- >> "%LOGFILE%"
net start spooler > "%TMPFILE%" 2>&1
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
echo --- Print Spooler Final State ---
echo [%DATE% %TIME%] --- Print Spooler Final State --- >> "%LOGFILE%"
sc query spooler > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Restart Print Spooler Service completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Restart Print Spooler Service was cancelled by user.
) else (
    echo   [NOTICE] Restart Print Spooler Service finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Restart Print Spooler Service Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Group Policy Update (gpupdate /force) - IT Support Toolkit
color 0D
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
set "LOGFILE=%LOGS_DIR%\group_policy_update_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\group_policy_update_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Group Policy Update (gpupdate /force)
echo   Category   : 13 - Active Directory
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Refreshes local and domain Group Policy settings after user confirmation.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Group Policy Update (gpupdate /force) Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 13 - Active Directory >> "%LOGFILE%"
echo. >> "%LOGFILE%"

set "CONFIRM="
set /p "CONFIRM=Run gpupdate /force to refresh Group Policy? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo [CANCELLED] Operation cancelled by user.
    echo [%DATE% %TIME%] [CANCELLED] User declined confirmation. >> "%LOGFILE%"
    set "EXITCODE=2"
    goto :FINISH
)
echo.
echo [%DATE% %TIME%] Running gpupdate /force >> "%LOGFILE%"
echo [INFO] Policy refresh in progress. Follow any on-screen prompt if logoff/restart is suggested.
gpupdate /force
set "EXITCODE=%ERRORLEVEL%"
echo [%DATE% %TIME%] gpupdate /force exit code: %EXITCODE% >> "%LOGFILE%"

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Group Policy Update ^(gpupdate /force^) completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Group Policy Update ^(gpupdate /force^) was cancelled by user.
) else (
    echo   [NOTICE] Group Policy Update ^(gpupdate /force^) finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Group Policy Update (gpupdate /force) Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
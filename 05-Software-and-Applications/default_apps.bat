@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Default Apps and Protocol Associations - IT Support Toolkit
color 0F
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
set "LOGFILE=%LOGS_DIR%\default_apps_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\default_apps_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Default Apps and Protocol Associations
echo   Category   : 05 - Software and Applications
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Shows default HTTP/HTTPS/mailto handlers and common file associations.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Default Apps and Protocol Associations Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 05 - Software and Applications >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo --- HTTP Default Browser (UserChoice) ---
echo [%DATE% %TIME%] --- HTTP Default Browser (UserChoice) --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\http\UserChoice" /v ProgId > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- HTTPS Default Browser (UserChoice) ---
echo [%DATE% %TIME%] --- HTTPS Default Browser (UserChoice) --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\https\UserChoice" /v ProgId > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Mailto Default Handler (UserChoice) ---
echo [%DATE% %TIME%] --- Mailto Default Handler (UserChoice) --- >> "%LOGFILE%"
reg query "HKCU\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\mailto\UserChoice" /v ProgId > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- Common File Associations ---
echo [%DATE% %TIME%] --- Common File Associations --- >> "%LOGFILE%"
assoc .txt & assoc .pdf & assoc .html & assoc .docx & assoc .xlsx > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
set "OPEN_DA="
set /p "OPEN_DA=Open Windows Default Apps Settings? (Y/N): "
if /i "%OPEN_DA%"=="Y" start "" ms-settings:defaultapps

:FINISH
if exist "%TMPFILE%" del /f /q "%TMPFILE%" >nul 2>&1
echo.
echo ================================================================================
if "%EXITCODE%"=="0" (
    echo   [SUCCESS] Default Apps and Protocol Associations completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Default Apps and Protocol Associations was cancelled by user.
) else (
    echo   [NOTICE] Default Apps and Protocol Associations finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Default Apps and Protocol Associations Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
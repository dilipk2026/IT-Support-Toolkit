@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Generate Full Diagnostic Report - IT Support Toolkit
color 0A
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
set "LOGFILE=%LOGS_DIR%\generate_full_report_%DATESTAMP%_%TIMESTAMP%.log"
set "TMPFILE=%LOGS_DIR%\generate_full_report_%DATESTAMP%_%TIMESTAMP%.tmp"
set "EXITCODE=0"
set "NOPAUSE=0"
if /i "%~1"=="/nopause" set "NOPAUSE=1"
if defined TOOLKIT_NOPAUSE set "NOPAUSE=1"

echo ================================================================================
echo   Generate Full Diagnostic Report
echo   Category   : 10 - Logs and Reports
echo   Elevation  : No (Standard User)
echo ================================================================================
echo   Description: Creates a comprehensive multi-category IT support diagnostic bundle in Logs folder.
echo   Log File   : %LOGFILE%
echo ================================================================================
echo.

echo [%DATE% %TIME%] === Generate Full Diagnostic Report Started === >> "%LOGFILE%"
echo [%DATE% %TIME%] Computer: %COMPUTERNAME% ^| User: %USERDOMAIN%\%USERNAME% >> "%LOGFILE%"
echo [%DATE% %TIME%] Category: 10 - Logs and Reports >> "%LOGFILE%"
echo. >> "%LOGFILE%"

echo [INFO] Generating full diagnostic report. This may take 30-90 seconds...
echo.
echo --- 1. SYSTEM INFORMATION ---
echo [%DATE% %TIME%] --- 1. SYSTEM INFORMATION --- >> "%LOGFILE%"
systeminfo > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 2. BIOS AND HARDWARE REGISTRY ---
echo [%DATE% %TIME%] --- 2. BIOS AND HARDWARE REGISTRY --- >> "%LOGFILE%"
reg query "HKLM\HARDWARE\DESCRIPTION\System\BIOS" & reg query "HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0" /v ProcessorNameString > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 3. NETWORK CONFIGURATION ---
echo [%DATE% %TIME%] --- 3. NETWORK CONFIGURATION --- >> "%LOGFILE%"
ipconfig /all & netsh interface show interface & arp -a & route print > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 4. ACTIVE CONNECTIONS ---
echo [%DATE% %TIME%] --- 4. ACTIVE CONNECTIONS --- >> "%LOGFILE%"
netstat -ano > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 5. STORAGE AND DRIVES ---
echo [%DATE% %TIME%] --- 5. STORAGE AND DRIVES --- >> "%LOGFILE%"
fsutil fsinfo drives & pnputil /enum-devices /class DiskDrive /connected > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 5b. FREE SPACE ---
echo [%DATE% %TIME%] --- 5b. FREE SPACE --- >> "%LOGFILE%"
for %%D in (C D E F G H) do (
    if exist %%D:\ (
        echo [Drive %%D:] >> "%LOGFILE%"
        dir %%D:\ 2>&1 | findstr /i "bytes free" >> "%LOGFILE%"
    )
)
echo --- 6. USERS AND DOMAIN ---
echo [%DATE% %TIME%] --- 6. USERS AND DOMAIN --- >> "%LOGFILE%"
whoami /user & net config workstation & net localgroup Administrators > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 7. SECURITY STATUS ---
echo [%DATE% %TIME%] --- 7. SECURITY STATUS --- >> "%LOGFILE%"
sc query WinDefend & sc query MpsSvc & netsh advfirewall show allprofiles state & reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 8. PRINTERS AND PROBLEM DEVICES ---
echo [%DATE% %TIME%] --- 8. PRINTERS AND PROBLEM DEVICES --- >> "%LOGFILE%"
sc query spooler & reg query "HKLM\SYSTEM\CurrentControlSet\Control\Print\Printers" /k /f "*" & pnputil /enum-devices /problem > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 9. RUNNING SERVICES ---
echo [%DATE% %TIME%] --- 9. RUNNING SERVICES --- >> "%LOGFILE%"
net start > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 10. RUNNING PROCESSES ---
echo [%DATE% %TIME%] --- 10. RUNNING PROCESSES --- >> "%LOGFILE%"
tasklist /fo table > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 11. STARTUP ITEMS ---
echo [%DATE% %TIME%] --- 11. STARTUP ITEMS --- >> "%LOGFILE%"
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" & reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 12. RECENT CRITICAL/ERROR SYSTEM EVENTS ---
echo [%DATE% %TIME%] --- 12. RECENT CRITICAL/ERROR SYSTEM EVENTS --- >> "%LOGFILE%"
wevtutil qe System /q:"*[System[(Level=1 or Level=2)]]" /c:20 /f:text /rd:true > "%TMPFILE%" 2>&1
set "CMD_RC=%ERRORLEVEL%"
if exist "%TMPFILE%" (
    type "%TMPFILE%"
    type "%TMPFILE%" >> "%LOGFILE%"
    del /f /q "%TMPFILE%" >nul 2>&1
)
echo.
echo --- 13. RECENT CRITICAL/ERROR APPLICATION EVENTS ---
echo [%DATE% %TIME%] --- 13. RECENT CRITICAL/ERROR APPLICATION EVENTS --- >> "%LOGFILE%"
wevtutil qe Application /q:"*[System[(Level=1 or Level=2)]]" /c:20 /f:text /rd:true > "%TMPFILE%" 2>&1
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
    echo   [SUCCESS] Generate Full Diagnostic Report completed successfully.
) else if "%EXITCODE%"=="2" (
    echo   [CANCELLED] Generate Full Diagnostic Report was cancelled by user.
) else (
    echo   [NOTICE] Generate Full Diagnostic Report finished with exit code %EXITCODE%.
)
echo   Log saved to: %LOGFILE%
echo ================================================================================
echo [%DATE% %TIME%] === Generate Full Diagnostic Report Finished (ExitCode=%EXITCODE%) === >> "%LOGFILE%"
if "%NOPAUSE%"=="0" (
    echo.
    pause
)
exit /b %EXITCODE%
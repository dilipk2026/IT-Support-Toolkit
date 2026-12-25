@echo off
setlocal EnableExtensions DisableDelayedExpansion
title IT Support Toolkit - Main Menu GUI
color 0B
cls

set "ROOT_DIR=%~dp0"
if "%ROOT_DIR:~-1%"=="\" set "ROOT_DIR=%ROOT_DIR:~0,-1%"
set "LOGS_DIR=%ROOT_DIR%\Logs"
if not exist "%LOGS_DIR%" mkdir "%LOGS_DIR%" >nul 2>&1
set "LAST_STATUS=Ready - No utility executed yet"

:REFRESH_STATUS
set "ADMIN_STATUS=STANDARD USER"
net session >nul 2>&1
if %errorlevel% equ 0 set "ADMIN_STATUS=ADMINISTRATOR"

set "WIN_VER=Windows"
for /f "tokens=2*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ProductName 2^>nul ^| findstr /i "ProductName"') do set "WIN_VER=%%B"
set "WIN_BUILD="
for /f "tokens=2*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuild 2^>nul ^| findstr /i "CurrentBuild"') do set "WIN_BUILD=%%B"
set "WIN_DISP="
for /f "tokens=2*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v DisplayVersion 2^>nul ^| findstr /i "DisplayVersion"') do set "WIN_DISP=%%B"
if not defined WIN_DISP (
    for /f "tokens=2*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v ReleaseId 2^>nul ^| findstr /i "ReleaseId"') do set "WIN_DISP=%%B"
)

:MAIN_MENU
color 0B
title IT Support Toolkit - Main Menu [%ADMIN_STATUS%]
cls
echo ================================================================================
echo                      IT SUPPORT TOOLKIT - MAIN MENU
echo                  100%% BAT-Only  ^|  L1 / L2 / L3 Support
echo ================================================================================
echo   Host   : %COMPUTERNAME%    User: %USERDOMAIN%\%USERNAME%
echo   OS     : %WIN_VER% %WIN_DISP% (Build %WIN_BUILD%)
echo   Access : [%ADMIN_STATUS%]
echo   Status : %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] System Information               (10 tools)
echo   [02] Network Troubleshooting          (15 tools)
echo   [03] Disk and Storage                 (7 tools)
echo   [04] System Maintenance               (9 tools)
echo   [05] Software and Applications        (7 tools)
echo   [06] User and Account Management      (7 tools)
echo   [07] Printer and Peripheral           (7 tools)
echo   [08] Security and Antivirus           (7 tools)
echo   [09] Remote Support                   (5 tools)
echo   [10] Logs and Reports                 (5 tools)
echo   [11] Hardware Diagnostics             (8 tools)
echo   [12] Windows Troubleshooting          (5 tools)
echo   [13] Active Directory                 (5 tools)
echo   [14] Microsoft 365                    (5 tools)
echo   [15] Helpdesk Tools                   (8 tools)
echo.
echo   ------------------------------------------------------------------------------
echo   [S] Search Utility by Name     [R] Generate Full Report    [L] Open Logs
echo   [A] Refresh Status             [H] L1/L2/L3 Quick Guide    [X] Exit
echo ================================================================================
set "CHOICE="
set /p "CHOICE=Select category (01-15) or command (S/R/L/A/H/X): "

if /i "%CHOICE%"=="S" goto :SEARCH
if /i "%CHOICE%"=="R" (call :RUN_TOOL "10-Logs-and-Reports\generate_full_report.bat" "generate_full_report.bat" "0" & goto :MAIN_MENU)
if /i "%CHOICE%"=="L" goto :OPEN_LOGS
if /i "%CHOICE%"=="A" goto :REFRESH_STATUS
if /i "%CHOICE%"=="H" goto :HELP_GUIDE
if /i "%CHOICE%"=="X" goto :EXIT_APP
if "%CHOICE%"=="1" goto :CAT_01
if "%CHOICE%"=="01" goto :CAT_01
if "%CHOICE%"=="2" goto :CAT_02
if "%CHOICE%"=="02" goto :CAT_02
if "%CHOICE%"=="3" goto :CAT_03
if "%CHOICE%"=="03" goto :CAT_03
if "%CHOICE%"=="4" goto :CAT_04
if "%CHOICE%"=="04" goto :CAT_04
if "%CHOICE%"=="5" goto :CAT_05
if "%CHOICE%"=="05" goto :CAT_05
if "%CHOICE%"=="6" goto :CAT_06
if "%CHOICE%"=="06" goto :CAT_06
if "%CHOICE%"=="7" goto :CAT_07
if "%CHOICE%"=="07" goto :CAT_07
if "%CHOICE%"=="8" goto :CAT_08
if "%CHOICE%"=="08" goto :CAT_08
if "%CHOICE%"=="9" goto :CAT_09
if "%CHOICE%"=="09" goto :CAT_09
if "%CHOICE%"=="10" goto :CAT_10
if "%CHOICE%"=="11" goto :CAT_11
if "%CHOICE%"=="12" goto :CAT_12
if "%CHOICE%"=="13" goto :CAT_13
if "%CHOICE%"=="14" goto :CAT_14
if "%CHOICE%"=="15" goto :CAT_15

echo.
echo [ERROR] Invalid selection "%CHOICE%". Enter 01-15, S, R, L, A, H, or X.
timeout /t 2 >nul 2>&1
goto :MAIN_MENU

:RUN_TOOL
set "REL_PATH=%~1"
set "TOOL_NAME=%~2"
set "REQ_ADMIN=%~3"
set "FULL_PATH=%ROOT_DIR%\%REL_PATH%"

if not exist "%FULL_PATH%" (
    color 0C
    cls
    echo ================================================================================
    echo   [ERROR] Utility script not found!
    echo   Expected path: %FULL_PATH%
    echo ================================================================================
    set "LAST_STATUS=[MISSING] %TOOL_NAME%"
    pause
    exit /b 1
)

if "%REQ_ADMIN%"=="1" (
    if /i not "%ADMIN_STATUS%"=="ADMINISTRATOR" (
        echo.
        echo [NOTICE] %TOOL_NAME% requires Administrator privileges.
        echo          Right-click IT-Support-GUI.bat and select "Run as administrator".
        echo          Continuing will display the utility's elevation check message.
        echo.
    )
)

call "%FULL_PATH%"
set "TOOL_RC=%ERRORLEVEL%"
color 0B
if "%TOOL_RC%"=="0" (
    set "LAST_STATUS=[OK] %TOOL_NAME% (Exit Code 0)"
) else if "%TOOL_RC%"=="2" (
    set "LAST_STATUS=[CANCELLED] %TOOL_NAME% (Exit Code 2)"
) else (
    set "LAST_STATUS=[NOTICE/FAIL] %TOOL_NAME% (Exit Code %TOOL_RC%)"
)
exit /b %TOOL_RC%

:OPEN_LOGS
if exist "%LOGS_DIR%" (
    start "" explorer.exe "%LOGS_DIR%"
    set "LAST_STATUS=[OK] Opened Logs folder"
) else (
    echo [ERROR] Logs folder not found: %LOGS_DIR%
    set "LAST_STATUS=[FAIL] Logs folder missing"
    pause
)
goto :MAIN_MENU

:HELP_GUIDE
cls
color 0F
echo ================================================================================
echo   L1 / L2 / L3 QUICK USAGE GUIDE
echo ================================================================================
echo   L1 Helpdesk:
echo     - Start with [15] Copy Computer Details or Incident Report.
echo     - Use [01] System Info, [02] Ping/DNS Flush/IP Config, [07] Printer Status.
echo     - Check [08] Defender Status and Pending Reboot before escalating.
echo.
echo   L2 Desktop Support:
echo     - Use [03] Disk Space/Health, [04] SFC/DISM (Admin), [05] Installed Software.
echo     - Use [11] CPU/RAM/Battery/Drivers, [14] Outlook/Teams/OneDrive checks.
echo     - Export [10] Full Diagnostic Report when escalating to L3.
echo.
echo   L3 Systems / Escalation:
echo     - Use [04] Event Log Export (.evtx), [08] BitLocker Status (Admin).
echo     - Use [12] Crash Dump Check, [13] nltest / gpresult / Trust Channel Check.
echo.
echo   Navigation:
echo     - Enter category number (1-15 or 01-15), tool number, or [S] to search.
echo     - Every utility logs output under Logs\ with timestamped filenames.
echo ================================================================================
echo.
pause
goto :MAIN_MENU

:SEARCH
cls
color 0E
title Search Utilities - IT Support Toolkit
echo ================================================================================
echo   SEARCH UTILITIES BY NAME OR KEYWORD
echo ================================================================================
echo   Examples: dns, ping, printer, wifi, defender, outlook, disk, bios, report
echo   Leave blank to return to Main Menu.
echo ================================================================================
echo.
set "QUERY="
set /p "QUERY=Search term: "
if not defined QUERY goto :MAIN_MENU
echo(%QUERY%| findstr /r /c:"^[A-Za-z0-9._ -][A-Za-z0-9._ -]*$" >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Please use simple letters, digits, spaces, dots, hyphens, or underscores.
    pause
    goto :SEARCH
)

set "IDX_FILE=%LOGS_DIR%\_search_index.tmp"
set "MATCH_FILE=%LOGS_DIR%\_search_matches.tmp"
(
echo 01-System-Information\system_info.bat^|system_info.bat^|01 - System Information^|Displays full Windows system configuration using systeminfo.
echo 01-System-Information\computer_name.bat^|computer_name.bat^|01 - System Information^|Displays hostname, NetBIOS computer name, user domain, and DNS domain.
echo 01-System-Information\windows_version.bat^|windows_version.bat^|01 - System Information^|Displays Windows edition, version, build, UBR, and install date from CMD and Registry.
echo 01-System-Information\serial_number.bat^|serial_number.bat^|01 - System Information^|Checks system manufacturer, model, SKU, and SMBIOS/OEM registry fields without WMI scripts.
echo 01-System-Information\bios_information.bat^|bios_information.bat^|01 - System Information^|Displays BIOS vendor, version, release date, baseboard details, and firmware boot mode.
echo 01-System-Information\hardware_information.bat^|hardware_information.bat^|01 - System Information^|Displays CPU, memory, BIOS, motherboard, disk, display, and network hardware summary.
echo 01-System-Information\installed_ram.bat^|installed_ram.bat^|01 - System Information^|Displays total physical, available physical, and virtual memory figures.
echo 01-System-Information\disk_information.bat^|disk_information.bat^|01 - System Information^|Lists logical drives, volume labels, disk hardware devices, and partition info ^(if Admin^).
echo 01-System-Information\uptime_check.bat^|uptime_check.bat^|01 - System Information^|Shows last boot time and workstation uptime reference.
echo 01-System-Information\system_report.bat^|system_report.bat^|01 - System Information^|Generates a consolidated system information report in the Logs folder.
echo 02-Network-Troubleshooting\ip_configuration.bat^|ip_configuration.bat^|02 - Network Troubleshooting^|Displays full TCP/IP configuration for all network adapters.
echo 02-Network-Troubleshooting\ip_release.bat^|ip_release.bat^|02 - Network Troubleshooting^|Releases DHCP IPv4 address^(es^). Disconnects active network sessions.
echo 02-Network-Troubleshooting\ip_renew.bat^|ip_renew.bat^|02 - Network Troubleshooting^|Requests a fresh DHCP IPv4 lease for all network adapters.
echo 02-Network-Troubleshooting\dns_flush.bat^|dns_flush.bat^|02 - Network Troubleshooting^|Clears the local Windows DNS client cache using ipconfig /flushdns.
echo 02-Network-Troubleshooting\dns_lookup.bat^|dns_lookup.bat^|02 - Network Troubleshooting^|Resolves a hostname or IP address against the default or specified DNS server.
echo 02-Network-Troubleshooting\ping_test.bat^|ping_test.bat^|02 - Network Troubleshooting^|Sends ICMP echo requests to a target host or IP and logs the results.
echo 02-Network-Troubleshooting\continuous_ping.bat^|continuous_ping.bat^|02 - Network Troubleshooting^|Runs continuous ping ^(-t^) until stopped with Ctrl+C.
echo 02-Network-Troubleshooting\tracert_test.bat^|tracert_test.bat^|02 - Network Troubleshooting^|Traces network hops to a destination host or IP address.
echo 02-Network-Troubleshooting\network_connections.bat^|network_connections.bat^|02 - Network Troubleshooting^|Displays active TCP/UDP connections and listening ports.
echo 02-Network-Troubleshooting\wifi_information.bat^|wifi_information.bat^|02 - Network Troubleshooting^|Displays active wireless connection state, signal strength, SSID, and driver details.
echo 02-Network-Troubleshooting\wifi_profiles_list.bat^|wifi_profiles_list.bat^|02 - Network Troubleshooting^|Lists saved wireless profile names ONLY. Passwords/keys are never extracted.
echo 02-Network-Troubleshooting\arp_table.bat^|arp_table.bat^|02 - Network Troubleshooting^|Displays the IPv4-to-MAC address resolution cache.
echo 02-Network-Troubleshooting\route_table.bat^|route_table.bat^|02 - Network Troubleshooting^|Displays active IPv4/IPv6 routes and persistent routes.
echo 02-Network-Troubleshooting\network_adapter_status.bat^|network_adapter_status.bat^|02 - Network Troubleshooting^|Displays administrative/operational state and IPv4 interface status of all adapters.
echo 02-Network-Troubleshooting\network_report.bat^|network_report.bat^|02 - Network Troubleshooting^|Generates a comprehensive network report ^(IP, adapters, DNS, ARP, routes, Wi-Fi, netstat^).
echo 03-Disk-and-Storage\disk_cleanup.bat^|disk_cleanup.bat^|03 - Disk and Storage^|Launches built-in Windows Disk Cleanup utility for safe interactive cleanup.
echo 03-Disk-and-Storage\disk_health_info.bat^|disk_health_info.bat^|03 - Disk and Storage^|Checks physical disk status, NTFS dirty bit, and chkntfs status ^(Admin for full details^).
echo 03-Disk-and-Storage\disk_space_check.bat^|disk_space_check.bat^|03 - Disk and Storage^|Checks available free space across all mounted drives.
echo 03-Disk-and-Storage\chkdsk_scan.bat^|chkdsk_scan.bat^|03 - Disk and Storage^|Runs a read-only CHKDSK scan by default, with optional repair mode confirmation.
echo 03-Disk-and-Storage\temporary_files_cleanup.bat^|temporary_files_cleanup.bat^|03 - Disk and Storage^|Removes obsolete files from user TEMP ^(and Windows TEMP if Admin^) after confirmation.
echo 03-Disk-and-Storage\recycle_bin_cleanup.bat^|recycle_bin_cleanup.bat^|03 - Disk and Storage^|Empties the current user's Recycle Bin on the system drive after explicit confirmation.
echo 03-Disk-and-Storage\storage_report.bat^|storage_report.bat^|03 - Disk and Storage^|Generates a complete storage report with drive inventory, free space, and disk events.
echo 04-System-Maintenance\sfc_scan.bat^|sfc_scan.bat^|04 - System Maintenance^|Scans and repairs protected Windows system files. Requires Administrator.
echo 04-System-Maintenance\dism_health_check.bat^|dism_health_check.bat^|04 - System Maintenance^|Checks Windows image health using DISM /CheckHealth and /ScanHealth.
echo 04-System-Maintenance\dism_restore_health.bat^|dism_restore_health.bat^|04 - System Maintenance^|Repairs the Windows component store using DISM /RestoreHealth.
echo 04-System-Maintenance\windows_update_check.bat^|windows_update_check.bat^|04 - System Maintenance^|Checks Windows Update services, reboot-required state, and recent update events.
echo 04-System-Maintenance\restart_computer.bat^|restart_computer.bat^|04 - System Maintenance^|Schedules a safe interactive computer restart with user confirmation. Never automatic.
echo 04-System-Maintenance\shutdown_computer.bat^|shutdown_computer.bat^|04 - System Maintenance^|Schedules a safe interactive computer shutdown with user confirmation. Never automatic.
echo 04-System-Maintenance\event_log_export.bat^|event_log_export.bat^|04 - System Maintenance^|Exports System, Application, Setup, and Security ^(if Admin^) event logs to Logs folder.
echo 04-System-Maintenance\services_status.bat^|services_status.bat^|04 - System Maintenance^|Displays key IT support services and all currently running Windows services.
echo 04-System-Maintenance\maintenance_report.bat^|maintenance_report.bat^|04 - System Maintenance^|Generates a maintenance report covering services, boot time, pending reboot, and recent errors.
echo 05-Software-and-Applications\installed_software.bat^|installed_software.bat^|05 - Software and Applications^|Lists installed desktop applications from HKLM, WOW6432Node, and HKCU Uninstall keys.
echo 05-Software-and-Applications\installed_updates.bat^|installed_updates.bat^|05 - Software and Applications^|Displays installed hotfixes/KBs via systeminfo and DISM packages ^(when Admin^).
echo 05-Software-and-Applications\default_apps.bat^|default_apps.bat^|05 - Software and Applications^|Shows default HTTP/HTTPS/mailto handlers and common file associations.
echo 05-Software-and-Applications\application_processes.bat^|application_processes.bat^|05 - Software and Applications^|Displays all running processes, PIDs, session names, and memory usage.
echo 05-Software-and-Applications\startup_programs.bat^|startup_programs.bat^|05 - Software and Applications^|Lists Run/RunOnce registry entries and Startup folder contents.
echo 05-Software-and-Applications\software_inventory.bat^|software_inventory.bat^|05 - Software and Applications^|Exports a consolidated inventory of installed software, hotfixes, and startup items.
echo 05-Software-and-Applications\application_troubleshooting.bat^|application_troubleshooting.bat^|05 - Software and Applications^|Checks recent application crashes ^(Error 1000/1002^), hangs, and Windows Installer status.
echo 06-User-and-Account-Management\current_user.bat^|current_user.bat^|06 - User and Account Management^|Displays current username, domain, SID, and group memberships.
echo 06-User-and-Account-Management\local_users_list.bat^|local_users_list.bat^|06 - User and Account Management^|Lists local user accounts using net user ^(read-only^).
echo 06-User-and-Account-Management\local_groups_list.bat^|local_groups_list.bat^|06 - User and Account Management^|Lists local security groups and Administrators group membership.
echo 06-User-and-Account-Management\user_profile_info.bat^|user_profile_info.bat^|06 - User and Account Management^|Displays current profile folder paths and registered profile list keys.
echo 06-User-and-Account-Management\logged_in_users.bat^|logged_in_users.bat^|06 - User and Account Management^|Shows active interactive/RDP sessions using quser and query session.
echo 06-User-and-Account-Management\domain_information.bat^|domain_information.bat^|06 - User and Account Management^|Displays domain/workgroup membership, logon server, and workstation configuration.
echo 06-User-and-Account-Management\user_account_report.bat^|user_account_report.bat^|06 - User and Account Management^|Generates a consolidated report of current user, local accounts, groups, and sessions.
echo 07-Printer-and-Peripheral\printer_list.bat^|printer_list.bat^|07 - Printer and Peripheral^|Lists installed printers from registry, PnP printer devices, and shared printers.
echo 07-Printer-and-Peripheral\printer_status.bat^|printer_status.bat^|07 - Printer and Peripheral^|Checks Print Spooler service state, default printer, and installed printer devices.
echo 07-Printer-and-Peripheral\printer_spooler_restart.bat^|printer_spooler_restart.bat^|07 - Printer and Peripheral^|Safely stops and restarts the Windows Print Spooler service ^(Admin required^).
echo 07-Printer-and-Peripheral\printer_queue_check.bat^|printer_queue_check.bat^|07 - Printer and Peripheral^|Inspects Print Spooler service and queued spool files ^(requires Admin for spool folder^).
echo 07-Printer-and-Peripheral\usb_device_list.bat^|usb_device_list.bat^|07 - Printer and Peripheral^|Enumerates connected USB controllers, hubs, and USB devices via pnputil.
echo 07-Printer-and-Peripheral\device_manager.bat^|device_manager.bat^|07 - Printer and Peripheral^|Launches Windows Device Manager ^(devmgmt.msc^) and logs devices with problem codes.
echo 07-Printer-and-Peripheral\peripheral_report.bat^|peripheral_report.bat^|07 - Printer and Peripheral^|Generates a complete report of printers, spooler status, USB devices, and problem devices.
echo 08-Security-and-Antivirus\defender_status.bat^|defender_status.bat^|08 - Security and Antivirus^|Checks Defender services, Real-Time Protection state, and signature versions ^(read-only^).
echo 08-Security-and-Antivirus\defender_quick_scan.bat^|defender_quick_scan.bat^|08 - Security and Antivirus^|Runs a Microsoft Defender quick scan using built-in MpCmdRun.exe after confirmation.
echo 08-Security-and-Antivirus\firewall_status.bat^|firewall_status.bat^|08 - Security and Antivirus^|Displays Windows Defender Firewall profile states and service status ^(read-only^).
echo 08-Security-and-Antivirus\bitlocker_status.bat^|bitlocker_status.bat^|08 - Security and Antivirus^|Checks BitLocker volume encryption status via manage-bde ^(Admin required^).
echo 08-Security-and-Antivirus\windows_security_status.bat^|windows_security_status.bat^|08 - Security and Antivirus^|Checks Defender, Firewall, UAC, SmartScreen, and Secure Boot status ^(read-only^).
echo 08-Security-and-Antivirus\pending_reboot_check.bat^|pending_reboot_check.bat^|08 - Security and Antivirus^|Checks standard Windows registry indicators to see if a reboot is pending.
echo 08-Security-and-Antivirus\security_report.bat^|security_report.bat^|08 - Security and Antivirus^|Generates a consolidated security posture report ^(read-only, no secrets extracted^).
echo 09-Remote-Support\remote_desktop_status.bat^|remote_desktop_status.bat^|09 - Remote Support^|Checks RDP enabled flag, NLA, TermService state, and listening port ^(read-only^).
echo 09-Remote-Support\remote_assistance.bat^|remote_assistance.bat^|09 - Remote Support^|Checks Remote Assistance status and optionally launches built-in msra.exe.
echo 09-Remote-Support\computer_reachability.bat^|computer_reachability.bat^|09 - Remote Support^|Tests DNS resolution, ICMP ping, and ARP entry for a target remote workstation.
echo 09-Remote-Support\hostname_lookup.bat^|hostname_lookup.bat^|09 - Remote Support^|Resolves an IP address or computer name using nslookup and ping -a.
echo 09-Remote-Support\remote_support_checklist.bat^|remote_support_checklist.bat^|09 - Remote Support^|Collects key identity, IP, uptime, disk, and RDP readiness data for a remote support call.
echo 10-Logs-and-Reports\collect_system_logs.bat^|collect_system_logs.bat^|10 - Logs and Reports^|Collects systeminfo, services, drivers, processes, and recent critical event logs.
echo 10-Logs-and-Reports\collect_network_logs.bat^|collect_network_logs.bat^|10 - Logs and Reports^|Collects ipconfig, DNS, adapters, routes, ARP, Wi-Fi, and netstat into one log file.
echo 10-Logs-and-Reports\generate_full_report.bat^|generate_full_report.bat^|10 - Logs and Reports^|Creates a comprehensive multi-category IT support diagnostic bundle in Logs folder.
echo 10-Logs-and-Reports\open_log_folder.bat^|open_log_folder.bat^|10 - Logs and Reports^|Opens the Logs directory in Windows File Explorer.
echo 10-Logs-and-Reports\report_summary.bat^|report_summary.bat^|10 - Logs and Reports^|Lists all logs and reports saved in the Toolkit Logs directory.
echo 11-Hardware-Diagnostics\cpu_information.bat^|cpu_information.bat^|11 - Hardware Diagnostics^|Displays CPU model, vendor, architecture, logical processor count, and speed from Registry.
echo 11-Hardware-Diagnostics\cpu_utilization.bat^|cpu_utilization.bat^|11 - Hardware Diagnostics^|Samples live total CPU usage using built-in typeperf performance counters.
echo 11-Hardware-Diagnostics\ram_utilization.bat^|ram_utilization.bat^|11 - Hardware Diagnostics^|Displays total vs available memory, committed bytes, and high-memory processes.
echo 11-Hardware-Diagnostics\battery_health.bat^|battery_health.bat^|11 - Hardware Diagnostics^|Generates an XML battery report using powercfg on laptops ^(handles desktops gracefully^).
echo 11-Hardware-Diagnostics\monitor_information.bat^|monitor_information.bat^|11 - Hardware Diagnostics^|Enumerates connected displays/monitors via pnputil and DISPLAY registry keys.
echo 11-Hardware-Diagnostics\graphics_information.bat^|graphics_information.bat^|11 - Hardware Diagnostics^|Displays connected display adapters, driver versions, and dates.
echo 11-Hardware-Diagnostics\audio_devices.bat^|audio_devices.bat^|11 - Hardware Diagnostics^|Lists connected audio endpoints, media drivers, and Windows Audio service state.
echo 11-Hardware-Diagnostics\driver_inventory.bat^|driver_inventory.bat^|11 - Hardware Diagnostics^|Lists all loaded/installed Windows drivers using driverquery.
echo 12-Windows-Troubleshooting\activation_status.bat^|activation_status.bat^|12 - Windows Troubleshooting^|Checks SPP service and activation events without VBScript or product key extraction.
echo 12-Windows-Troubleshooting\crash_dump_check.bat^|crash_dump_check.bat^|12 - Windows Troubleshooting^|Checks MEMORY.DMP, Minidump folder, CrashControl config, and recent BugCheck events.
echo 12-Windows-Troubleshooting\reliability_monitor.bat^|reliability_monitor.bat^|12 - Windows Troubleshooting^|Launches built-in Windows Reliability Monitor ^(perfmon /rel^).
echo 12-Windows-Troubleshooting\task_scheduler.bat^|task_scheduler.bat^|12 - Windows Troubleshooting^|Lists scheduled tasks summary and opens Task Scheduler ^(taskschd.msc^).
echo 12-Windows-Troubleshooting\computer_management.bat^|computer_management.bat^|12 - Windows Troubleshooting^|Launches Windows Computer Management console ^(compmgmt.msc^).
echo 13-Active-Directory\domain_controller.bat^|domain_controller.bat^|13 - Active Directory^|Discovers the logon server and active domain controller using nltest ^(handles workgroup^).
echo 13-Active-Directory\group_policy_result.bat^|group_policy_result.bat^|13 - Active Directory^|Displays applied Group Policy Objects for the current user and computer.
echo 13-Active-Directory\group_policy_update.bat^|group_policy_update.bat^|13 - Active Directory^|Refreshes local and domain Group Policy settings after user confirmation.
echo 13-Active-Directory\domain_connectivity.bat^|domain_connectivity.bat^|13 - Active Directory^|Tests AD DNS discovery, Netlogon service, and domain controller reachability.
echo 13-Active-Directory\computer_trust_check.bat^|computer_trust_check.bat^|13 - Active Directory^|Verifies the Active Directory secure channel using nltest /sc_verify ^(read-only^).
echo 14-Microsoft-365\outlook_status.bat^|outlook_status.bat^|14 - Microsoft 365^|Checks Outlook running state, installed executable path, profiles, and OST/PST sizes.
echo 14-Microsoft-365\office_information.bat^|office_information.bat^|14 - Microsoft 365^|Displays Click-to-Run Office version, channel, platform, and installed product IDs.
echo 14-Microsoft-365\teams_status.bat^|teams_status.bat^|14 - Microsoft 365^|Checks New Teams and Classic Teams processes, installation folders, and cache locations.
echo 14-Microsoft-365\onedrive_status.bat^|onedrive_status.bat^|14 - Microsoft 365^|Checks OneDrive running process, version, and sync folder configuration.
echo 14-Microsoft-365\office_settings.bat^|office_settings.bat^|14 - Microsoft 365^|Checks Office update settings, policy keys, and Outlook add-ins.
echo 15-Helpdesk-Tools\copy_computer_details.bat^|copy_computer_details.bat^|15 - Helpdesk Tools^|Collects key workstation specs and copies them directly to the clipboard via clip.exe.
echo 15-Helpdesk-Tools\incident_report.bat^|incident_report.bat^|15 - Helpdesk Tools^|Captures ticket metadata interactively plus system snapshot into a formatted report.
echo 15-Helpdesk-Tools\asset_report.bat^|asset_report.bat^|15 - Helpdesk Tools^|Generates an asset inventory report ^(model, BIOS, CPU, RAM, OS, IP/MAC, disks^).
echo 15-Helpdesk-Tools\open_control_panel.bat^|open_control_panel.bat^|15 - Helpdesk Tools^|Launches the classic Windows Control Panel ^(control.exe^).
echo 15-Helpdesk-Tools\open_settings.bat^|open_settings.bat^|15 - Helpdesk Tools^|Launches Windows Settings ^(ms-settings:^).
echo 15-Helpdesk-Tools\open_event_viewer.bat^|open_event_viewer.bat^|15 - Helpdesk Tools^|Launches Windows Event Viewer ^(eventvwr.msc^).
echo 15-Helpdesk-Tools\open_services.bat^|open_services.bat^|15 - Helpdesk Tools^|Launches Windows Services Management Console ^(services.msc^).
echo 15-Helpdesk-Tools\open_remote_desktop.bat^|open_remote_desktop.bat^|15 - Helpdesk Tools^|Launches Microsoft Remote Desktop Client ^(mstsc.exe^).
) > "%IDX_FILE%"

findstr /i /c:"%QUERY%" "%IDX_FILE%" > "%MATCH_FILE%" 2>nul
setlocal EnableDelayedExpansion
set "MCOUNT=0"
echo.
echo --- Search Results for "%QUERY%" ---
echo.
for /f "usebackq tokens=1-4 delims=|" %%A in ("%MATCH_FILE%") do (
    set /a MCOUNT+=1
    set "MATCH_PATH_!MCOUNT!=%%A"
    set "MATCH_NAME_!MCOUNT!=%%B"
    echo   [!MCOUNT!] %%B  [%%C]
    echo        %%D
)
if exist "%IDX_FILE%" del /f /q "%IDX_FILE%" >nul 2>&1
if exist "%MATCH_FILE%" del /f /q "%MATCH_FILE%" >nul 2>&1

if "!MCOUNT!"=="0" (
    echo   No utilities matched "%QUERY%".
    echo.
    endlocal
    pause
    goto :MAIN_MENU
)
echo.
echo   [B] Back to Main Menu     [S] New Search
echo ================================================================================
set "PICK="
set /p "PICK=Enter result number to run (or B/S): "
if /i "!PICK!"=="B" (endlocal & goto :MAIN_MENU)
if /i "!PICK!"=="S" (endlocal & goto :SEARCH)
echo(!PICK!| findstr /r /c:"^[0-9][0-9]*$" >nul 2>&1
if errorlevel 1 (
    endlocal
    goto :MAIN_MENU
)
set "SEL_PATH="
set "SEL_NAME="
call set "SEL_PATH=%%MATCH_PATH_!PICK!%%"
call set "SEL_NAME=%%MATCH_NAME_!PICK!%%"
if not defined SEL_PATH (
    echo [ERROR] Selection out of range.
    endlocal
    pause
    goto :SEARCH
)
for /f "tokens=1,2 delims=|" %%P in ("!SEL_PATH!|!SEL_NAME!") do (
    endlocal
    call :RUN_TOOL "%%P" "%%Q" "0"
    goto :MAIN_MENU
)
endlocal
goto :MAIN_MENU

:CAT_01
color 0B
title 01 - System Information - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 01 : System Information
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] system_info.bat
echo        Displays full Windows system configuration using systeminfo.
echo   [02] computer_name.bat
echo        Displays hostname, NetBIOS computer name, user domain, and DNS domain.
echo   [03] windows_version.bat
echo        Displays Windows edition, version, build, UBR, and install date from CMD and Registry.
echo   [04] serial_number.bat
echo        Checks system manufacturer, model, SKU, and SMBIOS/OEM registry fields without WMI scripts.
echo   [05] bios_information.bat
echo        Displays BIOS vendor, version, release date, baseboard details, and firmware boot mode.
echo   [06] hardware_information.bat
echo        Displays CPU, memory, BIOS, motherboard, disk, display, and network hardware summary.
echo   [07] installed_ram.bat
echo        Displays total physical, available physical, and virtual memory figures.
echo   [08] disk_information.bat
echo        Lists logical drives, volume labels, disk hardware devices, and partition info (if Admin).
echo   [09] uptime_check.bat
echo        Shows last boot time and workstation uptime reference.
echo   [10] system_report.bat
echo        Generates a consolidated system information report in the Logs folder.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "01-System-Information\system_info.bat" "system_info.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="01" (call :RUN_TOOL "01-System-Information\system_info.bat" "system_info.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="2" (call :RUN_TOOL "01-System-Information\computer_name.bat" "computer_name.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="02" (call :RUN_TOOL "01-System-Information\computer_name.bat" "computer_name.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="3" (call :RUN_TOOL "01-System-Information\windows_version.bat" "windows_version.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="03" (call :RUN_TOOL "01-System-Information\windows_version.bat" "windows_version.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="4" (call :RUN_TOOL "01-System-Information\serial_number.bat" "serial_number.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="04" (call :RUN_TOOL "01-System-Information\serial_number.bat" "serial_number.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="5" (call :RUN_TOOL "01-System-Information\bios_information.bat" "bios_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="05" (call :RUN_TOOL "01-System-Information\bios_information.bat" "bios_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="6" (call :RUN_TOOL "01-System-Information\hardware_information.bat" "hardware_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="06" (call :RUN_TOOL "01-System-Information\hardware_information.bat" "hardware_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="7" (call :RUN_TOOL "01-System-Information\installed_ram.bat" "installed_ram.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="07" (call :RUN_TOOL "01-System-Information\installed_ram.bat" "installed_ram.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="8" (call :RUN_TOOL "01-System-Information\disk_information.bat" "disk_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="08" (call :RUN_TOOL "01-System-Information\disk_information.bat" "disk_information.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="9" (call :RUN_TOOL "01-System-Information\uptime_check.bat" "uptime_check.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="09" (call :RUN_TOOL "01-System-Information\uptime_check.bat" "uptime_check.bat" "0" & goto :CAT_01)
if "%TCHOICE%"=="10" (call :RUN_TOOL "01-System-Information\system_report.bat" "system_report.bat" "0" & goto :CAT_01)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_01

:CAT_02
color 0B
title 02 - Network Troubleshooting - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 02 : Network Troubleshooting
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] ip_configuration.bat
echo        Displays full TCP/IP configuration for all network adapters.
echo   [02] ip_release.bat [ADMIN]
echo        Releases DHCP IPv4 address(es). Disconnects active network sessions.
echo   [03] ip_renew.bat [ADMIN]
echo        Requests a fresh DHCP IPv4 lease for all network adapters.
echo   [04] dns_flush.bat
echo        Clears the local Windows DNS client cache using ipconfig /flushdns.
echo   [05] dns_lookup.bat
echo        Resolves a hostname or IP address against the default or specified DNS server.
echo   [06] ping_test.bat
echo        Sends ICMP echo requests to a target host or IP and logs the results.
echo   [07] continuous_ping.bat
echo        Runs continuous ping (-t) until stopped with Ctrl+C.
echo   [08] tracert_test.bat
echo        Traces network hops to a destination host or IP address.
echo   [09] network_connections.bat
echo        Displays active TCP/UDP connections and listening ports.
echo   [10] wifi_information.bat
echo        Displays active wireless connection state, signal strength, SSID, and driver details.
echo   [11] wifi_profiles_list.bat
echo        Lists saved wireless profile names ONLY. Passwords/keys are never extracted.
echo   [12] arp_table.bat
echo        Displays the IPv4-to-MAC address resolution cache.
echo   [13] route_table.bat
echo        Displays active IPv4/IPv6 routes and persistent routes.
echo   [14] network_adapter_status.bat
echo        Displays administrative/operational state and IPv4 interface status of all adapters.
echo   [15] network_report.bat
echo        Generates a comprehensive network report (IP, adapters, DNS, ARP, routes, Wi-Fi, netstat).
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "02-Network-Troubleshooting\ip_configuration.bat" "ip_configuration.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="01" (call :RUN_TOOL "02-Network-Troubleshooting\ip_configuration.bat" "ip_configuration.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="2" (call :RUN_TOOL "02-Network-Troubleshooting\ip_release.bat" "ip_release.bat" "1" & goto :CAT_02)
if "%TCHOICE%"=="02" (call :RUN_TOOL "02-Network-Troubleshooting\ip_release.bat" "ip_release.bat" "1" & goto :CAT_02)
if "%TCHOICE%"=="3" (call :RUN_TOOL "02-Network-Troubleshooting\ip_renew.bat" "ip_renew.bat" "1" & goto :CAT_02)
if "%TCHOICE%"=="03" (call :RUN_TOOL "02-Network-Troubleshooting\ip_renew.bat" "ip_renew.bat" "1" & goto :CAT_02)
if "%TCHOICE%"=="4" (call :RUN_TOOL "02-Network-Troubleshooting\dns_flush.bat" "dns_flush.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="04" (call :RUN_TOOL "02-Network-Troubleshooting\dns_flush.bat" "dns_flush.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="5" (call :RUN_TOOL "02-Network-Troubleshooting\dns_lookup.bat" "dns_lookup.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="05" (call :RUN_TOOL "02-Network-Troubleshooting\dns_lookup.bat" "dns_lookup.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="6" (call :RUN_TOOL "02-Network-Troubleshooting\ping_test.bat" "ping_test.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="06" (call :RUN_TOOL "02-Network-Troubleshooting\ping_test.bat" "ping_test.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="7" (call :RUN_TOOL "02-Network-Troubleshooting\continuous_ping.bat" "continuous_ping.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="07" (call :RUN_TOOL "02-Network-Troubleshooting\continuous_ping.bat" "continuous_ping.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="8" (call :RUN_TOOL "02-Network-Troubleshooting\tracert_test.bat" "tracert_test.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="08" (call :RUN_TOOL "02-Network-Troubleshooting\tracert_test.bat" "tracert_test.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="9" (call :RUN_TOOL "02-Network-Troubleshooting\network_connections.bat" "network_connections.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="09" (call :RUN_TOOL "02-Network-Troubleshooting\network_connections.bat" "network_connections.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="10" (call :RUN_TOOL "02-Network-Troubleshooting\wifi_information.bat" "wifi_information.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="11" (call :RUN_TOOL "02-Network-Troubleshooting\wifi_profiles_list.bat" "wifi_profiles_list.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="12" (call :RUN_TOOL "02-Network-Troubleshooting\arp_table.bat" "arp_table.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="13" (call :RUN_TOOL "02-Network-Troubleshooting\route_table.bat" "route_table.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="14" (call :RUN_TOOL "02-Network-Troubleshooting\network_adapter_status.bat" "network_adapter_status.bat" "0" & goto :CAT_02)
if "%TCHOICE%"=="15" (call :RUN_TOOL "02-Network-Troubleshooting\network_report.bat" "network_report.bat" "0" & goto :CAT_02)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_02

:CAT_03
color 0B
title 03 - Disk and Storage - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 03 : Disk and Storage
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] disk_cleanup.bat
echo        Launches built-in Windows Disk Cleanup utility for safe interactive cleanup.
echo   [02] disk_health_info.bat
echo        Checks physical disk status, NTFS dirty bit, and chkntfs status (Admin for full details).
echo   [03] disk_space_check.bat
echo        Checks available free space across all mounted drives.
echo   [04] chkdsk_scan.bat [ADMIN]
echo        Runs a read-only CHKDSK scan by default, with optional repair mode confirmation.
echo   [05] temporary_files_cleanup.bat
echo        Removes obsolete files from user TEMP (and Windows TEMP if Admin) after confirmation.
echo   [06] recycle_bin_cleanup.bat
echo        Empties the current user's Recycle Bin on the system drive after explicit confirmation.
echo   [07] storage_report.bat
echo        Generates a complete storage report with drive inventory, free space, and disk events.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "03-Disk-and-Storage\disk_cleanup.bat" "disk_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="01" (call :RUN_TOOL "03-Disk-and-Storage\disk_cleanup.bat" "disk_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="2" (call :RUN_TOOL "03-Disk-and-Storage\disk_health_info.bat" "disk_health_info.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="02" (call :RUN_TOOL "03-Disk-and-Storage\disk_health_info.bat" "disk_health_info.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="3" (call :RUN_TOOL "03-Disk-and-Storage\disk_space_check.bat" "disk_space_check.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="03" (call :RUN_TOOL "03-Disk-and-Storage\disk_space_check.bat" "disk_space_check.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="4" (call :RUN_TOOL "03-Disk-and-Storage\chkdsk_scan.bat" "chkdsk_scan.bat" "1" & goto :CAT_03)
if "%TCHOICE%"=="04" (call :RUN_TOOL "03-Disk-and-Storage\chkdsk_scan.bat" "chkdsk_scan.bat" "1" & goto :CAT_03)
if "%TCHOICE%"=="5" (call :RUN_TOOL "03-Disk-and-Storage\temporary_files_cleanup.bat" "temporary_files_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="05" (call :RUN_TOOL "03-Disk-and-Storage\temporary_files_cleanup.bat" "temporary_files_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="6" (call :RUN_TOOL "03-Disk-and-Storage\recycle_bin_cleanup.bat" "recycle_bin_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="06" (call :RUN_TOOL "03-Disk-and-Storage\recycle_bin_cleanup.bat" "recycle_bin_cleanup.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="7" (call :RUN_TOOL "03-Disk-and-Storage\storage_report.bat" "storage_report.bat" "0" & goto :CAT_03)
if "%TCHOICE%"=="07" (call :RUN_TOOL "03-Disk-and-Storage\storage_report.bat" "storage_report.bat" "0" & goto :CAT_03)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_03

:CAT_04
color 0B
title 04 - System Maintenance - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 04 : System Maintenance
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] sfc_scan.bat [ADMIN]
echo        Scans and repairs protected Windows system files. Requires Administrator.
echo   [02] dism_health_check.bat [ADMIN]
echo        Checks Windows image health using DISM /CheckHealth and /ScanHealth.
echo   [03] dism_restore_health.bat [ADMIN]
echo        Repairs the Windows component store using DISM /RestoreHealth.
echo   [04] windows_update_check.bat
echo        Checks Windows Update services, reboot-required state, and recent update events.
echo   [05] restart_computer.bat
echo        Schedules a safe interactive computer restart with user confirmation. Never automatic.
echo   [06] shutdown_computer.bat
echo        Schedules a safe interactive computer shutdown with user confirmation. Never automatic.
echo   [07] event_log_export.bat
echo        Exports System, Application, Setup, and Security (if Admin) event logs to Logs folder.
echo   [08] services_status.bat
echo        Displays key IT support services and all currently running Windows services.
echo   [09] maintenance_report.bat
echo        Generates a maintenance report covering services, boot time, pending reboot, and recent errors.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "04-System-Maintenance\sfc_scan.bat" "sfc_scan.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="01" (call :RUN_TOOL "04-System-Maintenance\sfc_scan.bat" "sfc_scan.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="2" (call :RUN_TOOL "04-System-Maintenance\dism_health_check.bat" "dism_health_check.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="02" (call :RUN_TOOL "04-System-Maintenance\dism_health_check.bat" "dism_health_check.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="3" (call :RUN_TOOL "04-System-Maintenance\dism_restore_health.bat" "dism_restore_health.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="03" (call :RUN_TOOL "04-System-Maintenance\dism_restore_health.bat" "dism_restore_health.bat" "1" & goto :CAT_04)
if "%TCHOICE%"=="4" (call :RUN_TOOL "04-System-Maintenance\windows_update_check.bat" "windows_update_check.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="04" (call :RUN_TOOL "04-System-Maintenance\windows_update_check.bat" "windows_update_check.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="5" (call :RUN_TOOL "04-System-Maintenance\restart_computer.bat" "restart_computer.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="05" (call :RUN_TOOL "04-System-Maintenance\restart_computer.bat" "restart_computer.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="6" (call :RUN_TOOL "04-System-Maintenance\shutdown_computer.bat" "shutdown_computer.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="06" (call :RUN_TOOL "04-System-Maintenance\shutdown_computer.bat" "shutdown_computer.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="7" (call :RUN_TOOL "04-System-Maintenance\event_log_export.bat" "event_log_export.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="07" (call :RUN_TOOL "04-System-Maintenance\event_log_export.bat" "event_log_export.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="8" (call :RUN_TOOL "04-System-Maintenance\services_status.bat" "services_status.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="08" (call :RUN_TOOL "04-System-Maintenance\services_status.bat" "services_status.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="9" (call :RUN_TOOL "04-System-Maintenance\maintenance_report.bat" "maintenance_report.bat" "0" & goto :CAT_04)
if "%TCHOICE%"=="09" (call :RUN_TOOL "04-System-Maintenance\maintenance_report.bat" "maintenance_report.bat" "0" & goto :CAT_04)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_04

:CAT_05
color 0B
title 05 - Software and Applications - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 05 : Software and Applications
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] installed_software.bat
echo        Lists installed desktop applications from HKLM, WOW6432Node, and HKCU Uninstall keys.
echo   [02] installed_updates.bat
echo        Displays installed hotfixes/KBs via systeminfo and DISM packages (when Admin).
echo   [03] default_apps.bat
echo        Shows default HTTP/HTTPS/mailto handlers and common file associations.
echo   [04] application_processes.bat
echo        Displays all running processes, PIDs, session names, and memory usage.
echo   [05] startup_programs.bat
echo        Lists Run/RunOnce registry entries and Startup folder contents.
echo   [06] software_inventory.bat
echo        Exports a consolidated inventory of installed software, hotfixes, and startup items.
echo   [07] application_troubleshooting.bat
echo        Checks recent application crashes (Error 1000/1002), hangs, and Windows Installer status.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "05-Software-and-Applications\installed_software.bat" "installed_software.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="01" (call :RUN_TOOL "05-Software-and-Applications\installed_software.bat" "installed_software.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="2" (call :RUN_TOOL "05-Software-and-Applications\installed_updates.bat" "installed_updates.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="02" (call :RUN_TOOL "05-Software-and-Applications\installed_updates.bat" "installed_updates.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="3" (call :RUN_TOOL "05-Software-and-Applications\default_apps.bat" "default_apps.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="03" (call :RUN_TOOL "05-Software-and-Applications\default_apps.bat" "default_apps.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="4" (call :RUN_TOOL "05-Software-and-Applications\application_processes.bat" "application_processes.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="04" (call :RUN_TOOL "05-Software-and-Applications\application_processes.bat" "application_processes.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="5" (call :RUN_TOOL "05-Software-and-Applications\startup_programs.bat" "startup_programs.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="05" (call :RUN_TOOL "05-Software-and-Applications\startup_programs.bat" "startup_programs.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="6" (call :RUN_TOOL "05-Software-and-Applications\software_inventory.bat" "software_inventory.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="06" (call :RUN_TOOL "05-Software-and-Applications\software_inventory.bat" "software_inventory.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="7" (call :RUN_TOOL "05-Software-and-Applications\application_troubleshooting.bat" "application_troubleshooting.bat" "0" & goto :CAT_05)
if "%TCHOICE%"=="07" (call :RUN_TOOL "05-Software-and-Applications\application_troubleshooting.bat" "application_troubleshooting.bat" "0" & goto :CAT_05)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_05

:CAT_06
color 0B
title 06 - User and Account Management - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 06 : User and Account Management
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] current_user.bat
echo        Displays current username, domain, SID, and group memberships.
echo   [02] local_users_list.bat
echo        Lists local user accounts using net user (read-only).
echo   [03] local_groups_list.bat
echo        Lists local security groups and Administrators group membership.
echo   [04] user_profile_info.bat
echo        Displays current profile folder paths and registered profile list keys.
echo   [05] logged_in_users.bat
echo        Shows active interactive/RDP sessions using quser and query session.
echo   [06] domain_information.bat
echo        Displays domain/workgroup membership, logon server, and workstation configuration.
echo   [07] user_account_report.bat
echo        Generates a consolidated report of current user, local accounts, groups, and sessions.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "06-User-and-Account-Management\current_user.bat" "current_user.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="01" (call :RUN_TOOL "06-User-and-Account-Management\current_user.bat" "current_user.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="2" (call :RUN_TOOL "06-User-and-Account-Management\local_users_list.bat" "local_users_list.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="02" (call :RUN_TOOL "06-User-and-Account-Management\local_users_list.bat" "local_users_list.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="3" (call :RUN_TOOL "06-User-and-Account-Management\local_groups_list.bat" "local_groups_list.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="03" (call :RUN_TOOL "06-User-and-Account-Management\local_groups_list.bat" "local_groups_list.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="4" (call :RUN_TOOL "06-User-and-Account-Management\user_profile_info.bat" "user_profile_info.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="04" (call :RUN_TOOL "06-User-and-Account-Management\user_profile_info.bat" "user_profile_info.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="5" (call :RUN_TOOL "06-User-and-Account-Management\logged_in_users.bat" "logged_in_users.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="05" (call :RUN_TOOL "06-User-and-Account-Management\logged_in_users.bat" "logged_in_users.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="6" (call :RUN_TOOL "06-User-and-Account-Management\domain_information.bat" "domain_information.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="06" (call :RUN_TOOL "06-User-and-Account-Management\domain_information.bat" "domain_information.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="7" (call :RUN_TOOL "06-User-and-Account-Management\user_account_report.bat" "user_account_report.bat" "0" & goto :CAT_06)
if "%TCHOICE%"=="07" (call :RUN_TOOL "06-User-and-Account-Management\user_account_report.bat" "user_account_report.bat" "0" & goto :CAT_06)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_06

:CAT_07
color 0B
title 07 - Printer and Peripheral - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 07 : Printer and Peripheral
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] printer_list.bat
echo        Lists installed printers from registry, PnP printer devices, and shared printers.
echo   [02] printer_status.bat
echo        Checks Print Spooler service state, default printer, and installed printer devices.
echo   [03] printer_spooler_restart.bat [ADMIN]
echo        Safely stops and restarts the Windows Print Spooler service (Admin required).
echo   [04] printer_queue_check.bat
echo        Inspects Print Spooler service and queued spool files (requires Admin for spool folder).
echo   [05] usb_device_list.bat
echo        Enumerates connected USB controllers, hubs, and USB devices via pnputil.
echo   [06] device_manager.bat
echo        Launches Windows Device Manager (devmgmt.msc) and logs devices with problem codes.
echo   [07] peripheral_report.bat
echo        Generates a complete report of printers, spooler status, USB devices, and problem devices.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_list.bat" "printer_list.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="01" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_list.bat" "printer_list.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="2" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_status.bat" "printer_status.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="02" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_status.bat" "printer_status.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="3" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_spooler_restart.bat" "printer_spooler_restart.bat" "1" & goto :CAT_07)
if "%TCHOICE%"=="03" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_spooler_restart.bat" "printer_spooler_restart.bat" "1" & goto :CAT_07)
if "%TCHOICE%"=="4" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_queue_check.bat" "printer_queue_check.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="04" (call :RUN_TOOL "07-Printer-and-Peripheral\printer_queue_check.bat" "printer_queue_check.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="5" (call :RUN_TOOL "07-Printer-and-Peripheral\usb_device_list.bat" "usb_device_list.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="05" (call :RUN_TOOL "07-Printer-and-Peripheral\usb_device_list.bat" "usb_device_list.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="6" (call :RUN_TOOL "07-Printer-and-Peripheral\device_manager.bat" "device_manager.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="06" (call :RUN_TOOL "07-Printer-and-Peripheral\device_manager.bat" "device_manager.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="7" (call :RUN_TOOL "07-Printer-and-Peripheral\peripheral_report.bat" "peripheral_report.bat" "0" & goto :CAT_07)
if "%TCHOICE%"=="07" (call :RUN_TOOL "07-Printer-and-Peripheral\peripheral_report.bat" "peripheral_report.bat" "0" & goto :CAT_07)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_07

:CAT_08
color 0B
title 08 - Security and Antivirus - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 08 : Security and Antivirus
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] defender_status.bat
echo        Checks Defender services, Real-Time Protection state, and signature versions (read-only).
echo   [02] defender_quick_scan.bat
echo        Runs a Microsoft Defender quick scan using built-in MpCmdRun.exe after confirmation.
echo   [03] firewall_status.bat
echo        Displays Windows Defender Firewall profile states and service status (read-only).
echo   [04] bitlocker_status.bat [ADMIN]
echo        Checks BitLocker volume encryption status via manage-bde (Admin required).
echo   [05] windows_security_status.bat
echo        Checks Defender, Firewall, UAC, SmartScreen, and Secure Boot status (read-only).
echo   [06] pending_reboot_check.bat
echo        Checks standard Windows registry indicators to see if a reboot is pending.
echo   [07] security_report.bat
echo        Generates a consolidated security posture report (read-only, no secrets extracted).
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "08-Security-and-Antivirus\defender_status.bat" "defender_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="01" (call :RUN_TOOL "08-Security-and-Antivirus\defender_status.bat" "defender_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="2" (call :RUN_TOOL "08-Security-and-Antivirus\defender_quick_scan.bat" "defender_quick_scan.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="02" (call :RUN_TOOL "08-Security-and-Antivirus\defender_quick_scan.bat" "defender_quick_scan.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="3" (call :RUN_TOOL "08-Security-and-Antivirus\firewall_status.bat" "firewall_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="03" (call :RUN_TOOL "08-Security-and-Antivirus\firewall_status.bat" "firewall_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="4" (call :RUN_TOOL "08-Security-and-Antivirus\bitlocker_status.bat" "bitlocker_status.bat" "1" & goto :CAT_08)
if "%TCHOICE%"=="04" (call :RUN_TOOL "08-Security-and-Antivirus\bitlocker_status.bat" "bitlocker_status.bat" "1" & goto :CAT_08)
if "%TCHOICE%"=="5" (call :RUN_TOOL "08-Security-and-Antivirus\windows_security_status.bat" "windows_security_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="05" (call :RUN_TOOL "08-Security-and-Antivirus\windows_security_status.bat" "windows_security_status.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="6" (call :RUN_TOOL "08-Security-and-Antivirus\pending_reboot_check.bat" "pending_reboot_check.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="06" (call :RUN_TOOL "08-Security-and-Antivirus\pending_reboot_check.bat" "pending_reboot_check.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="7" (call :RUN_TOOL "08-Security-and-Antivirus\security_report.bat" "security_report.bat" "0" & goto :CAT_08)
if "%TCHOICE%"=="07" (call :RUN_TOOL "08-Security-and-Antivirus\security_report.bat" "security_report.bat" "0" & goto :CAT_08)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_08

:CAT_09
color 0B
title 09 - Remote Support - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 09 : Remote Support
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] remote_desktop_status.bat
echo        Checks RDP enabled flag, NLA, TermService state, and listening port (read-only).
echo   [02] remote_assistance.bat
echo        Checks Remote Assistance status and optionally launches built-in msra.exe.
echo   [03] computer_reachability.bat
echo        Tests DNS resolution, ICMP ping, and ARP entry for a target remote workstation.
echo   [04] hostname_lookup.bat
echo        Resolves an IP address or computer name using nslookup and ping -a.
echo   [05] remote_support_checklist.bat
echo        Collects key identity, IP, uptime, disk, and RDP readiness data for a remote support call.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "09-Remote-Support\remote_desktop_status.bat" "remote_desktop_status.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="01" (call :RUN_TOOL "09-Remote-Support\remote_desktop_status.bat" "remote_desktop_status.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="2" (call :RUN_TOOL "09-Remote-Support\remote_assistance.bat" "remote_assistance.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="02" (call :RUN_TOOL "09-Remote-Support\remote_assistance.bat" "remote_assistance.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="3" (call :RUN_TOOL "09-Remote-Support\computer_reachability.bat" "computer_reachability.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="03" (call :RUN_TOOL "09-Remote-Support\computer_reachability.bat" "computer_reachability.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="4" (call :RUN_TOOL "09-Remote-Support\hostname_lookup.bat" "hostname_lookup.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="04" (call :RUN_TOOL "09-Remote-Support\hostname_lookup.bat" "hostname_lookup.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="5" (call :RUN_TOOL "09-Remote-Support\remote_support_checklist.bat" "remote_support_checklist.bat" "0" & goto :CAT_09)
if "%TCHOICE%"=="05" (call :RUN_TOOL "09-Remote-Support\remote_support_checklist.bat" "remote_support_checklist.bat" "0" & goto :CAT_09)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_09

:CAT_10
color 0B
title 10 - Logs and Reports - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 10 : Logs and Reports
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] collect_system_logs.bat
echo        Collects systeminfo, services, drivers, processes, and recent critical event logs.
echo   [02] collect_network_logs.bat
echo        Collects ipconfig, DNS, adapters, routes, ARP, Wi-Fi, and netstat into one log file.
echo   [03] generate_full_report.bat
echo        Creates a comprehensive multi-category IT support diagnostic bundle in Logs folder.
echo   [04] open_log_folder.bat
echo        Opens the Logs directory in Windows File Explorer.
echo   [05] report_summary.bat
echo        Lists all logs and reports saved in the Toolkit Logs directory.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "10-Logs-and-Reports\collect_system_logs.bat" "collect_system_logs.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="01" (call :RUN_TOOL "10-Logs-and-Reports\collect_system_logs.bat" "collect_system_logs.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="2" (call :RUN_TOOL "10-Logs-and-Reports\collect_network_logs.bat" "collect_network_logs.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="02" (call :RUN_TOOL "10-Logs-and-Reports\collect_network_logs.bat" "collect_network_logs.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="3" (call :RUN_TOOL "10-Logs-and-Reports\generate_full_report.bat" "generate_full_report.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="03" (call :RUN_TOOL "10-Logs-and-Reports\generate_full_report.bat" "generate_full_report.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="4" (call :RUN_TOOL "10-Logs-and-Reports\open_log_folder.bat" "open_log_folder.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="04" (call :RUN_TOOL "10-Logs-and-Reports\open_log_folder.bat" "open_log_folder.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="5" (call :RUN_TOOL "10-Logs-and-Reports\report_summary.bat" "report_summary.bat" "0" & goto :CAT_10)
if "%TCHOICE%"=="05" (call :RUN_TOOL "10-Logs-and-Reports\report_summary.bat" "report_summary.bat" "0" & goto :CAT_10)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_10

:CAT_11
color 0B
title 11 - Hardware Diagnostics - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 11 : Hardware Diagnostics
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] cpu_information.bat
echo        Displays CPU model, vendor, architecture, logical processor count, and speed from Registry.
echo   [02] cpu_utilization.bat
echo        Samples live total CPU usage using built-in typeperf performance counters.
echo   [03] ram_utilization.bat
echo        Displays total vs available memory, committed bytes, and high-memory processes.
echo   [04] battery_health.bat
echo        Generates an XML battery report using powercfg on laptops (handles desktops gracefully).
echo   [05] monitor_information.bat
echo        Enumerates connected displays/monitors via pnputil and DISPLAY registry keys.
echo   [06] graphics_information.bat
echo        Displays connected display adapters, driver versions, and dates.
echo   [07] audio_devices.bat
echo        Lists connected audio endpoints, media drivers, and Windows Audio service state.
echo   [08] driver_inventory.bat
echo        Lists all loaded/installed Windows drivers using driverquery.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "11-Hardware-Diagnostics\cpu_information.bat" "cpu_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="01" (call :RUN_TOOL "11-Hardware-Diagnostics\cpu_information.bat" "cpu_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="2" (call :RUN_TOOL "11-Hardware-Diagnostics\cpu_utilization.bat" "cpu_utilization.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="02" (call :RUN_TOOL "11-Hardware-Diagnostics\cpu_utilization.bat" "cpu_utilization.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="3" (call :RUN_TOOL "11-Hardware-Diagnostics\ram_utilization.bat" "ram_utilization.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="03" (call :RUN_TOOL "11-Hardware-Diagnostics\ram_utilization.bat" "ram_utilization.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="4" (call :RUN_TOOL "11-Hardware-Diagnostics\battery_health.bat" "battery_health.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="04" (call :RUN_TOOL "11-Hardware-Diagnostics\battery_health.bat" "battery_health.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="5" (call :RUN_TOOL "11-Hardware-Diagnostics\monitor_information.bat" "monitor_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="05" (call :RUN_TOOL "11-Hardware-Diagnostics\monitor_information.bat" "monitor_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="6" (call :RUN_TOOL "11-Hardware-Diagnostics\graphics_information.bat" "graphics_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="06" (call :RUN_TOOL "11-Hardware-Diagnostics\graphics_information.bat" "graphics_information.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="7" (call :RUN_TOOL "11-Hardware-Diagnostics\audio_devices.bat" "audio_devices.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="07" (call :RUN_TOOL "11-Hardware-Diagnostics\audio_devices.bat" "audio_devices.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="8" (call :RUN_TOOL "11-Hardware-Diagnostics\driver_inventory.bat" "driver_inventory.bat" "0" & goto :CAT_11)
if "%TCHOICE%"=="08" (call :RUN_TOOL "11-Hardware-Diagnostics\driver_inventory.bat" "driver_inventory.bat" "0" & goto :CAT_11)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_11

:CAT_12
color 0B
title 12 - Windows Troubleshooting - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 12 : Windows Troubleshooting
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] activation_status.bat
echo        Checks SPP service and activation events without VBScript or product key extraction.
echo   [02] crash_dump_check.bat
echo        Checks MEMORY.DMP, Minidump folder, CrashControl config, and recent BugCheck events.
echo   [03] reliability_monitor.bat
echo        Launches built-in Windows Reliability Monitor (perfmon /rel).
echo   [04] task_scheduler.bat
echo        Lists scheduled tasks summary and opens Task Scheduler (taskschd.msc).
echo   [05] computer_management.bat
echo        Launches Windows Computer Management console (compmgmt.msc).
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "12-Windows-Troubleshooting\activation_status.bat" "activation_status.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="01" (call :RUN_TOOL "12-Windows-Troubleshooting\activation_status.bat" "activation_status.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="2" (call :RUN_TOOL "12-Windows-Troubleshooting\crash_dump_check.bat" "crash_dump_check.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="02" (call :RUN_TOOL "12-Windows-Troubleshooting\crash_dump_check.bat" "crash_dump_check.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="3" (call :RUN_TOOL "12-Windows-Troubleshooting\reliability_monitor.bat" "reliability_monitor.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="03" (call :RUN_TOOL "12-Windows-Troubleshooting\reliability_monitor.bat" "reliability_monitor.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="4" (call :RUN_TOOL "12-Windows-Troubleshooting\task_scheduler.bat" "task_scheduler.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="04" (call :RUN_TOOL "12-Windows-Troubleshooting\task_scheduler.bat" "task_scheduler.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="5" (call :RUN_TOOL "12-Windows-Troubleshooting\computer_management.bat" "computer_management.bat" "0" & goto :CAT_12)
if "%TCHOICE%"=="05" (call :RUN_TOOL "12-Windows-Troubleshooting\computer_management.bat" "computer_management.bat" "0" & goto :CAT_12)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_12

:CAT_13
color 0B
title 13 - Active Directory - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 13 : Active Directory
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] domain_controller.bat
echo        Discovers the logon server and active domain controller using nltest (handles workgroup).
echo   [02] group_policy_result.bat
echo        Displays applied Group Policy Objects for the current user and computer.
echo   [03] group_policy_update.bat
echo        Refreshes local and domain Group Policy settings after user confirmation.
echo   [04] domain_connectivity.bat
echo        Tests AD DNS discovery, Netlogon service, and domain controller reachability.
echo   [05] computer_trust_check.bat
echo        Verifies the Active Directory secure channel using nltest /sc_verify (read-only).
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "13-Active-Directory\domain_controller.bat" "domain_controller.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="01" (call :RUN_TOOL "13-Active-Directory\domain_controller.bat" "domain_controller.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="2" (call :RUN_TOOL "13-Active-Directory\group_policy_result.bat" "group_policy_result.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="02" (call :RUN_TOOL "13-Active-Directory\group_policy_result.bat" "group_policy_result.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="3" (call :RUN_TOOL "13-Active-Directory\group_policy_update.bat" "group_policy_update.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="03" (call :RUN_TOOL "13-Active-Directory\group_policy_update.bat" "group_policy_update.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="4" (call :RUN_TOOL "13-Active-Directory\domain_connectivity.bat" "domain_connectivity.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="04" (call :RUN_TOOL "13-Active-Directory\domain_connectivity.bat" "domain_connectivity.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="5" (call :RUN_TOOL "13-Active-Directory\computer_trust_check.bat" "computer_trust_check.bat" "0" & goto :CAT_13)
if "%TCHOICE%"=="05" (call :RUN_TOOL "13-Active-Directory\computer_trust_check.bat" "computer_trust_check.bat" "0" & goto :CAT_13)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_13

:CAT_14
color 0B
title 14 - Microsoft 365 - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 14 : Microsoft 365
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] outlook_status.bat
echo        Checks Outlook running state, installed executable path, profiles, and OST/PST sizes.
echo   [02] office_information.bat
echo        Displays Click-to-Run Office version, channel, platform, and installed product IDs.
echo   [03] teams_status.bat
echo        Checks New Teams and Classic Teams processes, installation folders, and cache locations.
echo   [04] onedrive_status.bat
echo        Checks OneDrive running process, version, and sync folder configuration.
echo   [05] office_settings.bat
echo        Checks Office update settings, policy keys, and Outlook add-ins.
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "14-Microsoft-365\outlook_status.bat" "outlook_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="01" (call :RUN_TOOL "14-Microsoft-365\outlook_status.bat" "outlook_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="2" (call :RUN_TOOL "14-Microsoft-365\office_information.bat" "office_information.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="02" (call :RUN_TOOL "14-Microsoft-365\office_information.bat" "office_information.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="3" (call :RUN_TOOL "14-Microsoft-365\teams_status.bat" "teams_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="03" (call :RUN_TOOL "14-Microsoft-365\teams_status.bat" "teams_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="4" (call :RUN_TOOL "14-Microsoft-365\onedrive_status.bat" "onedrive_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="04" (call :RUN_TOOL "14-Microsoft-365\onedrive_status.bat" "onedrive_status.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="5" (call :RUN_TOOL "14-Microsoft-365\office_settings.bat" "office_settings.bat" "0" & goto :CAT_14)
if "%TCHOICE%"=="05" (call :RUN_TOOL "14-Microsoft-365\office_settings.bat" "office_settings.bat" "0" & goto :CAT_14)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_14

:CAT_15
color 0B
title 15 - Helpdesk Tools - IT Support Toolkit
cls
echo ================================================================================
echo   CATEGORY 15 : Helpdesk Tools
echo   Privileges : [%ADMIN_STATUS%]    Computer: %COMPUTERNAME%
echo   Last Status: %LAST_STATUS%
echo ================================================================================
echo.
echo   [01] copy_computer_details.bat
echo        Collects key workstation specs and copies them directly to the clipboard via clip.exe.
echo   [02] incident_report.bat
echo        Captures ticket metadata interactively plus system snapshot into a formatted report.
echo   [03] asset_report.bat
echo        Generates an asset inventory report (model, BIOS, CPU, RAM, OS, IP/MAC, disks).
echo   [04] open_control_panel.bat
echo        Launches the classic Windows Control Panel (control.exe).
echo   [05] open_settings.bat
echo        Launches Windows Settings (ms-settings:).
echo   [06] open_event_viewer.bat
echo        Launches Windows Event Viewer (eventvwr.msc).
echo   [07] open_services.bat
echo        Launches Windows Services Management Console (services.msc).
echo   [08] open_remote_desktop.bat
echo        Launches Microsoft Remote Desktop Client (mstsc.exe).
echo.
echo   [B] Back to Main Menu        [S] Search Utilities        [X] Exit
echo ================================================================================
set "TCHOICE="
set /p "TCHOICE=Select utility number (or B/S/X): "
if /i "%TCHOICE%"=="B" goto :MAIN_MENU
if /i "%TCHOICE%"=="S" goto :SEARCH
if /i "%TCHOICE%"=="X" goto :EXIT_APP
if "%TCHOICE%"=="1" (call :RUN_TOOL "15-Helpdesk-Tools\copy_computer_details.bat" "copy_computer_details.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="01" (call :RUN_TOOL "15-Helpdesk-Tools\copy_computer_details.bat" "copy_computer_details.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="2" (call :RUN_TOOL "15-Helpdesk-Tools\incident_report.bat" "incident_report.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="02" (call :RUN_TOOL "15-Helpdesk-Tools\incident_report.bat" "incident_report.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="3" (call :RUN_TOOL "15-Helpdesk-Tools\asset_report.bat" "asset_report.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="03" (call :RUN_TOOL "15-Helpdesk-Tools\asset_report.bat" "asset_report.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="4" (call :RUN_TOOL "15-Helpdesk-Tools\open_control_panel.bat" "open_control_panel.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="04" (call :RUN_TOOL "15-Helpdesk-Tools\open_control_panel.bat" "open_control_panel.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="5" (call :RUN_TOOL "15-Helpdesk-Tools\open_settings.bat" "open_settings.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="05" (call :RUN_TOOL "15-Helpdesk-Tools\open_settings.bat" "open_settings.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="6" (call :RUN_TOOL "15-Helpdesk-Tools\open_event_viewer.bat" "open_event_viewer.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="06" (call :RUN_TOOL "15-Helpdesk-Tools\open_event_viewer.bat" "open_event_viewer.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="7" (call :RUN_TOOL "15-Helpdesk-Tools\open_services.bat" "open_services.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="07" (call :RUN_TOOL "15-Helpdesk-Tools\open_services.bat" "open_services.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="8" (call :RUN_TOOL "15-Helpdesk-Tools\open_remote_desktop.bat" "open_remote_desktop.bat" "0" & goto :CAT_15)
if "%TCHOICE%"=="08" (call :RUN_TOOL "15-Helpdesk-Tools\open_remote_desktop.bat" "open_remote_desktop.bat" "0" & goto :CAT_15)
echo.
echo [ERROR] Invalid selection. Please enter a listed tool number, B, S, or X.
timeout /t 2 >nul 2>&1
goto :CAT_15

:EXIT_APP
color 07
cls
echo Thank you for using the Windows IT Support Toolkit.
exit /b 0
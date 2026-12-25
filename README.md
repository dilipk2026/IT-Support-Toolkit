<div align="center">

<!-- 3D ANIMATED HOLOGRAPHIC LOGO -->
<img src="./assets/logo-3d.svg" alt="Windows IT Support Toolkit — 3D animated holographic cube logo with spinning gyroscope rings and neon glow" width="72%" />

<br/>

<!-- HERO BANNER (3D Animated Logo + Typing Subtitle + Cyber Grid) -->
<img src="./assets/hero-banner.svg" alt="Windows IT Support Toolkit — 3D animated futuristic hero banner featuring a floating isometric terminal shield cube, glowing gradients, and typing tagline" width="100%" />

<br/><br/>

<!-- STATUS & METADATA BADGES -->
<p align="center">
  <img src="https://img.shields.io/badge/Version-v1.0.0-00F5FF?style=for-the-badge&amp;labelColor=0B0D22" alt="Version v1.0.0" />
  <img src="https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-2563EB?style=for-the-badge&amp;logo=windows&amp;logoColor=00F5FF&amp;labelColor=0B0D22" alt="Platform Windows 10 and 11" />
  <img src="https://img.shields.io/badge/Engine-100%25%20Pure%20Batch%20(.bat)-7C3AED?style=for-the-badge&amp;logo=gnubash&amp;logoColor=FFFFFF&amp;labelColor=0B0D22" alt="100% Pure Batch (.bat)" />
  <img src="https://img.shields.io/badge/Modules-15%20Categories-0EA5E9?style=for-the-badge&amp;labelColor=0B0D22" alt="15 Categories" />
  <img src="https://img.shields.io/badge/Scripts-112%20BAT%20Files-A855F7?style=for-the-badge&amp;labelColor=0B0D22" alt="112 BAT Files" />
  <img src="https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge&amp;labelColor=0B0D22" alt="MIT License" />
</p>

<!--
  LIVE GITHUB REPO BADGES (Uncomment and replace YOUR_USERNAME/YOUR_REPO after publishing):
  <p align="center">
    <a href="https://github.com/YOUR_USERNAME/YOUR_REPO/stargazers"><img src="https://img.shields.io/github/stars/YOUR_USERNAME/YOUR_REPO?style=for-the-badge&color=00F5FF&labelColor=0B0D22" alt="GitHub Stars" /></a>
    <a href="https://github.com/YOUR_USERNAME/YOUR_REPO/network/members"><img src="https://img.shields.io/github/forks/YOUR_USERNAME/YOUR_REPO?style=for-the-badge&color=A855F7&labelColor=0B0D22" alt="GitHub Forks" /></a>
    <a href="https://github.com/YOUR_USERNAME/YOUR_REPO/issues"><img src="https://img.shields.io/github/issues/YOUR_USERNAME/YOUR_REPO?style=for-the-badge&color=38BDF8&labelColor=0B0D22" alt="GitHub Issues" /></a>
  </p>
-->

<!-- QUICK NAVIGATION BAR -->
<p align="center">
  <a href="#-about-the-project"><strong>About</strong></a> &nbsp;•&nbsp;
  <a href="#-key-features"><strong>Features</strong></a> &nbsp;•&nbsp;
  <a href="#-technology-stack"><strong>Tech Stack</strong></a> &nbsp;•&nbsp;
  <a href="#-graphical-interface-preview"><strong>Interface</strong></a> &nbsp;•&nbsp;
  <a href="#-installation--quick-start"><strong>Setup</strong></a> &nbsp;•&nbsp;
  <a href="#-project-architecture"><strong>Architecture</strong></a> &nbsp;•&nbsp;
  <a href="#-utility-catalog-110-tools"><strong>Catalog</strong></a> &nbsp;•&nbsp;
  <a href="#-statistics--metrics"><strong>Stats</strong></a> &nbsp;•&nbsp;
  <a href="./CHANGELOG.md"><strong>Changelog</strong></a>
</p>

<br/>

<img src="./assets/divider-neon.svg" alt="Glowing neon cyan and purple separator line" width="100%" />

</div>

## ✨ About the Project

**Windows IT Support Toolkit** is a portable, enterprise-grade command-line suite engineered exclusively with **Windows Batch scripting (`.bat`)** and built-in **System32** utilities. Designed for **L1 Helpdesk**, **L2 Desktop Support**, and **L3 Systems Engineers**, it turns repetitive diagnostics, repair workflows, and escalation bundles into a cohesive, safe, menu-driven experience.

<div align="center">
  <img src="./assets/about-cards.svg" alt="Three glassmorphism overview cards highlighting 100% Pure Batch, Zero-Trust Safety, and Portable Audit-Ready design" width="100%" />
</div>

### 🎯 Core Objectives & Support Tier Coverage

| Support Tier | Primary Mission | Recommended Starting Modules |
| :--- | :--- | :--- |
| **L1 • Helpdesk** | Fast first-call triage & ticket documentation | `01 System Info`, `02 Network`, `07 Printers`, `09 Remote`, `15 Helpdesk Tools` |
| **L2 • Desktop Support** | Root-cause repair, cleanup & app troubleshooting | `03 Storage`, `04 Maintenance`, `05 Software`, `11 Hardware`, `14 Microsoft 365` |
| **L3 • Systems / Escalation** | Deep OS forensics, security posture & AD diagnostics | `04 Event Export`, `08 Security & BitLocker`, `10 Full Reports`, `12 Crash Dumps`, `13 Active Directory` |

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 🚀 Key Features

<div align="center">
  <img src="./assets/features-grid.svg" alt="3D futuristic feature grid showcasing Interactive CMD GUI, 110 Standalone Tools, Automatic Logging, Safe Elevation Gates, Input Validation, and Windows 10 and 11 readiness" width="100%" />
</div>

<br/>

| Security & Engineering Guarantee | Implementation |
| :--- | :--- |
| **No Credential / Secret Harvesting** | `wifi_profiles_list.bat` never uses `key=clear`; `activation_status.bat` never reads product keys; `bitlocker_status.bat` never exports recovery keys. |
| **No Protection Disabling** | Read-only checks for Microsoft Defender, Windows Firewall, SmartScreen, and UAC. |
| **Confirmed Destructive Actions** | Cleanup, `chkdsk /f`, `dism /RestoreHealth`, `ipconfig /release`, restart, and shutdown require explicit `YES` confirmation. |
| **No Hidden Background Execution** | Zero silent daemons, zero scheduled tasks, zero auto-elevation — always transparent. |
| **Pure ASCII + CRLF Reliability** | Zero UTF-8 BOM, zero LF-only `goto` seek bugs, safe across Windows codepages and locales. |

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 🛠️ Technology Stack

Every executable inside the toolkit relies **100% on native Windows components** — zero external runtimes, zero downloads, and full compatibility with hardened corporate endpoints where PowerShell or VBScript are restricted.

<div align="center">
  <img src="./assets/tech-stack.svg" alt="Animated technology stack showcase grouped into Core Engine, Diagnostics, Network and AD, and Security and Ops" width="100%" />
</div>

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 🖥️ Graphical Interface Preview

Launch **`IT-Support-GUI.bat`** for a responsive, color-coded, 3D-structured command console with live elevation detection, OS version reporting, keyword search across all 110 tools, and real-time exit-code tracking.

<div align="center">
  <img src="./assets/gui-showcase-3d.svg" alt="Premium 3D graphical UI dashboard preview featuring live telemetry sparklines, glowing sidebar navigation, scanning terminal menu, and floating success toast" width="100%" />
  <br/><br/>
  <img src="./assets/gui-preview.svg" alt="3D perspective triple-window preview displaying IT-Support-GUI.bat main menu, Search Utilities window, and live ping_test.bat execution with log confirmation" width="100%" />
</div>

<div align="center">

| Shortcut | Action | Description |
| :---: | :--- | :--- |
| <kbd>01</kbd>–<kbd>15</kbd> | Open Category | Enter any category submenu (accepts `1` or `01`). |
| <kbd>S</kbd> | Search Utilities | Live keyword search across all 110 tool names & descriptions. |
| <kbd>R</kbd> | Full Diagnostic Report | Runs 13-section diagnostic bundle (`generate_full_report.bat`). |
| <kbd>L</kbd> | Open Logs Folder | Opens `Logs\` in Windows File Explorer. |
| <kbd>A</kbd> | Refresh Status | Re-checks Administrator elevation and Windows build info. |
| <kbd>H</kbd> | L1/L2/L3 Quick Guide | Displays tier-based workflow tips inside the terminal. |
| <kbd>B</kbd> / <kbd>X</kbd> | Back / Exit | Returns to Main Menu or exits cleanly (`color 07`). |

</div>

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## ⚡ Installation & Quick Start

No installer, no package manager, and no registry changes required.

```bat
:: 1. Clone the repository (or copy the folder onto a USB drive)
git clone https://github.com/YOUR_USERNAME/IT-Support-Toolkit.git
cd IT-Support-Toolkit

:: 2. Launch the quick menu wrapper
IT-Support-Toolkit.bat

:: 3. Or launch the full 15-category GUI directly
IT-Support-GUI.bat
```

### Running Standalone Utilities & Automation Mode

```bat
:: Run any utility directly from CMD
02-Network-Troubleshooting\ip_configuration.bat

:: Pass /nopause to skip the final "Press any key" prompt
02-Network-Troubleshooting\dns_flush.bat /nopause

:: Generate a full 13-section diagnostic report silently
10-Logs-and-Reports\generate_full_report.bat /nopause
```

> **Administrator Elevation:** Right-click `IT-Support-Toolkit.bat` or `IT-Support-GUI.bat` and select **Run as administrator** to unlock elevated utilities (`ip_release`, `ip_renew`, `chkdsk_scan`, `sfc_scan`, `dism_health_check`, `dism_restore_health`, `printer_spooler_restart`, `bitlocker_status`, and enhanced sections in storage/event/security reports). The toolkit **never** elevates silently.

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 🏗️ Project Architecture

Every action flows through a clean, auditable 5-stage pipeline using `%~dp0` relative paths so the toolkit remains 100% portable from any directory.

<div align="center">
  <img src="./assets/architecture.svg" alt="Animated 5-stage execution pipeline diagram from Entrypoint through Safety Gate, 15 Modules, Windows System32, and Audit Logs" width="100%" />
</div>

<details>
<summary><strong>📐 Interactive Mermaid Workflow Diagram (Click to expand)</strong></summary>

```mermaid
flowchart LR
    A["IT-Support-Toolkit.bat"] --> B["IT-Support-GUI.bat"]
    B --> C{"Search [S] or Category [01-15]"}
    C --> D["Safety Gate: net session + YES/Y + findstr"]
    D --> E["110 Standalone .bat Utilities"]
    E --> F["Native Windows System32 Binaries"]
    F --> G["Timestamped Logs/*.log + Exit Code"]
    G --> B
```

</details>

<details>
<summary><strong>📁 Full Directory Structure (Click to expand)</strong></summary>

```text
IT-Support-Toolkit/
├── IT-Support-Toolkit.bat            # Quick launcher entrypoint
├── IT-Support-GUI.bat                # Full color-coded 15-category GUI menu
├── README.md                         # Futuristic project documentation
├── CHANGELOG.md                      # Version history (v1.0.0)
├── assets/                           # Lightweight animated SVG UI assets (README only)
├── Logs/                             # Auto-generated timestamped diagnostic logs
├── 01-System-Information/            # 10 utilities
├── 02-Network-Troubleshooting/       # 15 utilities
├── 03-Disk-and-Storage/              #  7 utilities
├── 04-System-Maintenance/            #  9 utilities
├── 05-Software-and-Applications/     #  7 utilities
├── 06-User-and-Account-Management/   #  7 utilities
├── 07-Printer-and-Peripheral/        #  7 utilities
├── 08-Security-and-Antivirus/        #  7 utilities
├── 09-Remote-Support/                #  5 utilities
├── 10-Logs-and-Reports/              #  5 utilities
├── 11-Hardware-Diagnostics/          #  8 utilities
├── 12-Windows-Troubleshooting/       #  5 utilities
├── 13-Active-Directory/              #  5 utilities
├── 14-Microsoft-365/                 #  5 utilities
└── 15-Helpdesk-Tools/                #  8 utilities
```

</details>

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 📦 Utility Catalog (110 Tools)

Expand any category below to inspect every included `.bat` utility, its purpose, and elevation requirements.

<details>
<summary><strong>01 • System Information (10 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `system_info.bat` | Full Windows configuration via `systeminfo`. | No |
| `computer_name.bat` | Hostname, NetBIOS name, domain, logon server, and registry checks. | No |
| `windows_version.bat` | Edition, `DisplayVersion`/`ReleaseId`, `CurrentBuild`, `UBR`, and `ver`. | No |
| `serial_number.bat` | Manufacturer, model, SKU, and BIOS/OEM registry keys (offers `msinfo32.exe`). | No |
| `bios_information.bat` | BIOS vendor/version/date, baseboard, firmware type, and Secure Boot flag. | No |
| `hardware_information.bat` | CPU, RAM, BIOS, disk, display, and network hardware summary. | No |
| `installed_ram.bat` | Physical/virtual memory totals, pagefile config, and live `typeperf` free MB. | No |
| `disk_information.bat` | Mounted drives, labels, free space, PnP disks, and DiskPart summary (Admin). | Optional |
| `uptime_check.bat` | Last system boot time and workstation uptime reference. | No |
| `system_report.bat` | Combined system information report saved under `Logs\`. | No |
</details>

<details>
<summary><strong>02 • Network Troubleshooting (15 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `ip_configuration.bat` | Full TCP/IP configuration (`ipconfig /all`). | No |
| `ip_release.bat` | Releases DHCP IPv4 address(es) after typing `YES`. | **Yes** |
| `ip_renew.bat` | Renews DHCP IPv4 lease(s) after confirmation. | **Yes** |
| `dns_flush.bat` | Clears local DNS resolver cache (`ipconfig /flushdns`). | No |
| `dns_lookup.bat` | Resolves hostnames/IPs via `nslookup` (default or custom DNS). | No |
| `ping_test.bat` | Configurable ICMP ping test (1–100 packets, validated input). | No |
| `continuous_ping.bat` | Continuous `ping -t` monitor until Ctrl+C. | No |
| `tracert_test.bat` | Configurable max-hop `tracert` path diagnostic. | No |
| `network_connections.bat` | Active connections (`netstat -anob` Admin, `-ano` Standard). | Optional |
| `wifi_information.bat` | WLAN signal, SSID, state, and wireless driver info. | No |
| `wifi_profiles_list.bat` | Lists saved Wi-Fi profile names **only** (never extracts passwords). | No |
| `arp_table.bat` | IPv4-to-MAC ARP cache (`arp -a`). | No |
| `route_table.bat` | Active IPv4/IPv6 routing table (`route print`). | No |
| `network_adapter_status.bat` | Adapter operational status via `netsh` and `pnputil`. | No |
| `network_report.bat` | Consolidated network diagnostic report saved under `Logs\`. | No |
</details>

<details>
<summary><strong>03 • Disk and Storage (7 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `disk_cleanup.bat` | Launches interactive `cleanmgr.exe` after confirmation. | No |
| `disk_health_info.bat` | PnP disks, dirty bit/`chkntfs`/DiskPart (Admin), and disk/NTFS events. | Optional |
| `disk_space_check.bat` | Free space across mounted drives (`dir`, plus `fsutil` when Admin). | Optional |
| `chkdsk_scan.bat` | Safe read-only `chkdsk` default; optional `/f` repair requires `YES`. | **Yes** |
| `temporary_files_cleanup.bat` | Cleans `%TEMP%` (and Windows Temp if Admin) after typing `YES`. | Optional |
| `recycle_bin_cleanup.bat` | Summarizes and empties current user's Recycle Bin after `YES`. | No |
| `storage_report.bat` | Combined storage, free space, hardware, and disk event report. | Optional |
</details>

<details>
<summary><strong>04 • System Maintenance (9 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `sfc_scan.bat` | Runs `sfc /scannow` after confirmation. | **Yes** |
| `dism_health_check.bat` | Runs DISM `/CheckHealth` and `/ScanHealth`. | **Yes** |
| `dism_restore_health.bat` | Runs DISM `/RestoreHealth` after typing `YES`. | **Yes** |
| `windows_update_check.bat` | Checks `wuauserv`/`bits`/`cryptsvc`/`UsoSvc`, reboot flag, and events. | No |
| `restart_computer.bat` | Confirmed interactive restart (60s, immediate, or `shutdown /a`). | No |
| `shutdown_computer.bat` | Confirmed interactive shutdown (60s, immediate, or `shutdown /a`). | No |
| `event_log_export.bat` | Exports System, Application, Setup, and Security (Admin) `.evtx`. | Optional |
| `services_status.bat` | Checks key IT services and all running services (`net start`). | No |
| `maintenance_report.bat` | Boot time, pending reboot, services, and critical/error events. | No |
</details>

<details>
<summary><strong>05 • Software and Applications (7 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `installed_software.bat` | Queries HKLM 64-bit, WOW6432Node, and HKCU Uninstall keys. | No |
| `installed_updates.bat` | Hotfixes (`systeminfo`) and DISM package table (Admin). | Optional |
| `default_apps.bat` | HTTP/HTTPS/mailto `UserChoice` handlers and file associations. | No |
| `application_processes.bat` | Active processes via `tasklist /fo table`. | No |
| `startup_programs.bat` | Audits Run/RunOnce registry keys and Startup folders. | No |
| `software_inventory.bat` | Combined software, hotfix, and startup inventory report. | No |
| `application_troubleshooting.bat` | Checks `msiserver`, Application Error/Hang/WER events, and tasks. | No |
</details>

<details>
<summary><strong>06 • User and Account Management (7 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `current_user.bat` | Environment identity, `whoami /user`, and `whoami /groups`. | No |
| `local_users_list.bat` | Read-only local user list via `net user`. | No |
| `local_groups_list.bat` | Local groups and `Administrators` membership. | No |
| `user_profile_info.bat` | Profile paths and `ProfileList` registry image paths. | No |
| `logged_in_users.bat` | Active sessions via `quser`, `query session`, and `net config`. | No |
| `domain_information.bat` | Domain/workgroup status, logon server, and workstation config. | No |
| `user_account_report.bat` | Consolidated user, groups, sessions, and domain report. | No |
</details>

<details>
<summary><strong>07 • Printer and Peripheral (7 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `printer_list.bat` | Printers from Registry, PnP, and shared resources (`net share`). | No |
| `printer_status.bat` | Spooler status, default printer, and PnP printer devices. | No |
| `printer_spooler_restart.bat` | Confirmed stop/start of Print Spooler (`spooler`). | **Yes** |
| `printer_queue_check.bat` | Spooler state, spool queue folder (Admin), and PrintService logs. | Optional |
| `usb_device_list.bat` | Connected USB controllers/devices and problem-code devices. | No |
| `device_manager.bat` | Logs problem devices and launches `devmgmt.msc`. | No |
| `peripheral_report.bat` | Printers, spooler, USB, monitors, audio, and problem devices. | No |
</details>

<details>
<summary><strong>08 • Security and Antivirus (7 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `defender_status.bat` | Defender services, Real-Time Protection, and signatures (read-only). | No |
| `defender_quick_scan.bat` | Confirmed quick scan via built-in `MpCmdRun.exe`. | No |
| `firewall_status.bat` | `MpsSvc` service and all Firewall profile states (read-only). | No |
| `bitlocker_status.bat` | BitLocker encryption status via `manage-bde -status` (no keys). | **Yes** |
| `windows_security_status.bat` | Defender, Firewall, UAC, Secure Boot, and SmartScreen summary. | No |
| `pending_reboot_check.bat` | Checks CBS, WU, `PendingFileRenameOperations`, `PackagesPending`. | No |
| `security_report.bat` | Consolidated security report (includes BitLocker when Admin). | Optional |
</details>

<details>
<summary><strong>09 • Remote Support (5 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `remote_desktop_status.bat` | `TermService`, `fDenyTSConnections`, NLA, port, and listeners. | No |
| `remote_assistance.bat` | Remote Assistance policy check and optional `msra.exe` launch. | No |
| `computer_reachability.bat` | DNS lookup, 4-packet ping, and ARP check for a target host. | No |
| `hostname_lookup.bat` | Forward/reverse lookup via `nslookup` and `ping -a -n 1`. | No |
| `remote_support_checklist.bat` | Pre-call snapshot of host, IP, OS, uptime, RDP, and free space. | No |
</details>

<details>
<summary><strong>10 • Logs and Reports (5 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `collect_system_logs.bat` | System info, services, drivers, processes, and top 25 errors. | No |
| `collect_network_logs.bat` | IP config, DNS, ARP, routes, Wi-Fi, netstat, and firewall state. | No |
| `generate_full_report.bat` | Comprehensive 13-section diagnostic bundle under `Logs\`. | No |
| `open_log_folder.bat` | Opens `Logs\` in Windows File Explorer. | No |
| `report_summary.bat` | Lists all logs/reports sorted newest first. | No |
</details>

<details>
<summary><strong>11 • Hardware Diagnostics (8 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `cpu_information.bat` | CPU model, vendor, architecture, cores, and registry details. | No |
| `cpu_utilization.bat` | Live CPU % and queue length sampled via `typeperf`. | No |
| `ram_utilization.bat` | Memory totals, live `typeperf` counters, and processes &gt;50 MB. | No |
| `battery_health.bat` | XML battery report via `powercfg /batteryreport /xml`. | No |
| `monitor_information.bat` | Connected monitors via `pnputil` and `DISPLAY` registry keys. | No |
| `graphics_information.bat` | Display adapters, driver descriptions, versions, and dates. | No |
| `audio_devices.bat` | Windows Audio services, endpoints, and media devices. | No |
| `driver_inventory.bat` | Installed drivers (`driverquery /fo table`) and problem devices. | No |
</details>

<details>
<summary><strong>12 • Windows Troubleshooting (5 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `activation_status.bat` | Checks `sppsvc` and SPP events (no `slmgr.vbs`, no key reading). | No |
| `crash_dump_check.bat` | Checks `MEMORY.DMP`, `Minidump\`, `CrashControl`, Event IDs 41/1001/6008. | No |
| `reliability_monitor.bat` | Launches Reliability Monitor (`perfmon /rel`). | No |
| `task_scheduler.bat` | Lists scheduled tasks (`schtasks`) and opens `taskschd.msc`. | No |
| `computer_management.bat` | Opens Computer Management (`compmgmt.msc`). | No |
</details>

<details>
<summary><strong>13 • Active Directory (5 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `domain_controller.bat` | Queries DC via `nltest /dsgetdc` and `/dclist` (workgroup-safe). | No |
| `group_policy_result.bat` | Displays applied GPO summary (`gpresult /r`). | No |
| `group_policy_update.bat` | Confirmed Group Policy refresh (`gpupdate /force`). | No |
| `domain_connectivity.bat` | `Netlogon`, `W32Time`, workstation config, `klist`, DC discovery. | No |
| `computer_trust_check.bat` | Read-only secure channel verification (`nltest /sc_verify`). | No |
</details>

<details>
<summary><strong>14 • Microsoft 365 (5 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `outlook_status.bat` | Outlook process, profiles, install path, and OST/PST folder. | No |
| `office_information.bat` | Click-to-Run version, platform, product IDs, and channel. | No |
| `teams_status.bat` | New Teams (`ms-teams.exe`) and Classic Teams (`Teams.exe`) check. | No |
| `onedrive_status.bat` | OneDrive process, version, executable, and sync folder check. | No |
| `office_settings.bat` | Click-to-Run service, Office policies, updates, and add-ins. | No |
</details>

<details>
<summary><strong>15 • Helpdesk Tools (8 tools)</strong></summary>

| Script | Description | Admin |
| :--- | :--- | :---: |
| `copy_computer_details.bat` | Copies concise workstation summary to clipboard (`clip.exe`). | No |
| `incident_report.bat` | Captures ticket fields + system/network snapshot into a report. | No |
| `asset_report.bat` | Asset summary (OS, model, BIOS, CPU, RAM, MAC/IP, disks). | No |
| `open_control_panel.bat` | Launches `control.exe`. | No |
| `open_settings.bat` | Launches `ms-settings:`. | No |
| `open_event_viewer.bat` | Launches `eventvwr.msc`. | No |
| `open_services.bat` | Launches `services.msc`. | No |
| `open_remote_desktop.bat` | Launches `mstsc.exe`. | No |
</details>

<details>
<summary><strong>🧩 Compatibility, Logging & Known Limitations (Click to expand)</strong></summary>

- **Windows 10 Compatibility:** Supports 1809, 1903, 1909, 2004, 20H2, 21H2, and 22H2 (automatic `DisplayVersion` / `ReleaseId` fallback).
- **Windows 11 Compatibility:** Supports 21H2, 22H2, 23H2, 24H2, and 25H2+ with zero reliance on removed `wmic.exe`.
- **Logging:** Every script writes `Logs\<utility>_<DATESTAMP>_<TIMESTAMP>.log` with start/end timestamps, computer, user, stdout/stderr, and exit code.
- **Limitations (by design):**
  - Chassis serial numbers are not always exposed in the registry without WMI/PowerShell (`serial_number.bat` offers `msinfo32.exe`).
  - `slmgr.vbs` is excluded because it is VBScript (`activation_status.bat` inspects `sppsvc` + SPP events and offers `ms-settings:activation`).
  - Viewing `%SystemRoot%\System32\spool\PRINTERS` and running `fsutil volume diskfree` require Administrator rights on modern Windows builds.
  - Copy the folder to a writable local drive before running from a read-only UNC share so `Logs\` can be created.

</details>

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 📊 Statistics & Metrics

Real-time verified toolkit composition and exact utility distribution across all 15 modules:

<div align="center">
  <img src="./assets/stats-dashboard.svg" alt="Animated analytics dashboard showing 112 BAT files, 15 categories, 100% pure Batch, 0 external dependencies, tier coverage sparkline, and 15-category bar chart" width="100%" />
</div>

<!--
  LIVE GITHUB PROFILE STATISTICS (Uncomment and replace YOUR_USERNAME after publishing):
  <div align="center">
    <br/>
    <img src="https://github-readme-stats.vercel.app/api?username=YOUR_USERNAME&show_icons=true&theme=tokyonight&bg_color=05060D&title_color=00F5FF&icon_color=A855F7&text_color=CBD5E1&border_color=2563EB" alt="GitHub Profile Statistics" height="165" />
    <img src="https://github-readme-stats.vercel.app/api/top-langs/?username=YOUR_USERNAME&layout=compact&theme=tokyonight&bg_color=05060D&title_color=00F5FF&text_color=CBD5E1&border_color=A855F7" alt="Top Languages" height="165" />
    <br/>
    <img src="https://streak-stats.demolab.com/?user=YOUR_USERNAME&theme=tokyonight&background=05060D&ring=00F5FF&fire=A855F7&currStreakLabel=00F5FF&border=2563EB" alt="GitHub Streak Statistics" />
    <br/>
    <img src="https://github-readme-activity-graph.vercel.app/graph?username=YOUR_USERNAME&bg_color=05060D&color=00F5FF&line=A855F7&point=FFFFFF&area=true&hide_border=false&border_color=2563EB" alt="GitHub Contribution Graph" width="95%" />
  </div>
-->

<div align="center">
  <img src="./assets/divider-neon.svg" alt="Glowing neon separator" width="100%" />
</div>

## 👨‍💻 Developer Profile

<div align="center">
  <img src="./assets/developer-card.svg" alt="3D glassmorphic developer and maintainer profile card" width="100%" />
  <br/><br/>
  <!-- Replace YOUR_USERNAME and links below with your real profile details -->
  <a href="https://github.com/YOUR_USERNAME"><img src="https://img.shields.io/badge/GitHub-Follow-05060D?style=for-the-badge&amp;logo=github&amp;logoColor=00F5FF" alt="GitHub Profile" /></a>
  <a href="https://www.linkedin.com/in/YOUR_USERNAME"><img src="https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&amp;logo=linkedin&amp;logoColor=FFFFFF" alt="LinkedIn Profile" /></a>
  <a href="mailto:you@example.com"><img src="https://img.shields.io/badge/Email-Contact-7C3AED?style=for-the-badge&amp;logo=protonmail&amp;logoColor=FFFFFF" alt="Contact via Email" /></a>
</div>

<br/>

<div align="center">
  <img src="./assets/footer-logo.svg" alt="Windows IT Support Toolkit animated 3D footer emblem" width="100%" />
  <br/>
  <sub>© 2026 Windows IT Support Toolkit • Released under the MIT License • Crafted for L1, L2 &amp; L3 Desktop Support Engineers</sub>
</div>

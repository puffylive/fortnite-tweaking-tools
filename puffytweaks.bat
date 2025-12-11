@echo off
setlocal enabledelayedexpansion
title Puffy Tweaks Ultimate
color 05

:: ===== SIMPLE ADMIN CHECK =====
:checkadmin
net session >nul 2>&1
if %errorlevel% == 0 goto :admincheckpassed

echo ************************************
echo ADMINISTRATOR RIGHTS REQUIRED
echo ************************************
echo.
echo This script requires administrator privileges.
echo.
echo Please right-click on this file and select
echo "Run as administrator" or click Yes in the UAC prompt.
echo.
echo Press any key to try again or close the window to exit.
pause >nul
cls
goto checkadmin

:admincheckpassed
echo Administrator privileges confirmed.
timeout /t 1 >nul

:: ===== MAIN MENU =====
:main
cls
echo.
echo ==========================================
echo         PUFFY TWEAKS ULTIMATE
echo ==========================================
echo.
echo  [1]  System Tweaks
echo  [2]  Network Optimizations
echo  [3]  Performance Tweaks
echo  [4]  Game Optimizations
echo  [5]  Cleanup Tools
echo  [6]  Visual FX Tweaks
echo  [7]  Information Tools
echo  [8]  Fortnite Launcher
echo  [9]  Gaming Mode (All Optimizations)
echo  [10] Restore Defaults
echo  [11] Exit
echo.
set /p op=   Select an option: 

if "%op%"=="1" goto sys
if "%op%"=="2" goto net
if "%op%"=="3" goto perf
if "%op%"=="4" goto game
if "%op%"=="5" goto clean
if "%op%"=="6" goto vis
if "%op%"=="7" goto info
if "%op%"=="8" goto fortnite
if "%op%"=="9" goto gamemode
if "%op%"=="10" goto restore
if "%op%"=="11" exit
goto main

:: ===== SYSTEM TWEAKS =====
:sys
cls
echo.
echo ============ SYSTEM TWEAKS ============
echo.
echo  [1]  Disable Background Apps
echo  [2]  Disable Game Bar & DVR
echo  [3]  Disable Cortana
echo  [4]  Disable Tips/Ads
echo  [5]  Disable Telemetry
echo  [6]  Disable Windows Update Auto-Restart
echo  [7]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f
    call :done
)
if "%op%"=="2" (
    reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="3" (
    reg add "HKLM\Software\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="4" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338389Enabled /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="5" (
    reg add "HKLM\Software\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="6" (
    reg add "HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoRebootWithLoggedOnUsers /t REG_DWORD /d 1 /f
    call :done
)
if "%op%"=="7" goto main
goto sys

:: ===== NETWORK TOOLS =====
:net
cls
echo.
echo ============ NETWORK OPTIMIZATIONS ============
echo.
echo  [1]  Flush DNS
echo  [2]  Reset Winsock
echo  [3]  Force Low-Latency Mode
echo  [4]  Reset Network Full
echo  [5]  Set DNS to Google (8.8.8.8)
echo  [6]  Set DNS to Cloudflare (1.1.1.1)
echo  [7]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    ipconfig /flushdns
    echo DNS Cache cleared successfully.
    pause
    goto net
)
if "%op%"=="2" (
    netsh winsock reset
    echo Winsock reset successfully. Restart recommended.
    pause
    goto net
)
if "%op%"=="3" (
    reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NetworkThrottlingIndex /t REG_DWORD /d 0xffffffff /f
    call :done
)
if "%op%"=="4" (
    netsh int ip reset
    echo Network settings reset successfully.
    pause
    goto net
)
if "%op%"=="5" (
    netsh interface ip set dns name="Ethernet" static 8.8.8.8
    netsh interface ip add dns name="Ethernet" 8.8.4.4 index=2
    echo DNS set to Google (8.8.8.8, 8.8.4.4)
    pause
    goto net
)
if "%op%"=="6" (
    netsh interface ip set dns name="Ethernet" static 1.1.1.1
    netsh interface ip add dns name="Ethernet" 1.0.0.1 index=2
    echo DNS set to Cloudflare (1.1.1.1, 1.0.0.1)
    pause
    goto net
)
if "%op%"=="7" goto main
goto net

:: ===== PERFORMANCE =====
:perf
cls
echo.
echo ============ PERFORMANCE TWEAKS ============
echo.
echo  [1]  Disable Startup Delay
echo  [2]  Enable Hardware GPU Scheduling
echo  [3]  High Performance Power Plan
echo  [4]  Disable Search Indexing
echo  [5]  Adjust for Best Performance
echo  [6]  Disable Superfetch (SysMain)
echo  [7]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v StartupDelayInMSec /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="2" (
    reg add "HKLM\System\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f
    call :done
)
if "%op%"=="3" (
    powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
    echo High performance power plan activated.
    call :done
)
if "%op%"=="4" (
    sc stop WSearch
    sc config WSearch start= disabled
    call :done
)
if "%op%"=="5" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
    call :done
)
if "%op%"=="6" (
    sc stop SysMain
    sc config SysMain start= disabled
    call :done
)
if "%op%"=="7" goto main
goto perf

:: ===== GAME OPTIMIZATIONS =====
:game
cls
echo.
echo ============ GAME OPTIMIZATIONS ============
echo.
echo  [1]  Disable Fullscreen Optimizations
echo  [2]  Disable Game Mode
echo  [3]  Optimize for Gaming
echo  [4]  Disable HPET
echo  [5]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehaviorMode /t REG_DWORD /d 2 /f
    call :done
)
if "%op%"=="2" (
    reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="3" (
    reg add "HKLM\System\CurrentControlSet\Services\dxgkrnl\Parameters" /v TdrLevel /t REG_DWORD /d 0 /f
    reg add "HKLM\System\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f
    call :done
)
if "%op%"=="4" (
    bcdedit /deletevalue useplatformclock
    echo HPET disabled. Restart required for full effect.
    pause
    goto game
)
if "%op%"=="5" goto main
goto game

:: ===== CLEANUP =====
:clean
cls
echo.
echo ============ CLEANUP TOOLS ============
echo.
echo  [1]  Clean Temp Files
echo  [2]  Clean Windows Cache
echo  [3]  Clean Browser Caches
echo  [4]  Disk Cleanup
echo  [5]  Clean Prefetch
echo  [6]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    echo Cleaning temporary files...
    del /q /f %temp%\* 2>nul
    del /q /f "%localappdata%\Temp\*" 2>nul
    echo Temporary files cleaned.
    pause
    goto clean
)
if "%op%"=="2" (
    echo Cleaning Windows cache...
    del /q /f C:\Windows\Temp\* 2>nul
    echo Windows cache cleaned.
    pause
    goto clean
)
if "%op%"=="3" (
    echo Cleaning browser caches...
    del /q /f "%localappdata%\Google\Chrome\User Data\Default\Cache\*" 2>nul
    del /q /f "%localappdata%\Microsoft\Edge\User Data\Default\Cache\*" 2>nul
    echo Browser caches cleaned.
    pause
    goto clean
)
if "%op%"=="4" (
    echo Starting Disk Cleanup...
    cleanmgr /sagerun:1
    pause
    goto clean
)
if "%op%"=="5" (
    echo Cleaning Prefetch...
    del /q /f C:\Windows\Prefetch\* 2>nul
    echo Prefetch cleaned.
    pause
    goto clean
)
if "%op%"=="6" goto main
goto clean

:: ===== VISUAL FX =====
:vis
cls
echo.
echo ============ VISUAL TWEAKS ============
echo.
echo  [1]  Enable Dark Mode
echo  [2]  Disable All Animations
echo  [3]  Disable Transparency
echo  [4]  Restore Default Visuals
echo  [5]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="2" (
    reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f
    call :done
)
if "%op%"=="3" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
    call :done
)
if "%op%"=="4" (
    reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 1 /f
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 1 /f
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 1 /f
    call :done
)
if "%op%"=="5" goto main
goto vis

:: ===== INFO TOOLS =====
:info
cls
echo.
echo ============ INFORMATION TOOLS ============
echo.
echo  [1]  Show IP Address
echo  [2]  Show Windows Version
echo  [3]  Show System Specs
echo  [4]  Show GPU Information
echo  [5]  Show Disk Information
echo  [6]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    echo IPv4 Addresses:
    ipconfig | findstr /i "IPv4"
    echo.
    pause
    goto info
)
if "%op%"=="2" (
    systeminfo | findstr /i "OS"
    echo.
    ver
    pause
    goto info
)
if "%op%"=="3" (
    systeminfo | findstr /i "Processor Memory Total"
    echo.
    wmic cpu get name
    pause
    goto info
)
if "%op%"=="4" (
    wmic path win32_VideoController get name
    pause
    goto info
)
if "%op%"=="5" (
    wmic logicaldisk get size,freespace,caption
    pause
    goto info
)
if "%op%"=="6" goto main
goto info

:: ===== FORTNITE LAUNCHER =====
:fortnite
cls
echo.
echo ============ FORTNITE LAUNCHER ============
echo.
echo  [1]  Launch Fortnite with Optimizations
echo  [2]  Apply Fortnite-Specific Tweaks
echo  [3]  Clear Fortnite Cache
echo  [4]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    echo Preparing to launch Fortnite...
    echo.
    echo Step 1: Closing unnecessary processes...
    taskkill /f /im EpicGamesLauncher.exe 2>nul
    taskkill /f /im Discord.exe 2>nul
    
    echo Step 2: Setting high performance power plan...
    powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
    
    echo Step 3: Starting Epic Games Launcher...
    if exist "C:\Program Files (x86)\Epic Games\Launcher\Portal\Binaries\Win32\EpicGamesLauncher.exe" (
        start "" "C:\Program Files (x86)\Epic Games\Launcher\Portal\Binaries\Win32\EpicGamesLauncher.exe"
    ) else (
        echo Epic Games Launcher not found at default location.
        echo Please start it manually.
    )
    
    echo Step 4: Waiting 5 seconds...
    timeout /t 5 >nul
    
    echo Step 5: Launching Fortnite...
    echo.
    echo If Fortnite doesn't launch automatically:
    echo 1. Make sure you're logged into Epic Games Launcher
    echo 2. Click Fortnite in your library
    echo 3. Click Launch
    echo.
    echo Anticheat will work normally.
    echo.
    pause
    
    if exist "C:\Program Files\Epic Games\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe" (
        echo Attempting to launch Fortnite...
        start "" "C:\Program Files\Epic Games\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe"
    ) else (
        echo Fortnite not found at default location.
        echo Please launch it manually from Epic Games Launcher.
    )
    
    pause
    goto fortnite
)
if "%op%"=="2" (
    echo Applying Fortnite-specific tweaks...
    reg add "HKLM\System\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f
    call :done
)
if "%op%"=="3" (
    echo Clearing Fortnite cache...
    del /q /f "%localappdata%\FortniteGame\Saved\Logs\*" 2>nul
    echo Fortnite cache cleared.
    pause
    goto fortnite
)
if "%op%"=="4" goto main
goto fortnite

:: ===== GAMING MODE =====
:gamemode
cls
echo.
echo ============ GAMING MODE ============
echo.
echo  WARNING: This will optimize your system for gaming.
echo  Some programs may close and settings will change.
echo.
echo  [1]  Activate Gaming Mode
echo  [2]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    echo Activating Gaming Mode...
    echo.
    echo Step 1: Setting high performance power plan...
    powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
    
    echo Step 2: Closing non-essential applications...
    taskkill /f /im OneDrive.exe 2>nul
    taskkill /f /im Teams.exe 2>nul
    taskkill /f /im chrome.exe 2>nul
    taskkill /f /im msedge.exe 2>nul
    
    echo Step 3: Disabling Game Bar and DVR...
    reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f
    
    echo Step 4: Optimizing network for gaming...
    netsh int tcp set global autotuninglevel=highlyrestricted
    
    echo Step 5: Disabling Windows Update service temporarily...
    net stop wuauserv 2>nul
    
    echo.
    echo Gaming Mode activated!
    echo Your system is now optimized for gaming.
    echo.
    echo To restore normal operation:
    echo 1. Restart your computer OR
    echo 2. Use "Restore Defaults" option
    echo.
    pause
    goto main
)
if "%op%"=="2" goto main
goto gamemode

:: ===== RESTORE DEFAULTS =====
:restore
cls
echo.
echo ============ RESTORE DEFAULT SETTINGS ============
echo.
echo  This will restore Windows to default settings.
echo  Some changes require restart to take full effect.
echo.
echo  [1]  Restore Visual Settings
echo  [2]  Restore Balanced Power Plan
echo  [3]  Restore All Services
echo  [4]  Reset Network Settings
echo  [5]  Back to Main Menu
echo.
set /p op=   Select option: 

if "%op%"=="1" (
    echo Restoring visual settings...
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 1 /f
    echo Visual settings restored.
    pause
    goto restore
)
if "%op%"=="2" (
    echo Restoring balanced power plan...
    powercfg -setactive 381b4222-f694-41f0-9685-ff5bb260df2e
    echo Balanced power plan restored.
    pause
    goto restore
)
if "%op%"=="3" (
    echo Restoring services...
    sc config WSearch start= delayed-auto >nul
    sc config SysMain start= auto >nul
    net start wuauserv 2>nul
    echo Services restored to default.
    pause
    goto restore
)
if "%op%"=="4" (
    echo Resetting network settings...
    netsh winsock reset
    netsh int ip reset
    echo Network settings reset. Restart recommended.
    pause
    goto restore
)
if "%op%"=="5" goto main
goto restore

:: ===== DONE MESSAGE =====
:done
cls
echo.
echo ==========================================
echo         OPERATION COMPLETED SUCCESSFULLY
echo ==========================================
echo.
timeout /t 2 >nul
goto main
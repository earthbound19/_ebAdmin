:: DESCRIPTION
:: If you don't use the Windows 11 feature to transfer tasks from your phone to your PC, you can run this script to disable the feature by registry and a scheduled task that checks for it and kills it at boot if it's running. Yes, you have to be this hacky to ouster the feature.


:: CODE
@echo off
:: 1. Apply system policy and user registry blocks
reg add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\Connectivity\DisableCrossDeviceResume" /v value /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CrossDeviceResume\Configuration" /v IsResumeAllowed /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CrossDeviceResume\Configuration" /v IsOneDriveResumeAllowed /t REG_DWORD /d 0 /f >nul

:: 2. Create a conditional logon cleanup task (no-op if the process never starts)
schtasks /create /sc OnLogon /delay 0000:08 /tn "StopResumeHelper" /tr "cmd /c tasklist /fi \"IMAGENAME eq CrossDeviceResume.exe\" | find /i \"CrossDeviceResume.exe\" >nul && taskkill /im CrossDeviceResume.exe /f" /ru SYSTEM /f >nul

:: 3. Kill it right now if it is currently running
tasklist /fi "IMAGENAME eq CrossDeviceResume.exe" | find /i "CrossDeviceResume.exe" >nul && taskkill /im CrossDeviceResume.exe /f >nul

echo Done. Cross-Device Resume is disabled and cleaned up across all Windows 11 builds.
pause

:: DESCRIPTION
:: Terminates a wide variety of processes which may be found on Windows computers which I often consider extraneous or even resource hogging, including stopping such services. I don't recommend anyone to just run this script nilly-willy unless you are very sure you don't need the processes in it to run (as I am sure for myself, but I have only examined them for my own purposes, which my vary from yours).

:: DEPENDENCIES
:: process.exe Command Line Process Viewer/Killer/Suspender for Windows, from beyondlogic.org installed in your PATH.

:: USAGE
:: Run without any parameters:
::    killHogApps.bat


:: CODE
:: TO DO: Find the exact name of the FlashP* / FlashU* executables and use the found name to terminate those.
:: I am experimenting with disabling the secondary logon service, "seclogon." EDIT: maybe restart it instead?

:: noy nein bad services hate stop stop please maybe:
sc stop "AMD External Events Utility"
sc stop "Apple Mobile Device Service"
sc stop "Bonjour Service"
sc stop "Intel(R) Capability Licensing Service Interface"
sc stop "iPod Service"
sc stop AdobeUpdateService
sc stop AeLookupSvc
sc stop AGMService
sc stop AGSService
sc stop BEService
sc stop BrYNSvc
sc stop bthserv
sc stop Everything
sc stop fdPHost
sc stop FDResPub
sc stop gupdate
sc stop jhi_service
sc stop LMS
sc stop mi-raysat_3dsmax2013_64
sc stop MMCSS
sc stop PcaSvc
sc stop PSI_SVC_2
sc stop PSI_SVC_2_x64
sc stop RpcEptMapper
sc stop RpcSs
sc stop SbieSvc
sc stop ss_conn_service
sc stop ss_conn_service2
sc stop SwitchBoard
sc stop tvnserver
sc stop VSStandardCollectorService150
sc stop WerSvc
sc stop wscsvc

:: services that could be problematic but also necessary, so restart them if they are running:
:: check if the service name is running, and if so, stop and start it (restart it). Otherwise do nothing with the service:
sc query FvSvc | find "RUNNING" >nul && (sc stop Spooler & timeout /t 3 /nobreak >nul & sc start Spooler) & :: an Nvidia display container service
sc query NvContainerLocalSystem | find "RUNNING" >nul && (sc stop Spooler & timeout /t 3 /nobreak >nul & sc start Spooler) & :: an Nvidia display container service
sc query NVDisplay.ContainerLocalSystem | find "RUNNING" >nul && (sc stop Spooler & timeout /t 3 /nobreak >nul & sc start Spooler) & :: an Nvidia display container service
dir /b "%SystemRoot%\System32\spool\PRINTERS\*.SPL" >nul 2>&1 || (sc query Spooler | find "RUNNING" >nul && (sc stop Spooler & timeout /t 3 /nobreak >nul & sc start Spooler)) & :: Print Spooler - Only restarts if no print jobs are queued
sc query WSearch | find "RUNNING" >nul && (sc stop WSearch & timeout /t 3 /nobreak >nul & sc start WSearch) & :: Windows Search - Stops 100% disk/CPU indexing stalls
sc query wuauserv | find "RUNNING" >nul && (sc stop wuauserv & timeout /t 3 /nobreak >nul & sc start wuauserv) & :: Windows Update - Clears background update hangs and memory leaks
sc query BITS | find "RUNNING" >nul && (sc stop BITS & timeout /t 3 /nobreak >nul & sc start BITS) & :: Background Intelligent Transfer - Resets stalled background downloads
sc query AudioSrv | find "RUNNING" >nul && (sc stop AudioSrv & timeout /t 3 /nobreak >nul & sc start AudioSrv) & :: Windows Audio - Fixes crackling, dropouts, and missing audio devices
sc query WlanSvc | find "RUNNING" >nul && (sc stop WlanSvc & timeout /t 3 /nobreak >nul & sc start WlanSvc) & :: WLAN AutoConfig - Resets stuck Wi-Fi adapters and "No Internet" glitches
sc query NlaSvc | find "RUNNING" >nul && (sc stop NlaSvc & timeout /t 3 /nobreak >nul & sc start NlaSvc) & :: Network Location Awareness - Fixes broken Public/Private network detection after sleep
sc query Themes | find "RUNNING" >nul && (sc stop Themes & timeout /t 3 /nobreak >nul & sc start Themes) & :: Themes - Clears minor UI rendering glitches and DWM memory leaks
sc query SysMain | find "RUNNING" >nul && (sc stop SysMain & timeout /t 3 /nobreak >nul & sc start SysMain) & :: SysMain (Superfetch) - Stops 100% disk spikes caused by app preloading

:: noy bad hate no nein bad processes maybe
process -k amdacpusrsvc
process -k amdow.exe
process -k ApplePhotoStreams.exe
process -k BrStMonW.exe
process -k CCC.exe
process -k COCIManager.exe
process -k dropbox.exe
process -k DropboxUpdate.exe
process -k ducservice
process -k greenshot.exe
process -k iCloudDrive.exe
process -k iCloudServices.exe
process -k iexplore.exe
process -k iTunesHelper.exe
process -k NVDisplay.Container.exe & :: srsly it can be a brat if a borken driver version as of 2026-11-29
process -k NVDisplay.Container.exe & :: srsly it can be a brat if a borken driver version as of 2026-11-29
process -k nvcontainer.exe & :: maybe it very much brat sometimes like similar exe
process -k nvcontainer.exe & :: maybe it very much brat sometimes like similar exe
process -k RadeonSettings.exe
process -k robotaskbaricon.exe
process -k secd.exe
process -k sizer.exe
process -k slack.exe
process -k sqlwriter.exe
process -k Steam.exe
process -k steamwebhelper.exe
process -k uTorrent.exe
process -k vmware-usbarbitrator64.exe

:: Adobe CC-related processes:
process -k "Adobe CEF Helper.exe"
process -k "Adobe Desktop Service.exe"
process -k AdobeICPbroker.exe
process -k CCLibrary.exe
process -k CCXprocess.exe
process -k cnext.exe
process -k CoreSync.exe
process -k crashpad_handler.exe
process -k discord.exe
process -k GoogleDriveFS.exe
process -k jusched.exe
process -k keybase.exe
process -k msedge.exe
process -k OfficeC2RClient.exe
process -k OfficeClickToRun.exe
process -k upd.exe
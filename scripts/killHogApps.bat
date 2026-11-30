:: DESCRIPTION
:: Terminates a wide variety of processes which may be found on Windows computers which I often consider extraneous or even resource hogging, including stopping such services. I don't recommend anyone to just run this script nilly-willy unless you are very sure you don't need the processes in it to run (as I am sure for myself, but I have only examined them for my own purposes, which my vary from yours).

:: DEPENDENCIES
:: process.exe Command Line Process Viewer/Killer/Suspender for Windows, from beyondlogic.org installed in your PATH.

:: USAGE
:: Run without any parameters:
::    killHogApps.bat


:: CODE
:: TO DO: Find the exact name of the FlashP* / FlashU* executables and use the found name to terminate those.
:: I am experimenting with disabling the secondary logon service, "seclogon."
:: Also, it may be more secure to disable the network list service, "netprofm."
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
process -k NVDisplay.Container.exe		:: srsly it can be a brat if a borken driver version as of 2026-11-29
process -k NVDisplay.Container.exe		:: srsly it can be a brat if a borken driver version as of 2026-11-29
process -k NVDisplay.Container.exe		:: srsly it can be a brat if a borken driver version as of 2026-11-29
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
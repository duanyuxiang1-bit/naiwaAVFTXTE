Unicode true
!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "WinVer.nsh"
!include "x64.nsh"
!ifndef NAIWA_OUT
 !define NAIWA_OUT "out"
!endif
!ifndef NAIWA_ICON
 !define NAIWA_ICON "assets\naiwa.ico"
!endif
Name "naiwaAVFTXTE（奶蛙低占用2D版）"
OutFile "naiwaAVFTXTE.exe"
InstallDir "$LOCALAPPDATA\Programs\naiwaAVFTXTE"
InstallDirRegKey HKCU "Software\naiwaAVFTXTE" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
VIProductVersion "0.6.50.0"
VIAddVersionKey "ProductName" "naiwaAVFTXTE"
VIAddVersionKey "ProductVersion" "0.6.50-preview"
VIAddVersionKey "FileDescription" "naiwaAVFTXTE Setup"
VIAddVersionKey "FileVersion" "0.6.50.0"
VIAddVersionKey "LegalCopyright" "W0Wsai / BongoCat contributors"
!define MUI_ICON "${NAIWA_ICON}"
!define MUI_UNICON "${NAIWA_ICON}"
!define MUI_ABORTWARNING
!define MUI_FINISHPAGE_RUN "$INSTDIR\naiwaAVFTXTE.exe"
!define MUI_FINISHPAGE_RUN_TEXT "启动 naiwaAVFTXTE"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "${NAIWA_OUT}\LICENSE.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "SimpChinese"
Function .onInit
 SetShellVarContext current
 ${IfNot} ${AtLeastWin10}
  MessageBox MB_ICONSTOP "此版本需要 Windows 10/11 x64。"
  Abort
 ${EndIf}
 ${IfNot} ${RunningX64}
  MessageBox MB_ICONSTOP "此版本只支持 Windows x64。"
  Abort
 ${EndIf}
FunctionEnd
Function un.onInit
 SetShellVarContext current
FunctionEnd
Section "naiwaAVFTXTE" SEC_MAIN
 IfFileExists "$INSTDIR\naiwaAVFTXTE.exe" 0 ready_to_install
 InitPluginsDir
 File "/oname=$PLUGINSDIR\NaiwaUpgrade.exe" "${NAIWA_OUT}\NaiwaLite.exe"
 close_old:
 ClearErrors
 ExecWait '"$PLUGINSDIR\NaiwaUpgrade.exe" --quit-existing' $0
 IfErrors cannot_close 0
 StrCmp $0 0 ready_to_install
 cannot_close:
 MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "旧版奶蛙还在运行。请从托盘退出后重试。" /SD IDCANCEL IDRETRY close_old
 SetErrorLevel 1
 Quit
 ready_to_install:
 SetOutPath "$INSTDIR"
 File /oname=naiwaAVFTXTE.exe "${NAIWA_OUT}\NaiwaLite.exe"
 File "${NAIWA_OUT}\naiwa.nf2"
 File "${NAIWA_OUT}\broadcast.html"
 File "${NAIWA_OUT}\broadcast.js"
 SetOutPath "$INSTDIR\skins"
 Delete "$INSTDIR\skins\*.nfs"
 File "${NAIWA_OUT}\skins\*.nf2"
 SetOutPath "$INSTDIR"
 File "${NAIWA_OUT}\LICENSE.txt"
 File "${NAIWA_OUT}\LICENSE.Naiwa-original.txt"
 File "${NAIWA_OUT}\COPYING.MinGW-w64-runtime.txt"
 File "${NAIWA_OUT}\README.md"
 File "${NAIWA_OUT}\NOTICE.md"
 File "${NAIWA_OUT}\VALIDATION.md"
 WriteUninstaller "$INSTDIR\Uninstall.exe"
 WriteRegStr HKCU "Software\naiwaAVFTXTE" "InstallDir" "$INSTDIR"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "DisplayName" "naiwaAVFTXTE（奶蛙低占用2D版）"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "DisplayVersion" "0.6.50-preview"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "Publisher" "抖音W0Wsai / BongoCat contributors"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "DisplayIcon" "$INSTDIR\naiwaAVFTXTE.exe"
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "UninstallString" '$\"$INSTDIR\Uninstall.exe$\"'
 WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "NoModify" 1
 WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "NoRepair" 1
 CreateDirectory "$SMPROGRAMS\naiwaAVFTXTE"
 CreateShortcut "$SMPROGRAMS\naiwaAVFTXTE\naiwaAVFTXTE.lnk" "$INSTDIR\naiwaAVFTXTE.exe"
 CreateShortcut "$SMPROGRAMS\naiwaAVFTXTE\仅直播输出.lnk" "$INSTDIR\naiwaAVFTXTE.exe" "--broadcast-only"
 CreateShortcut "$SMPROGRAMS\naiwaAVFTXTE\设置.lnk" "$INSTDIR\naiwaAVFTXTE.exe" "--settings"
 CreateShortcut "$SMPROGRAMS\naiwaAVFTXTE\卸载.lnk" "$INSTDIR\Uninstall.exe"
SectionEnd
Section "Uninstall"
 close_installed:
 IfFileExists "$INSTDIR\naiwaAVFTXTE.exe" 0 ready_to_remove
 ClearErrors
 ExecWait '"$INSTDIR\naiwaAVFTXTE.exe" --quit-existing' $0
 IfErrors cannot_remove 0
 StrCmp $0 0 ready_to_remove
 cannot_remove:
 MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "奶蛙还在运行。请从托盘退出后重试。" /SD IDCANCEL IDRETRY close_installed
 SetErrorLevel 1
 Quit
 ready_to_remove:
 Delete "$INSTDIR\naiwaAVFTXTE.exe"
 Delete "$INSTDIR\naiwa.nf2"
 Delete "$INSTDIR\broadcast.html"
 Delete "$INSTDIR\broadcast.js"
 Delete "$INSTDIR\skins\*.nfs"
 Delete "$INSTDIR\skins\*.nf2"
 RMDir "$INSTDIR\skins"
 Delete "$INSTDIR\LICENSE.txt"
 Delete "$INSTDIR\LICENSE.Naiwa-original.txt"
 Delete "$INSTDIR\COPYING.MinGW-w64-runtime.txt"
 Delete "$INSTDIR\README.md"
 Delete "$INSTDIR\NOTICE.md"
 Delete "$INSTDIR\VALIDATION.md"
 Delete "$INSTDIR\Uninstall.exe"
 RMDir "$INSTDIR"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\naiwaAVFTXTE.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\仅直播输出.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\设置.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\卸载.lnk"
 RMDir "$SMPROGRAMS\naiwaAVFTXTE"
 DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "NaiwaLite"
 DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE"
 DeleteRegKey HKCU "Software\naiwaAVFTXTE"
 ; Personal settings, native 3D and Electron stable are deliberately preserved.
SectionEnd

Unicode true
Target amd64-unicode
!include "LogicLib.nsh"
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
VIProductVersion "0.6.50.3"
VIAddVersionKey "ProductName" "naiwaAVFTXTE"
VIAddVersionKey "ProductVersion" "0.6.50-preview"
VIAddVersionKey "FileDescription" "naiwaAVFTXTE Setup"
VIAddVersionKey "FileVersion" "0.6.50.3"
VIAddVersionKey "LegalCopyright" "W0Wsai / BongoCat contributors"
Icon "${NAIWA_ICON}"
UninstallIcon "${NAIWA_ICON}"
LicenseText "本软件按 GNU AGPL v3 分发。请阅读下方许可证说明。" "下一步(&N)"
LicenseData "${NAIWA_OUT}\LICENSE.txt"
AutoCloseWindow false
; Built-in pages keep the installer usable without a plug-ins folder.
Page license
Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
LoadLanguageFile "${NSISDIR}\Contrib\Language files\SimpChinese.nlf"
Function .onInit
 SetShellVarContext current
 ClearErrors
 GetDLLVersion "$SYSDIR\kernel32.dll" $0 $1
 IntOp $0 $0 >> 16
 ${If} ${Errors}
 ${OrIf} $0 < 10
  MessageBox MB_ICONSTOP "此版本需要 Windows 10/11 x64。"
  Abort
 ${EndIf}
FunctionEnd
Function .onInstSuccess
 IfSilent done
 Exec '"$INSTDIR\naiwaAVFTXTE.exe"'
 done:
FunctionEnd
Function un.onInit
 SetShellVarContext current
FunctionEnd
Section "naiwaAVFTXTE" SEC_MAIN
 IfFileExists "$INSTDIR\naiwaAVFTXTE.exe" 0 ready_to_install
 ClearErrors
 GetTempFileName $R0 "$INSTDIR"
 IfErrors cannot_prepare_upgrade
 File "/oname=$R0" "${NAIWA_OUT}\NaiwaLite.exe"
 IfErrors cannot_prepare_upgrade
 close_old:
 ClearErrors
 ExecWait '"$R0" --quit-existing' $0
 IfErrors cannot_close 0
 StrCmp $0 0 close_done
 cannot_close:
 MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "旧版奶蛙还在运行。请从托盘退出后重试。" /SD IDCANCEL IDRETRY close_old
 Delete "$R0"
 SetErrorLevel 1
 Quit
 cannot_prepare_upgrade:
 StrCmp $R0 "" +2
  Delete "$R0"
 MessageBox MB_OK|MB_ICONSTOP "无法在安装目录中写入升级文件。请确认当前账户有该目录的写入权限。" /SD IDOK
 SetErrorLevel 1
 Quit
 close_done:
 Delete "$R0"
 ready_to_install:
 SetOutPath "$INSTDIR"
 File /oname=naiwaAVFTXTE.exe "${NAIWA_OUT}\NaiwaLite.exe"
 File "${NAIWA_OUT}\naiwa.nf2"
 File "${NAIWA_OUT}\broadcast.html"
 File "${NAIWA_OUT}\broadcast.js"
 SetOutPath "$INSTDIR\skins"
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
 WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE" "DisplayVersion" "0.6.50-preview.3"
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
 ClearErrors
 CreateShortcut "$DESKTOP\naiwaAVFTXTE.lnk" "$INSTDIR\naiwaAVFTXTE.exe"
 IfErrors 0 +2
  MessageBox MB_OK|MB_ICONEXCLAMATION "无法更新桌面快捷方式。请从开始菜单的 naiwaAVFTXTE 文件夹启动本版奶蛙。" /SD IDOK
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
 ; Only remove skins shipped with this release.
 Delete "$INSTDIR\skins\baby.nf2"
 Delete "$INSTDIR\skins\cat.nf2"
 Delete "$INSTDIR\skins\dog.nf2"
 Delete "$INSTDIR\skins\dounai.nf2"
 Delete "$INSTDIR\skins\dragon.nf2"
 Delete "$INSTDIR\skins\fish.nf2"
 Delete "$INSTDIR\skins\goat.nf2"
 Delete "$INSTDIR\skins\horse.nf2"
 Delete "$INSTDIR\skins\monkey.nf2"
 Delete "$INSTDIR\skins\naidan.nf2"
 Delete "$INSTDIR\skins\ox.nf2"
 Delete "$INSTDIR\skins\pig.nf2"
 Delete "$INSTDIR\skins\pink.nf2"
 Delete "$INSTDIR\skins\rabbit.nf2"
 Delete "$INSTDIR\skins\rat.nf2"
 Delete "$INSTDIR\skins\rooster.nf2"
 Delete "$INSTDIR\skins\snake.nf2"
 Delete "$INSTDIR\skins\tea.nf2"
 Delete "$INSTDIR\skins\tiger.nf2"
 RMDir "$INSTDIR\skins"
 Delete "$INSTDIR\LICENSE.txt"
 Delete "$INSTDIR\LICENSE.Naiwa-original.txt"
 Delete "$INSTDIR\COPYING.MinGW-w64-runtime.txt"
 Delete "$INSTDIR\README.md"
 Delete "$INSTDIR\NOTICE.md"
 Delete "$INSTDIR\VALIDATION.md"
 Delete "$INSTDIR\Uninstall.exe"
 RMDir "$INSTDIR"
 Delete "$DESKTOP\naiwaAVFTXTE.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\naiwaAVFTXTE.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\仅直播输出.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\设置.lnk"
 Delete "$SMPROGRAMS\naiwaAVFTXTE\卸载.lnk"
 RMDir "$SMPROGRAMS\naiwaAVFTXTE"
 ReadRegStr $0 HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "NaiwaLite"
 StrCmp $0 '"$INSTDIR\naiwaAVFTXTE.exe"' 0 +2
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "NaiwaLite"
 DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\naiwaAVFTXTE"
 DeleteRegKey HKCU "Software\naiwaAVFTXTE"
 ; Personal settings, native 3D and Electron stable are deliberately preserved.
SectionEnd

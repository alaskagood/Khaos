Unicode true
RequestExecutionLevel user
Name "Khaos"
OutFile "..\Khaos-Setup-x64.exe"
InstallDir "$LOCALAPPDATA\Programs\Khaos"
SetCompressor /SOLID lzma
Icon "..\Orbe-Luna.ico"
UninstallIcon "..\Orbe-Luna.ico"
BrandingText "Khaos 0.11   /   Windows x64"
VIProductVersion "0.11.0.0"
VIAddVersionKey "ProductName" "Khaos"
VIAddVersionKey "FileVersion" "0.11.0"
VIAddVersionKey "FileDescription" "Khaos para Windows x64"
VIAddVersionKey "LegalCopyright" "Khaos"
!include "MUI2.nsh"
!include "x64.nsh"
!define APPKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Khaos"
!define MUI_ICON "..\Orbe-Luna.ico"
!define MUI_UNICON "..\Orbe-Luna.ico"
!define MUI_WELCOMEPAGE_TITLE "Instalar Khaos"
!define MUI_WELCOMEPAGE_TEXT "Navegador experimental gratuito para Windows x64, creado con Blood.$\r$\n$\r$\nSe instalará para tu cuenta de Windows. Requiere Microsoft Edge WebView2 Runtime.$\r$\n$\r$\nLa ventana Tor no garantiza anonimato. Cierra Khaos antes de actualizar."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\Khaos.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"
Function .onInit
    ${IfNot} ${RunningX64}
        MessageBox MB_ICONSTOP "Khaos requiere Windows de 64 bits."
        Abort
    ${EndIf}
FunctionEnd
Section "Khaos"
    SetShellVarContext current
    SetOutPath "$INSTDIR"
    File /r "..\dist\windows-x64\*.*"
    WriteUninstaller "$INSTDIR\Desinstalar.exe"
    IfFileExists "$SMPROGRAMS\Khaos.lnk" +3
    CreateShortcut "$SMPROGRAMS\Khaos.lnk" "$INSTDIR\Khaos.exe" "" "$INSTDIR\Orbe-Luna.ico" 0
    WriteRegDWORD HKCU "${APPKEY}" "Menu" 1
    IfFileExists "$DESKTOP\Khaos.lnk" +3
    CreateShortcut "$DESKTOP\Khaos.lnk" "$INSTDIR\Khaos.exe" "" "$INSTDIR\Orbe-Luna.ico" 0
    WriteRegDWORD HKCU "${APPKEY}" "Desktop" 1
    WriteRegStr HKCU "${APPKEY}" "DisplayName" "Khaos"
    WriteRegStr HKCU "${APPKEY}" "DisplayVersion" "0.11.0"
    WriteRegStr HKCU "${APPKEY}" "DisplayIcon" "$INSTDIR\Khaos.exe"
    WriteRegStr HKCU "${APPKEY}" "InstallLocation" "$INSTDIR"
    WriteRegStr HKCU "${APPKEY}" "UninstallString" '$\"$INSTDIR\Desinstalar.exe$\"'
    WriteRegDWORD HKCU "${APPKEY}" "NoModify" 1
    WriteRegDWORD HKCU "${APPKEY}" "NoRepair" 1
SectionEnd

Section "Uninstall"
    SetShellVarContext current
    ReadRegStr $0 HKCU "${APPKEY}" "InstallLocation"
    StrCmp $0 "$INSTDIR" 0 skipLinks
    ReadRegDWORD $1 HKCU "${APPKEY}" "Desktop"
    StrCmp $1 1 0 +2
    Delete "$DESKTOP\Khaos.lnk"
    ReadRegDWORD $1 HKCU "${APPKEY}" "Menu"
    StrCmp $1 1 0 +2
    Delete "$SMPROGRAMS\Khaos.lnk"
    DeleteRegKey HKCU "${APPKEY}"
    skipLinks:
    Delete "$INSTDIR\Khaos.exe"
    Delete "$INSTDIR\WebView2Loader.dll"
    Delete "$INSTDIR\dominios.txt"
    Delete "$INSTDIR\Orbe-Luna.ico"
    Delete "$INSTDIR\GUIA.md"
    Delete "$INSTDIR\red\tor.exe"
    Delete "$INSTDIR\licencias\HaGeZi.txt"
    Delete "$INSTDIR\licencias\Identidad.md"
    Delete "$INSTDIR\licencias\LICENSE"
    Delete "$INSTDIR\licencias\THIRD-PARTY-NOTICES.md"
    Delete "$INSTDIR\licencias\UNICODE-LICENSE.txt"
    Delete "$INSTDIR\licencias\WebView2.txt"
    Delete "$INSTDIR\licencias\chakrapetch-OFL.txt"
    Delete "$INSTDIR\licencias\lato-OFL.txt"
    Delete "$INSTDIR\licencias\tor\conjure.txt"
    Delete "$INSTDIR\licencias\tor\libevent.txt"
    Delete "$INSTDIR\licencias\tor\lyrebird.txt"
    Delete "$INSTDIR\licencias\tor\openssl.txt"
    Delete "$INSTDIR\licencias\tor\tor.txt"
    Delete "$INSTDIR\licencias\tor\zlib.txt"
    Delete "$INSTDIR\Desinstalar.exe"
    RMDir "$INSTDIR\licencias\tor"
    RMDir "$INSTDIR\licencias"
    RMDir "$INSTDIR\red"
    RMDir "$INSTDIR"
SectionEnd

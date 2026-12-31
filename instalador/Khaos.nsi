Unicode true
RequestExecutionLevel user
Name "Khaos"
OutFile "..\Khaos-Setup-x64.exe"
InstallDir "$LOCALAPPDATA\Programs\Khaos"
SetCompressor /SOLID lzma
Icon "..\Orbe-Luna.ico"
UninstallIcon "..\Orbe-Luna.ico"
BrandingText "Khaos 0.12   /   Windows x64"
VIProductVersion "0.12.0.0"
VIAddVersionKey "ProductName" "Khaos"
VIAddVersionKey "FileVersion" "0.12.0"
VIAddVersionKey "FileDescription" "Khaos for Windows x64"
VIAddVersionKey "LegalCopyright" "Khaos"
!include "MUI2.nsh"
!include "x64.nsh"
!define APPKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Khaos"
!define MUI_ICON "..\Orbe-Luna.ico"
!define MUI_UNICON "..\Orbe-Luna.ico"
!define MUI_LANGDLL_REGISTRY_ROOT "HKCU"
!define MUI_LANGDLL_REGISTRY_KEY "${APPKEY}"
!define MUI_LANGDLL_REGISTRY_VALUENAME "Language"
!define MUI_LANGDLL_ALWAYSSHOW
!define MUI_WELCOMEPAGE_TITLE "$(WelcomeTitle)"
!define MUI_WELCOMEPAGE_TEXT "$(WelcomeBody)"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\Khaos.exe"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
!insertmacro MUI_LANGUAGE "Spanish"
!insertmacro MUI_RESERVEFILE_LANGDLL
LangString WelcomeTitle ${LANG_ENGLISH} "Install Khaos"
LangString WelcomeTitle ${LANG_SPANISH} "Instalar Khaos"
LangString WelcomeBody ${LANG_ENGLISH} "Install Khaos for your Windows account. Close Khaos before updating.$\r$\n$\r$\nKhaos uses Brave Search in the regular window and Microsoft WebView2 for interactive sites and video. WebView2 Runtime is required.$\r$\n$\r$\nThe browser interface is in Spanish. Tor does not guarantee anonymity."
LangString WelcomeBody ${LANG_SPANISH} "Instala Khaos para tu cuenta de Windows. Cierra Khaos antes de actualizar.$\r$\n$\r$\nKhaos usa Brave Search en la ventana normal y Microsoft WebView2 para sitios interactivos y video. Requiere WebView2 Runtime.$\r$\n$\r$\nLa interfaz del navegador está en español. Tor no garantiza el anonimato."
LangString Need64 ${LANG_ENGLISH} "Khaos requires 64-bit Windows."
LangString Need64 ${LANG_SPANISH} "Khaos requiere Windows de 64 bits."
Function un.onInit
    !insertmacro MUI_UNGETLANGUAGE
FunctionEnd
Function .onInit
    !insertmacro MUI_LANGDLL_DISPLAY
    ${IfNot} ${RunningX64}
        MessageBox MB_ICONSTOP "$(Need64)"
        Abort
    ${EndIf}
FunctionEnd
Section "Khaos"
    SetShellVarContext current
    SetOutPath "$INSTDIR"
    File /r "..\dist\windows-x64-012\*.*"
    WriteUninstaller "$INSTDIR\Desinstalar.exe"
    IfFileExists "$SMPROGRAMS\Khaos.lnk" +3
    CreateShortcut "$SMPROGRAMS\Khaos.lnk" "$INSTDIR\Khaos.exe" "" "$INSTDIR\Orbe-Luna.ico" 0
    WriteRegDWORD HKCU "${APPKEY}" "Menu" 1
    IfFileExists "$DESKTOP\Khaos.lnk" +3
    CreateShortcut "$DESKTOP\Khaos.lnk" "$INSTDIR\Khaos.exe" "" "$INSTDIR\Orbe-Luna.ico" 0
    WriteRegDWORD HKCU "${APPKEY}" "Desktop" 1
    WriteRegStr HKCU "${APPKEY}" "DisplayName" "Khaos"
    WriteRegStr HKCU "${APPKEY}" "DisplayVersion" "0.12.0"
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

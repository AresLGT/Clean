; ================================================
; NSIS INSTALLER SCRIPT
; Windows Cleanup Tool - Professional Installer
; ================================================

; ==== НАЛАШТУВАННЯ ІНСТЛЕРУ ====

; Включення современних плагінов
!include "MUI2.nsh"
!include "x64.nsh"

; Основні змінні
!define PRODUCT_NAME "Windows Cleanup Tool"
!define PRODUCT_VERSION "1.0.0"
!define PRODUCT_PUBLISHER "System Cleanup"
!define PRODUCT_WEB_SITE "https://github.com"
!define PRODUCT_DIR_REGKEY "Software\Microsoft\Windows\CurrentVersion\App Paths\Windows-Cleanup.exe"
!define PRODUCT_UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_NAME}"
!define PRODUCT_UNINST_ROOT_KEY "HKLM"

; Вихідні файли
OutFile "Windows-Cleanup-Setup.exe"
InstallDir "$PROGRAMFILES\Windows Cleanup Tool"

; ================================================
; ІНТЕРФЕЙС ІНСТЛЕРУ
; ================================================

; Мовні налаштування
!insertmacro MUI_LANGUAGE "Ukrainian"
!insertmacro MUI_LANGUAGE "Russian"
!insertmacro MUI_LANGUAGE "English"

; Вибір сторінок встановлення
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

; Вибір сторінок для деінсталяції
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

; ================================================
; ВСТАНОВЛЕННЯ
; ================================================

Section "Install"
    SetOutPath "$INSTDIR"
    
    ; Копіювання основного скрипта
    File "Windows-Cleanup.ps1"
    File "Windows-Cleanup-GUI.ps1"
    File "Run-Cleanup.bat"
    File "Launch-Cleanup.vbs"
    File "Launch-Cleanup-GUI.vbs"
    File "README.md"
    File "QUICK-REFERENCE.md"
    File "RESOURCES.md"
    File "START-HERE.md"
    File "POWERSHELL-PROFILE-SETUP.md"
    
    ; Створення стартового ярлика у меню "Пуск"
    CreateDirectory "$SMPROGRAMS\Windows Cleanup Tool"
    CreateShortCut "$SMPROGRAMS\Windows Cleanup Tool\Windows Cleanup.lnk" "$INSTDIR\Launch-Cleanup-GUI.vbs" "" "$INSTDIR\Launch-Cleanup-GUI.vbs" 0
    CreateShortCut "$SMPROGRAMS\Windows Cleanup Tool\README.lnk" "$INSTDIR\README.md"
    CreateShortCut "$SMPROGRAMS\Windows Cleanup Tool\Quick Reference.lnk" "$INSTDIR\QUICK-REFERENCE.md"
    CreateShortCut "$SMPROGRAMS\Windows Cleanup Tool\Uninstall.lnk" "$INSTDIR\uninst.exe"
    
    ; Створення деінстлятора
    WriteUninstaller "$INSTDIR\uninst.exe"
    
    ; Реєстрація в реєстрі Windows для видалення через "Установка та видалення програм"
    WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayName" "${PRODUCT_NAME}"
    WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayVersion" "${PRODUCT_VERSION}"
    WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "Publisher" "${PRODUCT_PUBLISHER}"
    WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "UninstallString" "$INSTDIR\uninst.exe"
    WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayIcon" "$INSTDIR\Launch-Cleanup.vbs"
    
    ; Інформаційне повідомлення
    MessageBox MB_OK "✓ ${PRODUCT_NAME} v${PRODUCT_VERSION} встановлено успішно!$\n$\nВи можете запустити програму з меню 'Пуск' або подвійним кліком на 'Windows Cleanup.lnk'"
    
SectionEnd

; ================================================
; ДЕІНСТАЛЯЦІЯ
; ================================================

Section "Uninstall"
    ; Видалення ярликів
    RMDir /r "$SMPROGRAMS\Windows Cleanup Tool"
    
    ; Видалення файлів програми
    Delete "$INSTDIR\Windows-Cleanup.ps1"
    Delete "$INSTDIR\Windows-Cleanup-GUI.ps1"
    Delete "$INSTDIR\Run-Cleanup.bat"
    Delete "$INSTDIR\Launch-Cleanup.vbs"
    Delete "$INSTDIR\Launch-Cleanup-GUI.vbs"
    Delete "$INSTDIR\README.md"
    Delete "$INSTDIR\QUICK-REFERENCE.md"
    Delete "$INSTDIR\RESOURCES.md"
    Delete "$INSTDIR\START-HERE.md"
    Delete "$INSTDIR\POWERSHELL-PROFILE-SETUP.md"
    Delete "$INSTDIR\uninst.exe"
    
    ; Видалення папки програми (якщо вона порожня)
    RMDir "$INSTDIR"
    
    ; Видалення реєстру
    DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}"
    
    MessageBox MB_OK "✓ ${PRODUCT_NAME} успішно видалено з системи."
    
SectionEnd

; ==== КОНЕЦ СКРИПТА ====

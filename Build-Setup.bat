@echo off
REM ================================================
REM БАТНИК ДЛЯ АВТОМАТИЧНОЇ КОМПІЛЯЦІЇ NSIS
REM Windows Cleanup Tool - Setup.exe Builder
REM ================================================

setlocal enabledelayedexpansion
cls

echo.
echo ════════════════════════════════════════════════
echo   КОМПІЛЯЦІЯ NSIS - СТВОРЕННЯ EXE ІНСТЛЕРУ
echo ════════════════════════════════════════════════
echo.

REM Перевірка наявності NSIS
set "NSIS_PATH=C:\Program Files\NSIS"

if not exist "%NSIS_PATH%\makensis.exe" (
    set "NSIS_PATH=C:\Program Files (x86)\NSIS"
)

if not exist "%NSIS_PATH%\makensis.exe" (
    echo ❌ ПОМИЛКА: NSIS не встановлений!
    echo.
    echo NSIS не знайдений за адресою:
    echo   • C:\Program Files\NSIS
    echo   • C:\Program Files (x86)\NSIS
    echo.
    echo Будь ласка, встановіть NSIS:
    echo   1. Перейти на https://nsis.sourceforge.io/
    echo   2. Завантажте NSIS
    echo   3. Встановіть у стандартній папці
    echo   4. Запустіть цей батник знову
    echo.
    pause
    exit /b 1
)

echo ✓ NSIS знайдений: %NSIS_PATH%
echo.

REM Отримання поточної папки
set "SCRIPT_DIR=%~dp0"
set "NSI_FILE=%SCRIPT_DIR%Windows-Cleanup-Installer.nsi"
set "OUTPUT_EXE=%SCRIPT_DIR%Windows-Cleanup-Setup.exe"

REM Перевірка наявності NSIS скрипта
if not exist "%NSI_FILE%" (
    echo ❌ ПОМИЛКА: Файл не знайдено!
    echo Очікуваний шлях: %NSI_FILE%
    echo.
    pause
    exit /b 1
)

echo ✓ Скрипт NSIS знайдений:
echo   %NSI_FILE%
echo.

REM Видалення старого EXE (якщо існує)
if exist "%OUTPUT_EXE%" (
    echo 🗑️  Видалення старого інстлеру...
    del "%OUTPUT_EXE%"
    echo ✓ Старий інстлер видалений
    echo.
)

REM Запуск компіляції
echo 🔨 Запуск компіляції NSIS...
echo ⏳ Це може тривати 30-60 секунд...
echo.

"%NSIS_PATH%\makensis.exe" "%NSI_FILE%"

echo.

REM Перевірка результату
if exist "%OUTPUT_EXE%" (
    for /F "usebackq" %%A in ('%OUTPUT_EXE%') do set "SIZE=%%~zA"
    set /A SIZE_KB=!SIZE! / 1024
    
    echo.
    echo ════════════════════════════════════════════════
    echo ✅ КОМПІЛЯЦІЯ ЗАВЕРШЕНА УСПІШНО!
    echo ════════════════════════════════════════════════
    echo.
    echo 📦 Вихідний файл:
    echo    %OUTPUT_EXE%
    echo.
    echo 📊 Розмір: !SIZE_KB! KB
    echo.
    echo 🚀 ДАЛІ МОЖЕТЕ:
    echo    1. Запустити інстлер подвійним кліком
    echo    2. Перемістити Setup.exe на інший ПК
    echo    3. Розповсюджувати програму
    echo.
    echo 💡 ДЛЯ ТЕСТУВАННЯ:
    echo    Запустіть %OUTPUT_EXE%
    echo.
    
    REM Можливість кроку тестування
    set /P TEST="Запустити інстлер зараз? (y/n): "
    if /I "!TEST!"=="y" (
        "%OUTPUT_EXE%"
    )
    
) else (
    echo.
    echo ════════════════════════════════════════════════
    echo ❌ ПОМИЛКА: КОМПІЛЯЦІЯ НЕ ВДАЛАСЯ
    echo ════════════════════════════════════════════════
    echo.
    echo 🔍 МОЖЛИВІ ПРИЧИНИ:
    echo    1. Синтаксична помилка у файлі .nsi
    echo    2. Файл не знайдений - перевірте імена файлів
    echo    3. Помилка дозволів - запустіть від адміністратора
    echo.
    echo 💡 РОЗВ'ЯЗКИ:
    echo    • Перевірте наявність всіх 8 файлів в папці
    echo    • Відредагуйте Windows-Cleanup-Installer.nsi
    echo    • Запустіть цей батник від адміністратора
    echo.
)

echo.
pause

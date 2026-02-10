@echo off
REM ================================================
REM БАТНИК ДЛЯ ЗАПУСКУ СКРИПТА ОЧИЩЕННЯ WINDOWS
REM Запустіть від адміністратора (ПКМ -> Запустити як адміністратор)
REM ================================================

setlocal enabledelayedexpansion
cls

echo.
echo ================================================
echo    ЗАПУСК СКРИПТА ОЧИЩЕННЯ WINDOWS
echo ================================================
echo.
echo ⚠️  ВАЖЛИВО:
echo  - Закрийте всі програми перед запуском
echo  - Цей батник повинен запуститися від адміністратора
echo  - Процес може тривати 10-30 хвилин
echo.
echo ⏳ Запуск за 5 секунд...
timeout /t 5

REM Перевірка прав адміністратора
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if errorlevel 1 (
    echo.
    echo ❌ ПОМИЛКА: Потрібні права адміністратора!
    echo.
    echo Виконайте одне з наступного:
    echo  1. ПКМ на цьому файлі -> "Запустити як адміністратор"
    echo  2. Запустіть PowerShell від адміністратора та введіть:
    echo     Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
    echo     ^& "C:\Users\R7\Documents\Clean\Windows-Cleanup.ps1"
    echo.
    pause
    exit /b 1
)

REM Отримання шляху до поточної папки
set "SCRIPT_DIR=%~dp0"
set "SCRIPT_PATH=%SCRIPT_DIR%Windows-Cleanup.ps1"

REM Перевірка наявності скрипта
if not exist "%SCRIPT_PATH%" (
    echo.
    echo ❌ ПОМИЛКА: Скрипт не знайдено!
    echo Очікуваний шлях: %SCRIPT_PATH%
    echo.
    pause
    exit /b 1
)

REM Запуск PowerShell скрипта
echo.
echo 🚀 Запуск PowerShell скрипта...
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '%SCRIPT_PATH%'"

echo.
echo ================================================
echo    ПРОЦЕС ЗАВЕРШЕНО
echo ================================================
echo.
echo 💡 РЕКОМЕНДАЦІЇ:
echo  - Позакривайте повідомлення про помилки (якщо вони з'явилися)
echo  - Перезавантажте комп'ютер для повного застосування змін
echo  - Якщо потік запускатиметься знову в наступному місяці
echo.
pause

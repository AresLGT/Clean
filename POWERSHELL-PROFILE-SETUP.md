# ================================================
# ДОДАТКОВІ НАЛАШТУВАННЯ POWERSCRIPT ПРОФІЛЮ
# (ОПЦІОНАЛЬНО - для ще більшого зручства)
# ================================================

# ВИКОНАЙТЕ ці команди, якщо хочете додати быстрый запуск команди:

# ================================================
# МЕТОД 1: Через редактор (найпростіший)
# ================================================

# 1. Відкрийте PowerShell від адміністратора
# 2. Запустіть команду:

notepad $PROFILE

# 3. Додайте в кінець файлу:

# =============================================
# Команда для швидкого запуску очищення Windows
# =============================================
function Clean-Windows {
    $scriptPath = "C:\Users\R7\Documents\Clean\Windows-Cleanup.ps1"
    if (Test-Path $scriptPath) {
        Write-Host "🧹 Запуск скрипта очищення Windows..." -ForegroundColor Cyan
        & $scriptPath
    } else {
        Write-Host "❌ Скрипт не знайдено: $scriptPath" -ForegroundColor Red
    }
}

# 4. Збережіть файл (Ctrl+S)
# 5. Закрийте блокнот
# 6. Перезавантажте PowerShell
# 7. Більше не потребує! Просто введіть "Clean-Windows" і Enter


# ================================================
# МЕТОД 2: Через PowerShell команду (програмно)
# ================================================

# Копіюйте цю команду та вставте в PowerShell від адміністратора:

@'
# =============================================
# Команда для швидкого запуску очищення Windows
# =============================================
function Clean-Windows {
    $scriptPath = "C:\Users\R7\Documents\Clean\Windows-Cleanup.ps1"
    if (Test-Path $scriptPath) {
        Write-Host "🧹 Запуск скрипта очищення Windows..." -ForegroundColor Cyan
        & $scriptPath
    } else {
        Write-Host "❌ Скрипт не знайдено: $scriptPath" -ForegroundColor Red
    }
}
'@ | Add-Content -Path $PROFILE


# ================================================
# ІНШІ КОРИСНІ КОМАНДИ ДЛЯ ПРОФІЛЮ
# ================================================

# Додайте ці функції в профіль, якщо хочете:

# Функція для аналізу розміру дисків
function Get-FolderSize {
    param(
        [string]$Path = "C:\"
    )
    
    Get-ChildItem $Path -ErrorAction SilentlyContinue | 
    Where-Object { $_.PSIsContainer } | 
    ForEach-Object {
        $size = (Get-ChildItem $_.FullName -Recurse -Force -ErrorAction SilentlyContinue | 
        Measure-Object -Property Length -Sum).Sum
        [PSCustomObject]@{
            Name = $_.Name
            SizeGB = [math]::Round($size / 1GB, 2)
            SizeMB = [math]::Round($size / 1MB, 2)
        }
    } | 
    Sort-Object SizeGB -Descending | 
    Format-Table -AutoSize
}

# Функція для пошуку великих файлів
function Find-LargeFiles {
    param(
        [int]$SizeMB = 100,
        [string]$Path = "C:\"
    )
    
    Write-Host "Пошук файлів більше за $SizeMB МБ в $Path..." -ForegroundColor Cyan
    Get-ChildItem -Path $Path -File -Recurse -ErrorAction SilentlyContinue | 
    Where-Object { $_.Length -gt ($SizeMB * 1MB) } | 
    Select-Object FullName, @{Name="SizeMB"; Expression={[math]::Round($_.Length / 1MB, 2)}} | 
    Sort-Object SizeMB -Descending | 
    Format-Table -AutoSize
}

# Функція для очищення кошика
function Clear-Recycle {
    Write-Host "Очищення кошика..." -ForegroundColor Yellow
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
    Write-Host "✓ Кошик очищено" -ForegroundColor Green
}

# Функція для очищення тимчасових файлів
function Clean-Temp {
    Write-Host "Очищення тимчасових файлів..." -ForegroundColor Yellow
    
    Remove-Item $env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    
    Write-Host "✓ Тимчасові файли очищені" -ForegroundColor Green
}

# Функція для скидання DNS кешу
function Flush-DNSCache {
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        Write-Host "❌ Потребує прав адміністратора" -ForegroundColor Red
        return
    }
    
    Write-Host "Скидання DNS кешу..." -ForegroundColor Yellow
    Clear-DnsClientCache
    Write-Host "✓ DNS кеш скинуто" -ForegroundColor Green
}

# Функція для дефрагментації диска
function Optimize-Disk {
    param(
        [string]$Drive = "C"
    )
    
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        Write-Host "❌ Потребує прав адміністратора" -ForegroundColor Red
        return
    }
    
    Write-Host "⏳ Оптимізація диска $Drive`: ... (це може тривати тривалий час)" -ForegroundColor Yellow
    Optimize-Volume -DriveLetter $Drive -Defrag
    Write-Host "✓ Диск оптимізовано" -ForegroundColor Green
}

# Функція для виводу інформації про систему
function Show-SystemInfo {
    Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "ІНФОРМАЦІЯ ПРО СИСТЕМУ" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
    
    $os = Get-CimInstance -ClassName Win32_OperatingSystem
    $disk = Get-PSDrive C
    $mem = Get-CimInstance -ClassName Win32_ComputerSystem
    
    Write-Host "ОС: $($os.Caption)" -ForegroundColor White
    Write-Host "Версія: $($os.Version)" -ForegroundColor White
    Write-Host "RAM: $([math]::Round($mem.TotalPhysicalMemory / 1GB, 2)) ГБ" -ForegroundColor White
    Write-Host "Диск C: $([math]::Round($disk.Free / 1GB, 2)) ГБ вільно з $([math]::Round($disk.Used / 1GB + $disk.Free / 1GB, 2)) ГБ всього" -ForegroundColor White
    Write-Host "Назва комп'ютера: $($mem.Name)" -ForegroundColor White
    Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
}


# ================================================
# ЯК ВИКОРИСТОВУВАТИ ЦІ ФУНКЦІЇ
# ================================================

<#
Після додання функцій в профіль, ви можете використовувати такі команди:

Clean-Windows              # Запустити основне очищення
Get-FolderSize "C:\"      # Показати розмір папок (аналіз диска)
Find-LargeFiles 500 "C:\" # Знайти файли більше за 500 МБ
Clear-Recycle             # Очистити кошик
Clean-Temp                # Очистити тимчасові файли
Flush-DNSCache            # Скинути DNS кеш
Optimize-Disk C           # Дефрагментація диска C (для HDD)
Show-SystemInfo           # Показати інформацію про систему
#>


# ================================================
# ЯКЩО НЕ ЗНАЄТЕ ЯК РЕДАГУВАТИ ПРОФІЛЬ
# ================================================

# Просто запустіть у PowerShell від адміністратора:

# 1. Перевірити перший профіль:
$PROFILE

# 2. Перевірити наявність файлу:
Test-Path $PROFILE

# 3. Створити профіль (якщо не існує):
New-Item -Path $PROFILE -ItemType File -Force | Out-Null

# 4. Редагувати профіль:
notepad $PROFILE

# 5. Перезавантажити PowerShell

# Готово! 🎉

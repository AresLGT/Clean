# 📖 ШВИДКИЙ ДОВІДНИК - КОМАНДИ ОЧИЩЕННЯ

## 🎯 НАЙШВИДШИЙ СПОСІБ ЗАПУСКУ:

### **1️⃣  Спосіб для ледачих (3 клаки)**
```
Подвійний клік на → Launch-Cleanup.vbs
Дозвольте виконання → OK
Дозвольте виконання скрипта → Y
```

---

### **2️⃣  Спосіб через батник (2 кроки)**
```
ПКМ на → Run-Cleanup.bat 
Запустити як адміністратор
```

---

### **3️⃣  Спосіб в PowerShell (для продвинутих)**

**Крок 1:** Відкрийте PowerShell від адміністратора
- Натисніть `Win`
- Введіть: `powershell`
- Натисніть `Ctrl + Shift + Enter`

**Крок 2:** Вставте команду:
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; & "C:\Users\R7\Documents\Clean\Windows-Cleanup.ps1"
```

**Крок 3:** Натисніть Enter

---

## 🧹 ОКРЕМІ КОМАНДИ ОЧИЩЕННЯ

### Очистити тимчасові файли користувача:
```powershell
Remove-Item $env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue
```

### Очистити Windows Temp:
```powershell
Stop-Service wuauserv -Force
Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
Start-Service wuauserv
```

### Очистити Windows Update завантаження:
```powershell
Stop-Service wuauserv -Force
Remove-Item "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force
Start-Service wuauserv
```

### Очистити кошик:
```powershell
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
```

### Запустити DISM очищення:
```powershell
dism.exe /Online /Cleanup-Image /StartComponentCleanup
```

### Очистити браузер Edge кеш:
```powershell
Stop-Process -Name msedge -Force -ErrorAction SilentlyContinue
Remove-Item "$env:USERPROFILE\AppData\Local\Microsoft\Edge\User Data\Default\Cache\*" -Recurse -Force
```

### Очистити Chrome кеш:
```powershell
Stop-Process -Name chrome -Force -ErrorAction SilentlyContinue
Remove-Item "$env:USERPROFILE\AppData\Local\Google\Chrome\User Data\Default\Cache\*" -Recurse -Force
```

### Дефрагментація диска (якщо HDD):
```powershell
dfrag C: /U /V
```

### Оптимізація диска (для SSD):
```powershell
Set-Service -Name defragsvc -StartupType Disabled
Optimize-Volume -DriveLetter C -Defrag
```

---

## 📊 АНАЛІЗ РОЗМІРУ ДИСКІВ

### Дізнатися скільки місця займають папки:
```powershell
# Windows.old (старі версії Windows)
(Get-ChildItem "C:\Windows.old" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum / 1GB

# WinSxS (компоненти Windows)
(Get-ChildItem "C:\Windows\WinSxS" -Recurse -Force | Measure-Object -Property Length -Sum).Sum / 1GB

# Temp
(Get-ChildItem $env:TEMP -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum / 1GB

# ProgramFiles (встановлені програми)
(Get-ChildItem "C:\Program Files*" -Recurse -Force | Measure-Object -Property Length -Sum).Sum / 1GB
```

### Показати рейтинг найбільших папок:
```powershell
Get-ChildItem "C:\" -ErrorAction SilentlyContinue | 
Where-Object { $_.PSIsContainer } | 
ForEach-Object {
    $size = (Get-ChildItem $_.FullName -Recurse -Force -ErrorAction SilentlyContinue | 
    Measure-Object -Property Length -Sum).Sum / 1GB
    New-Object psobject -Property @{
        Name = $_.Name
        SizeGB = [math]::Round($size, 2)
    }
} | 
Sort-Object SizeGB -Descending | 
Format-Table -AutoSize
```

---

## 🔄 ПЛАНУВАННЯ АВТОМАТИЧНОГО ОЧИЩЕННЯ

### Створити завдання для щомісячного очищення:

```powershell
# Запустіть PowerShell від адміністратора та введіть:

$taskName = "Windows Monthly Cleanup"
$scriptPath = "C:\Users\R7\Documents\Clean\Windows-Cleanup.ps1"
$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At 02:00AM
$principal = New-ScheduledTaskPrincipal -UserId "SYSTEM" -LogonType ServiceAccount -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries $false

Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger `
    -Principal $principal -Settings $settings -Description "Глибоке очищення Windows"
```

### Перевірити зареєстровані завдання:
```powershell
Get-ScheduledTask | Where-Object {$_.TaskName -like "*Cleanup*"}
```

### Видалити завдання:
```powershell
Unregister-ScheduledTask -TaskName "Windows Monthly Cleanup" -Confirm:$false
```

---

## ⚡ ЦІННІ ПОРАДИ

### Отримати розмір папки в режимі реального часу:
```powershell
$folder = "C:\Users\R7\Documents"
(Get-ChildItem $folder -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum / 1GB
```

### Знайти великі файли (більше 100 МБ):
```powershell
Get-ChildItem -Path "C:" -File -Recurse -ErrorAction SilentlyContinue | 
Where-Object { $_.Length -gt 100MB } | 
Select-Object FullName, @{Name="SizeMB"; Expression={[math]::Round($_.Length / 1MB, 2)}} | 
Sort-Object SizeMB -Descending | 
Format-Table -AutoSize
```

### Видалити всі `.tmp` файли:
```powershell
Get-ChildItem -Path "C:" -Filter "*.tmp" -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Force
```

### Скинути DNSкеш:
```powershell
Clear-DnsClientCache
```

### Очистити буфер обміну:
```powershell
cmd /c "echo|clip"
```

---

## 📝 ПАРАМЕТРИ РЕЖИМІВ ОЧИЩЕННЯ

### Легка очистка (5 хв):
```powershell
# Тільки основні тимчасові файли
Remove-Item $env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
Clear-RecycleBin -Force
```

### Середня очистка (15 хв):
```powershell
# Запустіть половину скрипта (до WinSxS)
# + браузери, кеш, логи
```

### Глибока очистка (30+ хв):
```powershell
# Повний скрипт Windows-Cleanup.ps1
# + DISM очищення
# + Дефрагментація
```

---

**Вибирайте той метод, який вам найбільше подобається! 🚀**

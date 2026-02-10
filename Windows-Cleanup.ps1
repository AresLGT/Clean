# =================================================
# Windows Cleanup Script
# =================================================

# Check for admin rights
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "ERROR: Requires admin rights!" -ForegroundColor Red
    Exit 1
}

Write-Host ""
Write-Host "========== WINDOWS CLEANUP ==========" -ForegroundColor Cyan
Write-Host ""

$totalFreed = 0

# =================================================
# 1. TEMP FILES
# =================================================
Write-Host "Cleaning temp folders..." -ForegroundColor Cyan

# %TEMP%
$tempPath = $env:TEMP
if (Test-Path $tempPath) {
    $size = (Get-ChildItem $tempPath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "$tempPath\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Freed $mb MB from TEMP" -ForegroundColor Green
        $totalFreed += $size
    }
}

# Windows\Temp
if (Test-Path "C:\Windows\Temp") {
    $size = (Get-ChildItem "C:\Windows\Temp" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Freed $mb MB from C:\Windows\Temp" -ForegroundColor Green
        $totalFreed += $size
    }
}

# Prefetch
if (Test-Path "C:\Windows\Prefetch") {
    $size = (Get-ChildItem "C:\Windows\Prefetch" -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "C:\Windows\Prefetch\*" -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Freed $mb MB from Prefetch" -ForegroundColor Green
        $totalFreed += $size
    }
}

# =================================================
# 2. RECYCLE BIN
# =================================================
Write-Host "Cleaning recycle bin..." -ForegroundColor Cyan
$size = (Get-ChildItem "C:\`$Recycle.bin" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
Remove-Item "C:\`$Recycle.bin\*" -Recurse -Force -ErrorAction SilentlyContinue
if ($size -gt 0) {
    $mb = [math]::Round($size / 1MB, 2)
    Write-Host "  OK: Freed $mb MB" -ForegroundColor Green
    $totalFreed += $size
}

# =================================================
# 3. WINDOWS UPDATE
# =================================================
Write-Host "Cleaning Windows Update..." -ForegroundColor Cyan
Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
Stop-Service bits -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 1

if (Test-Path "C:\Windows\SoftwareDistribution\Download") {
    $size = (Get-ChildItem "C:\Windows\SoftwareDistribution\Download" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

Start-Service wuauserv -ErrorAction SilentlyContinue
Start-Service bits -ErrorAction SilentlyContinue

# =================================================
# 4. BROWSERS
# =================================================
Write-Host "Cleaning browsers..." -ForegroundColor Cyan

$userProfile = $env:USERPROFILE

# Edge
$edgePath = "$userProfile\AppData\Local\Microsoft\Edge\User Data\Default\Cache"
if (Test-Path $edgePath) {
    $size = (Get-ChildItem $edgePath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "$edgePath\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Edge - freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

# Chrome
$chromePath = "$userProfile\AppData\Local\Google\Chrome\User Data\Default\Cache"
if (Test-Path $chromePath) {
    $size = (Get-ChildItem $chromePath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "$chromePath\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Chrome - freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

# =================================================
# 5. LOGS
# =================================================
Write-Host "Cleaning logs..." -ForegroundColor Cyan

# Minidump
if (Test-Path "C:\Windows\Minidump") {
    $size = (Get-ChildItem "C:\Windows\Minidump" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "C:\Windows\Minidump\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Minidump - freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

# CBS Logs
if (Test-Path "C:\Windows\Logs\CBS") {
    $size = (Get-ChildItem "C:\Windows\Logs\CBS" -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "C:\Windows\Logs\CBS\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: CBS logs - freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

# =================================================
# 6. RECENT ITEMS
# =================================================
Write-Host "Cleaning Recent items..." -ForegroundColor Cyan

$recentPath = "$userProfile\AppData\Roaming\Microsoft\Windows\Recent"
if (Test-Path $recentPath) {
    $size = (Get-ChildItem $recentPath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    Remove-Item "$recentPath\*" -Recurse -Force -ErrorAction SilentlyContinue
    if ($size -gt 0) {
        $mb = [math]::Round($size / 1MB, 2)
        Write-Host "  OK: Freed $mb MB" -ForegroundColor Green
        $totalFreed += $size
    }
}

# =================================================
# RESULTS
# =================================================
Write-Host ""
Write-Host "========== RESULTS ==========" -ForegroundColor Cyan
$freedGB = [math]::Round($totalFreed / 1GB, 2)
Write-Host "Total freed: $freedGB GB" -ForegroundColor Green
Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

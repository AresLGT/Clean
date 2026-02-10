# Windows Cleanup GUI Launcher - with Admin Check

# Check if running as admin
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    # Re-run as admin
    $script = $MyInvocation.MyCommand.Definition
    $scriptDir = Split-Path -Parent $script
    $guiScript = Join-Path $scriptDir "Windows-Cleanup-GUI.ps1"
    Start-Process PowerShell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$guiScript`"" -Verb RunAs
    exit
}

# Running as admin - launch the GUI
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$guiScript = Join-Path $scriptDir "Windows-Cleanup-GUI.ps1"

if (Test-Path $guiScript) {
    & $guiScript
} else {
    [System.Windows.Forms.MessageBox]::Show("Cannot find Windows-Cleanup-GUI.ps1", "Error")
}

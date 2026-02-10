# Windows Cleanup GUI - Fast Direct Execution

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Hide console
Add-Type -Name Window -Namespace Console -MemberDefinition @'
[DllImport("Kernel32.dll")]
public static extern IntPtr GetConsoleWindow();
[DllImport("User32.dll")]
public static extern bool ShowWindow(IntPtr hWnd, Int32 nCmdShow);
'@

$console = [Console.Window]::GetConsoleWindow()
[Console.Window]::ShowWindow($console, 0) | Out-Null

# Colors
$darkBg = [System.Drawing.Color]::FromArgb(30, 30, 30)
$darkAccent = [System.Drawing.Color]::FromArgb(45, 45, 45)
$lightText = [System.Drawing.Color]::FromArgb(230, 230, 230)
$accentColor = [System.Drawing.Color]::FromArgb(0, 122, 204)
$successColor = [System.Drawing.Color]::FromArgb(76, 175, 80)

# Form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Windows Cleanup"
$form.Size = New-Object System.Drawing.Size(450, 620)
$form.StartPosition = "CenterScreen"
$form.BackColor = $darkBg
$form.ForeColor = $lightText
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.MinimizeBox = $false

# Title
$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "CLEANUP"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 20, [System.Drawing.FontStyle]::Bold)
$titleLabel.Location = New-Object System.Drawing.Point(20, 20)
$titleLabel.Size = New-Object System.Drawing.Size(410, 40)
$titleLabel.ForeColor = $accentColor
$form.Controls.Add($titleLabel)

# Line
$linePanel = New-Object System.Windows.Forms.Panel
$linePanel.Location = New-Object System.Drawing.Point(0, 70)
$linePanel.Size = New-Object System.Drawing.Size(450, 1)
$linePanel.BackColor = $darkAccent
$form.Controls.Add($linePanel)

# Subtitle
$subtitleLabel = New-Object System.Windows.Forms.Label
$subtitleLabel.Text = "Select items to clean:"
$subtitleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$subtitleLabel.Location = New-Object System.Drawing.Point(20, 80)
$subtitleLabel.Size = New-Object System.Drawing.Size(410, 20)
$subtitleLabel.ForeColor = $lightText
$form.Controls.Add($subtitleLabel)

# Checkboxes
$cbTemp = New-Object System.Windows.Forms.CheckBox
$cbTemp.Text = "Temp Files"; $cbTemp.Location = New-Object System.Drawing.Point(30, 110); $cbTemp.Size = New-Object System.Drawing.Size(390, 25); $cbTemp.Checked = $true
$cbTemp.BackColor = $darkBg; $cbTemp.ForeColor = $lightText; $form.Controls.Add($cbTemp)

$cbBin = New-Object System.Windows.Forms.CheckBox
$cbBin.Text = "Recycle Bin"; $cbBin.Location = New-Object System.Drawing.Point(30, 140); $cbBin.Size = New-Object System.Drawing.Size(390, 25); $cbBin.Checked = $true
$cbBin.BackColor = $darkBg; $cbBin.ForeColor = $lightText; $form.Controls.Add($cbBin)

$cbUpdate = New-Object System.Windows.Forms.CheckBox
$cbUpdate.Text = "Windows Updates"; $cbUpdate.Location = New-Object System.Drawing.Point(30, 170); $cbUpdate.Size = New-Object System.Drawing.Size(390, 25); $cbUpdate.Checked = $true
$cbUpdate.BackColor = $darkBg; $cbUpdate.ForeColor = $lightText; $form.Controls.Add($cbUpdate)

$cbBrowser = New-Object System.Windows.Forms.CheckBox
$cbBrowser.Text = "Browser Cache"; $cbBrowser.Location = New-Object System.Drawing.Point(30, 200); $cbBrowser.Size = New-Object System.Drawing.Size(390, 25); $cbBrowser.Checked = $true
$cbBrowser.BackColor = $darkBg; $cbBrowser.ForeColor = $lightText; $form.Controls.Add($cbBrowser)

$cbLogs = New-Object System.Windows.Forms.CheckBox
$cbLogs.Text = "System Logs"; $cbLogs.Location = New-Object System.Drawing.Point(30, 230); $cbLogs.Size = New-Object System.Drawing.Size(390, 25); $cbLogs.Checked = $true
$cbLogs.BackColor = $darkBg; $cbLogs.ForeColor = $lightText; $form.Controls.Add($cbLogs)

$cbRecent = New-Object System.Windows.Forms.CheckBox
$cbRecent.Text = "Recent Items"; $cbRecent.Location = New-Object System.Drawing.Point(30, 260); $cbRecent.Size = New-Object System.Drawing.Size(390, 25); $cbRecent.Checked = $true
$cbRecent.BackColor = $darkBg; $cbRecent.ForeColor = $lightText; $form.Controls.Add($cbRecent)

# Status label
$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "Ready"; $statusLabel.Location = New-Object System.Drawing.Point(20, 300); $statusLabel.Size = New-Object System.Drawing.Size(410, 20)
$statusLabel.ForeColor = $successColor; $form.Controls.Add($statusLabel)

# Time label
$timeLabel = New-Object System.Windows.Forms.Label
$timeLabel.Text = ""; $timeLabel.Location = New-Object System.Drawing.Point(20, 320); $timeLabel.Size = New-Object System.Drawing.Size(410, 20)
$timeLabel.ForeColor = $accentColor; $timeLabel.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$form.Controls.Add($timeLabel)

# Progress bar
$progressBar = New-Object System.Windows.Forms.ProgressBar
$progressBar.Location = New-Object System.Drawing.Point(20, 350); $progressBar.Size = New-Object System.Drawing.Size(410, 8); $progressBar.Value = 0
$form.Controls.Add($progressBar)

# Results
$resultsBox = New-Object System.Windows.Forms.TextBox
$resultsBox.Multiline = $true; $resultsBox.ScrollBars = "Vertical"; $resultsBox.Location = New-Object System.Drawing.Point(20, 370)
$resultsBox.Size = New-Object System.Drawing.Size(410, 130); $resultsBox.ReadOnly = $true; $resultsBox.BackColor = $darkAccent
$resultsBox.ForeColor = $lightText; $resultsBox.Font = New-Object System.Drawing.Font("Consolas", 9); $resultsBox.BorderStyle = "FixedSingle"
$form.Controls.Add($resultsBox)

# Button
$btnStart = New-Object System.Windows.Forms.Button
$btnStart.Text = "START"; $btnStart.Location = New-Object System.Drawing.Point(20, 510); $btnStart.Size = New-Object System.Drawing.Size(410, 45)
$btnStart.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold); $btnStart.BackColor = $accentColor; $btnStart.ForeColor = "White"
$btnStart.FlatStyle = "Flat"; $btnStart.FlatAppearance.BorderSize = 0; $form.Controls.Add($btnStart)

# Global state
$script:resultsText = @()
$script:startTime = $null
$script:totalFreed = 0
$script:stepsDone = 0

# Append result with refresh
function AppendResult {
    param([string]$text)
    $script:resultsText += $text
    $resultsBox.Clear()
    $resultsBox.Text = ($script:resultsText -join "`n")
    $resultsBox.SelectionStart = $resultsBox.TextLength
    $resultsBox.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

# Timer for time display
$timer = New-Object System.Timers.Timer
$timer.Interval = 500

$timer.add_Elapsed({
    if ($script:startTime) {
        $elapsed = (Get-Date) - $script:startTime
        $seconds = [int]$elapsed.TotalSeconds
        $timeLabel.Text = "Elapsed: $([int]($seconds/60)) m $($seconds % 60) s"
    }
})

# Quick clean path
function QuickClean {
    param([string]$path, [string]$label)
    if (Test-Path $path) {
        try {
            $before = (Get-ChildItem $path -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
            if ($before -gt 0) {
                Remove-Item "$path\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
                $mb = '{0:0.0}' -f ($before/1MB)
                AppendResult "$label`: $mb MB"
                $script:totalFreed += $before
            }
        } catch {}
    }
}

# Main cleanup function
$btnStart.Add_Click({
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        [System.Windows.Forms.MessageBox]::Show("Requires Administrator Privileges!", "Error", [System.Windows.Forms.MessageBoxButtons]::OK) | Out-Null
        return
    }
    
    $btnStart.Enabled = $false
    $script:resultsText = @()
    $resultsBox.Clear()
    $progressBar.Value = 0
    $statusLabel.Text = "Cleaning..."
    $statusLabel.ForeColor = $accentColor
    $script:startTime = Get-Date
    $script:totalFreed = 0
    $script:stepsDone = 0
    $timer.Start()
    
    [System.Windows.Forms.Application]::DoEvents()
    
    # Calculate steps
    $totalSteps = ([int]$cbTemp.Checked) + ([int]$cbBin.Checked) + ([int]$cbUpdate.Checked) + `
                  ([int]$cbBrowser.Checked) + ([int]$cbLogs.Checked) + ([int]$cbRecent.Checked)
    
    # Step 1: Temp Files
    if ($cbTemp.Checked) {
        $script:stepsDone++
        AppendResult ">>> Temp Files..."
        QuickClean $env:TEMP "Temp"
        QuickClean "C:\Windows\Temp" "System Temp"
        QuickClean "C:\Windows\Prefetch" "Prefetch"
        $progressBar.Value = [int](($script:stepsDone / $totalSteps) * 100)
        Start-Sleep -Milliseconds 100
    }
    
    # Step 2: Recycle Bin
    if ($cbBin.Checked) {
        $script:stepsDone++
        AppendResult ">>> Recycle Bin..."
        QuickClean "C:\`$Recycle.bin" "Recycle Bin"
        $progressBar.Value = [int](($script:stepsDone / $totalSteps) * 100)
        Start-Sleep -Milliseconds 100
    }
    
    # Step 3: Updates
    if ($cbUpdate.Checked) {
        $script:stepsDone++
        AppendResult ">>> Windows Updates..."
        Stop-Service wuauserv -Force -ErrorAction SilentlyContinue 2>$null
        Stop-Service bits -Force -ErrorAction SilentlyContinue 2>$null
        Start-Sleep -Milliseconds 300
        QuickClean "C:\Windows\SoftwareDistribution\Download" "Updates"
        Start-Service wuauserv -ErrorAction SilentlyContinue 2>$null
        Start-Service bits -ErrorAction SilentlyContinue 2>$null
        $progressBar.Value = [int](($script:stepsDone / $totalSteps) * 100)
        Start-Sleep -Milliseconds 100
    }
    
    # Step 4: Browser
    if ($cbBrowser.Checked) {
        $script:stepsDone++
        AppendResult ">>> Browser Cache..."
        $userProfile = $env:USERPROFILE
        QuickClean "$userProfile\AppData\Local\Microsoft\Edge\User Data\Default\Cache" "Edge Cache"
        QuickClean "$userProfile\AppData\Local\Google\Chrome\User Data\Default\Cache" "Chrome Cache"
        $progressBar.Value = [int](($script:stepsDone / $totalSteps) * 100)
        Start-Sleep -Milliseconds 100
    }
    
    # Step 5: Logs
    if ($cbLogs.Checked) {
        $script:stepsDone++
        AppendResult ">>> System Logs..."
        QuickClean "C:\Windows\Minidump" "Minidump"
        QuickClean "C:\Windows\Logs\CBS" "CBS Logs"
        $progressBar.Value = [int](($script:stepsDone / $totalSteps) * 100)
        Start-Sleep -Milliseconds 100
    }
    
    # Step 6: Recent
    if ($cbRecent.Checked) {
        $script:stepsDone++
        AppendResult ">>> Recent Items..."
        $userProfile = $env:USERPROFILE
        QuickClean "$userProfile\AppData\Roaming\Microsoft\Windows\Recent" "Recent Items"
        $progressBar.Value = 100
        Start-Sleep -Milliseconds 100
    }
    
    $timer.Stop()
    
    # Final message
    $elapsed = (Get-Date) - $script:startTime
    $totalSeconds = [int]$elapsed.TotalSeconds
    $minutes = [int]($totalSeconds / 60)
    $secs = $totalSeconds % 60
    $gb = [math]::Round($script:totalFreed / 1GB, 2)
    
    AppendResult ""
    AppendResult ">>> COMPLETE"
    AppendResult "Freed: $gb GB | Time: $minutes m $secs s"
    
    $statusLabel.Text = "Complete!"
    $statusLabel.ForeColor = $successColor
    $timeLabel.Text = ""
    
    [System.Windows.Forms.Application]::DoEvents()
    Start-Sleep -Milliseconds 500
    $btnStart.Enabled = $true
})

$form.Show() | Out-Null
[System.Windows.Forms.Application]::Run()

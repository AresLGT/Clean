' Windows Cleanup - Call PowerShell Launcher
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

scriptDir = objFSO.GetParentFolderName(WScript.ScriptFullName)
launcherScript = scriptDir & "\Launch-GUI.ps1"

' Run PowerShell launcher (not hidden, so UAC can show)
objShell.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -File """ & launcherScript & """", 1, False

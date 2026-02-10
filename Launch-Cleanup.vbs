' ================================================
' ЗАПУСК СКРИПТА ОЧИЩЕННЯ WINDOWS З ПРАВАМИ АДМІНІСТРАТОРА
' Подвійний клік для запуску
' ================================================

Set objShell = CreateObject("Shell.Application")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Отримання шляху до папки скрипта
strScriptDir = objFSO.GetParentFolderName(WScript.ScriptFullName)
strBatchFile = objShell.ExpandEnvironmentStrings(strScriptDir & "\Run-Cleanup.bat")

' Перевірка наявності батника
If Not objFSO.FileExists(strBatchFile) Then
    MsgBox "❌ Помилка: Файл Run-Cleanup.bat не знайдено!" & vbCrLf & vbCrLf & _
           "Очікуваний шлях: " & strBatchFile, 16, "ПОМИЛКА"
    WScript.Quit 1
End If

' Показування повідомлення про започаття
MsgBox "✓ Скрипт очищення Windows запускається..." & vbCrLf & vbCrLf & _
       "⚠️  ВАЖЛИВО:" & vbCrLf & _
       "  • Закрийте всі програми перед запуском" & vbCrLf & _
       "  • Дозвольте виконання скрипта" & vbCrLf & _
       "  • Процес може тривати 10-30 хвилин", 64, "ЗАПУСК ОЧИЩЕННЯ"

' Запуск батника з правами адміністратора
On Error Resume Next
objShell.ShellExecute strBatchFile, "", strScriptDir, "runas", 1

If Err.Number <> 0 Then
    MsgBox "⚠️  Виникла помилка при запуску!" & vbCrLf & vbCrLf & _
           "Помилка: " & Err.Description & vbCrLf & vbCrLf & _
           "Спробуйте запустити Run-Cleanup.bat вручну від адміністратора.", 48, "ПОМИЛКА"
End If

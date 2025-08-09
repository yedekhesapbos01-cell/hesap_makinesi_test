# Create Desktop shortcut to run local server
$desktop = [Environment]::GetFolderPath('Desktop')
$shortcutPath = Join-Path $desktop 'Bilimsel Hesap Makinesi.lnk'
$scriptPath = Join-Path $PSScriptRoot 'run_local.ps1'

$wsh = New-Object -ComObject WScript.Shell
$shortcut = $wsh.CreateShortcut($shortcutPath)
$shortcut.TargetPath = 'powershell.exe'
$shortcut.Arguments  = "-ExecutionPolicy Bypass -File `"$scriptPath`""
$shortcut.WorkingDirectory = $PSScriptRoot
$shortcut.WindowStyle = 1
$shortcut.IconLocation = "%SystemRoot%\\System32\\shell32.dll, 167"
$shortcut.Description = 'Bilimsel Hesap Makinesi (Yerel)'
$shortcut.Save()

Write-Host "Kısayol oluşturuldu: $shortcutPath" -ForegroundColor Green

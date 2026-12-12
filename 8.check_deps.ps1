Write-Host "=== 1. Читаем Readme.txt ===" -ForegroundColor Cyan
Get-Content "D:\!Машины\Софт\Nissan\Nissan Consult\73_НЕработает\CONSULT-III+_V73.10.00-73.20.00\Readme.txt"

Write-Host "`n=== 2. Проверяем наличие MSXML 6 ===" -ForegroundColor Cyan
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "MSXML" } |
    Select-Object DisplayName, DisplayVersion

Write-Host "=== 3. Проверяем свойства adminpak.exe ===" -ForegroundColor Cyan
Get-Item "D:\!Машины\Софт\Nissan\Nissan Consult\73_НЕработает\CONSULT-III+_V73.10.00-73.20.00\adminpak.exe" |
    Select-Object Name, Length, @{N='Description';E={$_.VersionInfo.FileDescription}}

Write-Host "`n=== 2. Проверяем наличие MSXML 6 ===" -ForegroundColor Cyan
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "MSXML" } |
    Select-Object DisplayName, DisplayVersion

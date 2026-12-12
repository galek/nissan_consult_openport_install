# Тихий режим
Start-Process "msiexec.exe" -ArgumentList "/i `"C:\install\NC3P_V73.10.00\msxml6_x86.msi`" /qn" -Wait

Write-Host "`n=== 2. Проверяем наличие MSXML 6 ===" -ForegroundColor Cyan
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "MSXML" } |
    Select-Object DisplayName, DisplayVersions
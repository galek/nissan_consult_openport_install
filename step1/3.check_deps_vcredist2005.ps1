# Проверяем что установка vcredist2005 прошла
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "Visual C\+\+ 2005" } |
    Select-Object DisplayName, DisplayVersion

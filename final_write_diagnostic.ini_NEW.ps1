$drvPath = "C:\Soft\Carsoft\OpenECU\OpenPort 2.0\drivers\openport 2.0"

Write-Host "=== 1. Установка .inf драйверов через pnputil ===" -ForegroundColor Cyan
Get-ChildItem $drvPath -Recurse -Filter "*.inf" | ForEach-Object {
    Write-Host "Устанавливаем: $($_.Name)"
    pnputil.exe /add-driver "$($_.FullName)" /install
}

Write-Host "`n=== 2. Проверка наличия op20pt32.dll ===" -ForegroundColor Cyan
$dll = Get-ChildItem "C:\Soft\Carsoft\OpenECU" -Recurse -Filter "op20pt32.dll" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($dll) {
    Copy-Item $dll.FullName "C:\Windows\SysWOW64\op20pt32.dll" -Force
    Write-Host "[OK] Библиотека op20pt32.dll скопирована в SysWOW64" -ForegroundColor Green
}

Write-Host "`n=== 3. Проверка записи в реестре PassThruSupport.04.04 ===" -ForegroundColor Cyan
Get-ChildItem "HKLM:\SOFTWARE\WOW6432Node\PassThruSupport.04.04" -ErrorAction SilentlyContinue |
    Get-ItemProperty |
    Select-Object PSChildName, Name, FunctionLibrary |
    Format-List

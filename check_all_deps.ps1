Write-Host "=== 1. Проверка .NET Framework 3.5 ===" -ForegroundColor Cyan
$net35 = Get-WindowsOptionalFeature -Online -FeatureName NetFx3
Write-Host "Статус NetFx3: $($net35.State)"

Write-Host "`n=== 2. Проверка Visual C++ Redistributable (x86) ===" -ForegroundColor Cyan
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "Visual C\+\+ 200[58].*x86" } |
    Select-Object DisplayName, DisplayVersion | Format-Table -AutoSize

Write-Host "=== 3. Проверка ключей реестра NISSAN (Wow6432Node) ===" -ForegroundColor Cyan
$regPaths = @(
    "HKLM:\SOFTWARE\WOW6432Node\NISSAN",
    "HKLM:\SOFTWARE\WOW6432Node\NISSAN\CheckCF18",
    "HKLM:\SOFTWARE\WOW6432Node\NISSAN\CheckOperationPC"
)
foreach ($path in $regPaths) {
    if (Test-Path $path) {
        Write-Host "[OK] $path" -ForegroundColor Green
        Get-ItemProperty $path | Select-Object * -ExcludeProperty PS* | Format-List
    } else {
        Write-Host "[ОШИБКА] Не найден путь: $path" -ForegroundColor Red
    }
}

Write-Host "=== 4. Проверка пути установки и diagnostictool.ini ===" -ForegroundColor Cyan
$iniPath = "C:\CONSULT-III_plus\System\Application\ApplicationData\CommonSetting\diagnostictool.ini"
if (Test-Path $iniPath) {
    Write-Host "[OK] Файл diagnostictool.ini найден:" -ForegroundColor Green
    Get-Content $iniPath | Select-String -Pattern "device|vi_device_name"
} else {
    Write-Host "[ОШИБКА] Файл не найден по пути: $iniPath" -ForegroundColor Red
}

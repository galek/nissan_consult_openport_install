# удали меня

Write-Host "=== 4. Проверка пути установки и diagnostictool.ini ===" -ForegroundColor Cyan
$iniPath = "C:\CONSULT-III_plus\System\Application\ApplicationData\CommonSetting\diagnostictool.ini"
if (Test-Path $iniPath) {
    Write-Host "[OK] Файл diagnostictool.ini найден:" -ForegroundColor Green
    Get-Content $iniPath | Select-String -Pattern "device|vi_device_name"
} else {
    Write-Host "[ОШИБКА] Файл не найден по пути: $iniPath" -ForegroundColor Red
}

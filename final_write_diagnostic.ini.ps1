Write-Host "=== 1. Проверка драйвера OpenPort 2.0 в реестре ===" -ForegroundColor Cyan
$op = Get-ChildItem "HKLM:\SOFTWARE\WOW6432Node\PassThruSupport.04.04" -ErrorAction SilentlyContinue |
    Get-ItemProperty |
    Where-Object { $_.Name -match "OpenPort" } |
    Select-Object -First 1

if ($op) {
    Write-Host "[OK] Драйвер найден: $($op.Name)" -ForegroundColor Green
    Write-Host "Библиотека: $($op.FunctionLibrary)"

    Write-Host "`n=== 2. Прописка в diagnostictool.ini ===" -ForegroundColor Cyan
    $iniPath = "C:\CONSULT-III_plus\System\Application\ApplicationData\CommonSetting\diagnostictool.ini"
    Copy-Item $iniPath "$iniPath.bak" -Force
    $content = Get-Content $iniPath -Raw
    
    if ($content -match "\[device\]") {
        $content = $content -replace "(?m)^vi_device_name=.*$", "vi_device_name=$($op.Name)"
        if ($content -notmatch "vi_device_name=") {
            $content = $content -replace "\[device\]", "[device]`r`nvi_device_name=$($op.Name)"
        }
        Set-Content -Path $iniPath -Value $content -Encoding Default
    } else {
        Add-Content -Path $iniPath -Value "`r`n[device]`r`nvi_device_name=$($op.Name)" -Encoding Default
    }
    Write-Host "[OK] Конфиг обновлён:" -ForegroundColor Green
    Get-Content $iniPath
} else {
    Write-Host "[ОШИБКА] Драйвер OpenPort 2.0 не появился в реестре. Проверьте Диспетчер устройств!" -ForegroundColor Red
}

$iniPath = "C:\CONSULT-III_plus\System\Application\ApplicationData\CommonSetting\diagnostictool.ini"
Copy-Item $iniPath "$iniPath.bak" -Force

$deviceName = "OpenPort 2.0 J2534 ISO/CAN/VPW/PWM"
$content = Get-Content $iniPath -Raw

if ($content -match "\[device\]") {
    if ($content -match "(?m)^vi_device_name=") {
        $content = $content -replace "(?m)^vi_device_name=.*$", "vi_device_name=$deviceName"
    } else {
        $content = $content -replace "\[device\]", "[device]`r`nvi_device_name=$deviceName"
    }
    Set-Content -Path $iniPath -Value $content -Encoding Default
} else {
    Add-Content -Path $iniPath -Value "`r`n[device]`r`nvi_device_name=$deviceName" -Encoding Default
}

Write-Host "[OK] Текущее содержимое diagnostictool.ini:" -ForegroundColor Green
Get-Content $iniPath

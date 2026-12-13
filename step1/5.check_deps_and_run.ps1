Write-Host "=== 0. Проверяем свойства adminpak.exe ===" -ForegroundColor Cyan
Get-Item "D:\!Машины\Софт\Nissan\Nissan Consult\73_НЕработает\CONSULT-III+_V73.10.00-73.20.00\adminpak.exe" |
    Select-Object Name, Length, @{N='Description';E={$_.VersionInfo.FileDescription}}
    
Write-Host "=== 1. Проверка файла msxml6.dll в SysWOW64 ===" -ForegroundColor Cyan
Get-Item "C:\Windows\SysWOW64\msxml*.dll" | Select-Object Name, VersionInfo

Write-Host "=== 2. Проверка .NET Framework 3.5 ===" -ForegroundColor Cyan
$net35 = Get-WindowsOptionalFeature -Online -FeatureName NetFx3
Write-Host "Статус NetFx3: $($net35.State)"

Write-Host "`n=== 3. Проверка Visual C++ Redistributable (x86) ===" -ForegroundColor Cyan
Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -match "Visual C\+\+ 200[58].*x86" } |
    Select-Object DisplayName, DisplayVersion | Format-Table -AutoSize

Write-Host "=== 4. Проверка ключей реестра NISSAN (Wow6432Node) ===" -ForegroundColor Cyan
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


Write-Host "`n=== 5. Проверка отсутствующих DLL рядом с Consult4.exe ===" -ForegroundColor Cyan
$binPath = "C:\CONSULT-III_plus\System\Application\bin"
Get-ChildItem $binPath -Filter "*.exe" | Select-Object Name, Length

Write-Host "`n=== 6. Запуск Consult4.exe и перехват кода выхода ===" -ForegroundColor Cyan
$proc = Start-Process -FilePath "$binPath\Consult4.exe" -WorkingDirectory $binPath -PassThru
Start-Sleep -Seconds 3
if ($proc.HasExited) {
    Write-Host "Процесс завершился с кодом выхода (ExitCode): $($proc.ExitCode) (0x$($proc.ExitCode.ToString('X')))" -ForegroundColor Red
} else {
    Write-Host "Процесс работает! PID: $($proc.Id)" -ForegroundColor Green
}

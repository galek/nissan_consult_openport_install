Write-Host "=== 1. Проверка файла msxml6.dll в SysWOW64 ===" -ForegroundColor Cyan
Get-Item "C:\Windows\SysWOW64\msxml*.dll" | Select-Object Name, VersionInfo

Write-Host "`n=== 2. Проверка отсутствующих DLL рядом с Consult4.exe ===" -ForegroundColor Cyan
$binPath = "C:\CONSULT-III_plus\System\Application\bin"
Get-ChildItem $binPath -Filter "*.exe" | Select-Object Name, Length

Write-Host "`n=== 3. Запуск Consult4.exe и перехват кода выхода ===" -ForegroundColor Cyan
$proc = Start-Process -FilePath "$binPath\Consult4.exe" -WorkingDirectory $binPath -PassThru
Start-Sleep -Seconds 3
if ($proc.HasExited) {
    Write-Host "Процесс завершился с кодом выхода (ExitCode): $($proc.ExitCode) (0x$($proc.ExitCode.ToString('X')))" -ForegroundColor Red
} else {
    Write-Host "Процесс работает! PID: $($proc.Id)" -ForegroundColor Green
}

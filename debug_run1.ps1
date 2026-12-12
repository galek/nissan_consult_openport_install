Write-Host "=== Проверка исполняемого файла ===" -ForegroundColor Cyan
$exe = "C:\CONSULT-III_plus\System\Application\Consult3plus.exe"
if (Test-Path $exe) {
    Write-Host "[OK] Файл найден: $exe" -ForegroundColor Green
} else {
    Write-Host "[ОШИБКА] Не найден $exe — программа установилась не полностью!" -ForegroundColor Red
}

Write-Host "`n=== Свежие логи в C:\CONSULT-III_plus\Logs ===" -ForegroundColor Cyan
Get-ChildItem "C:\CONSULT-III_plus\Logs" -Recurse -File -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 5 FullName, LastWriteTime, Length |
    Format-Table -AutoSize

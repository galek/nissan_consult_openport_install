$exe = "C:\CONSULT-III_plus\System\Application\bin\Consult4.exe"
Start-Process -FilePath $exe -WorkingDirectory "C:\CONSULT-III_plus\System\Application\bin" -Verb RunAs
Start-Sleep -Seconds 3
Get-Process -Name "Consult4" -ErrorAction SilentlyContinue | Select-Object Name, Id, MainWindowTitle

Get-WinEvent -FilterHashtable @{LogName='Application'; Level=2} -MaxEvents 15 |
    Where-Object { $_.Message -match "Consult4|KERNELBASE|MSVCR80|clr" } |
    Select-Object TimeCreated, Id, Message | Format-List

Get-Content "C:\CONSULT-III_plus\Logs\Installer\InstallLog_Patch.txt" -Tail 25

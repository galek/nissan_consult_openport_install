# Run PowerShell as Administrator
$base = "HKLM:\SOFTWARE\WOW6432Node\NISSAN"
$c3p = "$base\CONSULT-III_plus"

# Create required registry keys
$keys = @(
    $base,
    "$base\CheckCF18",
    "$base\CheckOperationPC",
    $c3p,
    "$c3p\CurrentVersion",
    "$c3p\Setup"
)

foreach ($k in $keys) {
    if (-not (Test-Path $k)) {
        New-Item -Path $k -Force | Out-Null
    }
}

# 1. Bypass Toughbook hardware checks
Set-ItemProperty -Path "$base\CheckCF18" -Name "CheckResult" -Value 1 -Type DWord
Set-ItemProperty -Path "$base\CheckOperationPC" -Name "CheckResult" -Value 1 -Type DWord

# 2. Core application paths (verify your folder is C:\CONSULT-III_plus)
Set-ItemProperty -Path $c3p -Name "InstallDir" -Value "C:\CONSULT-III_plus" -Type String
Set-ItemProperty -Path $c3p -Name "AppPath" -Value "C:\CONSULT-III_plus\System\Application" -Type String
Set-ItemProperty -Path $c3p -Name "DataPath" -Value "C:\CONSULT-III_plus\System\Application\ApplicationData" -Type String

# 3. Version and environment flags
Set-ItemProperty -Path "$c3p\CurrentVersion" -Name "Version" -Value "75.11.00" -Type String
Set-ItemProperty -Path "$c3p\Setup" -Name "InstallType" -Value "Full" -Type String
Set-ItemProperty -Path "$c3p\Setup" -Name "UseJ2534" -Value 1 -Type DWord

Write-Host "Consult III Plus 32-bit registry entries restored." -ForegroundColor Green


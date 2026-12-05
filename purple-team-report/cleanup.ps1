# Post-Engagement Cleanup Verification Script
Write-Host "[*] Starting Red Team Lab Cleanup..." -ForegroundColor Cyan

# 1. Persistence ke liye banayi gayi Registry Run key hatana
$regPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
if (Get-ItemProperty -Path $regPath -Name "UpdaterSync" -ErrorAction SilentlyContinue) {
    Remove-ItemProperty -Path $regPath -Name "UpdaterSync"
    Write-Host "[+] Removed Registry Run key: UpdaterSync" -ForegroundColor Green
}

# 2. Test ke liye banaya gaya fake local admin account hatana
$testUser = "svc_audit_temp"
if (Get-LocalUser -Name $testUser -ErrorAction SilentlyContinue) {
    Remove-LocalUser -Name $testUser
    Write-Host "[+] Removed temporary local account: $testUser" -ForegroundColor Green
}

# 3. Temporary payload files delete karna
$payloadPath = "C:\Users\Public\telemetry.js"
if (Test-Path $payloadPath) {
    Remove-Item -Path $payloadPath -Force
    Write-Host "[+] Deleted dropped payload: $payloadPath" -ForegroundColor Green
}

Write-Host "[*] Cleanup completed. System restored to baseline." -ForegroundColor Cyan

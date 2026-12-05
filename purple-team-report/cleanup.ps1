# Post-engagement lab cleanup and baseline verification script
Write-Host "[*] Starting Red Team Lab Cleanup..." -ForegroundColor Cyan

# Remove HKCU Run key added for persistence
$regPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
if (Get-ItemProperty -Path $regPath -Name "UpdaterSync" -ErrorAction SilentlyContinue) {
    Remove-ItemProperty -Path $regPath -Name "UpdaterSync"
    Write-Host "[+] Removed Registry Run key: UpdaterSync" -ForegroundColor Green
}

# Remove temporary local account created during testing
$testUser = "svc_audit_temp"
if (Get-LocalUser -Name $testUser -ErrorAction SilentlyContinue) {
    Remove-LocalUser -Name $testUser
    Write-Host "[+] Removed temporary local account: $testUser" -ForegroundColor Green
}

# Clean up dropped payload artifact from disk
$payloadPath = "C:\Users\Public\telemetry.js"
if (Test-Path $payloadPath) {
    Remove-Item -Path $payloadPath -Force
    Write-Host "[+] Deleted dropped payload: $payloadPath" -ForegroundColor Green
}

Write-Host "[*] Cleanup completed. System restored to baseline." -ForegroundColor Cyan

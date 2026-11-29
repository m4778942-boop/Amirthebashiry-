# PowerShell script to set up Windows 10 with Tailscale + RDP for phone access
# Run as Administrator
# WARNING: Credentials are hardcoded. Keep this repo private!

Write-Host "Windows 10 Tailscale + RDP Setup" -ForegroundColor Green

$tailscaleKey = "tskey-auth-kgi49jan7511CNTRL-cKobcHhU2KF6pYh3nwj4KFmkDSdoMw8Uc"
$rustdeskPass = "3fcf103789"

# Enable Remote Desktop (RDP)
Write-Host "Enabling Remote Desktop..." -ForegroundColor Cyan
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name "fDenyTSConnections" -Value 0
Enable-NetFirewallRule -DisplayGroup "Remote Desktop"
Write-Host "Remote Desktop is now enabled." -ForegroundColor Green

# Tailscale
if (-not (Get-Command tailscale -ErrorAction SilentlyContinue)) {
    Write-Host "Please install Tailscale from https://tailscale.com/download first, then re-run this script." -ForegroundColor Yellow
} else {
    Write-Host "Connecting Tailscale with your auth key..."
    & tailscale up --auth-key=$tailscaleKey --accept-routes
    $tsIP = & tailscale ip -4
    Write-Host "Tailscale connected!" -ForegroundColor Green
    Write-Host "Your Tailscale IP is: $tsIP" -ForegroundColor Cyan
    Write-Host "From your phone (after installing Tailscale app and logging in):" -ForegroundColor Yellow
    Write-Host "Use Microsoft Remote Desktop app and connect to: $tsIP" -ForegroundColor Yellow
}

Write-Host "`nRustDesk password (alternative): $rustdeskPass"
Write-Host "Install RustDesk, set permanent password, start service for unattended access."

Write-Host "`n=== Phone Access ===" -ForegroundColor Green
Write-Host "1. Install Tailscale app on phone and log in with same account"
Write-Host "2. Install Microsoft Remote Desktop app"
Write-Host "3. Add PC using your Tailscale IP (shown above)"
Write-Host "4. Use your Windows username + password to connect"
Write-Host "`nThis gives full Windows desktop, .exe support, and games." -ForegroundColor Green

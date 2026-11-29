# Optional local helper. The cloud PC itself is the GitHub Actions workflow.
# Run as Administrator only if you also want RDP on a real Windows machine.
# Credentials must come from the environment, never from this file.

Write-Host "Windows Tailscale + RDP helper" -ForegroundColor Green

if (-not $env:TAILSCALE_AUTH_KEY) {
    Write-Error "Set TAILSCALE_AUTH_KEY in the environment first. Do not paste it into this script."
    exit 1
}

Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name "fDenyTSConnections" -Value 0
Enable-NetFirewallRule -DisplayGroup "Remote Desktop"

if (-not (Get-Command tailscale -ErrorAction SilentlyContinue)) {
    Write-Host "Install Tailscale from https://tailscale.com/download then re-run." -ForegroundColor Yellow
    exit 1
}

& tailscale up --auth-key=$env:TAILSCALE_AUTH_KEY --accept-routes
& tailscale ip -4

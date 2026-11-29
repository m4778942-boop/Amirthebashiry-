# PowerShell script to help set up Windows 10 for remote access, Jupyter, and runner
# Run as Administrator
# WARNING: Credentials are hardcoded here as requested. Keep this repo private!

Write-Host "Windows 10 Cloud PC Setup Helper" -ForegroundColor Green

$tailscaleKey = "tskey-auth-kgi49jan7511CNTRL-cKobcHhU2KF6pYh3nwj4KFmkDSdoMw8Uc"
$rustdeskPass = "3fcf103789"

Write-Host "Using provided Tailscale key and RustDesk password." -ForegroundColor Cyan

# Tailscale
if (-not (Get-Command tailscale -ErrorAction SilentlyContinue)) {
    Write-Host "Please install Tailscale from https://tailscale.com/download first, then re-run." -ForegroundColor Yellow
} else {
    Write-Host "Starting Tailscale with auth key..."
    & tailscale up --auth-key=$tailscaleKey
    Write-Host "Tailscale connected. Your PC is now on the private network." -ForegroundColor Green
}

Write-Host "RustDesk password is set to: $rustdeskPass"
Write-Host "In RustDesk: Settings > Security > Set permanent password to this value."
Write-Host "Make sure Service is running for unattended access."

# Jupyter Notebook (Google-style notebook server)
Write-Host "`nSetting up Jupyter Notebook server..." -ForegroundColor Cyan
if (-not (Get-Command jupyter -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Jupyter (requires Python)."
    python -m pip install --upgrade pip jupyter
}
Write-Host "To start Jupyter for remote/mobile access (via Tailscale):"
Write-Host "jupyter notebook --ip=0.0.0.0 --port=8888 --no-browser --NotebookApp.token='' --NotebookApp.password=''"
Write-Host "Then access from phone/browser at http://<your-tailscale-ip>:8888"
Write-Host "For GPU: If you have NVIDIA GPU, install CUDA toolkit and tensorflow/pytorch with GPU support."

Write-Host "`nFor GitHub self-hosted runner:"
Write-Host "1. Go to https://github.com/m4778942-boop/Amirthebashiry-/settings/actions/runners"
Write-Host "2. Click New self-hosted runner > Windows x64"
Write-Host "3. Copy and run the commands shown there."
Write-Host "4. Choose to install as service."

Write-Host "`nSetup complete. Install RustDesk from https://rustdesk.com if not done." -ForegroundColor Green
Write-Host "For mobile: Install RustDesk app on phone, connect with your ID + password $rustdeskPass" -ForegroundColor Green

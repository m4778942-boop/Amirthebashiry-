# Cloud PC Setup for Windows 10 + GitHub Codespaces

This repo helps you turn your Windows 10 machine into a remotely accessible "cloud PC" (great for gaming and apps) and also set up GitHub Codespaces as a browser-based desktop environment.

**Credentials set as requested:**
- RustDesk permanent password: `3fcf103789`
- Tailscale auth key: `tskey-auth-kgi49jan7511CNTRL-cKobcHhU2KF6pYh3nwj4KFmkDSdoMw8Uc`

**Important:** Keep this repository **private** since credentials are now in the scripts and pages.

## Features
- **Remote access to Windows 10** for gaming, Chrome, and any apps (using RustDesk + Tailscale)
- **GitHub Codespaces** as a cloud desktop with browser access (Chrome, apps, but not for heavy gaming)
- **Self-hosted GitHub Actions runner** on your Windows 10
- **Jupyter Notebook server** (Google Colab style) accessible remotely / on mobile
- **Simple mobile access page** (`index.html`)

## Prerequisites
- Your Windows 10 PC (admin rights)
- GitHub account with this repo
- Tailscale + RustDesk installed

## 1. Remote Access to Windows 10 (Best for Gaming + Mobile)

### RustDesk
1. Install RustDesk from https://rustdesk.com on Windows 10.
2. Install as service (Settings > General > Service > Start).
3. Set permanent password to: `3fcf103789`
4. Note your RustDesk ID.
5. On phone: Install RustDesk app → enter ID + password.

### Tailscale
1. Install Tailscale on Windows 10.
2. Run the auth key (or use windows-setup.ps1):
   ```
   tailscale up --auth-key=tskey-auth-kgi49jan7511CNTRL-cKobcHhU2KF6pYh3nwj4KFmkDSdoMw8Uc
   ```
3. Install Tailscale app on phone and log in with same account.
4. Now your PC is reachable privately. Use RDP, browser, or RustDesk over it.

**For gaming on phone:** Use RustDesk app (or Steam Link / Moonlight if preferred).

## 2. Jupyter Notebook Server (Google Notebook style + GPU)

On Windows PC (after Python is installed):
```powershell
pip install jupyter
jupyter notebook --ip=0.0.0.0 --port=8888 --no-browser --NotebookApp.token='' --NotebookApp.password=''
```
Access from phone/browser at `http://<your-tailscale-ip>:8888`

**GPU:** If you have an NVIDIA GPU, install the CUDA toolkit and GPU-enabled packages (e.g. `pip install torch --index-url https://download.pytorch.org/whl/cu121`). Jupyter will then use the GPU.

## 3. GitHub Codespaces as Cloud Desktop

1. Open this repo in Codespaces.
2. Run:
   ```bash
   chmod +x codespace-desktop.sh
   ./codespace-desktop.sh
   ```
3. Make port 6080 public and open the noVNC URL.

## 4. Self-hosted Runner

Follow instructions in previous sections or the script.

## Mobile Site

Open `index.html` in the repo (or host it) for quick access links and credentials on your phone.

## Gaming Notes
- **Best for gaming + full apps:** Remote into your Windows 10 PC (with GPU) via RustDesk from phone or other device.
- Codespaces: Good for coding/browsing. No real GPU for games.

Everything is ready. Run `windows-setup.ps1` as Administrator on your PC to apply the settings.

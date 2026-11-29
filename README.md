# Cloud PC Setup for Windows 10 + GitHub Codespaces

This repo helps you turn your Windows 10 machine into a remotely accessible "cloud PC" (great for gaming and apps) and also set up GitHub Codespaces as a browser-based desktop environment.

## Features
- **Remote access to Windows 10** for gaming, Chrome, and any apps (using RustDesk + Tailscale)
- **GitHub Codespaces** as a cloud desktop with browser access (Chrome, apps, but not for heavy gaming)
- **Self-hosted GitHub Actions runner** on your Windows 10

## Prerequisites
- Your Windows 10 PC (admin rights)
- GitHub account with this repo
- Optional: Tailscale account, RustDesk (free)

## 1. Remote Access to Windows 10 (Best for Gaming)

### RustDesk (Recommended for desktop + gaming)
1. Download and install RustDesk from https://rustdesk.com on your Windows 10 PC.
2. Install as service (Settings > General > Service > Start).
3. Set a **permanent password**: Settings > Security > Set permanent password. Store it safely (or in GitHub Secrets as `RUSTDESK_PASSWORD`).
4. Note your RustDesk ID.
5. For better security/performance, use with Tailscale (see below) or self-host the server.

**Unattended access**: Once service is running + permanent password, you can connect anytime from another device with RustDesk client.

### Tailscale (Secure network / "ScaleTail")
1. Install Tailscale from https://tailscale.com on Windows 10.
2. Generate an auth key in Tailscale admin console (https://login.tailscale.com/admin/settings/keys).
3. Store it in this repo's Secrets as `TAILSCALE_AUTH_KEY` (Settings > Secrets and variables > Actions).
4. Run: `tailscale up --auth-key=YOUR_KEY`
5. Now your PC is on a private network. Access via IP or MagicDNS. You can also use Windows RDP over Tailscale for low latency.

**For gaming**: Use RustDesk or Steam Remote Play / Parsec / Moonlight over Tailscale for best results. Codespaces is not suitable for gaming (no GPU).

## 2. GitHub Codespaces as Cloud Desktop

1. Open this repo in Codespaces (Code button > Codespaces > Create).
2. Choose a larger machine type if available (more RAM/CPU).
3. Run the desktop script:
   ```bash
   chmod +x codespace-desktop.sh
   ./codespace-desktop.sh
   ```
4. In Ports tab, make port 6080 public and open the noVNC URL in browser.
5. You get a desktop with Chrome, file manager, etc. Install more apps with apt.

## 3. Self-hosted Runner on Windows 10

1. On GitHub: Repo Settings > Actions > Runners > New self-hosted runner > Windows x64.
2. Follow the commands shown (or see windows-setup.ps1 for help).
3. Install as service so it runs in background.
4. Jobs labeled `self-hosted` or `windows` will run on your PC.

## Secrets to set in GitHub (Settings > Secrets and variables > Actions)
- `TAILSCALE_AUTH_KEY`: Your Tailscale auth key
- `RUSTDESK_PASSWORD`: Permanent password you set
- `RUSTDESK_KEY`: Public key if self-hosting RustDesk server (optional)
- `RUSTDESK_ID_SERVER`: Your server address if self-hosting (optional)

I could not read existing secrets (GitHub protects them). If you already set them, the scripts will reference these names.

## Gaming Notes
- **Best**: Remote into your Windows 10 PC (with GPU) via RustDesk/Tailscale.
- Codespaces: Good for coding, browsing, light apps. No real gaming.

Enjoy your cloud-like PC setup!

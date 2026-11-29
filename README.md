# Windows PC Access via Tailscale + RDP (from phone)

This setup lets you open your **Windows 10 PC** from your phone using Tailscale + Remote Desktop (RDP).

**Your credentials:**
- Tailscale auth key: `tskey-auth-kgi49jan7511CNTRL-cKobcHhU2KF6pYh3nwj4KFmkDSdoMw8Uc`
- RustDesk password (optional alternative): `3fcf103789`

**Keep this repo private.**

## Quick Setup on Windows 10

1. Install [Tailscale](https://tailscale.com/download) on your PC.
2. Download and run `windows-setup.ps1` as **Administrator**.
   - It enables Remote Desktop
   - Connects Tailscale with your key
   - Shows your Tailscale IP

## Access from Phone

1. Install **Tailscale** app on your phone and log in with the same account.
2. Install **Microsoft Remote Desktop** app (official, free).
3. Add a PC using the Tailscale IP shown by the script.
4. Connect with your normal Windows username + password.

You now have full Windows desktop, can run `.exe` files, games, etc. from your phone.

## Alternative: RustDesk

Install RustDesk on PC and phone. Set permanent password to `3fcf103789` and start the service.

## Codespaces + Colab (optional cloud part)

The Linux Codespaces desktop and Colab notebooks are still in the repo if you want browser-based options, but for real Windows + `.exe` + games, use Tailscale + RDP on your own PC.

## Files
- `windows-setup.ps1` — Main setup script (enables RDP + Tailscale)
- `index.html` — Old browser shortcuts

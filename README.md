# Full Cloud PC using GitHub Codespaces + Google Colab

This project turns **GitHub Codespaces** into a browser-based cloud desktop (Linux) that you can use from your phone, mixed with **Google Colab** for free GPU notebooks.

**Important limitations (honest):**
- Codespaces = Linux only (no full Windows 10 desktop).
- No powerful dedicated GPU for games in free Codespaces.
- Sessions are temporary (stop when you close them).
- Good for browsing, coding, light apps, browser games.
- Not suitable for heavy AAA Windows games or persistent full Windows PC.
- Google Colab gives free T4 GPU for notebooks (temporary sessions).

## How to use from your phone anytime

1. Bookmark the `index.html` page (or view it raw on GitHub).
2. Click **Launch Codespace** on the site.
3. When the Codespace opens, run in the terminal:
   ```bash
   chmod +x codespace-desktop.sh
   ./codespace-desktop.sh
   ```
4. Go to the **Ports** tab → set port **6080** to **Public** → open the link.
5. On your phone: noVNC gives you virtual keyboard (sidebar) and touch-as-mouse gestures.

### More power
When creating the Codespace, select a larger machine type (more CPU/RAM) if available in your account.

## Google Colab Mix
- Open the `colab-mix.ipynb` file in Google Colab, or create a new one.
- Turn on GPU: Runtime → Change runtime type → GPU.
- Use Colab for AI/ML/coding that needs GPU, and Codespaces for full desktop.

## Files
- `index.html` — Mobile site to launch everything.
- `codespace-desktop.sh` — Starts the desktop with Chrome/Firefox + apps.
- `.devcontainer/devcontainer.json` — Requests more RAM/CPU.
- `colab-mix.ipynb` — Example Colab notebook.

## Start now
Open the repo → Code → Codespaces → Create codespace on main → run the script → open port 6080.

Bookmark the index.html for phone access.

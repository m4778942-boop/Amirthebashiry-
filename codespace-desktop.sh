#!/bin/bash
set -e
echo "Setting up full cloud desktop in GitHub Codespaces (Linux)..."

sudo apt-get update -y
sudo apt-get install -y xvfb x11vnc fluxbox websockify novnc firefox-esr || true
# Try Chrome
if ! command -v google-chrome &> /dev/null; then
  wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | sudo apt-key add - || true
  echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" | sudo tee /etc/apt/sources.list.d/google-chrome.list || true
  sudo apt-get update -y || true
  sudo apt-get install -y google-chrome-stable || echo "Chrome optional failed, using Firefox"
fi

# Extra tools for productivity and light gaming
sudo apt-get install -y gedit file-manager thunar || true

# Start virtual display and VNC with no password for easy mobile access
export DISPLAY=:1
Xvfb :1 -screen 0 1920x1080x24 &
sleep 2
fluxbox &
sleep 2
x11vnc -display :1 -nopw -listen localhost -xkb -ncache 10 -ncache_cr -forever -shared &
sleep 2
websockify --web=/usr/share/novnc 6080 localhost:5900 &

echo ""
echo "=== Cloud PC Desktop Ready ==="
echo "1. In Codespaces, go to the Ports tab"
echo "2. Find port 6080 and set it to Public"
echo "3. Open the forwarded URL in your phone or browser"
echo "4. Click vnc.html or vnc_auto.html"
echo ""
echo "Mobile tips:"
echo "- Use the noVNC sidebar for virtual keyboard"
echo "- Touch gestures work as mouse (pinch to zoom, drag to move)"
echo "- Full desktop with browser, text editor, file manager"
echo "- For more power: When creating the Codespace, choose a larger machine type (more RAM/CPU)"
echo "Note: This is Linux, not Windows. Good for browsing, coding, light apps. Heavy Windows games need a real Windows machine."

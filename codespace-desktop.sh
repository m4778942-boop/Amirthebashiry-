#!/bin/bash
set -e
echo "Setting up desktop environment in Codespaces..."

sudo apt-get update -y
sudo apt-get install -y xvfb x11vnc fluxbox websockify novnc google-chrome-stable || true
# Fallback if chrome package not available
if ! command -v google-chrome &> /dev/null; then
  wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | sudo apt-key add -
  echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" | sudo tee /etc/apt/sources.list.d/google-chrome.list
  sudo apt-get update -y
  sudo apt-get install -y google-chrome-stable
fi

# Start virtual display and VNC
export DISPLAY=:1
Xvfb :1 -screen 0 1920x1080x24 &
sleep 2
fluxbox &
sleep 2
x11vnc -display :1 -nopw -listen localhost -xkb -ncache 10 -ncache_cr -forever &
sleep 2
websockify --web=/usr/share/novnc 6080 localhost:5900 &

echo ""
echo "Desktop ready!"
echo "1. Go to Ports tab"
echo "2. Set port 6080 to Public"
echo "3. Open the forwarded URL in browser"
echo "4. Click vnc.html if needed"
echo "Chrome and apps are available on the desktop."

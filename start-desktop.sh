#!/bin/bash
# Start KDE Plasma in a virtual screen + noVNC web desktop on port 6080
export DISPLAY=:1
mkdir -p ~/.config
printf "[Daemon]\nAutolock=false\nLockOnResume=false\n" > ~/.config/kscreenlockerrc
echo "vscode:bongo" | sudo chpasswd 2>/dev/null || true
pkill -f Xtigervnc 2>/dev/null; pkill -f websockify 2>/dev/null; sleep 1
Xtigervnc :1 -geometry 1280x720 -depth 24 -SecurityTypes None -localhost no &
sleep 2
dbus-launch --exit-with-session startplasma-x11 > /tmp/plasma.log 2>&1 &
websockify --web=/usr/share/novnc 6080 localhost:5901 > /tmp/novnc.log 2>&1 &
echo "KDE Plasma started! Open port 6080 in the Ports tab, then click vnc.html"

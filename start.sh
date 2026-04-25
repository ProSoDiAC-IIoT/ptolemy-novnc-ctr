#!/bin/bash
set -e

export PTII=/opt/ptII
export DISPLAY=:1

# --- cleanup handler ---
cleanup() {
  echo "Stopping..."
  kill -TERM "$XVFB_PID" "$FLUXBOX_PID" "$VNC_PID" "$NOVNC_PID" "$VERGIL_PID" 2>/dev/null || true
  wait
  exit 0
}

trap cleanup SIGINT SIGTERM

# --- starting services ---

# virtual display
Xvfb :1 -screen 0 1280x800x24 &
XVFB_PID=$!

# window manager
fluxbox &
FLUXBOX_PID=$!

# VNC server
x11vnc -display :1 -nopw -forever -shared &
VNC_PID=$!

# noVNC (web UI)
cd /opt/noVNC
./utils/novnc_proxy --vnc localhost:5900 --listen 6080 &
NOVNC_PID=$!

# --- starting main app (PtolemyII GUI) ---
cd $PTII
$PTII/bin/vergil &
VERGIL_PID=$!

# --- wait for main process ---
wait $VERGIL_PID

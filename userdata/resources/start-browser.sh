#!/bin/bash

# Attend le premier socket wayland disponible, quel que soit son numéro
for i in $(seq 1 30); do
  WAYLAND_SOCKET=$(ls /run/user/$(id -u)/wayland-? 2>/dev/null | head -1)
  [ -S "$WAYLAND_SOCKET" ] && break
  sleep 1
done

export WAYLAND_DISPLAY=$(basename "$WAYLAND_SOCKET")
export XDG_RUNTIME_DIR="/run/user/$(id -u)"

# Désactiver la mise en veille (wlr-idle ou wlopm si disponibles)
# swayidle -w timeout 0 '' &   # décommenter si swayidle est installé

# Lancer Chromium en kiosk avec le backend Wayland
chromium \
    --kiosk \
    --noerrdialogs \
    --disable-infobars \
    --disable-session-crashed-bubble \
    --disable-extensions \
    --disable-background-networking \
    --disable-sync \
    --check-for-update-interval=31536000 \
    --overscroll-history-navigation=0 \
    --disable-pinch \
    --no-first-run \
    --ozone-platform=wayland \
    --enable-features=OverlayScrollbar \
    --disable-features=Translate,OverscrollHistoryNavigation \
    --hide-scrollbars \
    --start-maximized \
    --password-store=basic \
    --disable-metrics \
    --process-per-site \
    --js-flags="--max-old-space-size=128" \
    --enable-gpu-rasterization \
    --enable-zero-copy \
    "file:///home/pibooth/photobooth-data/userdata/resources/wait.html"

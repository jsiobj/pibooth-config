#!/bin/bash

chromium \
    --kiosk \
    --noerrdialogs \
    --disable-infobars \
    --disable-session-crashed-bubble \
    --check-for-update-interval=31536000 \
    --overscroll-history-navigation=0 \
    --disable-pinch \
    --no-first-run \
    --ozone-platform=wayland \
    --enable-features=OverlayScrollbar,TouchUiLayout \
    --disable-features=Translate,OverscrollHistoryNavigation \
    --hide-scrollbars \
    --start-maximized \
    --password-store=basic \
    --touch-events=enabled \
    --enable-touchpad-gestures \
    --pull-to-refresh=0 \
    "file:///home/pibooth/photobooth-data/userdata/resources/wait.html"

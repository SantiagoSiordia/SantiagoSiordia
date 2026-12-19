#!/bin/sh
# Renders both cards to transparent 2x PNGs with headless Chrome.
cd "$(dirname "$0")"
for c in taco:taqueria g2048:2048; do
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars \
    --force-device-scale-factor=2 --window-size=846,340 --default-background-color=00000000 \
    --screenshot="$PWD/../card-${c#*:}.png" "file://$PWD/card.html#${c%:*}" 2>/dev/null
done

#!/bin/sh
# Renders every card to a transparent 2x PNG with headless Chrome. Each entry is id:file:width,height.
cd "$(dirname "$0")"
for c in taco:card-taqueria:846,340 g2048:card-2048:846,340 allios:all-app-store:417,120 allplay:all-google-play:417,120; do
  id=${c%%:*}; rest=${c#*:}
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars \
    --force-device-scale-factor=2 --window-size="${rest#*:}" --default-background-color=00000000 \
    --screenshot="$PWD/../${rest%:*}.png" "file://$PWD/card.html#$id" 2>/dev/null
done
for id in aws python typescript react nodejs postgresql; do
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars \
    --force-device-scale-factor=2 --window-size=417,150 --default-background-color=00000000 \
    --screenshot="$PWD/../tech-$id.png" "file://$PWD/tech.html#$id" 2>/dev/null
done
for c in ai-tools:846,930 ai-certs:846,340; do
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars \
    --force-device-scale-factor=2 --window-size="${c#*:}" --default-background-color=00000000 \
    --screenshot="$PWD/../${c%:*}.png" "file://$PWD/${c%:*}.html" 2>/dev/null
done

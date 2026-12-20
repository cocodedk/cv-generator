#!/bin/sh
# Renders og-image.html to frontend/public/og-image.png (1200x630) with headless Chrome,
# then shrinks the PNG to a 256-colour palette with Pillow.
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
OUT="$HERE/../../frontend/public/og-image.png"
google-chrome-stable --headless=new --hide-scrollbars --window-size=1200,630 \
  --virtual-time-budget=2000 --screenshot="$OUT" "file://$HERE/og-image.html"
python3 -c "import sys; from PIL import Image; \
Image.open(sys.argv[1]).convert('RGB').quantize(256, dither=Image.Dither.NONE).save(sys.argv[1], optimize=True)" "$OUT"

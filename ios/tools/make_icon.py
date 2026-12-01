"""Draws the 1024x1024 app icon: ink barcode on paper, matching the site favicon."""
import sys
from PIL import Image, ImageDraw

S = 1024
img = Image.new("RGB", (S, S), "#f2eee5")
d = ImageDraw.Draw(img)
u = S / 32  # favicon is drawn on a 32-unit grid
for x, w in [(6, 2), (10, 1), (13, 3), (18, 1), (21, 2), (25, 1)]:
    d.rectangle([x * u, 8 * u, (x + w) * u - 1, 24 * u - 1], fill="#1a1813")
# small accent rule under the bars, the site's --mark colour
d.rectangle([6 * u, 25.5 * u, 26 * u - 1, 26.3 * u], fill="#e4572e")
img.save(sys.argv[1])

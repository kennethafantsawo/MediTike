#!/usr/bin/env python3
"""Planche-contact : assemble des frames PNG en grilles (labels de temps) pour QA visuelle."""
import sys, os, glob
from PIL import Image, ImageDraw, ImageFont

src, out_prefix = sys.argv[1], sys.argv[2]
cols, rows = int(sys.argv[3]) if len(sys.argv) > 3 else 3, int(sys.argv[4]) if len(sys.argv) > 4 else 3
tw = int(sys.argv[5]) if len(sys.argv) > 5 else 640
th = tw * 9 // 16
ext = os.environ.get('EXT', '*.png'); files = sorted(glob.glob(os.path.join(src, ext)))
if len(sys.argv) > 6:  # liste explicite de noms
    files = [os.path.join(src, f) for f in sys.argv[6].split(',')]
font = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', 22)
per = cols * rows
for s in range(0, len(files), per):
    sheet = Image.new('RGB', (cols * tw, rows * (th + 28)), (20, 20, 20))
    d = ImageDraw.Draw(sheet)
    for i, f in enumerate(files[s:s + per]):
        im = Image.open(f).convert('RGB').resize((tw, th), Image.LANCZOS)
        x, y = (i % cols) * tw, (i // cols) * (th + 28)
        sheet.paste(im, (x, y + 28))
        d.text((x + 8, y + 3), os.path.basename(f).replace('.png', ''), fill=(230, 230, 230), font=font)
    out = f"{out_prefix}_{s // per + 1}.jpg"
    sheet.save(out, quality=88)
    print(out)

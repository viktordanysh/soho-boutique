"""Crops product photos out of saved page captures and writes them to assets/.

Usage: python tools/import_shots.py <folder with captures>
"""
import sys, glob, os
from PIL import Image, ImageFilter

src = sys.argv[1]
# capture id fragment -> (output name, crop box in capture pixels)
JOBS = [
    ("483927", "teddy", (0, 222, 350, 698)),
    ("483927", "teddy-wide", (0, 0, 559, 650)),
    ("483928", "rabbit", (0, 20, 520, 535)),
    ("483930", "vests", (0, 16, 559, 650)),
    ("483932", "trench1", (0, 0, 520, 650)),
    ("483933", "trench2", (0, 0, 520, 650)),
    ("483951", "dress-red", (0, 0, 520, 650)),
    ("555307", "suit-ash", (0, 0, 520, 650)),
    ("555308", "corset-white", (20, 22, 520, 575)),
]
for frag, name, box in JOBS:
    hits = glob.glob(os.path.join(src, "*%s-*.png" % frag))
    assert len(hits) == 1, (frag, hits)
    im = Image.open(hits[0]).convert("RGB").crop(box)
    w, h = im.size
    big = im.resize((w * 2, h * 2), Image.LANCZOS).filter(ImageFilter.UnsharpMask(radius=1.6, percent=50, threshold=2))
    big.save("assets/%s.jpg" % name, quality=82, optimize=True, progressive=True)
    print(name, big.size, os.path.getsize("assets/%s.jpg" % name) // 1024, "KB")

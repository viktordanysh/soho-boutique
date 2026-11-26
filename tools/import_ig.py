"""Brings the full-quality Instagram captures into assets/.

Run from the project root:  python tools/import_ig.py <folder with the captures and strip-* folders>

Stills replace the old blurry screen grabs under the same asset names or arrive as new ones.
Strips are short runs of video frames; the site plays them as a "living photo" on the runway.
"""
import pathlib, sys
from PIL import Image

root = pathlib.Path(__file__).resolve().parent.parent
src = pathlib.Path(sys.argv[1])
MAX_W = 1000

# capture number -> asset name (03, the red dress, is skipped: Instagram only has it as a 360px video)
STILLS = {
    1: "trench1", 2: "trench2", 4: "suit-ash", 5: "corset-white", 6: "set-black", 7: "set-white",
    8: "dress-green", 9: "dress-black", 10: "bodysuit", 11: "dress-white", 12: "jacket",
    13: "body", 14: "suit-grey", 15: "corset-mesh",
}
# strip folder prefix -> (asset prefix, frames to keep: one continuous shot each)
STRIPS = {
    "strip-01": ("s-black", range(1, 9)),
    "strip-03": ("s-blue", range(1, 7)),
}

for n, name in STILLS.items():
    f = next(src.glob("%02d-*.jpg" % n))
    im = Image.open(f).convert("RGB")
    if im.width > MAX_W:
        im = im.resize((MAX_W, round(im.height * MAX_W / im.width)), Image.LANCZOS)
    im.save(root / "assets" / (name + ".jpg"), quality=84, optimize=True)
    print(name, im.size)

for prefix, (name, frames) in STRIPS.items():
    d = next(src.glob(prefix + "-*"))
    for k, n in enumerate(frames, 1):
        im = Image.open(d / ("f%02d.jpg" % n)).convert("RGB")
        im.save(root / "assets" / ("%s-%d.jpg" % (name, k)), quality=80, optimize=True)
    print(name, len(frames), "frames", im.size)

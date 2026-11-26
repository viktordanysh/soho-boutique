"""Turns the fur photos the owner forwarded (phone screenshots of her old posts) into site images.

Run from the project root:  python tools/import_furs.py <folder with 01.png ... 21.png>

Each capture is a phone screenshot: the photo sits between black bars with the app's buttons on top.
The script finds the photo, crops it to the garment, enlarges it twice and evens out the tone.
Output: assets/f-*.jpg
"""
import pathlib, sys
import numpy as np
from PIL import Image, ImageEnhance, ImageFilter, ImageOps

root = pathlib.Path(__file__).resolve().parent.parent
src = pathlib.Path(sys.argv[1])

# name -> (capture number, crop inside the photo as fractions l, t, r, b, edge darkening 0..1)
PICKS = {
    "f-model-brown": (2, (0, 0, 1, 1), 0),
    "f-model-grey": (3, (0, 0, 1, 1), 0),
    "f-stripe": (19, (.04, .02, .98, .86), .5),
    "f-silver": (21, (.05, .03, .97, 1), .25),
    "f-beige": (20, (0, .2, 1, 1), .25),
    "f-pink": (8, (.12, 0, 1, .8), .3),
    "f-fox": (17, (0, .04, 1, .96), .4),
    "f-stripe-on": (7, (0, .15, 1, 1), .3),
    "f-stripe-hang": (9, (0, .03, 1, .82), .45),
}


def photo_box(im):
    """The photo is the tallest run of rows that are not black bars; tall photos fill the screen, so cut the app chrome by hand."""
    g = np.asarray(im.convert("L"), dtype=np.float32)
    rows = g.mean(axis=1) > 14
    best, start = (0, 0), None
    for y, on in enumerate(list(rows) + [False]):
        if on and start is None:
            start = y
        if not on and start is not None:
            if y - start > best[1] - best[0]:
                best = (start, y)
            start = None
    top, bottom = best
    if top < 30:  # full-screen photo: skip the buttons on top and the caption at the bottom
        top, bottom = 24, min(bottom, 776)
    cols = np.where(g[top:bottom].mean(axis=0) > 14)[0]
    return int(cols[0]), top, int(cols[-1]) + 1, bottom


def vignette(im, k):
    if not k:
        return im
    w, h = im.size
    y, x = np.mgrid[0:h, 0:w]
    d = np.hypot((x - w / 2) / (w / 2), (y - h * .46) / (h / 2))
    m = 1 - k * np.clip((d - .55) / .75, 0, 1) ** 1.6
    a = np.asarray(im, dtype=np.float32) * m[..., None]
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))


for name, (n, (l, t, r, b), dark) in PICKS.items():
    im = Image.open(src / ("%02d.png" % n)).convert("RGB")
    x0, y0, x1, y1 = photo_box(im)
    w, h = x1 - x0, y1 - y0
    im = im.crop((x0 + round(l * w), y0 + round(t * h), x0 + round(r * w), y0 + round(b * h)))
    im = im.resize((im.width * 2, im.height * 2), Image.LANCZOS)
    im = im.filter(ImageFilter.UnsharpMask(radius=1.8, percent=70, threshold=2))
    im = ImageOps.autocontrast(im, cutoff=(.3, .3))
    im = ImageEnhance.Color(im).enhance(1.04)
    im = vignette(im, dark)
    im.save(root / "assets" / (name + ".jpg"), quality=86)
    print(name, im.size)

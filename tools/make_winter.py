"""Winter-season images: fur close-ups, fabric swatches and a softened rack shot.

Usage: python tools/make_winter.py <folder with captures>
"""
import sys, glob, os
import numpy as np
from PIL import Image, ImageFilter, ImageEnhance

src = sys.argv[1]


def cap(frag):
    hits = glob.glob(os.path.join(src, "*%s-*.png" % frag))
    assert len(hits) == 1, (frag, hits)
    return Image.open(hits[0]).convert("RGB")


def vignette(im, strength=0.6, power=2.2):
    a = np.asarray(im).astype(np.float32)
    h, w = a.shape[:2]
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    r = np.sqrt(((xx / w - .5) / .62) ** 2 + ((yy / h - .5) / .62) ** 2)
    k = 1 - strength * np.clip(r, 0, 1.4) ** power
    return Image.fromarray((a * k[..., None]).clip(0, 255).astype("uint8"))


def grade(im, contrast=1.08, warm=(1.03, 1.0, .95)):
    im = ImageEnhance.Contrast(im).enhance(contrast)
    a = np.asarray(im).astype(np.float32) * np.array(warm, np.float32)
    return Image.fromarray(a.clip(0, 255).astype("uint8"))


def up(im, k=2):
    return im.resize((im.width * k, im.height * k), Image.LANCZOS).filter(ImageFilter.UnsharpMask(radius=1.6, percent=45, threshold=2))


def save(im, name, q=82):
    im.save("assets/%s.jpg" % name, quality=q, optimize=True, progressive=True)
    print(name, im.size, os.path.getsize("assets/%s.jpg" % name) // 1024, "KB")


rack = cap("483930")
save(vignette(grade(up(rack.crop((0, 16, 559, 650)))), .55), "w-rack")
save(vignette(grade(up(rack.crop((95, 150, 525, 640)))), .5), "w-fur")
save(vignette(grade(up(cap("483928").crop((0, 20, 520, 535))), 1.04), .28), "w-rabbit")

teddy = cap("483927")
for name, box in (("sw-black", (120, 400, 250, 530)), ("sw-blue", (190, 25, 350, 185)), ("sw-green", (452, 330, 552, 430))):
    s = teddy.crop(box).resize((220, 220), Image.LANCZOS).filter(ImageFilter.GaussianBlur(.6))
    save(ImageEnhance.Contrast(s).enhance(1.12), name, 80)

"""Second round of SOHO badge backgrounds, all built on the original dry-brush stroke.

Run from the project root:  python tools/make_badges2.py
Outputs: assets/b-big.webp, b-double.webp, b-ring.webp, b-splash.webp
"""
import sys, pathlib
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from make_brand import brush, gold


def canvas(w, h):
    return Image.new("RGBA", (w, h), (0, 0, 0, 0))


def big():
    return brush(1400, 600, seed=3)


def double():
    out = canvas(1400, 700)
    back = brush(1400, 420, seed=21).rotate(-7, resample=Image.BICUBIC, expand=True)
    a = np.asarray(back).astype(np.float32)
    a[..., :3] *= 0.62  # the stroke underneath sits in shadow
    back = Image.fromarray(a.clip(0, 255).astype("uint8"), "RGBA")
    out.alpha_composite(back, ((1400 - back.width) // 2 + 30, (700 - back.height) // 2 + 70))
    front = brush(1400, 430, seed=3).rotate(4, resample=Image.BICUBIC, expand=True)
    out.alpha_composite(front, ((1400 - front.width) // 2, (700 - front.height) // 2 - 40))
    return out


def ring(S=1000, sweep=0.94, radius=0.445, thick=0.085):
    """Bends a long stroke into a circle, like an enso."""
    src = np.asarray(brush(2600, 240, seed=7)).astype(np.float32)
    sh, sw = src.shape[:2]
    ss = 2
    n = S * ss
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32)
    dx, dy = (xx / n - 0.5), (yy / n - 0.5)
    r = np.sqrt(dx * dx + dy * dy)
    th = (np.arctan2(dy, dx) / (2 * np.pi) + 0.5 + 0.30) % 1.0
    u = th / sweep
    v = (r - (radius - thick / 2)) / thick
    ok = (u >= 0) & (u <= 1) & (v >= 0) & (v <= 1)
    sx = np.clip((u * (sw - 1)).astype(int), 0, sw - 1)
    sy = np.clip(((1 - v) * (sh - 1)).astype(int), 0, sh - 1)
    out = src[sy, sx]
    out[~ok] = 0
    return Image.fromarray(out.astype("uint8"), "RGBA").resize((S, S), Image.LANCZOS)


def splash():
    W, H, ss = 1400, 700, 2
    out = canvas(W * ss, H * ss)
    d = ImageDraw.Draw(out, "RGBA")
    rng = np.random.default_rng(12)
    for _ in range(230):
        side = rng.random()
        x = rng.beta(0.55, 0.55) if side < 0.7 else rng.random()
        spread = 0.20 if side < 0.7 else 0.30
        y = 0.5 + rng.normal(0, spread)
        if abs(y - 0.5) < 0.16 and 0.1 < x < 0.9:
            continue
        rad = ss * float(np.clip(rng.lognormal(0.5, 0.75), 0.8, 13))
        shade = float(np.clip(rng.normal(0.5, 0.2), 0.05, 0.95))
        r, g, b = gold(np.array(shade))
        px, py = x * W * ss, y * H * ss
        d.ellipse((px - rad, py - rad * rng.uniform(0.8, 1.15), px + rad, py + rad), fill=(int(r), int(g), int(b), 255))
        if rad > 6 * ss:
            hr = rad * 0.32
            d.ellipse((px - rad * 0.45 - hr, py - rad * 0.45 - hr, px - rad * 0.45 + hr, py - rad * 0.45 + hr), fill=(255, 246, 214, 210))
    out = out.filter(ImageFilter.GaussianBlur(0.5 * ss)).resize((W, H), Image.LANCZOS)
    st = brush(1300, 400, seed=3)
    out.alpha_composite(st, ((W - 1300) // 2, (H - 400) // 2))
    return out


if __name__ == "__main__":
    for name, fn in {"b-big": big, "b-double": double, "b-ring": ring, "b-splash": splash}.items():
        fn().save(f"assets/{name}.webp", quality=82, method=6)
        print(name, "ok")

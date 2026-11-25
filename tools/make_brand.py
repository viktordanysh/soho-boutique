"""Generates the SOHO brand assets: the gold dry-brush stroke and the round logo.

Run from the project root:  python tools/make_brand.py
Outputs: assets/stroke.webp, assets/soho-logo.png, assets/soho-logo-dark-bg.png
"""
import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageFilter

GOLD_STOPS = [
    (0.00, (84, 58, 16)),
    (0.30, (158, 118, 44)),
    (0.55, (206, 168, 84)),
    (0.80, (238, 212, 146)),
    (1.00, (255, 245, 208)),
]
INK = (12, 10, 7)


def smoothstep(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def streaks(rng, rows, cols, w, h, blur):
    """Noise that is long along x and one bristle tall along y."""
    a = (rng.random((rows, cols)) * 255).astype("uint8")
    im = Image.fromarray(a).resize((w, rows), Image.BICUBIC).resize((w, h), Image.NEAREST)
    im = im.filter(ImageFilter.GaussianBlur(blur))
    return np.asarray(im).astype(np.float32) / 255


def norm(n):
    return (n - n.mean()) / (n.std() + 1e-6) * 0.2 + 0.5


def gold(t):
    t = np.clip(t, 0, 1)
    out = np.zeros(t.shape + (3,), np.float32)
    xs = [s[0] for s in GOLD_STOPS]
    for c in range(3):
        out[..., c] = np.interp(t, xs, [s[1][c] for s in GOLD_STOPS])
    return out


def brush(W, H, seed=3, ss=2, bristle=3.0):
    w, h = W * ss, H * ss
    rng = np.random.default_rng(seed)
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    X, Y = xx / w, yy / h

    nb = max(12, int(H / bristle))
    row = np.clip((Y * nb).astype(int), 0, nb - 1)

    def rowvals(k):
        v = rng.random(nb + 2 * k)
        return np.convolve(v, np.ones(k) / k, "same")[k:-k]

    off_c = (2 * np.abs(Y - 0.5)) ** 2
    start = 0.03 + 0.05 * rowvals(7)[row] + 0.035 * rng.random(nb)[row] + 0.05 * off_c
    end = 0.985 - 0.09 * rowvals(9)[row] - 0.13 * (rng.random(nb) ** 2)[row] - 0.06 * off_c
    u = (X - start) / (end - start)

    yc = 0.5 + 0.035 * np.sin(X * np.pi * 1.15 + 0.5)
    swell = 0.74 + 0.26 * np.sin(np.pi * np.clip(X, 0, 1)) ** 0.7

    def edge(amp):
        v = (rng.random(14) * 255).astype("uint8")[None, :]
        e = np.asarray(Image.fromarray(v).resize((w, 1), Image.BICUBIC)).astype(np.float32) / 255
        return (e - 0.5) * amp

    t_top = 0.36 * swell + edge(0.07)
    t_bot = 0.36 * swell + edge(0.07)
    d = np.where(Y < yc, (yc - Y) / t_top, (Y - yc) / t_bot)
    d_edge = 1 - d

    blur = 0.55 * ss
    n = norm(0.6 * streaks(rng, nb, 10, w, h, blur) + 0.4 * streaks(rng, nb, 44, w, h, blur))
    n_col = norm(0.5 * streaks(rng, nb, 7, w, h, blur) + 0.5 * streaks(rng, nb * 2, 30, w, h, blur))

    dry = (
        0.10
        + 0.80 * (1 - smoothstep(0.0, 0.34, d_edge)) ** 1.4
        + 0.55 * smoothstep(0.60, 1.0, u)
        + 0.45 * (1 - smoothstep(0.0, 0.05, u))
    )
    alpha = 1 / (1 + np.exp(-(n - dry) * 15))
    alpha *= smoothstep(0.0, 0.012, u) * (1 - smoothstep(0.985, 1.0, u)) * smoothstep(0.0, 0.03, d_edge)

    sheen = 0.34 * np.exp(-(((Y - (yc - 0.07)) / 0.11) ** 2)) + 0.12 * np.exp(-(((Y - (yc + 0.17)) / 0.05) ** 2))
    shade = 0.36 + 1.05 * (n_col - 0.5) + sheen - 0.22 * smoothstep(0.45, 1.0, d) + 0.06 * np.sin(X * 9 + 1)
    rgb = gold(shade)

    out = np.dstack([rgb, alpha[..., None] * 255]).clip(0, 255).astype("uint8")
    return Image.fromarray(out, "RGBA").resize((W, H), Image.LANCZOS)


def spaced_text(draw, xy_center, text, font, fill, tracking):
    widths = [draw.textlength(ch, font=font) for ch in text]
    total = sum(widths) + tracking * (len(text) - 1)
    x = xy_center[0] - total / 2
    for ch, cw in zip(text, widths):
        draw.text((x, xy_center[1]), ch, font=font, fill=fill, anchor="lm")
        x += cw + tracking


def logo(size=1024, with_disc=True):
    S = size * 2
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    if with_disc:
        d.ellipse((0, 0, S - 1, S - 1), fill=INK + (255,))
        m = int(S * 0.035)
        d.ellipse((m, m, S - 1 - m, S - 1 - m), outline=(206, 168, 84, 150), width=max(2, S // 420))
    st = brush(int(size * 0.86), int(size * 0.33), seed=11).resize((int(S * 0.86), int(S * 0.33)), Image.LANCZOS)
    st = st.rotate(3, resample=Image.BICUBIC, expand=True)
    im.alpha_composite(st, ((S - st.width) // 2, int(S * 0.455) - st.height // 2))
    d = ImageDraw.Draw(im)
    f = ImageFont.truetype(r"C:\Windows\Fonts\pala.ttf", int(S * 0.150))
    spaced_text(d, (S / 2 + S * 0.008, S * 0.470), "SOHO", f, INK + (255,), S * 0.030)
    f2 = ImageFont.truetype(r"C:\Windows\Fonts\pala.ttf", int(S * 0.036))
    spaced_text(d, (S / 2 + S * 0.012, S * 0.685), "BOUTIQUE", f2, (214, 180, 100, 255), S * 0.034)
    return im.resize((size, size), Image.LANCZOS)


if __name__ == "__main__":
    brush(1600, 460, seed=3).save("assets/stroke.webp", quality=86, method=6)
    logo(1024).save("assets/soho-logo.png")
    bg = Image.new("RGBA", (1024, 1024), INK + (255,))
    bg.alpha_composite(logo(1024))
    bg.convert("RGB").save("assets/soho-logo-dark-bg.png")
    print("ok")

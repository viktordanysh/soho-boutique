"""Builds the SOHO boutique site from src/home.tpl.

Run from the project root:  python tools/build_home.py

Outputs
  index.html                 the site, images loaded from assets/ (this is what GitHub Pages serves)
  publish/soho-site.html     the same page as one self-contained file (images inlined)
"""
import base64, html, json, pathlib, re

root = pathlib.Path(__file__).resolve().parent.parent
tpl = (root / "src" / "home.tpl").read_text(encoding="utf-8")
e = lambda s: html.escape(s, quote=True)

# section key -> (name, photo shown on its tile)
CATS = {
    "suits": ("Костюми", "suit-ash"),
    "dresses": ("Сукні", "dress-black"),
    "outer": ("Верхній одяг", "trench1"),
    "corsets": ("Корсети", "corset-mesh"),
    "swim": ("Купальники й боді", "body"),
}

# key -> (file, name, note, price, background-position, section)
ITEMS = {
    "suit-ash": ("suit-ash.jpg", "Костюм-двійка", "попіл або мокко, на флісі · 42–48", "1480 грн", "40% 30%", "suits"),
    "set-black": ("set-black.jpg", "Костюм-трійка", "чорний · топ, кофта й штани палаццо", "", "50% 40%", "suits"),
    "set-white": ("set-white.jpg", "Комплект з воланами", "білий · топ і спідниця", "", "50% 40%", "suits"),
    "suit-grey": ("suit-grey.jpg", "Спортивний костюм", "блакитний, на флісі", "", "50% 45%", "suits"),
    "jumpsuit": ("jumpsuit.jpg", "Комбінезон на бретелях", "чорний", "", "center", "suits"),
    "dress-black": ("dress-black.jpg", "Сукня міді", "чорна, з відкритими плечима", "", "50% 25%", "dresses"),
    "dress-white": ("dress-white.jpg", "Сукня шовкова", "біла, з розрізом", "1280 грн", "50% 30%", "dresses"),
    "dress-green": ("dress-green.jpg", "Сукня з воланами", "зелена", "980 грн", "50% 20%", "dresses"),
    "dress-red": ("dress-red.jpg", "Сукня з трояндою", "червона · 42–48", "1480 грн", "center", "dresses"),
    "trench1": ("trench1.jpg", "Тренч з екошкіри", "чорний, на підкладці", "2280 грн", "50% 20%", "outer"),
    "trench2": ("trench2.jpg", "Тренч з поясом", "екошкіра, чорний", "1980 грн", "55% 30%", "outer"),
    "jacket": ("jacket.jpg", "Куртка з екошкіри", "чорна", "1280 грн", "50% 35%", "outer"),
    "corset-white": ("corset-white.jpg", "Корсет з екошкіри", "білий, пуш-ап", "1100 грн", "center", "corsets"),
    "corset-mesh": ("corset-mesh.jpg", "Корсет із сіткою", "білий із чорним кантом", "500 грн", "center", "corsets"),
    "body": ("body.jpg", "Суцільний купальник", "чорний", "800 грн", "50% 30%", "swim"),
    "bodysuit": ("bodysuit.jpg", "Боді з екошкіри", "чорне", "", "50% 30%", "swim"),
    "f-model-brown": ("f-model-brown.jpg", "Жилет з рукавами, капучино", "натуральне хутро", "", "50% 18%", "winter"),
    "f-model-grey": ("f-model-grey.jpg", "Жилет з рукавами, графіт", "натуральне хутро", "", "50% 22%", "winter"),
    "f-stripe": ("f-stripe.jpg", "Шуба у смужку", "натуральне хутро", "", "50% 30%", "winter"),
    "f-silver": ("f-silver.jpg", "Куртка з хутром", "сріблясте хутро, стьобані рукави", "", "50% 35%", "winter"),
    "f-beige": ("f-beige.jpg", "Хутряний бомбер", "бежевий", "", "center", "winter"),
    "f-fox": ("f-fox.jpg", "Півшубок", "натуральне хутро, коричневий", "", "center", "winter"),
}
LIGHT = {"corset-white", "corset-mesh", "f-model-brown", "set-black", "dress-black"}  # photos so pale that the gold word needs a darker body
WORDS = {"trench1": "Тренчі", "trench2": "Тренчі", "jacket": "Куртки", "body": "Купальники", "bodysuit": "Боді"}  # runway word when it differs from the section name
# living photos: frames prefix -> (the piece it shows, number of frames taken from its video)
STRIPS = {"s-black": ("set-black", 8), "s-blue": ("suit-grey", 6)}
EXTRA = {"sw-black": "sw-black.jpg", "sw-blue": "sw-blue.jpg", "sw-green": "sw-green.jpg"}
MIME = {".webp": "image/webp", ".jpg": "image/jpeg", ".png": "image/png"}


def url(name, inline):
    if not inline:
        return "assets/" + name
    f = root / "assets" / name
    return "data:%s;base64,%s" % (MIME[f.suffix], base64.b64encode(f.read_bytes()).decode())


def images(inline):
    rows = ['  --stroke: url("%s");' % url("stroke.webp", inline), '  --stroke-big: url("%s");' % url("b-big.webp", inline)]
    rows += ['  --i-%s: url("%s");' % (k, url(v[0], inline)) for k, v in ITEMS.items()]
    rows += ['  --i-%s: url("%s");' % (k, url(v, inline)) for k, v in EXTRA.items()]
    rows += ['  --%s-%d: url("%s");' % (p, n, url("%s-%d.jpg" % (p, n), inline)) for p, (k, count) in STRIPS.items() for n in range(1, count + 1)]
    return "\n".join(rows)


def rec(k):
    f, name, note, price, pos, cat = ITEMS[k]
    return {"img": "--i-" + k, "name": name, "note": note, "price": price, "pos": pos}


def data(keys):
    return e(json.dumps([rec(k) for k in keys], ensure_ascii=False))


def models(n):
    return "%d %s" % (n, "модель" if n == 1 else "моделі" if n < 5 else "моделей")


def in_cat(cat):
    return [k for k, v in ITEMS.items() if v[5] == cat]


def reels(keys):
    """A key is a piece from ITEMS, or "live:<prefix>" for a living photo from STRIPS."""
    slides = ""
    for key in keys:
        strip = key[5:] if key.startswith("live:") else None
        k = STRIPS[strip][0] if strip else key
        f, name, note, price, pos, cat = ITEMS[k]
        line = note + (" · " + price if price else "")
        if strip:
            frames = "".join('<i%s style="background-image:var(--%s-%d)"></i>' % (' class="on"' if n == 1 else "", strip, n) for n in range(1, STRIPS[strip][1] + 1))
            img = '<div class="reels__img reels__img--live">%s</div>' % frames
        else:
            img = '<div class="reels__img" style="background-image:var(--i-%s);background-position:%s"></div>' % (k, pos)
        word = WORDS.get(k) or (CATS[cat][0] if cat in CATS else "Хутро")
        slides += '''
        <div class="reels__slide%s">%s<span class="reels__word">%s</span><div class="cap"><b>%s</b><span>%s</span><button class="buy" type="button" data-order="%s" data-price="%s">Замовити</button></div></div>''' % (
            " reels__slide--light" if k in LIGHT else "", img, word, e(name), e(line), e(name), e(price))
    return '''      <div class="stage reels" data-reels aria-label="Нові надходження: торкніться, щоб гортати">
        <div class="reels__bars"></div>%s
        <div class="reels__wipe"></div>
      </div>''' % slides


def spot(keys):
    tiles = "".join('<div style="background-image:var(--i-%s);background-position:%s"></div>' % (k, ITEMS[k][4]) for k in keys)
    return '''      <div class="stage spot" data-spot data-items="%s">
        <div class="spot__scene">%s</div>
        <div class="spot__glow"></div>
        <canvas aria-hidden="true"></canvas>
        <div class="cap"><b data-name></b><span data-note></span><button class="buy" type="button" data-order="">Замовити</button></div>
      </div>''' % (data(keys), tiles)


TAGS = {"f-model-grey": "Графіт", "f-stripe": "Смужка", "f-model-brown": "Капучино", "f-silver": "Срібло", "f-beige": "Беж", "f-fox": "Лисиця"}


def trip(keys):
    panels = "".join('<button class="trip__p" type="button" aria-label="%s"><i style="background-image:var(--i-%s);background-position:%s"></i><span>%s</span></button>'
                     % (e(ITEMS[k][1]), k, ITEMS[k][4], TAGS[k]) for k in keys)
    return '''      <div class="stage trip" data-trip data-items="%s">
        <div class="trip__row">%s</div>
        <div class="cap"><b data-name></b><span data-note></span><button class="buy" type="button" data-order="">Замовити</button></div>
      </div>''' % (data(keys), panels)


def tiles():
    out = ['      <a class="tile" href="#collection" data-cat="%s"><i style="background-image:var(--i-%s);background-position:%s"></i><span class="tile__text"><span class="tile__name">%s</span><span class="tile__n">%s</span></span></a>'
           % (c, pic, ITEMS[pic][4], name, models(len(in_cat(c)))) for c, (name, pic) in CATS.items()]
    out.append('      <a class="tile tile--winter" href="#winter"><i style="background-image:var(--i-f-model-grey);background-position:50% 22%"></i><span class="tile__text"><span class="tile__name">Хутро</span><span class="tile__n">Winter season</span></span></a>')
    return "\n".join(out)


def chips():
    total = sum(len(in_cat(c)) for c in CATS)
    out = ['        <button class="chip on" type="button" data-filter="all" aria-pressed="true">Усе <small>%d</small></button>' % total]
    out += ['        <button class="chip" type="button" data-filter="%s" aria-pressed="false">%s <small>%d</small></button>' % (c, name, len(in_cat(c))) for c, (name, pic) in CATS.items()]
    out.append('        <a class="chip chip--link" href="#winter">Хутро ↓</a>')
    return "\n".join(out)


def furs(keys):
    out = []
    for n, k in enumerate(keys):
        f, name, note, price, pos, cat = ITEMS[k]
        out.append("""        <article class="card" data-reveal style="--delay:%.2fs">
          <button class="card__media" type="button" data-order="%s" data-price="" aria-label="Замовити: %s"><i style="background-image:var(--i-%s);background-position:%s"></i></button>
          <div class="card__meta"><h3><span>%s</span></h3><p>%s</p>
            <div class="card__buy"><span class="price price--ask">Ціна за запитом</span><button class="btn btn--line btn--sm" type="button" data-order="%s" data-price="">Замовити</button></div></div>
        </article>""" % ((n % 3) * .07, e(name), e(name), k, pos, e(name), e(note), e(name)))
    return "\n".join(out)


def catalog():
    out, n = [], 0
    for c in CATS:
        for k in in_cat(c):
            f, name, note, price, pos, cat = ITEMS[k]
            price_html = '<b class="price">%s</b>' % e(price) if price else '<span class="price price--ask">Ціна за запитом</span>'
            out.append('''        <article class="card" data-cat="%s" data-reveal style="--delay:%.2fs">
          <button class="card__media" type="button" data-order="%s" data-price="%s" aria-label="Замовити: %s"><i style="background-image:var(--i-%s);background-position:%s"></i></button>
          <div class="card__meta"><p class="card__cat">%s</p><h3><span>%s</span></h3><p>%s</p>
            <div class="card__buy">%s<button class="btn btn--ink btn--sm" type="button" data-order="%s" data-price="%s">Замовити</button></div></div>
        </article>''' % (cat, (n % 4) * .07, e(name), e(price), e(name), k, pos, CATS[cat][0], e(name), e(note), price_html, e(name), e(price)))
            n += 1
    return "\n".join(out)


BLOCKS = {
    "{{STAGE_HERO}}": reels(["trench1", "live:s-black", "dress-black", "f-model-brown", "live:s-blue", "corset-mesh"]),
    "{{STAGE_NEW}}": spot(["jacket", "dress-white", "bodysuit", "dress-green"]),
    "{{STAGE_WINTER}}": trip(["f-model-grey", "f-stripe", "f-model-brown", "f-silver"]),
    "{{FURS}}": furs(["f-model-brown", "f-model-grey", "f-stripe", "f-silver", "f-beige", "f-fox"]),
    "{{TILES}}": tiles(),
    "{{CHIPS}}": chips(),
    "{{CATALOG}}": catalog(),
}


def build(inline, template=None):
    page = (template or tpl).replace("{{IMAGES}}", images(inline))
    for k, v in BLOCKS.items():
        page = page.replace(k, v)
    return re.sub(r"\{\{data:([^}]+)\}\}", lambda m: url(m.group(1), inline), page)


site = build(False)
(root / "index.html").write_text(site, encoding="utf-8")
print("index.html", round(len(site.encode()) / 1024), "KB")

one = build(True)
for pat in (r"<!doctype html>\s*", r"<html[^>]*>\s*", r"</html>\s*", r"<head>\s*", r"</head>\s*", r"<body>\s*", r"</body>\s*",
            r'<meta charset="utf-8">\s*', r'<meta name="viewport"[^>]*>\s*'):
    one = re.sub(pat, "", one, count=1, flags=re.I)
(root / "publish").mkdir(exist_ok=True)
(root / "publish" / "soho-site.html").write_text('<meta name="claude:viewport-fit-sides" content="cover">\n' + one, encoding="utf-8")
print("publish/soho-site.html", round(len(one.encode()) / 1024), "KB")

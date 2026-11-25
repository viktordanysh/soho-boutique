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

# key -> (file, name, note, price, background-position)
ITEMS = {
    "trench1": ("trench1.jpg", "Тренч з екошкіри", "чорний, на підкладці", "2280 грн", "50% 20%"),
    "trench2": ("trench2.jpg", "Тренч з поясом", "екошкіра, чорний", "1980 грн", "55% 30%"),
    "dress-red": ("dress-red.jpg", "Сукня з трояндою", "червона · 42–48", "1480 грн", "center"),
    "suit-ash": ("suit-ash.jpg", "Костюм-двійка", "попіл або мокко, на флісі", "1480 грн", "45% 40%"),
    "corset-white": ("corset-white.jpg", "Корсет з екошкіри", "білий, пуш-ап", "1100 грн", "center"),
    "set-black": ("set-black.jpg", "Костюм-трійка", "чорний · топ, худі та штани палаццо", "", "50% 60%"),
    "set-white": ("set-white.jpg", "Комплект з воланами", "білий", "", "center"),
    "jumpsuit": ("jumpsuit.jpg", "Комбінезон на бретелях", "чорний", "", "center"),
    "suit-grey": ("suit-grey.jpg", "Спортивний костюм", "сіро-блакитний", "", "center"),
    "body": ("body.jpg", "Суцільний купальник", "чорний", "800 грн", "50% 70%"),
    "w-rack": ("w-rack.jpg", "Хутряні жилети", "натуральне хутро", "", "center"),
    "w-fur": ("w-fur.jpg", "Хутряні жилети", "кілька кольорів", "", "center"),
    "w-rabbit": ("w-rabbit.jpg", "Шубка з кролика", "натуральне хутро", "2480 грн", "50% 30%"),
}
EXTRA = {"sw-black": "sw-black.jpg", "sw-blue": "sw-blue.jpg", "sw-green": "sw-green.jpg"}
WORDS = {"trench1": "Тренчі", "trench2": "Тренчі", "dress-red": "Сукні", "suit-ash": "Костюми", "corset-white": "Корсети"}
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
    return "\n".join(rows)


def rec(k):
    f, name, note, price, pos = ITEMS[k]
    return {"name": name, "note": note, "price": price}


def reels(keys):
    slides = ""
    for k in keys:
        f, name, note, price, pos = ITEMS[k]
        line = note + (" · " + price if price else "")
        slides += '''
        <div class="reels__slide"><div class="reels__img" style="background-image:var(--i-%s);background-position:%s"></div><span class="reels__word">%s</span><div class="cap"><b>%s</b><span>%s</span><button class="buy" type="button" data-order="%s" data-price="%s">Замовити</button></div></div>''' % (
            k, pos, WORDS[k], e(name), e(line), e(name), e(price))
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
      </div>''' % (e(json.dumps([rec(k) for k in keys], ensure_ascii=False)), tiles)


def catalog(keys):
    out = []
    for n, k in enumerate(keys):
        f, name, note, price, pos = ITEMS[k]
        price_html = '<b class="price">%s</b>' % e(price) if price else '<span class="price price--ask">Ціна за запитом</span>'
        out.append('''        <article class="card%s" data-reveal style="--delay:%.2fs">
          <button class="card__media" type="button" data-order="%s" data-price="%s" aria-label="Замовити: %s"><i style="background-image:var(--i-%s);background-position:%s"></i></button>
          <div class="card__meta"><h3><span>%s</span></h3><p>%s</p>
            <div class="card__buy">%s<button class="btn btn--ink btn--sm" type="button" data-order="%s" data-price="%s">Замовити</button></div></div>
        </article>''' % (" card--feature" if n == 0 else "", (n % 3) * .07, e(name), e(price), e(name), k, pos, e(name), e(note), price_html, e(name), e(price)))
    return "\n".join(out)


BLOCKS = {
    "{{STAGE_NEW}}": reels(["trench1", "suit-ash", "dress-red", "trench2", "corset-white"]),
    "{{STAGE_WINTER}}": spot(["w-rack", "w-fur", "w-rabbit"]),
    "{{CATALOG}}": catalog(["set-black", "trench1", "dress-red", "suit-ash", "corset-white", "trench2", "set-white", "jumpsuit", "body"]),
}


def build(inline, template=None):
    page = (template or tpl).replace("{{IMAGES}}", images(inline))
    for k, v in BLOCKS.items():
        page = page.replace(k, v)
    return page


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

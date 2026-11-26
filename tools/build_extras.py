"""Builds the two working pages that sit beside the site.

Run from the project root:  python tools/build_extras.py

Outputs
  winter-fx.html, publish/soho-winter.html   four live ideas for the winter block (src/winter.tpl)
  photos.html, publish/soho-photos.html      numbered photos to choose from (src/photos.tpl)
"""
import base64, html, pathlib, re

root = pathlib.Path(__file__).resolve().parent.parent
MIME = {".webp": "image/webp", ".jpg": "image/jpeg", ".png": "image/png"}
e = lambda s: html.escape(s, quote=True)


def data_uri(name):
    f = root / "assets" / name
    return "data:%s;base64,%s" % (MIME[f.suffix], base64.b64encode(f.read_bytes()).decode())


def inline(text):
    return re.sub(r"\{\{data:([^}]+)\}\}", lambda m: data_uri(m.group(1)), text)


def for_publish(page):
    for pat in (r"<!doctype html>\s*", r"<html[^>]*>\s*", r"</html>\s*", r"<head>\s*", r"</head>\s*", r"<body>\s*", r"</body>\s*",
                r'<meta charset="utf-8">\s*', r'<meta name="viewport"[^>]*>\s*'):
        page = re.sub(pat, "", page, count=1, flags=re.I)
    return '<meta name="claude:viewport-fit-sides" content="cover">\n' + page


def write(name, pub, page):
    (root / name).write_text(page, encoding="utf-8")
    (root / "publish").mkdir(exist_ok=True)
    (root / "publish" / pub).write_text(for_publish(page), encoding="utf-8")
    print(name, round(len(page.encode()) / 1024), "KB")


# group -> [(file, name, where it came from, my remark, verdict: "" | "ok" | "warn")]
PHOTOS = [
    ("Костюми", [
        ("suit-ash.jpg", "Костюм-двійка, попіл", "Instagram, повна якість", "Гарне світло, видно крій.", "ok"),
        ("set-black.jpg", "Костюм-трійка, чорний", "Instagram, кадр із відео", "Тепер чіткий. На першому екрані він рухається.", "ok"),
        ("set-white.jpg", "Комплект з воланами", "Instagram, кадр із відео", "Гарний контраст білого.", "ok"),
        ("suit-grey.jpg", "Спортивний костюм, блакитний", "Instagram, кадр із відео", "Тепер спереду. На першому екрані він рухається.", "ok"),
        ("jumpsuit.jpg", "Комбінезон на бретелях", "ваш скріншот", "Вид ззаду, якість низька. Чіткішого не знімав.", ""),
    ]),
    ("Сукні", [
        ("dress-black.jpg", "Сукня міді, чорна", "Instagram, повна якість", "Чиста студія, річ на весь зріст.", "ok"),
        ("dress-white.jpg", "Сукня шовкова, біла", "Instagram, повна якість", "Надворі, фон строкатий.", ""),
        ("dress-green.jpg", "Сукня з воланами, зелена", "Instagram, повна якість", "Яскравий колір.", "ok"),
        ("dress-red.jpg", "Сукня з трояндою", "Instagram, знімок екрана", "В Instagram це відео на 360 точок, чіткішого там немає.", "warn"),
        ("pick-prada.jpg", "Чорна сукня з білим воланом", "Instagram, знімок екрана", "У кадрі вивіска чужого бренду.", "warn"),
    ]),
    ("Верхній одяг", [
        ("trench1.jpg", "Тренч з екошкіри", "Instagram, повна якість", "Найсильніше фото з усіх.", "ok"),
        ("trench2.jpg", "Тренч з поясом", "Instagram, повна якість", "Студія, річ на весь зріст.", "ok"),
        ("jacket.jpg", "Куртка з екошкіри", "Instagram, повна якість", "Та сама студія, що й тренч.", "ok"),
    ]),
    ("Корсети", [
        ("corset-white.jpg", "Корсет білий", "Instagram, повна якість", "На вішаку. Саме фото в Instagram м’яке.", ""),
        ("corset-mesh.jpg", "Корсет із сіткою", "Instagram, повна якість", "На моделі, видно деталі.", "ok"),
        ("pick-beads.jpg", "Корсет з намистинами", "Instagram, знімок екрана", "Видно фактуру. Кадр дуже близький.", ""),
        ("pick-moon.jpg", "Корсет чорний", "Instagram, знімок екрана", "Зверху чужий водяний знак. Не раджу.", "warn"),
    ]),
    ("Купальники й боді", [
        ("body.jpg", "Суцільний купальник", "Instagram, кадр із відео", "Рівний фон, річ видно добре.", "ok"),
        ("bodysuit.jpg", "Боді з екошкіри", "Instagram, повна якість", "Ефектне, але дуже відверте.", ""),
    ]),
    ("Шуби й хутро", [
        ("f-model-brown.jpg", "Жилет з рукавами, капучино", "WhatsApp, фото 2017 року", "На моделі. Стоїть на першому екрані.", "ok"),
        ("f-model-grey.jpg", "Жилет з рукавами, графіт", "WhatsApp, фото 2017 року", "На моделі. Відкриває зимовий розділ.", "ok"),
        ("f-stripe.jpg", "Шуба у смужку", "WhatsApp, фото 2019 року", "На манекені, річ видно цілком.", "ok"),
        ("f-silver.jpg", "Куртка з хутром", "WhatsApp, фото 2019 року", "Чистий фон, видно фактуру.", "ok"),
        ("f-beige.jpg", "Хутряний бомбер, бежевий", "WhatsApp, фото 2019 року", "Чистий фон.", "ok"),
        ("f-fox.jpg", "Півшубок коричневий", "WhatsApp, фото 2019 року", "На вішаку в залі.", ""),
        ("f-pink.jpg", "Півшубок пудровий", "WhatsApp, фото 2019 року", "Дуже близько, річ не видно цілком.", ""),
        ("f-stripe-on.jpg", "Шуба у смужку на людині", "WhatsApp, фото 2019 року", "Селфі в магазині, у кадрі телефон.", ""),
        ("f-stripe-hang.jpg", "Півшубок у смужку", "WhatsApp, фото 2019 року", "На вішаку, знизу видно інші речі.", ""),
        ("w-rack.jpg", "Хутряні жилети на вішаках", "Instagram, оброблене", "Стояло у версії 9.", ""),
    ]),
]


def photo_cards():
    out, n = [], 0
    for group, rows in PHOTOS:
        cards = []
        for f, name, src, remark, verdict in rows:
            n += 1
            mark = {"ok": '<em class="ok">раджу</em>', "warn": '<em class="warn">є зауваження</em>', "": ""}[verdict]
            cards.append('''      <li><button class="ph" type="button" data-n="%d" aria-pressed="false" aria-label="Фото %d: %s">
        <span class="ph__img"><img src="%s" alt="" loading="lazy"><b class="ph__n">%d</b><i class="ph__state" aria-hidden="true"></i></span>
        <span class="ph__name">%s %s</span><span class="ph__src">%s</span><span class="ph__note">%s</span>
      </button></li>''' % (n, n, e(name), data_uri(f), n, e(name), mark, e(src), e(remark)))
        out.append('  <section class="group">\n    <h2>%s <small>%d</small></h2>\n    <ul class="grid">\n%s\n    </ul>\n  </section>' % (e(group), len(rows), "\n".join(cards)))
    return "\n".join(out), n


if __name__ == "__main__":
    write("winter-fx.html", "soho-winter.html", inline((root / "src" / "winter.tpl").read_text(encoding="utf-8")))
    picker = root / "src" / "photos.tpl"  # a working page, kept out of the repository together with its photos
    if picker.exists():
        cards, total = photo_cards()
        write("photos.html", "soho-photos.html", picker.read_text(encoding="utf-8").replace("{{CARDS}}", cards).replace("{{TOTAL}}", str(total)))

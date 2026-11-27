"""Keeps every version of the site so they can be opened and compared by number.

Run from the project root:
  python tools/snapshot.py            rebuilds versions/*.html and the versions page
  python tools/snapshot.py freeze N   saves the current site as version N (do this before changing it)

Outputs
  versions/NN-name.html     each version as one self-contained file
  versions/index.html       the list of versions with notes on what was liked and what was not
  publish/v-*.html          the same pages prepared for publishing as private links
"""
import base64, html, json, pathlib, re, subprocess, sys

root = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(root / "tools"))
import build_home  # noqa: E402  (also rebuilds index.html)

VER = root / "versions"
PUB = root / "publish"
VER.mkdir(exist_ok=True)
PUB.mkdir(exist_ok=True)
MIME = {".webp": "image/webp", ".jpg": "image/jpeg", ".png": "image/png"}
e = html.escape


def inline_data(text):
    def uri(m):
        f = root / "assets" / m.group(1)
        return "data:%s;base64,%s" % (MIME[f.suffix], base64.b64encode(f.read_bytes()).decode())
    return re.sub(r"\{\{data:([^}]+)\}\}", uri, text)


def titled(page, title):
    return re.sub(r"<title>.*?</title>", "<title>%s</title>" % title, page, count=1, flags=re.S)


def for_publish(page):
    for pat in (r"<!doctype html>\s*", r"<html[^>]*>\s*", r"</html>\s*", r"<head>\s*", r"</head>\s*", r"<body>\s*", r"</body>\s*",
                r'<meta charset="utf-8">\s*', r'<meta name="viewport"[^>]*>\s*', r'<meta name="claude:viewport-fit-sides"[^>]*>\s*'):
        page = re.sub(pat, "", page, count=1, flags=re.I)
    return '<meta name="claude:viewport-fit-sides" content="cover">\n' + page


def git_show(ref):
    return subprocess.run(["git", "show", ref], cwd=root, capture_output=True, check=True).stdout.decode("utf-8")


# number, file, title, what it is, liked, disliked
VERSIONS = [
    (1, "01-first-draft", "Чернетка 1", "Перший сайт: мазок SOHO, три фото віялом, каталог із п’яти речей, два магазини.",
     "Загальний вигляд і кольори. Круглий значок унизу з анімацією.", "Смуги мазка здалися надто квадратними."),
    (2, "02-order-form", "Чернетка 2", "Один магазин на Ринковій, 10. Кнопки «Замовити» і форма замовлення.",
     "Сайт загалом: «не слабо».", "Бракує вау-ефекту, це просто колаж фото. Немає відео."),
    (3, "03-concepts", "Три концепції", "Три робочі екрани телефона: «Мазок», «Подіум», «Нічна вітрина».",
     "Усі три по-своєму. Найбільше світло, що йде за курсором.", "Не видно, як це буде на цілому сайті."),
    (4, "04-variant-a", "Варіант А", "Повний сайт: перший екран «Мазок», шуби у «Нічній вітрині», новинки на «Подіумі».",
     "Перекат фото золотим мазком. Світло на фото. Золота рамка навколо екрана.", "Малювати пальцем, щоб відкрити фото. Шуби з манекенами на видному місці."),
    (5, "05-variant-b", "Варіант Б", "Повний сайт: перший екран «Нічна вітрина», шуби на «Подіумі», новинки під «Мазком».",
     "Світло на фото.", "Загалом грубіше, ніж перша чернетка."),
    (6, "06-variant-c", "Варіант В", "Повний сайт: перший екран «Подіум», шуби під «Мазком», новинки у «Нічній вітрині».",
     "Найбільше сподобався з усіх: золоте SOHO по центру вгорі, сайт одразу починається з анімації.",
     "У розділі шуб треба водити пальцем. Фото шубки з кролика. Шуби надто на видноті."),
    (7, "07-soft-top", "Чернетка 3", "Повернувся ніжний верх. Малювання прибрано. Шуби в окремому розділі Winter season. Замовлення: розмір і готове повідомлення в Instagram.",
     "Анімація з фото. Напрямок загалом.", "Велике SOHO на весь перший екран, бо SOHO вже є в шапці."),
    (8, "08-festive", "Чернетка 4", "Круглий значок у шапці. Три фото самі змінюють речі. Золотий сніг над першим екраном.",
     "", "Відгуку не було: далі за основу взято Варіант В."),
    (9, "09-sections", "Чернетка 5", "Основа — Варіант В. Розділи: костюми, сукні, тренчі, корсети, купальники, хутро. Замість «проведіть пальцем» морозне скло. Замовлення: розмір і готове повідомлення в Instagram.",
     "Загалом непогано. Кнопки «Замовити» всюди.",
     "Фото шуб. Розмите фото костюма-трійки вгорі. Слова на подіумі важко прочитати, «Корсети» не видно зовсім. Мало речей у розділах."),
    (10, "10-furs", "Чернетка 6", "Шуби на моделях із фото власниці: одна на першому екрані, шість у зимовому розділі. Костюм-трійку з верху прибрано. Слова на подіумі читаються краще.",
     "", "Потрібні фото з Instagram у добрій якості й відео. Для зимового розділу обрано триптих."),
    (11, "11-live", "Чернетка 7", "Фото з Instagram у повній якості. На першому екрані «живі фото»: модель рухається. У розділах 16 речей замість 10. У зимовому розділі триптих.",
     "Загалом класно.",
     "«Живі фото» з кількох кадрів: краще один кадр. «Хутро» має вести до хутра. Рамка має підлаштовуватися під екран телефона."),
    (12, "12-one-frame", "Чернетка 8", "Один чіткий кадр замість «живих фото». Плитка й кнопки «Хутро» ведуть до зимового розділу з триптихом. Рамка на телефоні з круглішими кутами й відступає від вирізів екрана.",
     "", "Над рамкою, там де годинник і заряд, було видно фото, що прокручується за нею."),
    (13, "13-safe-zone", "Чернетка 9", "Зона над рамкою, де годинник і заряд, тепер суцільно чорна, так само смужка під рамкою. Рамка лежить поверх шапки, шапка всередині рамки.",
     "", "Рамка має йти по краю самого телефона, навколо годинника й заряду, а не нижче. Забагато чорного над шапкою. «Костюми» двічі поспіль на першому екрані."),
    (14, "14-edge-frame", "Чернетка 10", "Рамка йде по самому краю екрана, навколо зони з годинником і зарядом. Шапка стоїть одразу під цією зоною, зайвої чорної смуги немає. На першому екрані боді замість другого костюма.",
     "", "Лінія світиться надто яскраво і все одно не така, як хотілося. Треба ледь помітну."),
    (15, "15-quiet-frame", "Чернетка 11", "Рамка ледь помітна: тонка волосина замість яскравого світіння, вогник по ній біжить повільніше і тихіше. У звичайному браузері кути рамки менш круглі.",
     "", "На телефоні рамка не по краях і рухається під час свайпів. Хочеться легкого широкого неонового світіння."),
    (16, "16-steady-glow", "Чернетка 12", "Рамка закріплена: тримає повну висоту екрана й не стрибає, коли браузер ховає й показує свої панелі. Кути круглі під телефон, легке широке неонове світіння всередину й назовні.",
     "", "Сайт не має свого значка."),
    (17, "17-icon", "Чернетка 13", "Круглий значок SOHO boutique став значком сайту: у вкладці браузера, на екрані телефона, якщо додати сайт на початковий екран, і в картці посилання, коли ним діляться в месенджерах.",
     "", "Рамка їде вгору при свайпах, над нею під годинником видно фото, що прокручуються."),
    (18, "18-inside-frame", "Чернетка 14", "Прокручується тільки вміст усередині рамки, сама сторінка стоїть: над рамкою під годинником суцільно чорне, рамка не рухається, панель Safari не ховається. Якщо додати сайт на початковий екран, він відкривається на весь екран і рамка йде по краях телефона навколо годинника.",
     "", "Усе одно погано: не треба лінії й заокруглень, тільки світіння всюди по краях, аж до годинника, а знизу плавний перехід."),
    (19, "19-glow", "Чернетка 15", "Лінії й заокруглень більше немає: по краях екрана тихе золоте світіння, яке знизу плавно згасає. Чотири варіанти світіння можна перемикати на сторінці glow.html.",
     "Світіння «Дихання».", "Замовлення треба на WhatsApp, бо Instagram закритий. Логіка форми має бути кращою."),
    (20, "20-whatsapp", "Чернетка 16", "Світіння «Дихання». Замовлення йде у WhatsApp. Повідомлення готове одразу, розмір лише уточнює його. Якщо річ не обрано, форма питає розділ кнопками. Для хутра з ціною за запитом кнопка «Дізнатися ціну й наявність».",
     "", "Блок хутра й блок «Зараз у бутику» треба поміняти місцями."),
    (21, "21-furs-up", "Чернетка 17", "Хутро з триптихом піднялося вгору, одразу після розділів. «Зараз у бутику» з лампою опустилося вниз, перед адресою магазину.",
     "", "На телефоні в шапці бракує слова boutique. Адреса вгорі має відкривати карти."),
    (22, "22-map-links", "Чернетка 18", "На телефоні в шапці поруч із SOHO стоїть boutique. Адреса «Коломия, вул. Ринкова, 10» вгорі відкриває карти. Біля адреси й біля «Маршрут» з'явився значок мітки.",
     "", "Стрічка з розділами в одному місці закінчувалася."),
    (23, "23-ribbon", "Чернетка 19", "Стрічка «Костюми · Сукні · Тренчі · Корсети · Купальники · Хутро» біжить без кінця й без розриву на будь-якій ширині екрана.",
     "", "Світіння в шапці негарне і знизу пропадає. У блоці з лампою лише чотири фото."),
    (24, "24-lamp-sets", "Чернетка 20", "Світіння починається під шапкою і йде до самого низу, у шапці лишилася тільки тонка золота лінія. У блоці з лампою фото міняються кожні 5 секунд: п'ять наборів по чотири речі.",
     "", ""),
]
EXTRA = [
    ("winter-fx", "Зимова анімація", "Чотири живі варіанти для зимового розділу замість «проведіть пальцем»."),
    ("badges", "Значки", "Поточний значок і сім його розвитків. Обрано № 1, «Більший»."),
]


def sources():
    """Returns {file: function that rebuilds the page}. Only used for versions not yet saved in versions/;
    the early ones were rebuilt once from working files that are not kept in the repository."""
    read = lambda *parts: (root.joinpath(*parts)).read_text(encoding="utf-8")
    out = {
        "01-first-draft": lambda: inline_data(read("src", "index.backup-v1.html.txt")),
        "02-order-form": lambda: inline_data(read("src", "archive", "index-v2.html")),
        "03-concepts": lambda: read("concepts.html"),
        "07-soft-top": lambda: build_home.build(True, git_show("33b4c4b:src/home.tpl")),
        "badges": lambda: read("variants.html"),
        "winter-fx": lambda: read("winter-fx.html"),
    }
    for k, n in (("a", "04-variant-a"), ("b", "05-variant-b"), ("c", "06-variant-c")):
        out[n] = lambda k=k: read("site-%s.html" % k)
    return out


HUB = '''<!doctype html>
<html lang="uk">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Версії SOHO</title>
<meta name="robots" content="noindex">
<meta name="theme-color" content="#0c0a07">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Forum&family=Jost:wght@300;400;500&display=swap">
<style>
/* Layout: one numbered row per version, newest first; each row says what it was and how it landed. */
:root {
  --ink: #0c0a07; --ink-2: #17130d; --bone: #f2eee6; --mute: #a39a88;
  --gold: #cea854; --gold-hi: #f0d896; --hair: rgba(206, 168, 84, .24);
  --yes: #b9d3a4; --no: #e8b3a0;
  --f-display: "Forum", "Palatino Linotype", Palatino, Georgia, serif;
  --f-body: "Jost", "Century Gothic", "Segoe UI", system-ui, sans-serif;
  color-scheme: dark;
}
*, *::before, *::after { box-sizing: border-box; }
body { margin: 0; background: var(--ink); color: var(--bone); font: 400 1.0625rem/1.55 var(--f-body); -webkit-font-smoothing: antialiased; }
h1, h2, p, ol, ul, dl, dd { margin: 0; padding: 0; }
ol, ul { list-style: none; }
.wrap { max-width: 860px; margin-inline: auto; padding-left: max(20px, env(safe-area-inset-left, 0px)); padding-right: max(20px, env(safe-area-inset-right, 0px)); padding-block: clamp(2rem, 6vw, 4rem); }
.eyebrow { font-size: .76rem; letter-spacing: .3em; text-transform: uppercase; color: var(--gold); }
header { display: grid; gap: .8rem; margin-bottom: clamp(2rem, 5vw, 3rem); }
h1 { font: 400 clamp(2.3rem, 7vw, 3.8rem)/1.02 var(--f-display); text-wrap: balance; }
header p:last-child { color: var(--mute); max-width: 52ch; }
.list > li { display: grid; grid-template-columns: 4.2rem minmax(0, 1fr); gap: .4rem 1rem; padding-block: 1.6rem; border-top: 1px solid var(--hair); }
.num { font: 400 3.2rem/1 var(--f-display); color: var(--gold); font-variant-numeric: tabular-nums; }
.body { display: grid; gap: .8rem; min-width: 0; }
h2 { font: 400 1.9rem/1.1 var(--f-display); }
h2 small { margin-left: .6em; padding: .25em .7em; border: 1px solid var(--gold); color: var(--gold-hi); font: 500 .62rem/1 var(--f-body); letter-spacing: .2em; text-transform: uppercase; vertical-align: middle; }
.what { color: color-mix(in srgb, var(--bone) 84%, var(--mute)); max-width: 58ch; }
.notes { display: grid; gap: .45rem; }
.notes div { display: grid; grid-template-columns: 1.4rem minmax(0, 1fr); gap: .5rem; font-size: .96rem; }
.notes dt { font-weight: 500; }
.notes .yes dt { color: var(--yes); } .notes .no dt { color: var(--no); }
.notes dd { color: var(--mute); }
.open { justify-self: start; display: inline-flex; align-items: center; gap: .6em; padding: .95em 1.5em; background: var(--gold); color: var(--ink); font: 500 .76rem/1 var(--f-body); letter-spacing: .22em; text-transform: uppercase; text-decoration: none; }
.open:hover { background: var(--gold-hi); }
:focus-visible { outline: 2px solid var(--gold-hi); outline-offset: 3px; }
.also { margin-top: 1rem; padding-top: 1.6rem; border-top: 1px solid var(--hair); display: grid; gap: .8rem; }
@media (max-width: 520px) { .list > li { grid-template-columns: 2.6rem minmax(0, 1fr); } .num { font-size: 2.3rem; } h2 { font-size: 1.6rem; } }
</style>
</head>
<body>
<main class="wrap">
  <header>
    <p class="eyebrow">SOHO boutique · історія роботи</p>
    <h1>Усі версії сайту</h1>
    <p>Кожна версія збережена й відкривається окремо. Знизу під кожною записано, що сподобалося і що ні. Найновіша зверху.</p>
  </header>
  <ol class="list" reversed>
__ROWS__
  </ol>
  <section class="also">
    <p class="eyebrow">Окремо</p>
__EXTRA__
  </section>
</main>
</body>
</html>
'''


def hub(link):
    rows = []
    for n, f, title, what, yes, no in reversed(VERSIONS):
        latest = ' <small>зараз</small>' if n == VERSIONS[-1][0] else ''
        notes = ''
        if yes:
            notes += '<div class="yes"><dt aria-label="Сподобалося">+</dt><dd>%s</dd></div>' % e(yes)
        if no:
            notes += '<div class="no"><dt aria-label="Не сподобалося">−</dt><dd>%s</dd></div>' % e(no)
        if not notes:
            notes = '<div><dt>…</dt><dd>Відгуку ще немає.</dd></div>'
        rows.append('''    <li>
      <span class="num">%d</span>
      <div class="body">
        <h2>%s%s</h2>
        <p class="what">%s</p>
        <dl class="notes">%s</dl>
        <a class="open" href="%s">Відкрити версію %d</a>
      </div>
    </li>''' % (n, e(title), latest, e(what), notes, link(f), n))
    extra = "\n".join('    <div class="body"><h2>%s</h2><p class="what">%s</p><a class="open" href="%s">Відкрити</a></div>' % (e(t), e(w), link(f)) for f, t, w in EXTRA)
    return HUB.replace("__ROWS__", "\n".join(rows)).replace("__EXTRA__", extra)


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "freeze":
        n = int(sys.argv[2])
        f = [v[1] for v in VERSIONS if v[0] == n][0]
        (VER / (f + ".html")).write_text(titled(build_home.build(True), "SOHO версія %d" % n), encoding="utf-8")
        print("frozen", f)
    pages = sources()
    names = {v[1]: "SOHO версія %d" % v[0] for v in VERSIONS}
    names["badges"] = "Значки SOHO"
    names["winter-fx"] = "Зимова анімація SOHO"
    for f, make in pages.items():
        target = VER / (f + ".html")
        if not target.exists():
            target.write_text(titled(make(), names[f]), encoding="utf-8")
    for f in list(names):
        target = VER / (f + ".html")
        if target.exists():
            (PUB / ("v-%s.html" % f)).write_text(for_publish(target.read_text(encoding="utf-8")), encoding="utf-8")
            print(f, round(target.stat().st_size / 1024), "KB")
    (VER / "index.html").write_text(hub(lambda f: f + ".html"), encoding="utf-8")
    links = VER / "links.json"
    if links.exists():
        urls = json.loads(links.read_text(encoding="utf-8"))
        (PUB / "v-index.html").write_text(for_publish(hub(lambda f: urls.get(f, f + ".html"))), encoding="utf-8")
        print("publish/v-index.html written")


main()

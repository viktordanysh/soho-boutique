<!doctype html>
<html lang="uk">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Зимова анімація SOHO</title>
<meta name="robots" content="noindex">
<meta name="theme-color" content="#0c0a07">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Forum&family=Jost:wght@300;400;500&display=swap">
<style>
/* Layout: four numbered live stages, one per idea for the winter block; each plays by itself. */
:root {
  --ink: #0c0a07; --ink-2: #17130d; --bone: #f2eee6; --mute: #a39a88;
  --gold: #cea854; --gold-hi: #f0d896; --hair: rgba(206, 168, 84, .24);
  --f-display: "Forum", "Palatino Linotype", Palatino, Georgia, serif;
  --f-body: "Jost", "Century Gothic", "Segoe UI", system-ui, sans-serif;
  --ease: cubic-bezier(.2, .7, .2, 1);
  --w1: url("{{data:f-model-grey.jpg}}");
  --w2: url("{{data:f-stripe.jpg}}");
  --w3: url("{{data:f-model-brown.jpg}}");
  color-scheme: dark;
}
@property --melt { syntax: "<percentage>"; inherits: true; initial-value: 0%; }
*, *::before, *::after { box-sizing: border-box; }
body { margin: 0; background: var(--ink); color: var(--bone); font: 400 1.0625rem/1.55 var(--f-body); -webkit-font-smoothing: antialiased; }
h1, h2, p, ol, dl, dd { margin: 0; padding: 0; }
ol { list-style: none; }
button { font: inherit; color: inherit; }
:focus-visible { outline: 2px solid var(--gold-hi); outline-offset: 3px; }
.wrap { max-width: 980px; margin-inline: auto; padding-left: max(20px, env(safe-area-inset-left, 0px)); padding-right: max(20px, env(safe-area-inset-right, 0px)); padding-block: clamp(2rem, 6vw, 4rem); }
.eyebrow { font-size: .76rem; letter-spacing: .3em; text-transform: uppercase; color: var(--gold); }
header { display: grid; gap: .8rem; margin-bottom: clamp(2rem, 5vw, 3rem); }
h1 { font: 400 clamp(2.2rem, 7vw, 3.6rem)/1.04 var(--f-display); text-wrap: balance; }
header p:last-child { color: var(--mute); max-width: 54ch; }
.list { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: clamp(2.4rem, 5vw, 3.5rem) clamp(1.5rem, 4vw, 3rem); }
.idea { display: grid; gap: 1rem; align-content: start; min-width: 0; padding-top: 1.4rem; border-top: 1px solid var(--hair); }
.idea__head { display: flex; align-items: baseline; gap: .9rem; }
.idea__num { font: 400 3rem/1 var(--f-display); color: var(--gold); }
h2 { font: 400 1.9rem/1.1 var(--f-display); }
h2 small { margin-left: .6em; padding: .25em .7em; border: 1px solid var(--gold); color: var(--gold-hi); font: 500 .62rem/1 var(--f-body); letter-spacing: .2em; text-transform: uppercase; vertical-align: middle; white-space: nowrap; }
.idea > p { color: var(--mute); max-width: 46ch; }
.idea > p b { color: var(--bone); font-weight: 400; }

/* ---------- shared stage ---------- */
.stage {
  position: relative; width: 100%; max-width: 420px; aspect-ratio: 4 / 5.4; overflow: hidden; background: #000; isolation: isolate;
  container-type: inline-size; user-select: none; -webkit-user-select: none; cursor: pointer;
  border-radius: 22px; box-shadow: 0 0 0 1px rgba(240, 216, 150, .45), 0 0 22px rgba(206, 168, 84, .32);
}
.cap {
  position: absolute; left: 0; right: 0; bottom: 0; z-index: 6; display: grid; gap: 2.2cqw; padding: 18cqw 6cqw 6cqw;
  background: linear-gradient(transparent, rgba(8, 7, 5, .9) 64%); pointer-events: none;
}
.cap b { font: 400 8cqw/1.05 var(--f-display); }
.cap span { font-size: 3.9cqw; color: var(--gold-hi); letter-spacing: .06em; }

/* ---------- 1. frosted glass that thaws ---------- */
.frost__photo { position: absolute; inset: 0; background: center / cover no-repeat; scale: 1.02; transition: scale 1s ease-in; }
.frost.open .frost__photo { scale: 1.1; transition: scale 7s ease-out; }
.frost__ice {
  position: absolute; inset: 0; z-index: 2; overflow: hidden; --melt: 0%;
  -webkit-mask-image: radial-gradient(circle at 50% 40%, transparent calc(var(--melt) - 30%), #000 var(--melt));
  mask-image: radial-gradient(circle at 50% 40%, transparent calc(var(--melt) - 30%), #000 var(--melt));
  transition: --melt .9s ease-in;
}
.frost.open .frost__ice { --melt: 160%; transition: --melt 2.8s cubic-bezier(.3, .55, .3, 1); }
.frost__ice i { position: absolute; inset: -8%; background: center / cover no-repeat; filter: blur(3.4cqw) brightness(1.15) saturate(.35); }
.frost__ice::after {
  content: ""; position: absolute; inset: 0;
  background:
    url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='260' height='260'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='4'/%3E%3CfeColorMatrix values='0 0 0 0 1  0 0 0 0 1  0 0 0 0 1  0 0 0 1.7 -.6'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E"),
    radial-gradient(120% 90% at 50% 40%, rgba(222, 232, 242, .28), rgba(222, 232, 242, .62));
}
.frost canvas { position: absolute; inset: 0; width: 100%; height: 100%; z-index: 3; pointer-events: none; }
.frost .cap { opacity: 0; translate: 0 12px; transition: opacity .5s, translate .5s var(--ease); }
.frost.open .cap { opacity: 1; translate: 0 0; transition-delay: 1s; }

/* ---------- 2. a deck of photo cards ---------- */
.deck { background: radial-gradient(90% 60% at 50% 30%, #2c2314, #0c0a07 76%); }
.deck__pile { position: absolute; inset: 7% 13% 34% 13%; }
.deck__card {
  position: absolute; inset: 0; background: center / cover no-repeat; border: 1.5cqw solid var(--bone);
  box-shadow: 0 3cqw 7cqw rgba(0, 0, 0, .6); transition: transform .75s var(--ease), filter .75s;
}
.deck__card[data-p="0"] { z-index: 3; transform: rotate(-2deg); }
.deck__card[data-p="1"] { z-index: 2; transform: translate(5%, 2%) rotate(5deg); filter: brightness(.66); }
.deck__card[data-p="2"] { z-index: 1; transform: translate(-6%, 3%) rotate(-8deg); filter: brightness(.45); }
.deck__card.out { transform: translate(135%, -8%) rotate(18deg); transition: transform .5s ease-in; }

/* ---------- 3. triptych: three panels, one opens ---------- */
.trip__row { position: absolute; inset: 0; display: flex; gap: 3px; background: var(--ink); }
.trip__p { position: relative; flex: 1 1 0; min-width: 0; padding: 0; border: 0; overflow: hidden; cursor: pointer; background: #000; transition: flex-grow 1s var(--ease); }
.trip__p.on { flex-grow: 6; }
.trip__p i { position: absolute; top: 0; bottom: 0; left: 50%; width: 82cqw; translate: -50% 0; background: center / cover no-repeat; filter: brightness(.36) saturate(.4); transition: filter 1s, scale 6s ease-out; }
.trip__p.on i { filter: none; scale: 1.08; }
.trip__p span { position: absolute; top: 6cqw; left: 50%; translate: -50% 0; writing-mode: vertical-rl; font: 400 4.6cqw/1 var(--f-display); letter-spacing: .14em; color: var(--gold-hi); white-space: nowrap; transition: opacity .5s; }
.trip__p.on span { opacity: 0; }

/* ---------- 4. lookbook: the page turns ---------- */
.mag { perspective: 260cqw; }
.mag__under, .mag__page { position: absolute; inset: 0; background: center / cover no-repeat; }
.mag__under { filter: brightness(.45); transition: filter 1.2s; }
.mag.turning .mag__under { filter: none; }
.mag__page { z-index: 2; transform-origin: 0 50%; backface-visibility: hidden; -webkit-backface-visibility: hidden; }
.mag__page::after { content: ""; position: absolute; inset: 0; background: linear-gradient(90deg, rgba(0, 0, 0, .45), transparent 9%, transparent 82%, rgba(255, 244, 214, .12)); }
.mag.turning .mag__page { animation: turn 1.3s cubic-bezier(.45, .05, .3, 1) forwards; }
@keyframes turn { 55% { filter: brightness(.7); } 100% { transform: rotateY(-96deg); filter: brightness(.3); } }
.mag::before { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 2px; z-index: 5; background: linear-gradient(transparent, var(--gold-hi), transparent); }

@media (max-width: 700px) { .list { grid-template-columns: minmax(0, 1fr); } }
@media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation: none !important; transition: none !important; } }
</style>
</head>
<body>
<main class="wrap">
  <header>
    <p class="eyebrow">SOHO boutique · зимовий розділ</p>
    <h1>Чим замінити «проведіть пальцем»</h1>
    <p>Чотири варіанти. Усі рухаються самі, водити пальцем не треба. Дотик лише перемикає на наступну річ. Назвіть номер, який залишаємо.</p>
  </header>
  <ol class="list">
    <li class="idea">
      <div class="idea__head"><span class="idea__num">1</span><h2>Морозне скло</h2></div>
      <div class="stage frost" data-fx="frost"><div class="frost__photo"></div><div class="frost__ice"><i></i></div><canvas aria-hidden="true"></canvas><div class="cap"><b data-name></b><span data-note></span></div></div>
      <p><b>Що видно:</b> фото за замерзлою шибкою. Скло відтає від середини, хутро проступає різко, падає сніг. Потім шибка знову береться інеєм і відкриває наступну річ.</p>
    </li>
    <li class="idea">
      <div class="idea__head"><span class="idea__num">2</span><h2>Колода</h2></div>
      <div class="stage deck" data-fx="deck"><div class="deck__pile"><div class="deck__card"></div><div class="deck__card"></div><div class="deck__card"></div></div><div class="cap"><b data-name></b><span data-note></span></div></div>
      <p><b>Що видно:</b> стос фотокарток, як знімки на столі. Верхня картка відлітає вбік і лягає під низ, відкриваючи наступну.</p>
    </li>
    <li class="idea">
      <div class="idea__head"><span class="idea__num">3</span><h2>Триптих <small>обрано, стоїть на сайті</small></h2></div>
      <div class="stage trip" data-fx="trip"><div class="trip__row"><button class="trip__p" type="button"><i></i><span></span></button><button class="trip__p" type="button"><i></i><span></span></button><button class="trip__p" type="button"><i></i><span></span></button></div><div class="cap"><b data-name></b><span data-note></span></div></div>
      <p><b>Що видно:</b> три вузькі панелі поруч. Одна розкривається на всю ширину, дві інші темніють і чекають. Видно одразу весь розділ.</p>
    </li>
    <li class="idea">
      <div class="idea__head"><span class="idea__num">4</span><h2>Журнал</h2></div>
      <div class="stage mag" data-fx="mag"><div class="mag__under"></div><div class="mag__page"></div><div class="cap"><b data-name></b><span data-note></span></div></div>
      <p><b>Що видно:</b> сторінка глянцевого журналу перегортається, як у лукбуці, і під нею вже наступне фото.</p>
    </li>
  </ol>
</main>
<script>
(function () {
  var ITEMS = [
    { img: 'var(--w1)', name: 'Жилет з рукавами', note: 'натуральне хутро, графіт', tag: 'Графіт' },
    { img: 'var(--w2)', name: 'Шуба у смужку', note: 'натуральне хутро', tag: 'Смужка' },
    { img: 'var(--w3)', name: 'Жилет з рукавами', note: 'натуральне хутро, капучино', tag: 'Капучино' }
  ];
  var calm = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var seen = new WeakMap();
  var gate = 'IntersectionObserver' in window ? new IntersectionObserver(function (es) { es.forEach(function (e) { seen.set(e.target, e.isIntersecting); }); }, { threshold: 0.3 }) : null;
  function live(el) { return seen.get(el) === true && !document.hidden; }
  function cap(el, i) { el.querySelector('[data-name]').textContent = ITEMS[i].name; el.querySelector('[data-note]').textContent = ITEMS[i].note; }

  /* runs `next` every `hold` ms while the stage is on screen; a tap runs it at once */
  function cycle(el, hold, next) {
    var due = 0, busy = false;
    function run() { if (busy) return; busy = true; next(function () { busy = false; due = performance.now() + hold; }); }
    el.addEventListener('click', run);
    if (calm) return;
    setInterval(function () { if (!live(el)) { due = Math.max(due, performance.now() + 600); return; } if (performance.now() >= due) run(); }, 200);
  }

  var FX = {
    frost: function (el) {
      var photo = el.querySelector('.frost__photo'), ice = el.querySelector('.frost__ice i'), cv = el.querySelector('canvas'), i = -1;
      function set(n) { i = n % ITEMS.length; photo.style.backgroundImage = ice.style.backgroundImage = ITEMS[i].img; cap(el, i); }
      set(0);
      if (calm) { el.classList.add('open'); return; }
      cycle(el, 5200, function (done) {
        if (!el.classList.contains('open')) { el.classList.add('open'); return done(); }
        el.classList.remove('open');
        setTimeout(function () { set(i + 1); el.classList.add('open'); done(); }, 1000);
      });
      var ctx = cv.getContext('2d'), W = 0, H = 0, flakes = [];
      function size() { var d = Math.min(2, devicePixelRatio || 1); W = cv.clientWidth; H = cv.clientHeight; cv.width = W * d; cv.height = H * d; ctx.setTransform(d, 0, 0, d, 0, 0); }
      for (var k = 0; k < 46; k++) flakes.push({ x: Math.random(), y: Math.random(), r: .6 + Math.random() * 1.9, s: .0006 + Math.random() * .0014, ph: Math.random() * 6.28 });
      size(); addEventListener('resize', size);
      (function frame(now) {
        requestAnimationFrame(frame);
        if (!live(el)) return;
        ctx.clearRect(0, 0, W, H);
        for (var k = 0; k < flakes.length; k++) {
          var f = flakes[k]; f.y += f.s; if (f.y > 1.03) { f.y = -.03; f.x = Math.random(); }
          ctx.beginPath(); ctx.arc((f.x + .02 * Math.sin(now / 1400 + f.ph)) * W, f.y * H, f.r, 0, 6.283);
          ctx.fillStyle = 'rgba(255,255,255,' + (.35 + .1 * f.r).toFixed(2) + ')'; ctx.fill();
        }
      })(0);
    },
    deck: function (el) {
      var cards = [].slice.call(el.querySelectorAll('.deck__card')), order = cards.map(function (c, n) { return n; });
      cards.forEach(function (c, n) { c.style.backgroundImage = ITEMS[n].img; c.setAttribute('data-p', n); });
      cap(el, 0);
      cycle(el, 3600, function (done) {
        var top = cards[order[0]]; top.classList.add('out');
        setTimeout(function () {
          order.push(order.shift());
          order.forEach(function (c, p) { cards[c].setAttribute('data-p', p); });
          cap(el, order[0]);
          requestAnimationFrame(function () { top.classList.remove('out'); });
          setTimeout(done, 500);
        }, calm ? 0 : 500);
      });
    },
    trip: function (el) {
      var ps = [].slice.call(el.querySelectorAll('.trip__p')), cur = -1;
      function go(n) { cur = n % ps.length; ps.forEach(function (p, k) { p.classList.toggle('on', k === cur); }); cap(el, cur); }
      ps.forEach(function (p, n) {
        p.querySelector('i').style.backgroundImage = ITEMS[n].img; p.querySelector('span').textContent = ITEMS[n].tag;
        p.setAttribute('aria-label', ITEMS[n].name);
        p.addEventListener('click', function (e) { if (n !== cur) { e.stopPropagation(); go(n); } });
      });
      go(0);
      cycle(el, 4200, function (done) { go(cur + 1); done(); });
    },
    mag: function (el) {
      var page = el.querySelector('.mag__page'), under = el.querySelector('.mag__under'), i = 0;
      page.style.backgroundImage = ITEMS[0].img; under.style.backgroundImage = ITEMS[1].img; cap(el, 0);
      cycle(el, 4000, function (done) {
        var n = (i + 1) % ITEMS.length;
        under.style.backgroundImage = ITEMS[n].img; el.classList.add('turning'); cap(el, n);
        setTimeout(function () {
          page.style.backgroundImage = ITEMS[n].img; el.classList.remove('turning'); i = n;
          under.style.backgroundImage = ITEMS[(n + 1) % ITEMS.length].img; done();
        }, calm ? 0 : 1300);
      });
    }
  };
  [].forEach.call(document.querySelectorAll('[data-fx]'), function (el) { if (gate) gate.observe(el); else seen.set(el, true); FX[el.getAttribute('data-fx')](el); });
})();
</script>
</body>
</html>

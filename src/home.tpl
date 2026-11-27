<!doctype html>
<html lang="uk">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>SOHO boutique</title>
<meta name="robots" content="noindex">
<meta name="description" content="SOHO boutique — жіночий одяг у Коломиї. Костюми, сукні, тренчі, корсети, купальники, хутро. Доставка по всій Україні.">
<meta name="theme-color" content="#0c0a07">
<link rel="icon" type="image/png" sizes="48x48" href="assets/icon-48.png">
<link rel="icon" type="image/png" sizes="192x192" href="assets/icon-192.png">
<link rel="icon" type="image/png" sizes="512x512" href="assets/icon-512.png">
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<meta name="apple-mobile-web-app-title" content="SOHO">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<meta property="og:type" content="website">
<meta property="og:title" content="SOHO boutique · Коломия">
<meta property="og:description" content="Жіночий одяг: костюми, сукні, тренчі, корсети, хутро. Ринкова, 10. Доставка по всій Україні.">
<meta property="og:image" content="https://soho-boutique.vercel.app/assets/og.jpg">
<meta property="og:url" content="https://soho-boutique.vercel.app/">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Forum&family=Jost:wght@300;400;500&display=swap">
<style>
/* Layout: a black stage inside a glowing gold frame. The runway opens the page, section tiles and chips
   give the catalogue its structure, the winter block is a triptych of fur panels lower down. */
:root {
  --ink: #0c0a07;
  --ink-2: #17130d;
  --bone: #f2eee6;
  --mute: #a39a88;
  --gold: #cea854;
  --gold-hi: #f0d896;
  --gold-lo: #8e6c2c;
  --hair: rgba(206, 168, 84, .24);
  --stone: #e3e1dc;
  --stone-2: #d3d0c9;
  --ink-soft: #4d483f;
  --f-display: "Forum", "Palatino Linotype", Palatino, Georgia, serif;
  --f-body: "Jost", "Century Gothic", "Segoe UI", system-ui, sans-serif;
  --ease: cubic-bezier(.2, .7, .2, 1);
  --rim: 0px;
  --st: env(safe-area-inset-top, 0px);
  --fr: 0px;
  --gl: max(20px, env(safe-area-inset-left, 0px));
  --gr: max(20px, env(safe-area-inset-right, 0px));
{{IMAGES}}
  color-scheme: dark;
}
@property --paint { syntax: "<percentage>"; inherits: false; initial-value: 114%; }
@property --turn { syntax: "<angle>"; inherits: false; initial-value: 0deg; }

*, *::before, *::after { box-sizing: border-box; }
/* the document itself never scrolls: only .page scrolls, inside the frame, so nothing slides under the clock or behind the browser bars and the bars stay put */
html { -webkit-text-size-adjust: 100%; background: var(--ink); }
html, body { height: 100%; overflow: hidden; overscroll-behavior: none; }
.page { position: fixed; inset: 0; overflow-x: clip; overflow-y: auto; overscroll-behavior: contain; -webkit-overflow-scrolling: touch; scroll-behavior: smooth; padding: var(--rim); }
[id] { scroll-margin-top: calc(68px + var(--st)); }
body {
  margin: 0;
  background: var(--ink);
  color: var(--bone);
  font: 400 1.0625rem/1.6 var(--f-body);
  -webkit-font-smoothing: antialiased;
  overflow-x: clip;
}
[hidden] { display: none !important; }
a { color: inherit; }
h1, h2, h3, p, dl, dd, ol, ul { margin: 0; padding: 0; }
ol, ul { list-style: none; }
button { font: inherit; color: inherit; }
:focus-visible { outline: 2px solid var(--gold-hi); outline-offset: 3px; }

/* ---------- gold glow along the edges of the screen: no line, no corners ---------- */
/* the layer is taller than the window on purpose: the glow runs past the top edge towards the clock, and fades out before the bottom */
.frame {
  --g1: rgba(240, 216, 150, .40); --g2: rgba(206, 168, 84, .13); --gw: 38px;
  --sides: linear-gradient(90deg, var(--g1) 0, var(--g2) calc(var(--gw) * .3), transparent var(--gw), transparent calc(100% - var(--gw)), var(--g2) calc(100% - var(--gw) * .3), var(--g1) 100%);
  position: fixed; z-index: 60; left: 0; right: 0; top: -200px; bottom: -200px; pointer-events: none;
  background: var(--sides);
  -webkit-mask-image: linear-gradient(180deg, #000 0, #000 calc(100% - 460px), transparent calc(100% - 215px));
  mask-image: linear-gradient(180deg, #000 0, #000 calc(100% - 460px), transparent calc(100% - 215px));
}
/* 2: halo, the glow also comes down from the top edge */
[data-glow="2"] .frame { background: radial-gradient(130% 90px at 50% 200px, rgba(240, 216, 150, .34), transparent 100%), linear-gradient(180deg, rgba(240, 216, 150, .30) 0, rgba(206, 168, 84, .16) 200px, transparent 262px), var(--sides); }
/* 3: breathing */
[data-glow="3"] .frame { --gw: 46px; animation: glow-breathe 4.5s ease-in-out infinite alternate; }
@keyframes glow-breathe { from { opacity: .45; } to { opacity: 1; } }
/* 4: a light runs down both edges */
[data-glow="4"] .frame { --g1: rgba(240, 216, 150, .26); }
[data-glow="4"] .frame::after {
  content: ""; position: absolute; inset: 0;
  background: radial-gradient(60px 190px at 0 50%, rgba(255, 240, 200, .75), transparent 100%) 0 0 / 100% 60% no-repeat, radial-gradient(60px 190px at 100% 50%, rgba(255, 240, 200, .75), transparent 100%) 0 0 / 100% 60% no-repeat;
  animation: glow-run 7s linear infinite;
}
@keyframes glow-run { from { background-position: 0 -80%, 0 240%; } to { background-position: 0 240%, 0 -80%; } }
body::before { content: ""; position: fixed; left: 0; right: 0; top: 0; height: var(--st); z-index: 21; background: var(--ink); pointer-events: none; }

.wrap { width: 100%; max-width: 1200px; margin-inline: auto; padding-left: var(--gl); padding-right: var(--gr); }
.eyebrow { font-size: .76rem; letter-spacing: .3em; text-transform: uppercase; color: var(--gold); }
.h2 { font: 400 clamp(2.2rem, 5vw, 3.6rem)/1.03 var(--f-display); text-wrap: balance; }
.u { position: relative; display: inline-block; white-space: nowrap; }
.u::after {
  content: ""; position: absolute; left: -4%; right: -6%; bottom: -.16em; height: .2em;
  background: var(--stroke) center / 100% 100% no-repeat;
  clip-path: inset(0 0 0 0); transition: clip-path 1.1s var(--ease) .25s;
}

.btn {
  position: relative; display: inline-flex; align-items: center; justify-content: center; gap: .7em;
  padding: 1.05em 1.7em; border: 0; cursor: pointer; overflow: hidden;
  font: 500 .78rem/1 var(--f-body); letter-spacing: .22em; text-transform: uppercase; text-decoration: none;
  transition: color .35s, background-color .35s, border-color .35s, transform .35s var(--ease);
}
.btn--gold { background: var(--gold); color: var(--ink); }
.btn--gold::after {
  content: ""; position: absolute; inset: 0;
  background: linear-gradient(105deg, transparent 35%, rgba(255, 250, 225, .7) 50%, transparent 65%) 130% 0 / 260% 100% no-repeat;
  transition: background-position .9s var(--ease);
}
.btn--gold:hover::after { background-position: -30% 0; }
.btn--line { border: 1px solid var(--hair); background: none; color: var(--bone); }
.btn--line:hover { border-color: var(--gold); color: var(--gold-hi); }
.btn--ink { background: var(--ink); color: var(--bone); }
.btn--ink:hover { background: var(--gold-lo); }
.btn--sm { padding: .8em 1.15em; font-size: .68rem; }

/* ---------- header ---------- */
.top {
  position: sticky; top: var(--st); z-index: 20;
  background: color-mix(in srgb, var(--ink) 80%, transparent);
  -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px);
  border-bottom: 1px solid var(--hair);
  border-radius: max(0px, calc(var(--fr) - 1px - var(--st) * 99)) max(0px, calc(var(--fr) - 1px - var(--st) * 99)) 0 0;
}
.top__row { display: flex; align-items: center; justify-content: space-between; gap: 1rem; min-height: 60px; }
.brand { display: inline-flex; align-items: baseline; gap: .7rem; text-decoration: none; }
.brand__mark { padding: .22em .95em .2em 1.05em; background: var(--stroke) center / 100% 100% no-repeat; color: var(--ink); font: 400 1.25rem/1 var(--f-display); letter-spacing: .2em; }
.pin { width: 1.05em; height: 1.05em; margin-right: .4em; vertical-align: -.16em; fill: none; stroke: var(--gold); stroke-width: 1.500; }
.maplink { text-decoration: underline; text-decoration-color: var(--hair); text-underline-offset: .28em; }
.brand__sub { font-size: .7rem; letter-spacing: .32em; text-transform: uppercase; color: var(--gold); }
.nav { display: flex; align-items: center; gap: clamp(1rem, 2.6vw, 2.2rem); }
.nav a { font-size: .78rem; letter-spacing: .2em; text-transform: uppercase; text-decoration: none; color: var(--mute); transition: color .3s; }
.nav a:hover { color: var(--gold-hi); }
.nav .btn { padding: .85em 1.2em; }

/* ---------- showpiece stage (shared by all three effects) ---------- */
.stage {
  position: relative; width: 100%; overflow: hidden; background: #000; isolation: isolate;
  container-type: inline-size; user-select: none; -webkit-user-select: none;
}
.cap {
  position: absolute; left: 0; right: 0; bottom: 0; z-index: 6;
  display: grid; gap: 2.6cqw; padding: 20cqw 6cqw 6cqw;
  background: linear-gradient(transparent, rgba(8, 7, 5, .9) 62%);
  pointer-events: none;
}
.cap b { font: 400 8.4cqw/1.05 var(--f-display); }
.cap span { font-size: 3.9cqw; color: var(--gold-hi); letter-spacing: .06em; }
.buy {
  pointer-events: auto; display: block; width: 100%; margin-top: 1cqw; padding: 1.1em 1em; border: 0; cursor: pointer;
  background: var(--gold); color: var(--ink); font: 500 3.5cqw/1 var(--f-body); letter-spacing: .24em; text-transform: uppercase; text-align: center;
}

/* runway */
.reels__bars { position: absolute; left: 5%; right: 5%; top: 2.4cqw; z-index: 7; display: flex; gap: 1.4%; }
.reels__bars i { flex: 1; height: 2px; background: rgba(255, 255, 255, .28); overflow: hidden; }
.reels__bars i::after { content: ""; display: block; height: 100%; width: var(--w, 0%); background: var(--gold-hi); }
.reels__slide { position: absolute; inset: 0; clip-path: inset(100% 0 0 0); z-index: 1; overflow: hidden; }
.reels__slide.was { clip-path: inset(0); }
.reels__slide.on { clip-path: inset(0); z-index: 2; animation: rise-in .95s cubic-bezier(.6, .05, .25, 1); }
@keyframes rise-in { from { clip-path: inset(100% 0 0 0); } to { clip-path: inset(0); } }
.reels__img { position: absolute; inset: -4%; background: center / cover no-repeat; }
.reels__slide.on .reels__img { animation: drift 5.5s ease-out both; }
.reels__word {
  position: absolute; left: 0; top: 30%; z-index: 2; white-space: nowrap;
  font: 400 31cqw/1 var(--f-display); letter-spacing: .04em; text-transform: uppercase;
  color: rgba(240, 216, 150, .14); -webkit-text-stroke: .45cqw var(--gold-hi); translate: 100cqw 0;
  text-shadow: 0 0 2.4cqw rgba(8, 7, 5, .6), 0 .3cqw .8cqw rgba(8, 7, 5, .55);
}
.reels__slide--light .reels__word { color: rgba(12, 10, 7, .34); text-shadow: 0 0 3cqw rgba(8, 7, 5, .7), 0 .3cqw .8cqw rgba(8, 7, 5, .6); }
.reels__slide.on .reels__word { animation: pass 4.4s linear both; }
@keyframes pass { from { translate: 100cqw 0; } to { translate: -290cqw 0; } }
.reels__wipe { position: absolute; left: -15%; right: -15%; top: 100%; height: 22%; z-index: 5; background: var(--stroke) center / 100% 100% no-repeat; pointer-events: none; }
.reels__wipe.go { animation: wipe .95s cubic-bezier(.6, .05, .25, 1); }
@keyframes wipe { from { top: 92%; } to { top: -22%; } }
.reels { cursor: pointer; }

/* spotlight */
.spot { --x: 50%; --y: 40%; touch-action: pan-y; }
.spot { --cap: 41cqw; }
.spot__scene { position: absolute; inset: 0 0 var(--cap) 0; display: grid; grid-template-columns: 1fr 1fr; grid-auto-rows: 1fr; gap: 3px; }
.spot__scene div { position: relative; background: center / cover no-repeat; }
.spot__scene span { position: absolute; left: 7%; bottom: 7%; font: 400 4.6cqw/1.1 var(--f-display); color: var(--gold-hi); text-shadow: 0 0 10px #000, 0 0 3px #000; }
.spot__scene.dim { filter: brightness(.12) saturate(.3); }
.spot__scene.dim span { display: none; }
.spot__scene.lit {
  -webkit-mask-image: radial-gradient(44cqw circle at var(--x) var(--y), #000 0, rgba(0, 0, 0, .9) 30%, transparent 100%);
  mask-image: radial-gradient(44cqw circle at var(--x) var(--y), #000 0, rgba(0, 0, 0, .9) 30%, transparent 100%);
}
.spot__glow { position: absolute; inset: 0 0 var(--cap) 0; z-index: 3; pointer-events: none; background: radial-gradient(54cqw circle at var(--x) var(--y), rgba(240, 216, 150, .2), transparent 70%); mix-blend-mode: screen; }
.spot canvas { position: absolute; left: 0; top: 0; width: 100%; height: calc(100% - var(--cap)); z-index: 4; pointer-events: none; }
.spot__slogan { position: absolute; left: 0; right: 0; top: 8%; z-index: 5; text-align: center; pointer-events: none; font: 400 9.6cqw/1.05 var(--f-display); color: var(--gold-hi); text-shadow: 0 0 18px #000, 0 0 40px #000; }
.spot .cap { height: var(--cap); padding-top: 5cqw; align-content: start; background: var(--ink); border-top: 1px solid var(--hair); }

/* triptych: narrow panels side by side, one opens wide (winter block) */
.trip__row { position: absolute; inset: 0; display: flex; gap: 3px; background: var(--ink); }
.trip__p { position: relative; flex: 1 1 0; min-width: 0; padding: 0; border: 0; overflow: hidden; cursor: pointer; background: #000; transition: flex-grow 1s var(--ease); }
.trip__p.on { flex-grow: 6.5; }
.trip__p i { position: absolute; top: 0; bottom: 0; left: 50%; width: 82cqw; translate: -50% 0; background: center / cover no-repeat; filter: brightness(.36) saturate(.4); transition: filter 1s, scale 6s ease-out; }
.trip__p.on i { filter: none; scale: 1.08; }
.trip__p span { position: absolute; top: 6cqw; left: 50%; translate: -50% 0; writing-mode: vertical-rl; font: 400 4.4cqw/1 var(--f-display); letter-spacing: .14em; color: var(--gold-hi); white-space: nowrap; transition: opacity .5s; }
.trip__p.on span { opacity: 0; }

/* ---------- hero ---------- */
.hero { position: relative; }
.hero .stage { height: calc(100svh - 60px - var(--rim) * 2 - var(--st)); min-height: 480px; max-height: 900px; }
.hero__intro { display: grid; gap: 1.5rem; justify-items: start; grid-template-columns: minmax(0, 1fr); padding-block: clamp(2.4rem, 6vw, 4rem); }
@keyframes sheen { 0%, 55% { background-position: 140% 0; } 100% { background-position: -40% 0; } }
.lead { max-width: 16ch; font: 400 clamp(2.5rem, 6vw, 4rem)/1.04 var(--f-display); text-wrap: balance; }
.sub { max-width: 46ch; color: var(--mute); }
.actions { display: flex; flex-wrap: wrap; gap: .8rem; }
.facts { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); border-top: 1px solid var(--hair); }
.facts div { padding: 1.3rem 1.2rem 1.5rem 0; display: grid; gap: .35rem; align-content: start; }
.facts div + div { padding-left: 1.4rem; border-left: 1px solid var(--hair); }
.facts dt { font-size: .7rem; letter-spacing: .28em; text-transform: uppercase; color: var(--mute); }
.facts dd { font: 400 clamp(1.15rem, 2.1vw, 1.6rem)/1.2 var(--f-display); font-variant-numeric: tabular-nums; }

.marquee { overflow: hidden; border-block: 1px solid var(--hair); background: var(--ink-2); }
.marquee__track { display: flex; width: max-content; animation: ribbon 34s linear infinite; }
@keyframes ribbon { to { transform: translateX(calc(-100% / 6)); } }
.marquee__track span { display: inline-flex; align-items: center; padding-block: 1.05rem; font: 400 1.05rem/1 var(--f-display); letter-spacing: .3em; text-transform: uppercase; color: var(--gold); white-space: nowrap; }
.marquee__track span::after { content: ""; width: 6px; height: 6px; margin-inline: 2.2rem; background: var(--gold); transform: rotate(45deg); }
@keyframes slide { to { transform: translateX(-50%); } }

/* ---------- feature sections (furs, new arrivals) ---------- */
.feat { padding-block: clamp(3rem, 8vw, 6rem); }
.feat__grid { display: grid; grid-template-columns: minmax(0, 1fr); gap: 2rem; }
.feat__text { display: grid; gap: 1.2rem; align-content: start; }
.feat__text > p:not(.eyebrow) { max-width: 44ch; color: var(--mute); }
.feat .stage { aspect-ratio: 4 / 5.4; margin-inline: calc(var(--gl) * -1) calc(var(--gr) * -1); width: auto; }
.pricelist { border-top: 1px solid var(--hair); }
.pricelist li { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .5rem 1.2rem; padding-block: 1rem; border-bottom: 1px solid var(--hair); }
.pricelist strong { display: block; font: 400 1.5rem/1.1 var(--f-display); }
.pricelist small { display: block; margin-top: .25rem; font-size: .86rem; color: var(--mute); }
.pricelist em { font: 400 1.35rem/1 var(--f-display); font-style: normal; color: var(--gold-hi); margin-left: auto; font-variant-numeric: tabular-nums; }

.winter { border-top: 1px solid var(--hair); background: radial-gradient(70% 50% at 50% 0%, rgba(206, 168, 84, .08), transparent 70%); }
.grid--furs { grid-template-columns: repeat(3, minmax(0, 1fr)); margin-top: clamp(2.5rem, 6vw, 4.5rem); }
.winter .card__media { background: var(--ink-2); }
.winter .card__meta p, .winter .price--ask { color: var(--mute); }
.winter .card:hover .card__media { box-shadow: 0 0 0 1px rgba(240, 216, 150, .45), 0 0 26px rgba(206, 168, 84, .3); }
.winter__note { margin-top: 1.6rem; font-size: .92rem; color: var(--mute); }
.sw { display: inline-flex; gap: .3rem; vertical-align: middle; }
.sw i { width: 1.5rem; height: 1.5rem; border-radius: 50%; background: center / cover no-repeat; box-shadow: 0 0 0 1px var(--hair); }

/* ---------- sections: tiles on the dark stage, chips above the catalogue ---------- */
.cats .section__head p:not(.eyebrow) { color: var(--mute); }
.tiles { display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: clamp(.6rem, 1.4vw, 1rem); }
.tile { position: relative; display: block; aspect-ratio: 3 / 4.2; overflow: hidden; text-decoration: none; background: var(--ink-2); outline: 1px solid var(--hair); outline-offset: -1px; }
.tile i { position: absolute; inset: 0; background: center / cover no-repeat; filter: brightness(.74) saturate(.85); scale: 1.02; transition: scale 1.2s var(--ease), filter .6s; }
.tile:hover i { scale: 1.09; filter: none; }
.tile::after { content: ""; position: absolute; inset: 40% 0 0 0; background: linear-gradient(transparent, rgba(8, 7, 5, .92)); }
.tile__text { position: absolute; left: .9rem; right: .9rem; bottom: .85rem; z-index: 1; display: grid; gap: .3rem; }
.tile__name { font: 400 clamp(1.3rem, 2vw, 1.6rem)/1.05 var(--f-display); }
.tile__n { font-size: .66rem; letter-spacing: .2em; text-transform: uppercase; color: var(--gold); }
.tile--winter { outline-color: rgba(240, 216, 150, .55); }
.chips { position: relative; display: flex; gap: .5rem; margin: 0 calc(var(--gr) * -1) clamp(1.6rem, 3vw, 2.4rem) calc(var(--gl) * -1); padding: 2px var(--gr) 2px var(--gl); overflow-x: auto; scrollbar-width: none; }
.chips::-webkit-scrollbar { display: none; }
.chip { flex: none; display: inline-flex; align-items: baseline; gap: .5em; padding: .85em 1.15em; border: 1px solid rgba(12, 10, 7, .28); background: none; color: var(--ink); cursor: pointer; font: 500 .74rem/1 var(--f-body); letter-spacing: .16em; text-transform: uppercase; text-decoration: none; white-space: nowrap; transition: background-color .3s, color .3s, border-color .3s; }
.chip small { font-size: .9em; letter-spacing: 0; color: var(--ink-soft); }
.chip.on { background: var(--ink); border-color: var(--ink); color: var(--gold-hi); }
.chip.on small { color: var(--gold); }
.chip--link { border-style: dashed; }
.card__cat { font-size: .66rem; letter-spacing: .22em; text-transform: uppercase; color: var(--gold-lo); }
.card.pop { animation: card-in .55s var(--ease) both; animation-delay: var(--delay, 0s); }
@keyframes card-in { from { opacity: 0; translate: 0 18px; } }

/* ---------- catalogue ---------- */
.floor { background: var(--stone); color: var(--ink); color-scheme: light; }
.section { padding-block: clamp(3.2rem, 8vw, 6rem); }
.section__head { display: flex; flex-wrap: wrap; align-items: end; justify-content: space-between; gap: 1rem 3rem; margin-bottom: clamp(1.8rem, 4vw, 3rem); }
.section__head > div { display: grid; gap: 1rem; }
.section__head p:not(.eyebrow) { max-width: 38ch; color: var(--ink-soft); }
.floor .eyebrow { color: var(--gold-lo); }
.grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: clamp(1.6rem, 3vw, 2.6rem) clamp(.8rem, 2vw, 1.8rem); }
.card { display: flex; flex-direction: column; gap: .9rem; min-width: 0; }
.card__media {
  position: relative; display: block; width: 100%; padding: 0; border: 0; cursor: pointer; overflow: hidden; aspect-ratio: 3 / 4; background: var(--stone-2);
  transform: perspective(900px) rotateX(var(--rx, 0deg)) rotateY(var(--ry, 0deg)); transition: transform .5s ease-out, box-shadow .5s;
}
.card:hover .card__media { box-shadow: 0 26px 44px -26px rgba(12, 10, 7, .55); }
.card__media i { position: absolute; inset: 0; background: center / cover no-repeat; scale: 1; transition: scale 1.4s var(--ease); }
.card:hover .card__media i { scale: 1.06; }
.card__meta { display: grid; gap: .3rem; }
.card__meta h3 { font: 400 1.35rem/1.15 var(--f-display); }
.card__meta h3 span { background: var(--stroke) left bottom / 0% .16em no-repeat; padding-bottom: .1em; transition: background-size .7s var(--ease); }
.card:hover .card__meta h3 span { background-size: 100% .16em; }
.card__meta p { font-size: .9rem; color: var(--ink-soft); }
.card__buy { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .6rem; margin-top: .4rem; }
.price { font: 400 1.4rem/1 var(--f-display); font-variant-numeric: tabular-nums; }
.price--ask { font: 400 .84rem/1.2 var(--f-body); color: var(--ink-soft); }
.note { margin-top: 2.2rem; font-size: .92rem; color: var(--ink-soft); }

.how { border-top: 1px solid rgba(12, 10, 7, .14); }
.steps { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: clamp(1.5rem, 4vw, 3.5rem); }
.steps li { display: grid; gap: .6rem; align-content: start; padding-top: 1.2rem; border-top: 1px solid rgba(12, 10, 7, .22); }
.steps b { font: 400 3.4rem/1 var(--f-display); color: var(--gold-lo); }
.steps h3 { font: 400 1.5rem/1.15 var(--f-display); }
.steps p { color: var(--ink-soft); max-width: 34ch; }

/* ---------- store ---------- */
.stores__grid { display: grid; grid-template-columns: minmax(0, .8fr) minmax(0, 1.2fr); align-items: center; gap: clamp(2rem, 6vw, 5rem); }
.badge { position: relative; width: min(100%, 400px); aspect-ratio: 1; margin-inline: auto; border-radius: 50%; background: #080705; box-shadow: 0 0 0 1px var(--hair), 0 0 90px -10px rgba(206, 168, 84, .32); container-type: inline-size; overflow: hidden; }
.badge::before { content: ""; position: absolute; inset: 4%; border-radius: 50%; border: 1px solid var(--hair); z-index: 3; }
.badge__bg {
  position: absolute; left: 2%; right: 2%; top: 29.5%; aspect-ratio: 1400 / 600; rotate: -3deg;
  background: var(--stroke-big) center / 100% 100% no-repeat;
  -webkit-mask-image: linear-gradient(90deg, #000 calc(var(--paint) - 16%), transparent var(--paint));
  mask-image: linear-gradient(90deg, #000 calc(var(--paint) - 16%), transparent var(--paint));
  animation: repaint 7s cubic-bezier(.65, .05, .2, 1) infinite;
}
.badge__bg::after {
  content: ""; position: absolute; inset: 0;
  background: linear-gradient(105deg, transparent 40%, rgba(255, 252, 235, .9) 50%, transparent 60%) 140% 0 / 300% 100% no-repeat;
  -webkit-mask: var(--stroke-big) center / 100% 100% no-repeat; mask: var(--stroke-big) center / 100% 100% no-repeat;
  mix-blend-mode: soft-light; animation: sheen 7s ease-in-out infinite;
}
@keyframes repaint { 0% { --paint: 0%; } 20%, 100% { --paint: 116%; } }
.badge__word { position: absolute; left: 0; right: 0; top: 39%; height: 20%; display: flex; align-items: center; justify-content: center; padding-left: .2em; color: var(--ink); font: 400 19cqw/1 var(--f-display); letter-spacing: .2em; z-index: 2; }
.badge__sub { position: absolute; left: 0; right: 0; top: 74%; padding-left: .5em; text-align: center; font: 400 3.6cqw/1 var(--f-body); letter-spacing: .5em; text-transform: uppercase; color: var(--gold); z-index: 2; }
.stores__body { display: grid; gap: 1.6rem; min-width: 0; }
.stores__body > p:not(.eyebrow) { color: var(--mute); max-width: 44ch; }
.addr { border-block: 1px solid var(--hair); display: flex; flex-wrap: wrap; align-items: baseline; justify-content: space-between; gap: .4rem 1.5rem; padding-block: 1.25rem; }
.addr strong { font: 400 clamp(1.6rem, 3vw, 2.3rem)/1.1 var(--f-display); }
.addr small { display: block; margin-top: .35rem; font-size: .8rem; letter-spacing: .14em; text-transform: uppercase; color: var(--mute); }
.addr a { font-size: .76rem; letter-spacing: .22em; text-transform: uppercase; text-decoration: none; color: var(--gold); border-bottom: 1px solid var(--hair); padding-bottom: .3em; }

.foot { border-top: 1px solid var(--hair); }
.foot__row { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .8rem 2rem; padding-block: 1.6rem 2rem; font-size: .8rem; letter-spacing: .12em; color: var(--mute); }
.foot a { color: var(--gold); text-decoration: none; }

/* ---------- ordering ---------- */
.buybar {
  position: fixed; left: var(--rim); right: var(--rim); bottom: var(--rim); z-index: 15; display: none;
  padding: .7rem var(--gr) calc(.7rem + env(safe-area-inset-bottom, 0px)) var(--gl);
  background: color-mix(in srgb, var(--ink) 88%, transparent);
  -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px);
  border-top: 1px solid var(--hair); border-radius: 0 0 calc(var(--fr) - 1px) calc(var(--fr) - 1px);
  translate: 0 110%; transition: translate .5s var(--ease);
}
.buybar.show { translate: 0 0; }
.buybar .btn { width: 100%; }
.order { width: min(100% - 28px, 500px); max-height: min(90dvh, 860px); padding: 0; border: 1px solid var(--hair); background: var(--ink-2); color: var(--bone); overflow: auto; overscroll-behavior: contain; }
.order::backdrop { background: rgba(5, 4, 3, .76); -webkit-backdrop-filter: blur(6px); backdrop-filter: blur(6px); }
.order[open] { animation: pop .45s var(--ease); }
@keyframes pop { from { opacity: 0; transform: translateY(18px); } }
.order__head { display: flex; align-items: start; justify-content: space-between; gap: 1rem; padding: 1.5rem 1.5rem 1.1rem; border-bottom: 1px solid var(--hair); }
.order__head > div { display: grid; gap: .55rem; min-width: 0; }
.order__title { font: 400 1.75rem/1.1 var(--f-display); text-wrap: balance; }
.order__price { font: 400 1.2rem/1 var(--f-display); color: var(--gold-hi); }
.order__close { flex: none; width: 2.4rem; height: 2.4rem; border: 1px solid var(--hair); background: none; color: var(--bone); font: 300 1.5rem/1 var(--f-body); cursor: pointer; }
.order__body { display: grid; gap: 1.3rem; padding: 1.4rem 1.5rem 1.7rem; }
.field { display: grid; gap: .3rem; min-width: 0; }
.field label, .sizes legend, .order__label { font-size: .68rem; letter-spacing: .24em; text-transform: uppercase; color: var(--mute); }
.field input { width: 100%; padding: .65rem 0; border: 0; border-bottom: 1px solid var(--hair); border-radius: 0; background: transparent; color: var(--bone); font: 400 1rem/1.4 var(--f-body); }
.field input::placeholder { color: color-mix(in srgb, var(--mute) 60%, transparent); }
.field input:focus { outline: 0; border-bottom-color: var(--gold); }
.sizes { display: flex; flex-wrap: wrap; gap: .5rem; margin: 0; padding: 0; border: 0; min-width: 0; }
.sizes legend { padding: 0; margin-bottom: .7rem; }
.sizes label { position: relative; cursor: pointer; }
.sizes input { position: absolute; opacity: 0; }
.sizes span { display: grid; place-items: center; min-width: 3.3rem; height: 3.3rem; padding-inline: .9rem; border: 1px solid var(--hair); font: 400 1.25rem/1 var(--f-display); transition: border-color .3s, color .3s, background-color .3s; }
.sizes .wide span { font: 400 .86rem/1 var(--f-body); letter-spacing: .04em; }
.sizes[hidden] { display: none; }
.sizes input:checked + span { border-color: var(--gold); background: var(--gold); color: var(--ink); }
.sizes input:focus-visible + span { outline: 2px solid var(--gold-hi); outline-offset: 3px; }
.order__msg { padding: 1rem 1.1rem; border: 1px solid var(--hair); background: rgba(206, 168, 84, .06); font-size: .98rem; }
.order__hint { color: var(--mute); font-size: .92rem; }

/* ---------- reveal: moves only ---------- */
.js [data-reveal] { transition: transform 1s var(--ease) var(--delay, 0s); }
.js [data-reveal]:not(.in) { transform: translateY(34px); }
.js [data-reveal]:not(.in) .card__media i { scale: 1.14; }
.js [data-reveal]:not(.in) .u::after { clip-path: inset(0 100% 0 0); }

/* ---------- wide screens: showpiece sits beside the text ---------- */
@media (min-width: 900px) {
  .hero { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 430px); align-items: center; gap: clamp(2rem, 5vw, 5rem); max-width: 1200px; margin-inline: auto; padding: clamp(2rem, 4vw, 3.5rem) var(--gr) clamp(2rem, 4vw, 3.5rem) var(--gl); }
  .hero .stage { order: 2; height: auto; aspect-ratio: 9 / 16; max-height: 84vh; min-height: 0; border-radius: 26px; box-shadow: 0 0 0 1px rgba(240, 216, 150, .5), 0 0 24px rgba(206, 168, 84, .45), 0 40px 80px -30px #000; }
  .hero__intro { padding: 0; }
  .feat__grid { grid-template-columns: minmax(0, 400px) minmax(0, 1fr); gap: clamp(2rem, 6vw, 5rem); align-items: center; }
  .feat--flip .feat__grid { grid-template-columns: minmax(0, 1fr) minmax(0, 400px); }
  .feat--flip .stage { order: 2; }
  .feat .stage { margin: 0; width: 100%; aspect-ratio: 9 / 15; border-radius: 26px; box-shadow: 0 0 0 1px rgba(240, 216, 150, .5), 0 0 24px rgba(206, 168, 84, .4); }
}
@media (max-width: 899px) {
  .stores__grid { grid-template-columns: minmax(0, 1fr); }
  .tiles { grid-template-columns: repeat(3, minmax(0, 1fr)); }
  .badge { width: min(74%, 300px); }
  .hero__intro { padding-left: var(--gl); padding-right: var(--gr); }
  .hero .facts { margin-top: .5rem; width: 100%; }
}
@media (max-width: 760px) {
  .nav a, .nav .btn { display: none; }
  .brand { gap: .55rem; }
  .brand__sub { font-size: .62rem; letter-spacing: .28em; }
  .top__row { justify-content: center; }
  .grid, .grid--furs, .tiles { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .tile { aspect-ratio: 1 / 1.12; }
  .card__meta h3 { font-size: 1.15rem; }
  .card__buy .btn { flex: 1 1 100%; }
  .steps, .facts { grid-template-columns: minmax(0, 1fr); }
  .facts div { padding: 1rem 0; grid-template-columns: 7.5rem minmax(0, 1fr); align-items: baseline; }
  .facts div + div { padding-left: 0; border-left: 0; border-top: 1px solid var(--hair); }
  .actions .btn { flex: 1 1 100%; }
  .buybar { display: block; }
  .foot__row { padding-bottom: 6rem; }
}
@media (prefers-reduced-motion: reduce) {
  .page { scroll-behavior: auto; }
  *, *::before, *::after { animation: none !important; transition: none !important; }
}
</style>
</head>
<body>
<script>(function(){var g=(location.search.match(/[?&]g=([1-4])/)||[])[1]||"3";if(g)document.documentElement.setAttribute("data-glow",g);})();</script>
<div class="frame" aria-hidden="true"></div>
<div class="page" id="page">

<header class="top">
  <div class="wrap top__row">
    <a class="brand" href="#top" aria-label="SOHO boutique, на початок"><span class="brand__mark">SOHO</span><span class="brand__sub">boutique</span></a>
    <nav class="nav" aria-label="Головна навігація">
      <a href="#cats">Розділи</a>
      <a href="#collection">Колекція</a>
      <a href="#winter">Зима</a>
      <a href="#stores">Магазин</a>
      <button class="btn btn--gold" type="button" data-order="">Замовити</button>
    </nav>
  </div>
</header>

<main id="top">
  <section class="hero" id="hero">
{{STAGE_HERO}}
    <div class="hero__intro">
      <p class="eyebrow">Boutique · Коломия</p>
      <h1 class="lead" data-reveal>Сяй разом <span class="u">із SOHO</span></h1>
      <p class="sub">Костюми, сукні, тренчі, корсети й купальники. Приміряйте в магазині в Коломиї або замовляйте з доставкою по всій Україні.</p>
      <div class="actions">
        <button class="btn btn--gold" type="button" data-order="">Замовити</button>
        <a class="btn btn--line" href="#cats">Дивитися розділи</a>
        <a class="btn btn--line" href="#winter">Хутро</a>
      </div>
      <dl class="facts">
        <div><dt>Працюємо</dt><dd>9:00 – 20:30</dd></div>
        <div><dt>Магазин</dt><dd><a class="maplink" href="https://www.google.com/maps/search/?api=1&amp;query=%D0%9A%D0%BE%D0%BB%D0%BE%D0%BC%D0%B8%D1%8F%2C+%D0%B2%D1%83%D0%BB%D0%B8%D1%86%D1%8F+%D0%A0%D0%B8%D0%BD%D0%BA%D0%BE%D0%B2%D0%B0+10" target="_blank" rel="noopener" aria-label="Коломия, вул. Ринкова, 10. Відкрити на карті"><svg class="pin" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 21s-6.5-6.2-6.5-11a6.5 6.5 0 0 1 13 0c0 4.800-6.500 11-6.500 11z"/><circle cx="12" cy="10" r="2.300"/></svg>Коломия, вул. Ринкова, 10</a></dd></div>
        <div><dt>Доставка</dt><dd>По всій Україні</dd></div>
      </dl>
    </div>
  </section>

  <div class="marquee" aria-label="Костюми, сукні, тренчі, корсети, купальники, хутро">
    <div class="marquee__track" aria-hidden="true">
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
      <span>Костюми</span><span>Сукні</span><span>Тренчі</span><span>Корсети</span><span>Купальники</span><span>Хутро</span><span>Топи й боді</span><span>Штани</span>
    </div>
  </div>

  <section class="section wrap cats" id="cats">
    <div class="section__head" data-reveal>
      <div><p class="eyebrow">Розділи</p><h2 class="h2">Що <span class="u">шукаєте</span>?</h2></div>
      <p>Оберіть розділ, і каталог покаже лише його.</p>
    </div>
    <div class="tiles">
{{TILES}}
    </div>
  </section>

  <section class="feat wrap winter" id="winter">
    <div class="feat__grid">
{{STAGE_WINTER}}
      <div class="feat__text">
        <p class="eyebrow">Winter season</p>
        <h2 class="h2" data-reveal>Хутро, яке <span class="u">гріє</span></h2>
        <p>Жилети з рукавами, шуби в смужку, півшубки й тедді. Хутро треба відчути рукою, тому приходьте приміряти на Ринкову, 10. Або замовляйте, надішлемо в будь-яке місто.</p>
        <ul class="pricelist">
          <li data-reveal><div><strong>Хутряні жилети</strong><small>з рукавами й без, кілька кольорів</small></div><em>за запитом</em><button class="btn btn--gold btn--sm" type="button" data-order="Хутряний жилет" data-price="">Замовити</button></li>
          <li data-reveal><div><strong>Шуби й півшубки</strong><small>натуральне хутро</small></div><em>за запитом</em><button class="btn btn--gold btn--sm" type="button" data-order="Шуба з натурального хутра" data-price="">Замовити</button></li>
          <li data-reveal><div><strong>Шубка з кролика</strong><small>натуральне хутро, чорна</small></div><em>2480 грн</em><button class="btn btn--gold btn--sm" type="button" data-order="Шубка з кролика" data-price="2480 грн">Замовити</button></li>
          <li data-reveal><div><strong>Шуба тедді</strong><small><span class="sw" aria-hidden="true"><i style="background-image:var(--i-sw-black)"></i><i style="background-image:var(--i-sw-blue)"></i><i style="background-image:var(--i-sw-green)"></i></span> чорна, блакитна, зелена</small></div><em>1980 грн</em><button class="btn btn--gold btn--sm" type="button" data-order="Шуба тедді" data-price="1980 грн">Замовити</button></li>
        </ul>
      </div>
    </div>
    <div class="grid grid--furs">
{{FURS}}
    </div>
    <p class="winter__note">Моделі хутра змінюються щосезону. Напишіть нам, і ми підкажемо, що є зараз і скільки коштує.</p>
  </section>

  <div class="floor">
    <section class="section wrap" id="collection">
      <div class="section__head" data-reveal>
        <div><p class="eyebrow">Колекція</p><h2 class="h2">Обирайте й <span class="u">замовляйте</span></h2></div>
        <p>Натисніть на річ. Готове повідомлення з її назвою відкриється у WhatsApp.</p>
      </div>
      <div class="chips" id="chips" role="group" aria-label="Розділи каталогу">
{{CHIPS}}
      </div>
      <div class="grid">
{{CATALOG}}
      </div>
      <p class="note">Розміри 42–52 залежно від моделі. Підкажемо, що є в наявності, і допоможемо обрати розмір.</p>
    </section>

    <section class="section wrap how" id="order">
      <div class="section__head" data-reveal><div><p class="eyebrow">Як замовити</p><h2 class="h2">Три кроки до <span class="u">обновки</span></h2></div></div>
      <ol class="steps">
        <li data-reveal><b>1</b><h3>Оберіть модель</h3><p>Тут, на сайті, або в магазині на Ринковій, 10.</p></li>
        <li data-reveal style="--delay:.1s"><b>2</b><h3>Натисніть «Замовити»</h3><p>Повідомлення з назвою речі вже складене. Розмір можна додати одним дотиком.</p></li>
        <li data-reveal style="--delay:.2s"><b>3</b><h3>Надішліть його у WhatsApp</h3><p>Підтвердимо наявність і надішлемо в будь-яке місто України. Або заберіть у магазині на Ринковій, 10.</p></li>
      </ol>
    </section>
  </div>

  <section class="feat feat--flip wrap" id="new">
    <div class="feat__grid">
{{STAGE_NEW}}
      <div class="feat__text">
        <p class="eyebrow">Нове</p>
        <h2 class="h2" data-reveal>Зараз у <span class="u">бутику</span></h2>
        <p>Куртки з екошкіри, шовкові сукні, боді й сукні на літо. Світло йде за пальцем і показує річ. Розміри 42–52 залежно від моделі.</p>
        <div class="actions"><a class="btn btn--line" href="#collection">Уся колекція</a></div>
      </div>
    </div>
  </section>

  <section class="section wrap" id="stores">
    <div class="stores__grid">
      <div class="badge" aria-hidden="true"><span class="badge__bg"></span><span class="badge__word">SOHO</span><span class="badge__sub">Boutique</span></div>
      <div class="stores__body">
        <p class="eyebrow">Магазин</p>
        <h2 class="h2" data-reveal>Приходьте <span class="u">приміряти</span></h2>
        <p>Усе, що бачите на сайті, можна приміряти в магазині. Працюємо з 9:00 до 20:30.</p>
        <div class="addr">
          <div><strong>вул. Ринкова, 10</strong><small>Коломия · 9:00 – 20:30</small></div>
          <a href="https://www.google.com/maps/search/?api=1&amp;query=%D0%9A%D0%BE%D0%BB%D0%BE%D0%BC%D0%B8%D1%8F%2C+%D0%B2%D1%83%D0%BB%D0%B8%D1%86%D1%8F+%D0%A0%D0%B8%D0%BD%D0%BA%D0%BE%D0%B2%D0%B0+10" target="_blank" rel="noopener"><svg class="pin" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 21s-6.5-6.2-6.5-11a6.5 6.5 0 0 1 13 0c0 4.800-6.500 11-6.500 11z"/><circle cx="12" cy="10" r="2.300"/></svg>Маршрут ↗</a>
        </div>
        <div class="actions">
          <button class="btn btn--gold" type="button" data-order="">Замовити</button>
          <a class="btn btn--line" href="https://wa.me/380979753292" target="_blank" rel="noopener">WhatsApp</a>
        </div>
      </div>
    </div>
  </section>
</main>

<footer class="foot">
  <div class="wrap foot__row">
    <span>© <span id="year">2026</span> SOHO boutique · Коломия</span>
    <a href="https://www.instagram.com/soho.boutique_/" target="_blank" rel="noopener">Instagram @soho.boutique_</a>
  </div>
</footer>
</div>

<div class="buybar" id="buybar"><button class="btn btn--gold" type="button" data-order="">Замовити</button></div>

<dialog class="order" id="order-dialog" aria-labelledby="order-title">
  <div class="order__head">
    <div><p class="eyebrow">Замовлення</p><h2 class="order__title" id="order-title">Що замовляємо?</h2><p class="order__price" id="order-price" hidden></p></div>
    <button class="order__close" type="button" id="order-close" aria-label="Закрити">×</button>
  </div>
  <form class="order__body" id="order-form" novalidate>
    <fieldset class="sizes" id="f-what">
      <legend>Оберіть розділ</legend>
      <label class="wide"><input type="radio" name="what" value="Костюми"><span>Костюми</span></label>
      <label class="wide"><input type="radio" name="what" value="Сукні"><span>Сукні</span></label>
      <label class="wide"><input type="radio" name="what" value="Верхній одяг"><span>Верхній одяг</span></label>
      <label class="wide"><input type="radio" name="what" value="Корсети"><span>Корсети</span></label>
      <label class="wide"><input type="radio" name="what" value="Купальники й боді"><span>Купальники й боді</span></label>
      <label class="wide"><input type="radio" name="what" value="Хутро"><span>Хутро</span></label>
    </fieldset>
    <fieldset class="sizes">
      <legend id="size-legend">Розмір, якщо знаєте</legend>
      <label><input type="radio" name="size" value="42"><span>42</span></label>
      <label><input type="radio" name="size" value="44"><span>44</span></label>
      <label><input type="radio" name="size" value="46"><span>46</span></label>
      <label><input type="radio" name="size" value="48"><span>48</span></label>
      <label><input type="radio" name="size" value="50"><span>50</span></label>
      <label><input type="radio" name="size" value="52"><span>52</span></label>
      <label class="wide"><input type="radio" name="size" value="ask"><span>Не знаю, підкажіть</span></label>
    </fieldset>
    <div>
      <p class="order__label">Ваше повідомлення</p>
      <p class="order__msg" id="order-msg"></p>
    </div>
    <a class="btn btn--gold" id="order-send" href="https://wa.me/380979753292" target="_blank" rel="noopener">Написати у WhatsApp</a>
    <p class="order__hint">Відкриється WhatsApp із цим текстом. Лишиться натиснути «Надіслати».</p>
  </form>
</dialog>

<script>
(function () {
  var root = document.documentElement;
  var calm = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var fine = matchMedia('(hover: hover) and (pointer: fine)').matches;
  var $ = function (id) { return document.getElementById(id); };
  $('year').textContent = new Date().getFullYear();

  /* ----- visibility gate: showpieces only animate while on screen ----- */
  var seen = new WeakMap();
  var gate = 'IntersectionObserver' in window ? new IntersectionObserver(function (es) {
    es.forEach(function (e) { seen.set(e.target, e.isIntersecting); });
  }, { threshold: 0.12 }) : null;
  function watch(el) { if (gate) gate.observe(el); else seen.set(el, true); }
  function live(el) { return seen.get(el) !== false && !document.hidden; }
  function fit(cv) {
    var d = Math.min(2, window.devicePixelRatio || 1), w = cv.clientWidth, h = cv.clientHeight, ctx = cv.getContext('2d');
    cv.width = Math.round(w * d); cv.height = Math.round(h * d); ctx.setTransform(d, 0, 0, d, 0, 0);
    return { w: w, h: h, ctx: ctx };
  }
  function setBuy(btn, it) { btn.setAttribute('data-order', it.name); btn.setAttribute('data-price', it.price || ''); }
  function line2(it) { return it.note + (it.price ? ' · ' + it.price : ''); }

  /* ----- runway: full-screen looks that advance like stories ----- */
  function initReels(el) {
    var slides = [].slice.call(el.querySelectorAll('.reels__slide')), bars = [], wipe = el.querySelector('.reels__wipe');
    var barBox = el.querySelector('.reels__bars'), cur = -1, started = 0, DUR = 4400, paused = 0;
    slides.forEach(function () { var i = document.createElement('i'); barBox.appendChild(i); bars.push(i); });
    function go(n, now) {
      var prev = cur; cur = (n + slides.length) % slides.length;
      slides.forEach(function (s, i) { s.classList.toggle('on', i === cur); s.classList.toggle('was', i === prev && prev !== cur); });
      if (prev >= 0 && !calm) { wipe.classList.remove('go'); void wipe.offsetWidth; wipe.classList.add('go'); }
      bars.forEach(function (b, i) { b.style.setProperty('--w', i < cur ? '100%' : '0%'); });
      started = now;
    }
    function frame(now) {
      requestAnimationFrame(frame);
      if (!live(el)) { if (!paused) paused = now; return; }
      if (paused) { started += now - paused; paused = 0; }
      var p = Math.min(1, (now - started) / DUR);
      bars[cur].style.setProperty('--w', (p * 100).toFixed(1) + '%');
      if (p >= 1) go(cur + 1, now);
    }
    el.addEventListener('click', function (e) {
      if (e.target.closest('[data-order]')) return;
      var r = el.getBoundingClientRect();
      go(cur + ((e.clientX - r.left) < r.width * .33 ? -1 : 1), performance.now());
    });
    watch(el); go(0, performance.now());
    if (!calm) requestAnimationFrame(frame);
  }

  /* ----- spotlight: the pointer is a lamp in a dark boutique ----- */
  function initSpot(el) {
    var scene = el.querySelector('.spot__scene'), lit = scene.cloneNode(true), cv = el.querySelector('canvas');
    var items = JSON.parse(el.getAttribute('data-items'));
    var nameEl = el.querySelector('[data-name]'), noteEl = el.querySelector('[data-note]'), buy = el.querySelector('.buy');
    scene.classList.add('dim'); scene.setAttribute('aria-hidden', 'true'); lit.classList.add('lit'); scene.after(lit);
    var W = 0, H = 0, ctx, x = .5, y = .35, tx = .5, ty = .35, userUntil = 0, motes = [], shown = -1;
    var cols = 2, rows = Math.ceil(items.length / 2);
    function size() { var f = fit(cv); W = f.w; H = f.h; ctx = f.ctx; }
    for (var i = 0; i < 90; i++) motes.push({ x: Math.random(), y: Math.random(), r: .5 + Math.random() * 1.6, s: .00025 + Math.random() * .0007, ph: Math.random() * 6.28, tw: 1 + Math.random() * 3 });
    function aim(e) { if (e.target.closest('.cap')) return; var r = lit.getBoundingClientRect(); tx = (e.clientX - r.left) / r.width; ty = (e.clientY - r.top) / r.height; userUntil = performance.now() + 3500; }
    el.addEventListener('pointermove', aim); el.addEventListener('pointerdown', aim);
    function label() {
      var i = Math.min(items.length - 1, Math.min(rows - 1, Math.floor(y * rows)) * cols + Math.min(cols - 1, Math.floor(x * cols)));
      if (i === shown) return; shown = i;
      nameEl.textContent = items[i].name; noteEl.textContent = line2(items[i]); setBuy(buy, items[i]);
    }
    function place() { x = Math.max(0, Math.min(1, x)); y = Math.max(0, Math.min(1, y)); el.style.setProperty('--x', (x * 100).toFixed(2) + '%'); el.style.setProperty('--y', (y * 100).toFixed(2) + '%'); label(); }
    function frame(now) {
      requestAnimationFrame(frame);
      if (!live(el)) return;
      var t = now / 1000;
      if (now > userUntil) { tx = .5 + .34 * Math.sin(t * .62); ty = .5 + .36 * Math.sin(t * .41 + 1.3); }
      x += (tx - x) * .09; y += (ty - y) * .09; place();
      ctx.clearRect(0, 0, W, H);
      for (var i = 0; i < motes.length; i++) {
        var m = motes[i]; m.y -= m.s; if (m.y < -.02) { m.y = 1.02; m.x = Math.random(); }
        var mx = (m.x + .012 * Math.sin(t * .8 + m.ph)) * W, my = m.y * H;
        var near = Math.max(0, 1 - Math.hypot(mx - x * W, my - y * H) / (W * .5));
        var a = (.05 + .95 * near * near) * (.6 + .4 * Math.sin(t * m.tw + m.ph));
        if (a < .02) continue;
        ctx.beginPath(); ctx.arc(mx, my, m.r * (1 + near), 0, 6.283); ctx.fillStyle = 'rgba(255,236,180,' + a.toFixed(3) + ')'; ctx.fill();
      }
    }
    watch(el); size(); place();
    window.addEventListener('resize', size);
    if (!calm) requestAnimationFrame(frame);
  }

  /* ----- triptych: panels take turns opening; a tap opens the one you touch ----- */
  function initTrip(el) {
    var ps = [].slice.call(el.querySelectorAll('.trip__p')), items = JSON.parse(el.getAttribute('data-items'));
    var nameEl = el.querySelector('[data-name]'), noteEl = el.querySelector('[data-note]'), buy = el.querySelector('.buy'), cur = -1, due = 0;
    function go(n) {
      cur = (n + ps.length) % ps.length;
      ps.forEach(function (p, k) { p.classList.toggle('on', k === cur); p.setAttribute('aria-pressed', k === cur ? 'true' : 'false'); });
      nameEl.textContent = items[cur].name; noteEl.textContent = line2(items[cur]); setBuy(buy, items[cur]);
      due = performance.now() + 4200;
    }
    ps.forEach(function (p, n) { p.addEventListener('click', function () { go(n === cur ? cur + 1 : n); }); });
    watch(el); go(0);
    if (calm) return;
    setInterval(function () { if (!live(el)) { due = Math.max(due, performance.now() + 600); return; } if (performance.now() >= due) go(cur + 1); }, 200);
  }

  [].forEach.call(document.querySelectorAll('[data-reels]'), initReels);
  [].forEach.call(document.querySelectorAll('[data-trip]'), initTrip);
  [].forEach.call(document.querySelectorAll('[data-spot]'), initSpot);

  /* ----- sections: a tile or a chip narrows the catalogue to one section ----- */
  var chipBox = $('chips'), chips = [].slice.call(document.querySelectorAll('.chip[data-filter]')), cards = [].slice.call(document.querySelectorAll('.card[data-cat]'));
  function filter(cat) {
    chips.forEach(function (c) {
      var on = c.getAttribute('data-filter') === cat;
      c.classList.toggle('on', on); c.setAttribute('aria-pressed', on ? 'true' : 'false');
      if (on) chipBox.scrollLeft = c.offsetLeft - (chipBox.clientWidth - c.offsetWidth) / 2;
    });
    var n = 0;
    cards.forEach(function (c) {
      var show = cat === 'all' || c.getAttribute('data-cat') === cat;
      c.hidden = !show; c.classList.remove('pop');
      if (show) { c.style.setProperty('--delay', (n++ % 4 * .06) + 's'); c.classList.add('in'); void c.offsetWidth; c.classList.add('pop'); }
    });
  }
  chips.forEach(function (c) { c.addEventListener('click', function () { filter(c.getAttribute('data-filter')); }); });
  [].forEach.call(document.querySelectorAll('.tile[data-cat]'), function (a) { a.addEventListener('click', function () { filter(a.getAttribute('data-cat')); }); });

  document.addEventListener('click', function (e) {
    var a = e.target.closest('a[href^="#"]'), to = a && document.getElementById(a.getAttribute('href').slice(1));
    if (!to) return;
    e.preventDefault(); to.scrollIntoView({ behavior: calm ? 'auto' : 'smooth', block: 'start' });
  });

  /* ----- scroll reveal ----- */
  if (!calm && 'IntersectionObserver' in window) {
    root.classList.add('js');
    var io = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } }); }, { rootMargin: '0px 0px -8% 0px', threshold: 0.08 });
    [].forEach.call(document.querySelectorAll('[data-reveal]'), function (n) { io.observe(n); });
  }

  /* ----- sticky order bar appears once the first screen is behind ----- */
  var bar = $('buybar'), heroStage = document.querySelector('.hero .stage');
  if ('IntersectionObserver' in window && heroStage) new IntersectionObserver(function (es) { bar.classList.toggle('show', !es[0].isIntersecting); }, { threshold: 0.25 }).observe(heroStage);
  else bar.classList.add('show');

  /* ordering: the message is ready at once; a size or a section only makes it more exact; opens WhatsApp */
  var dlg = $('order-dialog'), form = $('order-form'), current = { item: '', price: '' };
  function picked(name) { return (form.querySelector('input[name="' + name + '"]:checked') || {}).value || ''; }
  function message() {
    var item = current.item, size = picked('size'), what = picked('what'), hi = 'Добрий день! ';
    if (item && current.price) return hi + 'Хочу замовити: ' + item + ' (' + current.price + ').' +
      (size === 'ask' ? ' Допоможіть, будь ласка, підібрати розмір.' : size ? ' Розмір: ' + size + '.' : ' Підкажіть, будь ласка, які розміри є в наявності.');
    if (item) return hi + 'Цікавить: ' + item + '. Підкажіть, будь ласка, ціну і ' +
      (size === 'ask' ? 'допоможіть підібрати розмір.' : size ? 'чи є розмір ' + size + '.' : 'які розміри є в наявності.');
    if (what) return hi + 'Мене цікавить розділ «' + what + '».' +
      (size === 'ask' ? ' Допоможіть, будь ласка, підібрати розмір.' : size ? ' Мій розмір: ' + size + '. Підкажіть, будь ласка, що є в наявності.' : ' Підкажіть, будь ласка, що є в наявності.');
    return hi + 'Хочу зробити замовлення.' + (size && size !== 'ask' ? ' Мій розмір: ' + size + '.' : '') + ' Допоможіть, будь ласка, обрати.';
  }
  function refresh() { $('order-msg').textContent = message(); }
  function openOrder(item, price) {
    current = { item: item || '', price: price || '' };
    $('order-title').textContent = current.item || 'Що вас цікавить?';
    $('order-price').textContent = current.price || (current.item ? 'Ціна за запитом' : ''); $('order-price').hidden = !current.item;
    $('f-what').hidden = !!current.item;
    $('size-legend').textContent = current.item && !current.price ? 'Який розмір шукаєте' : 'Розмір, якщо знаєте';
    $('order-send').textContent = current.item && !current.price ? 'Дізнатися ціну й наявність' : 'Написати у WhatsApp';
    form.reset();
    refresh();
    if (dlg.showModal) dlg.showModal(); else dlg.setAttribute('open', '');
  }
  document.addEventListener('click', function (e) {
    var b = e.target.closest('[data-order]');
    if (b) { e.preventDefault(); openOrder(b.getAttribute('data-order'), b.getAttribute('data-price')); }
  });
  /* a second tap on a chosen size or section takes the choice back */
  form.addEventListener('click', function (e) {
    var r = e.target.closest('label') && e.target.closest('label').querySelector('input[type="radio"]');
    if (!r || e.target !== r) return;
    if (r.dataset.was === '1') { r.checked = false; r.dataset.was = ''; }
    else { [].forEach.call(form.querySelectorAll('input[name="' + r.name + '"]'), function (x) { x.dataset.was = ''; }); r.dataset.was = '1'; }
    refresh();
  });
  form.addEventListener('reset', function () { [].forEach.call(form.querySelectorAll('input'), function (x) { x.dataset.was = ''; }); });
  form.addEventListener('input', refresh);
  form.addEventListener('submit', function (e) { e.preventDefault(); });
  $('order-close').addEventListener('click', function () { dlg.close(); });
  dlg.addEventListener('click', function (e) { if (e.target === dlg) dlg.close(); });
  $('order-send').addEventListener('click', function () { this.href = 'https://wa.me/380979753292?text=' + encodeURIComponent(message()); });

  if (calm || !fine) return;
  [].forEach.call(document.querySelectorAll('.card__media'), function (m) {
    m.addEventListener('pointermove', function (e) {
      var r = m.getBoundingClientRect();
      m.style.setProperty('--ry', (((e.clientX - r.left) / r.width - .5) * 5).toFixed(2) + 'deg');
      m.style.setProperty('--rx', ((.5 - (e.clientY - r.top) / r.height) * 5).toFixed(2) + 'deg');
    });
    m.addEventListener('pointerleave', function () { m.style.setProperty('--rx', '0deg'); m.style.setProperty('--ry', '0deg'); });
  });
})();
</script>
</body>
</html>

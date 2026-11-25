<!doctype html>
<html lang="uk">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>SOHO boutique</title>
<meta name="description" content="SOHO boutique — жіночий одяг у Коломиї. Тренчі, костюми, сукні, корсети, хутро. Доставка по всій Україні.">
<meta name="robots" content="noindex">
<meta name="theme-color" content="#0c0a07">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Forum&family=Jost:wght@300;400;500&display=swap">
<style>
/* Layout: a black stage inside a soft gold frame; the gold brush stroke is the only ornament.
   The catalogue sits on a stone-grey showroom floor; winter furs get their own lamp-lit room further down. */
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
  --rim: 7px;
  --gl: max(20px, env(safe-area-inset-left, 0px));
  --gr: max(20px, env(safe-area-inset-right, 0px));
{{IMAGES}}
  color-scheme: dark;
}
@property --paint { syntax: "<percentage>"; inherits: false; initial-value: 114%; }
@property --turn { syntax: "<angle>"; inherits: false; initial-value: 0deg; }

*, *::before, *::after { box-sizing: border-box; }
html { scroll-behavior: smooth; -webkit-text-size-adjust: 100%; }
body { margin: 0; padding: var(--rim); background: var(--ink); color: var(--bone); font: 400 1.0625rem/1.6 var(--f-body); -webkit-font-smoothing: antialiased; overflow-x: clip; }
[hidden] { display: none !important; }
a { color: inherit; }
h1, h2, h3, p, dl, dd, ol, ul { margin: 0; padding: 0; }
ol, ul { list-style: none; }
button { font: inherit; color: inherit; }
:focus-visible { outline: 2px solid var(--gold-hi); outline-offset: 3px; }

/* ---------- the gold frame around the whole window ---------- */
.frame, .frame::after { position: fixed; inset: calc(var(--rim) - 1px); border-radius: 24px; pointer-events: none; }
.frame {
  z-index: 60;
  border: 1px solid rgba(240, 216, 150, .5);
  box-shadow: 0 0 0 40px var(--ink), 0 0 14px rgba(206, 168, 84, .5), inset 0 0 16px rgba(206, 168, 84, .28);
  animation: breathe 6s ease-in-out infinite alternate;
}
.frame::after {
  content: ""; inset: -1px; padding: 2px;
  background: conic-gradient(from var(--turn), transparent 0 80%, rgba(255, 246, 214, .9) 91%, transparent 100%);
  -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
  -webkit-mask-composite: xor;
  mask: linear-gradient(#000 0 0) content-box exclude, linear-gradient(#000 0 0);
  animation: travel 11s linear infinite;
}
@keyframes breathe { from { filter: brightness(.85); } to { filter: brightness(1.15); } }
@keyframes travel { to { --turn: 360deg; } }

.wrap { width: 100%; max-width: 1240px; margin-inline: auto; padding-left: var(--gl); padding-right: var(--gr); }
.eyebrow { font-size: .76rem; letter-spacing: .3em; text-transform: uppercase; color: var(--gold); }
.h2 { font: 400 clamp(2.1rem, 4.6vw, 3.5rem)/1.05 var(--f-display); letter-spacing: .01em; text-wrap: balance; }
.u { position: relative; display: inline-block; white-space: nowrap; }
.u::after { content: ""; position: absolute; left: -4%; right: -6%; bottom: -.16em; height: .2em; background: var(--stroke) center / 100% 100% no-repeat; clip-path: inset(0 0 0 0); transition: clip-path 1.1s var(--ease) .25s; }

.btn { position: relative; display: inline-flex; align-items: center; justify-content: center; gap: .7em; padding: 1.05em 1.7em; border: 0; cursor: pointer; overflow: hidden; font: 500 .78rem/1 var(--f-body); letter-spacing: .22em; text-transform: uppercase; text-decoration: none; transition: color .35s, background-color .35s, border-color .35s, transform .35s var(--ease); }
.btn--gold { background: var(--gold); color: var(--ink); }
.btn--gold::after { content: ""; position: absolute; inset: 0; background: linear-gradient(105deg, transparent 35%, rgba(255, 250, 225, .7) 50%, transparent 65%) 130% 0 / 260% 100% no-repeat; transition: background-position .9s var(--ease); }
.btn--gold:hover::after { background-position: -30% 0; }
.btn--gold:hover { transform: translateY(-2px); }
.btn--line { border: 1px solid var(--hair); background: none; color: var(--bone); }
.btn--line:hover { border-color: var(--gold); color: var(--gold-hi); }
.btn--ink { background: var(--ink); color: var(--bone); }
.btn--ink:hover { background: var(--gold-lo); }
.btn--sm { padding: .8em 1.15em; font-size: .68rem; }

/* ---------- header ---------- */
.top { position: sticky; top: var(--rim); z-index: 20; background: color-mix(in srgb, var(--ink) 78%, transparent); -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px); border-bottom: 1px solid var(--hair); border-radius: 23px 23px 0 0; }
.top__row { display: flex; align-items: center; justify-content: space-between; gap: 1rem; min-height: 76px; }
.brand { display: inline-flex; align-items: center; gap: .9rem; text-decoration: none; }
.brand__sub { font-size: .7rem; letter-spacing: .32em; text-transform: uppercase; color: var(--gold); }
.nav { display: flex; align-items: center; gap: clamp(1rem, 2.6vw, 2.2rem); }
.nav a { font-size: .78rem; letter-spacing: .2em; text-transform: uppercase; text-decoration: none; color: var(--mute); transition: color .3s; }
.nav a:hover { color: var(--gold-hi); }
.nav .btn { padding: .85em 1.2em; }

/* ---------- hero ---------- */
.hero { position: relative; overflow: clip; }
.hero::before { content: ""; position: absolute; inset: 0; background: radial-gradient(60% 55% at 78% 38%, rgba(206, 168, 84, .13), transparent 70%), radial-gradient(40% 40% at 8% 90%, rgba(206, 168, 84, .07), transparent 70%); pointer-events: none; }
.hero__grid { position: relative; z-index: 1; display: grid; grid-template-columns: minmax(0, 1.05fr) minmax(0, .95fr); align-items: center; gap: clamp(1.5rem, 4vw, 4rem); padding-block: clamp(2.5rem, 6vw, 5rem) clamp(2rem, 4vw, 3.5rem); }
.hero__copy { display: grid; grid-template-columns: minmax(0, 1fr); gap: 1.6rem; min-width: 0; justify-items: start; }
@keyframes paint { from { --paint: 0%; } to { --paint: 114%; } }
@keyframes sheen { 0%, 55% { background-position: 140% 0; } 100% { background-position: -40% 0; } }
.lead { max-width: 11ch; font: 400 clamp(3rem, 7.4vw, 5.4rem)/1.02 var(--f-display); letter-spacing: .005em; text-wrap: balance; }
.sub { max-width: 44ch; color: var(--mute); }
.actions { display: flex; flex-wrap: wrap; gap: .8rem; }

.fan { position: relative; width: 100%; max-width: 600px; margin-inline: auto; aspect-ratio: 1 / 1.1; }
.fan__card { position: absolute; width: 50%; left: var(--x); top: var(--y); z-index: var(--z, 1); transform: translate3d(calc(var(--mx, 0) * var(--d) * 1px), calc(var(--my, 0) * var(--d) * 1px), 0) rotate(var(--r)); transition: transform .6s ease-out; }
.fan__deal { animation: deal 1.1s var(--ease) both; animation-delay: var(--t); }
.fan__frame { position: relative; aspect-ratio: 3 / 4; overflow: hidden; background: var(--ink-2); box-shadow: 0 30px 60px -18px rgba(0, 0, 0, .85), 0 0 0 1px rgba(255, 255, 255, .06); outline: 1px solid var(--hair); outline-offset: 7px; animation: bob var(--bob, 7s) ease-in-out var(--t) infinite alternate; }
.fan__frame i { position: absolute; inset: 0; background: center / cover no-repeat; }
.fan__frame i.next { clip-path: inset(100% 0 0 0); }
.fan__frame b { position: absolute; left: -15%; right: -15%; top: 100%; height: 22%; background: var(--stroke) center / 100% 100% no-repeat; }
.fan__frame.go i.next { animation: rise-in 1.1s cubic-bezier(.6, .05, .25, 1) both; }
.fan__frame.go b { animation: wipe 1.1s cubic-bezier(.6, .05, .25, 1); }
.snow { position: absolute; inset: 0; width: 100%; height: 100%; z-index: 2; pointer-events: none; }
@keyframes deal { from { opacity: 0; transform: translateY(90px) rotate(calc(var(--r) * -1.4)); } }
@keyframes bob { to { transform: translateY(-9px); } }

.facts { position: relative; z-index: 1; display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); border-top: 1px solid var(--hair); }
.facts div { padding: 1.4rem 1.2rem 1.6rem 0; display: grid; gap: .35rem; align-content: start; }
.facts div + div { padding-left: 1.4rem; border-left: 1px solid var(--hair); }
.facts dt { font-size: .7rem; letter-spacing: .28em; text-transform: uppercase; color: var(--mute); }
.facts dd { font: 400 clamp(1.15rem, 2.1vw, 1.6rem)/1.2 var(--f-display); font-variant-numeric: tabular-nums; }

.marquee { overflow: hidden; border-block: 1px solid var(--hair); background: var(--ink-2); }
.marquee__track { display: flex; width: max-content; animation: slide 40s linear infinite; }
.marquee__track span { display: inline-flex; align-items: center; padding-block: 1.05rem; font: 400 1.05rem/1 var(--f-display); letter-spacing: .3em; text-transform: uppercase; color: var(--gold); white-space: nowrap; }
.marquee__track span::after { content: ""; width: 6px; height: 6px; margin-inline: 2.2rem; background: var(--gold); transform: rotate(45deg); }
@keyframes slide { to { transform: translateX(-50%); } }

/* ---------- showpiece stage ---------- */
.stage { position: relative; width: 100%; overflow: hidden; background: #000; isolation: isolate; container-type: inline-size; user-select: none; -webkit-user-select: none; }
.cap { position: absolute; left: 0; right: 0; bottom: 0; z-index: 6; display: grid; gap: 2.6cqw; padding: 20cqw 6cqw 6cqw; background: linear-gradient(transparent, rgba(8, 7, 5, .9) 62%); pointer-events: none; }
.cap b { font: 400 8.4cqw/1.05 var(--f-display); }
.cap span { font-size: 3.9cqw; color: var(--gold-hi); letter-spacing: .06em; }
.buy { pointer-events: auto; display: block; width: 100%; margin-top: 1cqw; padding: 1.1em 1em; border: 0; cursor: pointer; background: var(--gold); color: var(--ink); font: 500 3.5cqw/1 var(--f-body); letter-spacing: .24em; text-transform: uppercase; text-align: center; }

/* runway */
.reels { cursor: pointer; }
.reels__bars { position: absolute; left: 5%; right: 5%; top: 2.4cqw; z-index: 7; display: flex; gap: 1.4%; }
.reels__bars i { flex: 1; height: 2px; background: rgba(255, 255, 255, .28); overflow: hidden; }
.reels__bars i::after { content: ""; display: block; height: 100%; width: var(--w, 0%); background: var(--gold-hi); }
.reels__slide { position: absolute; inset: 0; clip-path: inset(100% 0 0 0); z-index: 1; overflow: hidden; }
.reels__slide.was { clip-path: inset(0); }
.reels__slide.on { clip-path: inset(0); z-index: 2; animation: rise-in .95s cubic-bezier(.6, .05, .25, 1); }
@keyframes rise-in { from { clip-path: inset(100% 0 0 0); } to { clip-path: inset(0); } }
.reels__img { position: absolute; inset: -4%; background: center / cover no-repeat; }
.reels__slide.on .reels__img { animation: drift 5.5s ease-out both; }
@keyframes drift { from { scale: 1; translate: 0 2%; } to { scale: 1.14; translate: 0 -2%; } }
.reels__word { position: absolute; left: 0; top: 30%; z-index: 2; white-space: nowrap; font: 400 31cqw/1 var(--f-display); letter-spacing: .04em; text-transform: uppercase; color: transparent; -webkit-text-stroke: 1px var(--gold-hi); opacity: .9; translate: 100cqw 0; }
.reels__slide.on .reels__word { animation: pass 4.4s linear both; }
@keyframes pass { from { translate: 100cqw 0; } to { translate: -290cqw 0; } }
.reels__wipe { position: absolute; left: -15%; right: -15%; top: 100%; height: 22%; z-index: 5; background: var(--stroke) center / 100% 100% no-repeat; pointer-events: none; }
.reels__wipe.go { animation: wipe .95s cubic-bezier(.6, .05, .25, 1); }
@keyframes wipe { from { top: 92%; } to { top: -22%; } }

/* lamp */
.spot { --x: 50%; --y: 40%; --cap: 41cqw; touch-action: pan-y; }
.spot__scene { position: absolute; inset: 0 0 var(--cap) 0; display: grid; grid-template-columns: 1fr 1fr; grid-template-rows: 1.15fr 1fr; gap: 3px; }
.spot__scene div { background: center / cover no-repeat; }
.spot__scene div:first-child { grid-column: span 2; }
.spot__scene.dim { filter: brightness(.13) saturate(.3); }
.spot__scene.lit { -webkit-mask-image: radial-gradient(46cqw circle at var(--x) var(--y), #000 0, rgba(0, 0, 0, .9) 30%, transparent 100%); mask-image: radial-gradient(46cqw circle at var(--x) var(--y), #000 0, rgba(0, 0, 0, .9) 30%, transparent 100%); }
.spot__glow { position: absolute; inset: 0 0 var(--cap) 0; z-index: 3; pointer-events: none; background: radial-gradient(56cqw circle at var(--x) var(--y), rgba(240, 216, 150, .2), transparent 70%); mix-blend-mode: screen; }
.spot canvas { position: absolute; left: 0; top: 0; width: 100%; height: calc(100% - var(--cap)); z-index: 4; pointer-events: none; }
.spot .cap { height: var(--cap); padding-top: 5cqw; align-content: start; background: var(--ink); border-top: 1px solid var(--hair); }

/* ---------- feature sections ---------- */
.feat { padding-block: clamp(3rem, 8vw, 6rem); }
.feat__grid { display: grid; grid-template-columns: minmax(0, 1fr); gap: 2rem; }
.feat__text { display: grid; gap: 1.2rem; align-content: start; }
.feat__text > p:not(.eyebrow) { max-width: 44ch; color: var(--mute); }
.feat .stage { aspect-ratio: 4 / 5.4; }
.winter { border-top: 1px solid var(--hair); background: radial-gradient(70% 50% at 50% 0%, rgba(206, 168, 84, .08), transparent 70%); }
.winter .stage { aspect-ratio: 4 / 5.6; }
.pricelist { border-top: 1px solid var(--hair); }
.pricelist li { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .6rem 1.2rem; padding-block: 1rem; border-bottom: 1px solid var(--hair); }
.pricelist strong { display: block; font: 400 1.5rem/1.1 var(--f-display); }
.pricelist small { display: flex; align-items: center; gap: .5rem; margin-top: .35rem; font-size: .86rem; color: var(--mute); }
.pricelist em { font: 400 1.35rem/1 var(--f-display); font-style: normal; color: var(--gold-hi); margin-left: auto; font-variant-numeric: tabular-nums; }
.sw { display: inline-flex; gap: .3rem; }
.sw i { width: 1.5rem; height: 1.5rem; border-radius: 50%; background: center / cover no-repeat; box-shadow: 0 0 0 1px var(--hair); }

/* ---------- catalogue ---------- */
.floor { background: var(--stone); color: var(--ink); color-scheme: light; }
.section { padding-block: clamp(3.5rem, 8vw, 6.5rem); }
.section__head { display: flex; flex-wrap: wrap; align-items: end; justify-content: space-between; gap: 1rem 3rem; margin-bottom: clamp(2rem, 4vw, 3.2rem); }
.section__head > div { display: grid; gap: 1rem; }
.section__head p:not(.eyebrow) { max-width: 38ch; color: var(--ink-soft); }
.floor .eyebrow { color: var(--gold-lo); }
.grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: clamp(1.6rem, 3vw, 2.6rem) clamp(.8rem, 2vw, 1.8rem); }
.card { display: flex; flex-direction: column; gap: .95rem; min-width: 0; }
.card--feature { grid-column: span 2; grid-row: span 2; }
.card__media { position: relative; display: block; width: 100%; padding: 0; border: 0; cursor: pointer; overflow: hidden; aspect-ratio: 3 / 4; background: var(--stone-2); transform: perspective(900px) rotateX(var(--rx, 0deg)) rotateY(var(--ry, 0deg)); transition: transform .5s ease-out, box-shadow .5s; }
.card--feature .card__media { aspect-ratio: auto; flex: 1; min-height: 0; }
.card:hover .card__media { box-shadow: 0 26px 44px -26px rgba(12, 10, 7, .55); }
.card__media i { position: absolute; inset: 0; background: center / cover no-repeat; scale: 1; transition: scale 1.4s var(--ease); }
.card:hover .card__media i { scale: 1.06; }
.card__meta { display: grid; gap: .3rem; }
.card__meta h3 { font: 400 1.4rem/1.15 var(--f-display); }
.card--feature .card__meta h3 { font-size: clamp(1.6rem, 2.6vw, 2.1rem); }
.card__meta h3 span { background: var(--stroke) left bottom / 0% .16em no-repeat; padding-bottom: .1em; transition: background-size .7s var(--ease); }
.card:hover .card__meta h3 span { background-size: 100% .16em; }
.card__meta p { font-size: .92rem; color: var(--ink-soft); }
.card__buy { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .6rem; margin-top: .45rem; }
.price { font: 400 1.4rem/1 var(--f-display); font-variant-numeric: tabular-nums; }
.price--ask { font: 400 .84rem/1.2 var(--f-body); color: var(--ink-soft); }
.note { margin-top: 2.4rem; font-size: .92rem; color: var(--ink-soft); }

.how { border-top: 1px solid rgba(12, 10, 7, .14); }
.steps { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: clamp(1.5rem, 4vw, 3.5rem); }
.steps li { display: grid; gap: .6rem; align-content: start; padding-top: 1.2rem; border-top: 1px solid rgba(12, 10, 7, .22); }
.steps b { font: 400 3.4rem/1 var(--f-display); color: var(--gold-lo); }
.steps h3 { font: 400 1.5rem/1.15 var(--f-display); }
.steps p { color: var(--ink-soft); max-width: 34ch; }

/* ---------- store ---------- */
.stores__grid { display: grid; grid-template-columns: minmax(0, .8fr) minmax(0, 1.2fr); align-items: center; gap: clamp(2rem, 6vw, 5rem); }
.badge { position: relative; width: min(100%, 400px); aspect-ratio: 1; margin-inline: auto; border-radius: 50%; background: #080705; box-shadow: 0 0 0 1px var(--hair), 0 0 90px -10px rgba(206, 168, 84, .3); container-type: inline-size; overflow: hidden; }
.badge::before { content: ""; position: absolute; inset: 4%; border-radius: 50%; border: 1px solid var(--hair); z-index: 3; }
.badge__bg { position: absolute; left: 2%; right: 2%; top: 29.5%; aspect-ratio: 1400 / 600; rotate: -3deg; background: var(--stroke-big) center / 100% 100% no-repeat; }
.badge__bg::after { content: ""; position: absolute; inset: 0; background: linear-gradient(105deg, transparent 40%, rgba(255, 252, 235, .9) 50%, transparent 60%) 140% 0 / 300% 100% no-repeat; -webkit-mask: var(--stroke-big) center / 100% 100% no-repeat; mask: var(--stroke-big) center / 100% 100% no-repeat; mix-blend-mode: soft-light; animation: sheen 6s ease-in-out 1s infinite; }
.badge__word { position: absolute; left: 0; right: 0; top: 39%; height: 20%; display: flex; align-items: center; justify-content: center; padding-left: .2em; color: var(--ink); font: 400 19cqw/1 var(--f-display); letter-spacing: .2em; z-index: 2; }
.badge__sub { position: absolute; left: 0; right: 0; top: 74%; padding-left: .5em; text-align: center; font: 400 3.6cqw/1 var(--f-body); letter-spacing: .5em; text-transform: uppercase; color: var(--gold); z-index: 2; }
.brand .badge--mini { width: 60px; margin: 0; flex: none; box-shadow: 0 0 0 1px rgba(240, 216, 150, .5), 0 0 18px rgba(206, 168, 84, .4); }
.brand .badge--mini::before { inset: 5%; }
.brand .badge--mini .badge__word { top: 40%; font-size: 21cqw; letter-spacing: .12em; padding-left: .12em; }
.brand .badge--mini .badge__bg::after { animation-duration: 4.5s; animation-delay: 0s; }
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
.buybar { position: fixed; left: var(--rim); right: var(--rim); bottom: var(--rim); z-index: 15; display: none; padding: .7rem var(--gr) calc(.7rem + env(safe-area-inset-bottom, 0px)) var(--gl); background: color-mix(in srgb, var(--ink) 88%, transparent); -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px); border-top: 1px solid var(--hair); border-radius: 0 0 23px 23px; translate: 0 110%; transition: translate .5s var(--ease); }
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
.sizes input:checked + span { border-color: var(--gold); background: var(--gold); color: var(--ink); }
.sizes input:focus-visible + span { outline: 2px solid var(--gold-hi); outline-offset: 3px; }
.order__msg { padding: 1rem 1.1rem; border: 1px solid var(--hair); background: rgba(206, 168, 84, .06); font-size: .98rem; }
.order__hint { color: var(--mute); font-size: .92rem; }

/* ---------- reveal: moves only ---------- */
.js [data-reveal] { transition: transform 1s var(--ease) var(--delay, 0s); }
.js [data-reveal]:not(.in) { transform: translateY(34px); }
.js [data-reveal]:not(.in) .card__media i { scale: 1.14; }
.js [data-reveal]:not(.in) .u::after { clip-path: inset(0 100% 0 0); }

@media (min-width: 900px) {
  .feat__grid { grid-template-columns: minmax(0, 400px) minmax(0, 1fr); gap: clamp(2rem, 6vw, 5rem); align-items: center; }
  .feat--flip .feat__grid { grid-template-columns: minmax(0, 1fr) minmax(0, 400px); }
  .feat--flip .stage { order: 2; }
  .feat .stage { aspect-ratio: 9 / 15; border-radius: 26px; box-shadow: 0 0 0 1px rgba(240, 216, 150, .45), 0 0 22px rgba(206, 168, 84, .35); }
}
@media (max-width: 899px) {
  .hero__grid { grid-template-columns: minmax(0, 1fr); }
    .fan { max-width: 440px; margin-top: .5rem; }
  .feat .stage { margin-inline: calc(var(--gl) * -1) calc(var(--gr) * -1); width: auto; }
  .stores__grid { grid-template-columns: minmax(0, 1fr); }
  .badge { width: min(74%, 300px); }
}
@media (max-width: 760px) {
  .nav a, .brand__sub { display: none; }
  .grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .card--feature .card__media { aspect-ratio: 4 / 5; flex: none; }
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
  html { scroll-behavior: auto; }
  *, *::before, *::after { animation: none !important; transition: none !important; }
}
</style>
</head>
<body>
<div class="frame" aria-hidden="true"></div>

<header class="top">
  <div class="wrap top__row">
    <a class="brand" href="#top" aria-label="SOHO boutique, на початок"><span class="badge badge--mini" aria-hidden="true"><span class="badge__bg"></span><span class="badge__word">SOHO</span></span><span class="brand__sub">boutique</span></a>
    <nav class="nav" aria-label="Головна навігація">
      <a href="#collection">Колекція</a>
      <a href="#winter">Зима</a>
      <a href="#stores">Магазин</a>
      <button class="btn btn--gold" type="button" data-order="">Замовити</button>
    </nav>
  </div>
</header>

<main id="top">
  <section class="hero" id="hero">
    <div class="wrap hero__grid">
      <div class="hero__copy">
        <p class="eyebrow">Boutique · Коломия</p>
        <h1 class="lead" data-reveal>Сяй разом <span class="u">із SOHO</span></h1>
        <p class="sub">Тренчі, костюми, сукні й корсети. Приміряйте в магазині в Коломиї або замовляйте з доставкою по всій Україні.</p>
        <div class="actions">
          <a class="btn btn--gold" href="#collection">Дивитися колекцію</a>
          <button class="btn btn--line" type="button" data-order="">Замовити</button>
        </div>
      </div>
      <div class="fan" id="fan" aria-hidden="true">
        <div class="fan__card" style="--x:-3%;--y:17%;--r:-8deg;--d:10;--z:1"><div class="fan__deal" style="--t:.55s"><div class="fan__frame" style="--bob:8s" data-imgs="suit-grey|center,suit-ash|45% 40%,trench2|55% 30%"><i style="background-image:var(--i-suit-grey);background-position:center"></i><i class="next"></i><b></b></div></div></div>
        <div class="fan__card" style="--x:53%;--y:19%;--r:9deg;--d:16;--z:2"><div class="fan__deal" style="--t:.7s"><div class="fan__frame" style="--bob:6.5s" data-imgs="jumpsuit|center,dress-red|center,corset-white|center"><i style="background-image:var(--i-jumpsuit);background-position:center"></i><i class="next"></i><b></b></div></div></div>
        <div class="fan__card" style="--x:25%;--y:1%;--r:1.5deg;--d:26;--z:3"><div class="fan__deal" style="--t:.85s"><div class="fan__frame" style="--bob:7.5s" data-imgs="set-white|center,trench1|50% 20%,set-black|50% 60%"><i style="background-image:var(--i-set-white);background-position:center"></i><i class="next"></i><b></b></div></div></div>
      </div>
    </div>
    <canvas class="snow" id="snow" aria-hidden="true"></canvas>
    <dl class="facts wrap">
      <div><dt>Працюємо</dt><dd>9:00 – 20:30</dd></div>
      <div><dt>Магазин</dt><dd>Коломия, вул. Ринкова, 10</dd></div>
      <div><dt>Доставка</dt><dd>По всій Україні</dd></div>
    </dl>
  </section>

  <div class="marquee" aria-label="Тренчі, костюми, сукні, корсети, купальники, топи й боді, штани, спідниці">
    <div class="marquee__track" aria-hidden="true">
      <span>Тренчі</span><span>Костюми</span><span>Сукні</span><span>Корсети</span><span>Купальники</span><span>Топи й боді</span><span>Штани</span><span>Спідниці</span>
      <span>Тренчі</span><span>Костюми</span><span>Сукні</span><span>Корсети</span><span>Купальники</span><span>Топи й боді</span><span>Штани</span><span>Спідниці</span>
    </div>
  </div>

  <section class="feat wrap" id="new">
    <div class="feat__grid">
{{STAGE_NEW}}
      <div class="feat__text">
        <p class="eyebrow">Нове</p>
        <h2 class="h2" data-reveal>Зараз у <span class="u">бутику</span></h2>
        <p>Тренчі з екошкіри, костюми на флісі, корсети й сукні на вихід. Гортайте, як сторіс: торкніться фото, щоб побачити наступну річ.</p>
        <div class="actions"><a class="btn btn--line" href="#collection">Уся колекція</a></div>
      </div>
    </div>
  </section>

  <div class="floor">
    <section class="section wrap" id="collection">
      <div class="section__head" data-reveal>
        <div><p class="eyebrow">Колекція</p><h2 class="h2">Обирайте й <span class="u">замовляйте</span></h2></div>
        <p>Натисніть на річ, оберіть розмір, і готове повідомлення відкриється в Instagram.</p>
      </div>
      <div class="grid">
{{CATALOG}}
      </div>
      <p class="note">Розміри 42–52 залежно від моделі. Підкажемо, що є в наявності, і допоможемо обрати розмір.</p>
    </section>

    <section class="section wrap how" id="order">
      <div class="section__head" data-reveal><div><p class="eyebrow">Як замовити</p><h2 class="h2">Три кроки до <span class="u">обновки</span></h2></div></div>
      <ol class="steps">
        <li data-reveal><b>1</b><h3>Оберіть річ і розмір</h3><p>Натисніть «Замовити» під фото й позначте свій розмір.</p></li>
        <li data-reveal style="--delay:.1s"><b>2</b><h3>Надішліть повідомлення</h3><p>Відкриється наш Instagram із готовим текстом. Відповідаємо з 9:00 до 20:30.</p></li>
        <li data-reveal style="--delay:.2s"><b>3</b><h3>Отримайте замовлення</h3><p>Надішлемо в будь-яке місто України. Або заберіть самі в магазині на Ринковій, 10.</p></li>
      </ol>
    </section>
  </div>

  <section class="feat feat--flip winter" id="winter">
    <div class="wrap feat__grid">
{{STAGE_WINTER}}
      <div class="feat__text">
        <p class="eyebrow">Winter season</p>
        <h2 class="h2" data-reveal>Хутро на <span class="u">зиму</span></h2>
        <p>Жилети з натурального хутра, шубка з кролика і тедді трьох кольорів. Ведіть світлом по фото, а приміряти приходьте на Ринкову, 10.</p>
        <ul class="pricelist">
          <li data-reveal><div><strong>Хутряні жилети</strong><small>натуральне хутро, кілька кольорів</small></div><em>за запитом</em><button class="btn btn--gold btn--sm" type="button" data-order="Хутряний жилет" data-price="">Замовити</button></li>
          <li data-reveal><div><strong>Шубка з кролика</strong><small>натуральне хутро, чорна</small></div><em>2480 грн</em><button class="btn btn--gold btn--sm" type="button" data-order="Шубка з кролика" data-price="2480 грн">Замовити</button></li>
          <li data-reveal><div><strong>Шуба тедді</strong><small><span class="sw" aria-hidden="true"><i style="background-image:var(--i-sw-black)"></i><i style="background-image:var(--i-sw-blue)"></i><i style="background-image:var(--i-sw-green)"></i></span>чорна, блакитна, зелена</small></div><em>1980 грн</em><button class="btn btn--gold btn--sm" type="button" data-order="Шуба тедді" data-price="1980 грн">Замовити</button></li>
        </ul>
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
          <a href="https://www.google.com/maps/search/?api=1&amp;query=%D0%9A%D0%BE%D0%BB%D0%BE%D0%BC%D0%B8%D1%8F%2C+%D0%B2%D1%83%D0%BB%D0%B8%D1%86%D1%8F+%D0%A0%D0%B8%D0%BD%D0%BA%D0%BE%D0%B2%D0%B0+10" target="_blank" rel="noopener">Маршрут ↗</a>
        </div>
        <div class="actions">
          <button class="btn btn--gold" type="button" data-order="">Замовити</button>
          <a class="btn btn--line" href="https://www.instagram.com/soho.boutique_/" target="_blank" rel="noopener">Instagram</a>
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

<div class="buybar" id="buybar"><button class="btn btn--gold" type="button" data-order="">Замовити</button></div>

<dialog class="order" id="order-dialog" aria-labelledby="order-title">
  <div class="order__head">
    <div><p class="eyebrow">Замовлення</p><h2 class="order__title" id="order-title">Що замовляємо?</h2><p class="order__price" id="order-price" hidden></p></div>
    <button class="order__close" type="button" id="order-close" aria-label="Закрити">×</button>
  </div>
  <form class="order__body" id="order-form" novalidate>
    <div class="field" id="f-item"><label for="o-item">Що вас цікавить</label><input id="o-item" type="text" placeholder="Наприклад: чорний тренч, корсет" autocomplete="off"></div>
    <fieldset class="sizes">
      <legend>Ваш розмір</legend>
      <label><input type="radio" name="size" id="o-size-42" value="42"><span>42</span></label>
      <label><input type="radio" name="size" id="o-size-44" value="44"><span>44</span></label>
      <label><input type="radio" name="size" id="o-size-46" value="46"><span>46</span></label>
      <label><input type="radio" name="size" id="o-size-48" value="48"><span>48</span></label>
      <label><input type="radio" name="size" id="o-size-50" value="50"><span>50</span></label>
      <label><input type="radio" name="size" id="o-size-52" value="52"><span>52</span></label>
      <label class="wide"><input type="radio" name="size" id="o-size-ask" value="" checked><span>Не знаю, підкажіть</span></label>
    </fieldset>
    <div>
      <p class="order__label">Ваше повідомлення</p>
      <p class="order__msg" id="order-msg"></p>
    </div>
    <a class="btn btn--gold" id="order-send" href="https://ig.me/m/soho.boutique_" target="_blank" rel="noopener">Написати в Instagram</a>
    <p class="order__hint" id="order-copied" role="status" hidden>Повідомлення скопійовано. Якщо поле в Instagram порожнє, вставте текст і надішліть.</p>
  </form>
</dialog>

<script>
(function () {
  var root = document.documentElement;
  var calm = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var fine = matchMedia('(hover: hover) and (pointer: fine)').matches;
  var $ = function (id) { return document.getElementById(id); };
  $('year').textContent = new Date().getFullYear();

  /* showpieces only animate while on screen */
  var seen = new WeakMap();
  var gate = 'IntersectionObserver' in window ? new IntersectionObserver(function (es) { es.forEach(function (e) { seen.set(e.target, e.isIntersecting); }); }, { threshold: 0.12 }) : null;
  function watch(el) { if (gate) gate.observe(el); else seen.set(el, true); }
  function live(el) { return seen.get(el) !== false && !document.hidden; }

  /* runway: looks that change like stories */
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

  /* lamp: the pointer lights a dark room */
  function initSpot(el) {
    var scene = el.querySelector('.spot__scene'), lit = scene.cloneNode(true), cv = el.querySelector('canvas'), ctx = cv.getContext('2d');
    var items = JSON.parse(el.getAttribute('data-items'));
    var nameEl = el.querySelector('[data-name]'), noteEl = el.querySelector('[data-note]'), buy = el.querySelector('.buy');
    scene.classList.add('dim'); scene.setAttribute('aria-hidden', 'true'); lit.classList.add('lit'); scene.after(lit);
    var W = 0, H = 0, x = .5, y = .35, tx = .5, ty = .35, userUntil = 0, motes = [], shown = -1, boxes = [];
    function size() {
      var d = Math.min(2, window.devicePixelRatio || 1); W = cv.clientWidth; H = cv.clientHeight;
      cv.width = Math.round(W * d); cv.height = Math.round(H * d); ctx.setTransform(d, 0, 0, d, 0, 0);
      boxes = [].map.call(lit.children, function (t) { return [t.offsetLeft, t.offsetTop, t.offsetLeft + t.offsetWidth, t.offsetTop + t.offsetHeight]; });
    }
    for (var i = 0; i < 90; i++) motes.push({ x: Math.random(), y: Math.random(), r: .5 + Math.random() * 1.6, s: .00025 + Math.random() * .0007, ph: Math.random() * 6.28, tw: 1 + Math.random() * 3 });
    function aim(e) { if (e.target.closest('.cap')) return; var r = lit.getBoundingClientRect(); tx = (e.clientX - r.left) / r.width; ty = (e.clientY - r.top) / r.height; userUntil = performance.now() + 3500; }
    el.addEventListener('pointermove', aim); el.addEventListener('pointerdown', aim);
    function label() {
      var px = x * W, py = y * H, hit = shown < 0 ? 0 : shown;
      for (var i = 0; i < boxes.length; i++) if (px >= boxes[i][0] && px <= boxes[i][2] && py >= boxes[i][1] && py <= boxes[i][3]) { hit = i; break; }
      if (hit === shown) return; shown = hit;
      var it = items[hit];
      nameEl.textContent = it.name; noteEl.textContent = it.note + (it.price ? ' · ' + it.price : '');
      buy.setAttribute('data-order', it.name); buy.setAttribute('data-price', it.price || '');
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

  [].forEach.call(document.querySelectorAll('[data-reels]'), initReels);
  [].forEach.call(document.querySelectorAll('[data-spot]'), initSpot);

  /* hero cards: each one keeps changing looks, wiped in by the gold stroke */
  [].forEach.call(document.querySelectorAll('.fan__frame[data-imgs]'), function (f, n) {
    var list = f.getAttribute('data-imgs').split(',').map(function (v) { return v.split('|'); });
    var cur = f.querySelector('i'), next = f.querySelector('i.next'), k = 0;
    function paint(el, it) { el.style.backgroundImage = 'var(--i-' + it[0] + ')'; el.style.backgroundPosition = it[1]; }
    function turn() {
      if (!live(f)) return;
      k = (k + 1) % list.length; paint(next, list[k]);
      f.classList.remove('go'); void f.offsetWidth; f.classList.add('go');
      setTimeout(function () { paint(cur, list[k]); f.classList.remove('go'); }, 1150);
    }
    watch(f);
    if (!calm) setTimeout(function () { turn(); setInterval(turn, 5400); }, 2600 + n * 1800);
  });

  /* festive gold snowfall over the first screen */
  (function () {
    var cv = $('snow'), box = $('hero'); if (!cv || calm) return;
    var ctx = cv.getContext('2d'), W = 0, H = 0, flakes = [], prev = 0;
    function make() {
      var kind = Math.random();
      return { x: Math.random(), y: Math.random(), r: kind > .9 ? 4 + Math.random() * 6 : .7 + Math.random() * 1.9, v: 14 + Math.random() * 30, sw: 6 + Math.random() * 18,
               ph: Math.random() * 6.28, a: kind > .9 ? .06 + Math.random() * .1 : .3 + Math.random() * .6, star: kind < .14, tw: 1.5 + Math.random() * 3 };
    }
    function size() {
      var d = Math.min(2, window.devicePixelRatio || 1); W = cv.clientWidth; H = cv.clientHeight;
      cv.width = Math.round(W * d); cv.height = Math.round(H * d); ctx.setTransform(d, 0, 0, d, 0, 0);
      var n = Math.min(120, Math.round(W * H / 8500)); flakes = []; for (var i = 0; i < n; i++) flakes.push(make());
    }
    function frame(now) {
      requestAnimationFrame(frame);
      var dt = Math.min(.05, (now - prev) / 1000); prev = now;
      if (!live(box)) return;
      var t = now / 1000; ctx.clearRect(0, 0, W, H);
      for (var i = 0; i < flakes.length; i++) {
        var f = flakes[i]; f.y += f.v * dt / H; if (f.y > 1.03) { f.y = -.03; f.x = Math.random(); }
        var x = f.x * W + Math.sin(t * .7 + f.ph) * f.sw, y = f.y * H, a = f.a * (f.star ? .45 + .55 * Math.sin(t * f.tw + f.ph) : 1);
        if (a <= .02) continue;
        ctx.fillStyle = ctx.strokeStyle = 'rgba(255,238,190,' + a.toFixed(3) + ')';
        if (f.star) { var q = f.r * 3.2; ctx.lineWidth = 1; ctx.beginPath(); ctx.moveTo(x - q, y); ctx.lineTo(x + q, y); ctx.moveTo(x, y - q); ctx.lineTo(x, y + q); ctx.stroke(); }
        ctx.beginPath(); ctx.arc(x, y, f.r, 0, 6.283); ctx.fill();
      }
    }
    watch(box); size(); window.addEventListener('resize', size); requestAnimationFrame(frame);
  })();

  /* scroll reveal: elements slide into place, nothing is ever hidden */
  if (!calm && 'IntersectionObserver' in window) {
    root.classList.add('js');
    var io = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } }); }, { rootMargin: '0px 0px -8% 0px', threshold: 0.08 });
    [].forEach.call(document.querySelectorAll('[data-reveal]'), function (n) { io.observe(n); });
  }

  /* the sticky order bar appears once the first screen is behind */
  var bar = $('buybar'), hero = $('hero');
  if ('IntersectionObserver' in window) new IntersectionObserver(function (es) { bar.classList.toggle('show', !es[0].isIntersecting); }, { threshold: 0.1 }).observe(hero);
  else bar.classList.add('show');

  /* ordering: pick a size, get a ready message, open Instagram Direct */
  var dlg = $('order-dialog'), form = $('order-form'), current = { item: '', price: '' };
  function message() {
    var item = current.item || $('o-item').value.trim();
    var size = (form.querySelector('input[name="size"]:checked') || {}).value;
    var text = 'Добрий день! ' + (item ? 'Хочу замовити: ' + item + (current.price ? ' (' + current.price + ')' : '') + '.' : 'Хочу зробити замовлення.');
    return text + (size ? ' Розмір: ' + size + '.' : ' Розмір підкажіть, будь ласка.');
  }
  function refresh() { $('order-msg').textContent = message(); $('order-copied').hidden = true; }
  function openOrder(item, price) {
    current = { item: item || '', price: price || '' };
    $('order-title').textContent = current.item || 'Що замовляємо?';
    $('order-price').textContent = current.price; $('order-price').hidden = !current.price;
    $('f-item').hidden = !!current.item;
    $('o-size-ask').checked = true;
    refresh();
    if (dlg.showModal) dlg.showModal(); else dlg.setAttribute('open', '');
  }
  document.addEventListener('click', function (e) {
    var b = e.target.closest('[data-order]');
    if (b) { e.preventDefault(); openOrder(b.getAttribute('data-order'), b.getAttribute('data-price')); }
  });
  form.addEventListener('input', refresh);
  form.addEventListener('submit', function (e) { e.preventDefault(); });
  $('order-close').addEventListener('click', function () { dlg.close(); });
  dlg.addEventListener('click', function (e) { if (e.target === dlg) dlg.close(); });
  $('order-send').addEventListener('click', function () {
    var text = message();
    this.href = 'https://ig.me/m/soho.boutique_?text=' + encodeURIComponent(text);
    var shown = function () { $('order-copied').hidden = false; };
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).then(shown, shown); else shown();
  });

  if (calm || !fine) return;
  var fan = $('fan');
  hero.addEventListener('pointermove', function (e) {
    var r = hero.getBoundingClientRect();
    fan.style.setProperty('--mx', ((e.clientX - r.left) / r.width - .5).toFixed(3));
    fan.style.setProperty('--my', ((e.clientY - r.top) / r.height - .5).toFixed(3));
  });
  hero.addEventListener('pointerleave', function () { fan.style.setProperty('--mx', 0); fan.style.setProperty('--my', 0); });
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

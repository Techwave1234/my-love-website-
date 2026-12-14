# Build prompt — "Ummu Rumman's 13th Tribute"

Copy everything below the line into an AI coding tool to build this site again, exactly.

---

## 1. Task

Build a single-page birthday tribute website for a girl named **Ummu Rumman**, who turns **13 on April 17**. It is a digital birthday card from her friends and family. She opens one link and gets a warm, elegant page with a countdown, a cake to blow out, a letter, a list of 13 things people love about her, and a wish wall where visitors can leave messages.

The tone is warm, sincere and **platonic**: family and friends who are proud of her. No romance, no flirting, no dating language, no games, no ads, no sign-in.

## 2. Deliverable and tech rules

- One file: `index.html`. Self-contained. All CSS inside one `<style>` tag. All JavaScript inside one inline `<script>` tag in an IIFE with `'use strict'`.
- No framework, no build step, no package manager, no images, no audio, no video. The cake, candles and flames are built from CSS and DOM elements.
- One external script only: `https://cdn.jsdelivr.net/npm/canvas-confetti@1.9.3/dist/confetti.browser.min.js` with `defer`.
- One external style only: Google Fonts — Cormorant Garamond (300, 400, 500, 600, italic 300–500) and Jost (300, 400, 500).
- Must work from a plain static host (Vercel, GitHub Pages) and also when the file is opened directly.
- **No audio element, no background music, no sound of any kind.**
- Keep the dev console clean (only an optional `favicon.ico` 404 is acceptable).

## 3. Design language

Elegant, editorial, restrained. Think a printed invitation card, not a party website.

**Palette (CSS custom properties on `:root`):**

- `--ivory:#FCF8F4`, `--ivory-2:#FFFDFB`, `--blush:#F7E8E5`
- `--wine:#7B2E45`, `--wine-deep:#5A2033`, `--rose:#B5737F`, `--rose-soft:#EBD5D6`
- `--gold:#B08A4F`, `--gold-line:rgba(176,138,79,.34)`, `--gold-faint:rgba(176,138,79,.16)`
- `--ink:#332530`, `--ink-soft:#5C4A53`, `--ink-muted:#8B7A81`
- `--line:rgba(101,43,60,.13)`, `--glass:rgba(255,255,255,.62)`, `--glass-strong:rgba(255,255,255,.8)`
- `--shadow:0 22px 50px -34px rgba(58,18,31,.45)`, `--shadow-lift:0 30px 60px -30px rgba(58,18,31,.38)`
- `--radius:16px`

**Type:**

- Headings: `"Cormorant Garamond", "Times New Roman", Georgia, serif`, weight 300–500, tight tracking. One word or name may be italic wine.
- Body and UI: `"Jost", system-ui, sans-serif`, weight 300, 16px, line-height 1.75.
- Small labels: uppercase, 0.6–0.76rem, letter-spacing 0.16em–0.36em.

**Background:** warm ivory gradient (`#FDFAF7` → `#F9EFEA` → `#FCF8F4`) with three or four very large, very soft blurred colour orbs (rose, peach, amber, blush) drifting slowly behind the content on an infinite alternate animation of 46–64 seconds. Orbs sit at low opacity behind everything and never take pointer events.

**Surfaces:**

- Cards: frosted white (`rgba(255,255,255,.62)`), 1px white border, 16px radius, gold hairline inner frame (`inset 0 0 0 1px`), soft wine-tinted shadow, `backdrop-filter: blur(16px) saturate(115%)`.
- Framed panels (modal, message box, countdown-today box): 2px radius, 5–6px white inner frame.
- Buttons: square-cut (2px radius), uppercase 0.76rem with 0.18em tracking, min-height 46px. Three variants: wine gradient (`btn-rose`), glass outline with gold hairline (`btn-outline`), champagne gold gradient (`btn-gold`). Small variant `btn-sm`. Hover lifts 2px; on touch screens (`hover:none`) no lift.
- Links styled as small uppercase text with a gold underline that is 1px and only appears on hover.

**Motion:** slow and soft — 0.25–0.45s ease transitions, candle flames flickering, drifting orbs. Honour `prefers-reduced-motion: reduce`: no smooth scroll, and all animations/transitions cut to 0.01ms.

## 4. Page structure and exact copy

Page title: `Ummu Rumman's 13th Tribute`.
Meta description: `A digital birthday card for Ummu Rumman, who turns 13 on April 17.`
`theme-color`: `#FCF8F4`.

### 4.1 Sticky header

Monogram circle `UR` in Cormorant, gold hairline border, plus the brand text `Ummu Rumman's 13th Tribute` and the small line `April 17 · one digital card`. Links: `Tribute`, `Cake`, `13 Things`, `Wishes` (anchors `#tribute`, `#cake`, `#things`, `#wishes`). On the right, one button: `Celebrate 🎉` (`data-celebrate`).

Header is sticky, translucent ivory, blurred, with a gold hairline bottom border.

### 4.2 Hero (`#top`)

- Small pill: `April 17 · A digital birthday card` with a gold dot.
- H1: `Happy 13th Birthday,` then the name on its own line in italic wine: `Ummu Rumman!`
- Under it, small gold caps: `Officially a Teenager!`
- Paragraph: `Thirteen years of laughter, questions, good food and big plans. This page is here to mark the day, keep the countdown and hold every wish that comes your way.`
- Countdown, four cells divided by gold hairlines (no boxes): `Days`, `Hours`, `Minutes`, `Seconds`, two-digit numbers in large Cormorant wine. Caption under it: `Counting down to April 17.`
- On April 17 itself the four cells are replaced by a framed box: kicker `April 17`, heading `Today is the Big Day!`, line `The wait is over — let the celebration begin.`, caption `April 17, 2026 · the day is here.`
- Buttons: `Celebrate! 🎉` (wine) and `Share this card` (outline).
- Fine print: `A card from friends and family · no gifts required, only good wishes`

### 4.3 Cake (`#cake`)

Eyebrow `Make a wish`; heading `Thirteen Candles, One Big Wish`; sub `Tap the cake or the button. All thirteen flames go out, the smoke rises, and the confetti does the rest.`

A CSS three-tier cake inside a frosted card: cream top tier with a gold speckle pattern, blush middle tier, deeper blush bottom tier, scalloped icing edges, a white plate, a champagne-gold plaque with `13`, a warm glow behind it. Thirteen striped candles above the top tier, each with a flickering flame (different heights, wax colours and animation delays). The whole cake is one button.

Below: gold button `Make a Wish & Blow Out the Candles`; note `Candles lit: 13 · one wish each, if you like`.

After the last flame, a framed message appears: **`Wish Made! Welcome to 13, Ummu Rumman!`**, then `Every candle is out. May this year bring you health, focus, faith and a lot of wins.`, then the link button `Relight candles`. The note becomes `All 13 candles are out. Wish sent.`

### 4.4 Tribute letter (`#tribute`)

Eyebrow `The tribute`; heading `A Letter for Your Thirteenth`; sub `Written the way a good birthday card should be: plain words, warm wishes, no fuss.`

Framed card with a huge ghosted `13` watermark bottom right. A large rose opening quote mark. Header row: `Dear Ummu Rumman,` (italic Cormorant wine) and the small gold date `April 17`. Four paragraphs in Cormorant, ~1.1–1.25rem, line-height 1.9, with a wine drop cap on the first paragraph. Exact text:

1. `Thirteen. You have been waiting for this number for a while, and now it is yours. Today you are officially a teenager, and we wanted to mark it properly — not with a card that ends up in a drawer, but with a page you can come back to whenever you like.`
2. `We wish you good health and steady energy. We wish you sharp focus in school, the kind that makes a hard topic finally click, and the patience to keep going when it does not. We wish you a year of strong faith that stays close and calm, and dreams big enough to make you a little nervous in the best way.`
3. `Thank you for the jokes, the questions, the way you help before anyone asks, and the way you make an ordinary room feel lighter. Those small habits are the real measure of a person, and you are already doing well on that test.`
4. `So enjoy the cake. Take the photos. Laugh until your cheeks hurt. This year is yours to fill with wins, and we will be here to cheer for every single one.`

Signature block: `With best wishes,` then bold serif `Your Friends & Family · April 17`.

### 4.5 13 things (`#things`)

Eyebrow `The list`; heading `13 Things That Make You Awesome`; sub `One for every year. Small, true things that we notice and hope you do too.`

Grid of 13 small cards, 3 per row on desktop, 272px minimum width, gold hairline frame. Each card: italic gold number `01`–`13`, one emoji, a serif heading, one sentence. Exact pairs:

1. 😂 **That laugh** — `You laugh with your whole face, and the room joins in. It is the fastest way to turn a normal day around.`
2. 🤝 **Kindness** — `You notice the person on the edge of the group and make room for them. That quiet habit says a lot about you.`
3. 📚 **Curiosity** — `You always ask the follow-up question. Books, facts, random wonders — you like to know how things work.`
4. 🕌 **Your faith** — `You keep it steady and sincere, in small daily ways. It gives you a calm centre, and it shows.`
5. 🧠 **Quick mind** — `You catch on fast and think on your feet. Teachers notice it, and so do we.`
6. 🍲 **Good food energy** — `You are first to help in the kitchen and first to say it needs more spice. Every meal is better with you at the table.`
7. 🌟 **Big dreams** — `You talk about the future like it is a place you are already going. Keep that map open.`
8. 🎨 **Your own ideas** — `Your drawings, notes and little projects carry your stamp. Nobody else makes them the way you do.`
9. 💪 **Your energy** — `You show up ready to move, help and try. It is contagious, in the best way.`
10. 👂 **Listening** — `People trust you with the small stuff. You listen properly, without rushing to answer.`
11. 📖 **Storytelling** — `You tell a story well: the details, the timing, the punchline. We always lean in.`
12. 🌱 **Patience** — `You keep going when something takes longer than you hoped. That is a real strength, and it will serve you.`
13. 🎂 **Being 13** — `Thirteen looks good on you. Your family and friends are proud to watch you grow.`

### 4.6 Wish wall (`#wishes`)

Eyebrow `The wish wall`; heading `Leave a Birthday Wish`; sub `Add a few kind words for Ummu Rumman. Your wish stays on this page and on this device, ready for her to read.`

Two columns (form left, list right; one column under 900px).

Form card: heading `Write your message`, hint `Keep it warm and simple. One or two sentences is plenty.`
- Label `Your name`, text input, maxlength 40, placeholder `e.g. Amina`, autocomplete name.
- Label `Your birthday message`, textarea, maxlength 280, min-height 130px, placeholder `Happy 13th, Ummu Rumman! Wishing you a year of…`.
- Under the textarea: `280 characters max` and a live counter `0 / 280` that turns gold above 240.
- Fields are underline-only (no box): transparent, 1px gold hairline bottom border, wine border on focus.
- Submit: `Post my wish 🎈`, full width.

List column: head `Wishes so far` and a count `0 wishes` / `1 wish` / `N wishes`. Cards scroll in a box (max-height 560px on desktop, open on mobile) and each shows the name in serif wine, a small uppercase date, then the message. A wish card has a solid gold left edge.

Storage: `localStorage` key `ummu-rumman-wishes-v1`. If nothing is stored, seed two wishes:

- `Amina` — `Happy 13th, Ummu Rumman! You make every family gathering brighter. Have the best year.` — `April 17`
- `Yusuf` — `Thirteen at last. Wishing you good grades, good food and a lot of laughs this year. Proud of you.` — `April 17`

Validation with toast messages: `Please add your name first.`, `Please write a short birthday message.`, `Please keep the message under 280 characters.` New wishes go to the top, trim and collapse spaces, save, re-render, reset the form and toast `Your wish is on the wall. 🎈`.

Empty state: dashed gold box with `No wishes yet. Be the first to leave one.`

### 4.7 Footer

Serif line `13 years of Ummu Rumman 🎉 · April 17`; gold caps `Made by the people who cheer for her`; outline button `One more round of confetti`.

### 4.8 Surprise modal

A centred dialog that opens when any `Celebrate` button is pressed. Backdrop is wine-tinted with blur. The card is ivory with a gold hairline frame and a white inner frame, and it is itself a click target that fires confetti. Contents: eyebrow `A small surprise`; heading `Surprise — Happy 13th Birthday, Ummu Rumman` (name in italic wine); small framed tag `Officially a teenager!`; paragraph `Thirteen years of you, and the best chapters are still ahead. Enjoy the cake, the wishes and the whole day.`; paragraph `Everyone here is proud of the person you are becoming.`; hint under a hairline `Tap this card for one more burst of confetti.`

Close button (`×`) top right. Close on backdrop click, on Escape, and return focus to the element that opened it. Lock body scroll while open.

### 4.9 Toast

One shared toast at the bottom centre, max width 420px, frosted ivory, gold hairline, small text, shown for 3.8 seconds.

## 5. Interactivity, precisely

- **Countdown:** target April 17 (month index 3, day 17). Use this year's date if it is still ahead, otherwise next year. Tick every second. Show the four cells normally; on April 17 show the celebration box instead. Caption text: `Counting down to <Month D, YYYY>.`
- **Cake:** tapping the cake or the wish button blows the candles out one after another, 55ms apart, each with three rising smoke puffs that remove themselves. Then the glow dims, the message appears, the wish button hides, the note changes, and confetti fires at the cake. `Relight candles` restores 13 flames and hides the message.
- **Celebrate:** three confetti bursts (centre, left, right) with a palette of pink, rose, amber, cream and white, `zIndex: 100`. If `canvas-confetti` is missing, do nothing and never throw.
- **Footer confetti:** one extra burst from the top of the screen.
- **Share:** use `navigator.share` when available with title `Ummu Rumman's 13th Tribute`, text `A little birthday card for Ummu Rumman, who turns 13 on April 17.` and the current URL without the hash. If sharing fails or is unsupported, copy the link (clipboard API, then a hidden textarea fallback) and toast `Link copied. Send it to someone who loves her.` If copying fails, toast `Could not copy the link. Please copy it from the address bar.`
- **Anchors:** smooth scroll with a scroll-margin so the sticky header never covers a heading.

## 6. Accessibility and quality

- Semantic landmarks: `header`, `main`, `section` with ids, `footer`, `article`, `form`.
- Visible `:focus-visible` ring in gold with an offset.
- Modal: `role="dialog"`, `aria-modal="true"`, `aria-labelledby`, `aria-hidden` toggling, `inert` when supported, focus trap on Tab, Escape to close, focus restored on close.
- Live regions: countdown, wish counter and wish count use `aria-live="polite"`; toast uses `role="status"`.
- Decorative elements are `aria-hidden="true"`. Buttons have text or `aria-label`.
- Targets of at least 40px, `touch-action: manipulation`, `viewport-fit=cover` with `env(safe-area-inset-*)` padding.
- No horizontal overflow at any width from 320px up.
- Add `@supports not (backdrop-filter...)` fallbacks with near-opaque backgrounds.

## 7. Responsive rules

- Content column `min(1080px, 100%)` with 28px side padding.
- ≤820px: header wraps to two rows (brand, then centred links on a hairline row); hero padding drops; sections 56px.
- ≤560px: body 15.5px, 18px padding, hide the small brand subtitle, stack hero buttons full width, smaller countdown numbers.
- ≤380px: 14px padding, 2.25rem hero heading, thinner candles.
- ≤700px height: tighter modal and hero.
- Wish wall collapses to one column at ≤900px with no inner scroll.

## 8. Do not add

No sound or music. No photos or image files. No sign-in, database, backend, forms that post to a server, admin area, analytics, tracking, cookies, dark mode, language switcher, extra pages, README or tests.

## 9. Acceptance checklist

1. One `index.html`, opens with no errors, no media requests.
2. Countdown ticks every second and shows the right number of days to the next April 17.
3. All 13 candles light, blow out in sequence with smoke, message appears, relight works.
4. Celebrate opens the modal and fires confetti; Escape and the × close it.
5. A wish can be added, appears at the top, survives a reload, and the counter updates.
6. No horizontal scrollbar at 320, 390, 768, 1280 and 1440 pixels wide.
7. Keyboard only: every control reachable, modal traps focus and closes on Escape.
8. Reduced motion: no drifting orbs, no smooth scroll, no flicker.
9. Zero audio elements and zero `audio` or `video` network requests.

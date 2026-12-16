# PLUMBERS — 2D Pipe Adventure

A complete, playable retro pixel-art platformer in a **single self-contained HTML file**.
No install, no build step, no network needed — just open the file in any modern desktop or
mobile browser.

https://plumbers-theta.vercel.app

## Run it

- Open `plumbers.html` in Chrome / Edge / Firefox / Safari (double-click it, or serve it from any web server).
- Works on desktop and mobile (portrait and landscape). On touch devices, on-screen
  LEFT / RIGHT / JUMP buttons and a pause button appear automatically.
- Restricted preview panes (sandboxed iframes) are supported: if browser storage is
  blocked there, the game still runs — high scores just reset when the tab closes.
  For full persistence, open the file in a normal browser tab. If a JavaScript error
  ever occurs, the game shows the message on screen instead of a black page.
- The game always scales to fill the available pane (it trusts the layout viewport,
  so it stays large even in previews that misreport `window.innerWidth`). If the
  pane itself is small, use the **⛶ button (bottom-right) or the F key** for
  fullscreen — in a normal browser tab the game can always go fullscreen.

## Controls

| Action | Keyboard | Touch |
| --- | --- | --- |
| Move | Arrow keys or A / D | LEFT / RIGHT buttons |
| Jump (hold for higher) | Space, W, Up or Z | JUMP button |
| Pause | Esc or P | PAUSE ( II ) button |
| Fullscreen | F | ⛶ button (bottom-right) |
| Confirm in menus | Enter or Space | tap the button |

## The game

You play the original PLUMBERS character (pixel-for-pixel from the official reference
image) in a world made of plumbing: pipes, pumps, pressure and steam.

- **5 levels**, each with its own environment, hazards and scoring objective:
  1. PIPE WORLD — learn the ropes among green pipe works
  2. WATER PRESSURE — water jets, currents, collapsing pipe bridges
  3. FIRE PIPES — flame vents, exploding pipes, timing runs
  4. UNDERGROUND SEWER — sludge canals, leaking pipes, moving pumps
  5. THE BIG PUMP — everything at once, ending at the giant valve
- **Collect repair tools** instead of coins: nuts & bolts (25), pipe fittings (40),
  adjustable wrenches (50), screwdrivers (75), pipe wrenches (100), hammers (100),
  toolboxes (250 + an extra life).
- **Ride the floating water pumps** — wooden-handled, bright red pump heads that work
  as moving platforms over pits and up shafts.
- **Scoring objective per level**: hit the TARGET to earn a +300 bonus; collect every
  tool for a "PERFECT FIX". Stars (up to 3) and best scores are saved per level.
- **Lives, Game Over and restart**: 3 lives; losing them all shows Game Over with a
  retry of the current level.
- **High score, unlocked levels and settings persist** in the browser (localStorage,
  with an in-memory fallback where storage is blocked).
- Sound effects and a chiptune loop are generated in-browser (toggle: SOUND ON/OFF).

## Using the official logo

The game currently draws a built-in "PLUMBERS" wordmark on the menu and victory
screens. When the official logo file is available, open `plumbers.html` in a text
editor, find the line near the top of the script:

```js
var LOGO_SRC = null; // <-- paste official logo data URI here
```

and replace `null` with a base64 data URI of the logo, e.g.
`'data:image/png;base64,....'`. It then replaces the wordmark on the menu and victory
screens automatically — no other changes needed.

## Adding more levels

Levels are data-driven: each entry in the `LEVELS` array defines a width and a `build`
function using simple helpers (`ground`, `pipeV`, `pipeH`, `row`, `put`, `rect`). See
the comments at the top of the level section for the full tile legend (pipes, broken /
leaking pipes, jets, flames, exploding pipes, currents, collapsing platforms, pumps,
items, start and goal markers). New levels automatically get a computed scoring target
and appear in the level-select screen once unlocked.

## Building from source

The `source/` folder contains the game split into readable parts; the shipped
`plumbers.html` is simply those parts concatenated in order. Rebuild it with:

```sh
./build.sh          # writes plumbers.html next to this README
```

Part order: `part1.html` (setup, scaling, font, audio, input) → `part2.html`
(character + art) → `part3a.html` (levels and engine) → `part3b.html` (level data) →
`part3c.html` (drawing) → `part4.html` (screens and main loop).

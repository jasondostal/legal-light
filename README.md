# Legal Light

Legal hunting and shooting hours across all 50 U.S. states on your phone: a countdown to legal
light, interactive zone and property maps, lock-screen and home-screen widgets, a Dynamic Island
Live Activity, and alerts at legal light and before close. The native version of
[ducktyping.dev/playground/shooting-hours](https://ducktyping.dev/playground/shooting-hours/).

Every state is computed the way its own fish & wildlife regulations define legal hours — using
local astronomical sunrise/sunset where the law uses the sun, or the state's own published
tables, meridian bands, reference-town offsets, and stricter-of-two rules where the state prints
a table (WI, ND, MI, PA, ID, ME, MT, NJ, NV, OR, SC, UT, VT, WA). Includes official waterfowl
and game zones, split time-zone boundaries, and state WMAs / federal refuges with earlier
closing times or special hunting days. Everything runs offline on the phone: no account, no
network, no tracking.

**Not the law.** Your state's current regulations, published tables, and refuge brochures govern.

## Layout

- `HoursCore/` — Swift package: the rule engine (a port of `ducktyping/public/shooting-hours-engine.js`
  and `shooting-hours-states.js`), bundled state rulebooks, printed tables, county outlines,
  official zone layers, property polygons, and parity tests.
- `App/` — SwiftUI app: countdown, interactive 50-state zone and property map, week table,
  settings (icons, alerts).
- `Widget/` — WidgetKit extension: home and lock-screen widgets, the hunt Live Activity.
- `Shared/` — the ducktyping.dev theme, fonts, and the Live Activity model (compiled into both).
- `docs/research/` — per-state regulatory citations and source notes for all 50 states.
- `tools/gen-data.mjs` — regenerates bundled state data and Swift parity fixtures from the
  `ducktyping` repo.
- `tools/gen-icons.py` — the pixel-art app icons (`uv run --with pillow tools/gen-icons.py`).

## How the hunt Live Activity changes phase without a server

An app-started Live Activity can't change itself once the app is in the background, and the
`staleDate` redraw doesn't happen on a real phone. iOS 26 can schedule an activity to *start*
later, so a hunt is a chain: a lead-in counting to legal light, a "closes in" activity scheduled
to start at legal light (with its alert), and on long days a third one before the 8-hour cap.

## Build

```sh
xcodegen generate                       # after adding files
(cd HoursCore && swift test)            # parity gate: 500k+ hours/site/shape cases vs the JS engine
xcodebuild -project ShootingHours.xcodeproj -scheme ShootingHours \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro Max' \
  -derivedDataPath DerivedData-sim build CODE_SIGNING_ALLOWED=NO
```

Debug launch arguments: `-gallery` (every widget family and the Live Activity, live),
`-place "ST:Town"`, `-rules <id>`, `-now <ISO8601>`, `-scroll daybar|map|week`, `-settings`.
Settings → Debug → "Test the flip" runs a 45-second hunt chain.

MIT licensed; see NOTICE.md for data and fonts.

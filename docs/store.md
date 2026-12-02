# App Store listing: Legal Light

**1.1 (five states) in preparation 2026-12-01.** Listing below is 1.1's.

**1.0 (7) resubmitted 2026-11-09** (reviewSubmission 7c28922b-…) after pulling 1.0 (5): the map's zoom/center/whole-state buttons never worked (tap gestures swallowed them), found in the field; 7 also follows spot changes, faster map, 44pt gear, running-hunt label, fresh screenshots. Earlier: **1.0 (5) submitted 2026-11-08 ~16:05 CST** (reviewSubmission db25d737-…). Builds 1–4 were
superseded: 2 narrower island timer, 3 icon+ring island and CFBundleName, 4 in-app header, 5 iPhone-only
(4 declared iPad, which demanded iPad screenshots). Blockers met on the first submit: contentRightsDeclaration
(USES_THIRD_PARTY_CONTENT) and App Privacy must be *published*, not just saved.

Record created 2026-11-08 by Jason as **Legal Light: WI Shooting Hours** (ASC app id 6832333458,
SKU `legal-light`, bundle id `dev.ducktyping.shootinghours`). `tools/asc/listing.py` pushes the
fields below through the API; App Privacy and pricing/availability are noted where they need the web UI.

## Name and subtitle (30 characters each)

- Name: `Legal Light: Shooting Hours` (27). 1.0 was `Legal Light: WI Shooting Hours`; 1.1 covers five
  states, so the state moves out of the name and into the subtitle and keywords.
- Subtitle: `Hunting hours WI MN ND IL MI` (28)

## What's New (1.1)

Five states. Legal Light now covers Minnesota, North Dakota, Illinois and Michigan as well as Wisconsin, each the way its own regulations define legal hours. The state follows your spot, and each state remembers what you hunt there.

• Every Wisconsin rule: pheasant (9 a.m. on the opener), coyote, fox and raccoon (no hours), and the DNR properties with their own closes (pheasant noon areas, Mead, Zeloski)
• Illinois DNR sites where waterfowl hunting ends early (1 p.m., noon or 3:30 p.m.): 64 of them, from the state's rule
• Michigan places with their own early closes (Allegan's Ottawa Marsh, Muskegon wastewater, Shiawassee NWR, Sterling, Pontiac Lake, Ionia), Isle Royale closed, and North Dakota's waterfowl rest areas
• Those properties are on the map, hatched; stand on one and its rule shows under the countdown
• Michigan spring turkey (closes half an hour before sunset) and the spring light goose seasons in Minnesota and North Dakota
• North Dakota: NDGF's printed Bismarck table plus your distance west, the 2 p.m. goose and crane closes, and noon deer openers
• Michigan: the DNR's printed Zone A tables plus your zone, shown in Eastern time
• Minnesota and Illinois: sunrise and sunset at your spot
• Widgets can follow any game in any state: waterfowl, geese, deer, small game, pheasant, turkey, teal
• A sources list for each state's rules

## Promotional text (170; changeable without review)

Legal light on your lock screen in Wisconsin, Minnesota, North Dakota, Illinois and Michigan: each state's own rules and tables, alerts and a Dynamic Island countdown.

## Description (4000)

How long until legal light? Legal Light counts down to shooting hours for the spot you're standing on, in Wisconsin, Minnesota, North Dakota, Illinois and Michigan, and puts the countdown on your lock screen, your home screen and the Dynamic Island.

Built in a duck boat before dawn, for the moment you want to know whether it's legal yet and the regulations PDF is the last thing you want to dig up.

THE COUNTDOWN
• A big countdown to legal light, then to close
• The state follows your spot, and each state has its own rule sets: waterfowl, geese, early teal, deer, bear, small game, upland, pheasant, turkey, and the animals with no hours at all
• Openers, 2 p.m. closes and other day-specific rules show up on the day they apply, with the reason
• Your county and zone, with warnings near a zone line
• State properties with their own hours, drawn on the map: Wisconsin's pheasant noon areas, Mead and Zeloski; 64 Illinois DNR sites where waterfowl hunting ends at 1 p.m., noon or 3:30 p.m.; Michigan's early-close areas; North Dakota's waterfowl rest areas. On one, its rule shows under the countdown
• Use your location, pick a town, or tap the map

EACH STATE'S OWN RULES
Legal hours aren't simply the sunrise at your spot, and every state does it differently. Legal Light follows each one:
• Wisconsin: the DNR's published 2026 tables (one reference town per area, plus 4 minutes per degree of longitude west of 88° W). For years without a table it computes them the same way and says so.
• Michigan: the DNR's printed Zone A tables plus 6 minutes per zone, in Eastern time (Central in the four western UP counties)
• North Dakota: NDGF's printed Bismarck sunrise and sunset, plus a minute for every 12.5 miles west, in Central time statewide
• Minnesota and Illinois: sunrise and sunset at your exact spot, as their regulations say
Every state's screen links the regulations it reads from.

ON YOUR LOCK SCREEN
• Lock screen widgets: a live countdown, the next opening or closing time, and an inline line above the clock
• Home screen widgets, small and medium, with the week ahead
• Each widget picks its own game: put a deer countdown next to a duck one
• Start a hunt countdown and it rides in the Dynamic Island and on the lock screen, switching from "legal light in" to "closes in" by itself at legal light

ALERTS
• A ping at legal light
• A heads-up 5, 10, 15 or 30 minutes before close
• Scheduled on the phone two weeks ahead, so they fire with no signal, and they get through Focus

THE ZONE MAP
• All five states, with each state's zones: Wisconsin's hours zones and duck zones, North Dakota's units, Michigan's hours and waterfowl zones
• State properties with their own hours, hatched, with their rule a tap away
• Pinch to zoom, tap anywhere to read its zones and use it as your spot

AND
• Any week's open and close times, with a date picker
• Today at a glance: night, twilight, legal light and sunrise on one bar
• Sun and moon at your exact spot
• Pixel-art app icons: first light, mallard, teal, whitetail, fox squirrel or tom turkey, or let the icon follow what you're hunting

PRIVATE, OFFLINE
No account, no ads, no tracking, no analytics. Legal Light makes no network requests at all: everything is computed on your phone, and your location never leaves it. Open source on GitHub.

NOT THE LAW
Each state's regulations govern. Check the season dates and rules before you hunt, and allow yourself a margin.

## Keywords (100, comma-separated; don't repeat name/subtitle words)

`waterfowl,duck,goose,deer,turkey,pheasant,teal,Wisconsin,Minnesota,Michigan,Illinois,North Dakota`

## URLs

- Support: https://ducktyping.dev/legal-light/
- Marketing: https://ducktyping.dev/legal-light/
- Privacy policy: https://ducktyping.dev/legal-light/privacy/

## Category, rating, price

- Primary category: Sports; secondary: Utilities
- Age rating: "None" / No throughout → 4+ (no depictions of weapons: the app is a clock for regulated hours)
- Price: Free. Availability: United States (the app is five states' regulations).
- Copyright: `2026 Jason Dostal`

## App Privacy (web UI only; the API can't set it)

"Do you or your third-party partners collect data from this app?" → **No** → "Data Not Collected".
Legal Light makes no network requests at all; location is used on device only.

## Export compliance

`ITSAppUsesNonExemptEncryption = NO` in the Info.plist.

## Review notes

Legal Light needs no login and makes no network requests. It shows legal hunting hours for
Wisconsin, Minnesota, North Dakota, Illinois and Michigan, from each state's regulations and
published tables (sources are linked at the bottom of the main screen). The state follows the
spot. Location is optional: without it the app shows Stevens Point, WI; tap the location button
(top right) to pick a town in any of the five states (the state buttons switch the list), or tap
the map ("Use this spot").

New in 1.1: the four other states, and every Wisconsin rule. To see them quickly, tap the
orange "Wisconsin shooting hours" line under the title and pick a state (it jumps to that
state's home town); the HUNTING row picks the game. Michigan times are shown in Eastern time,
as the Michigan DNR prints them.

Widgets: add "Legal Light" from the home or lock screen widget gallery; each widget can be set to
a kind of game (long-press → Edit Widget).

Live Activity: tap "Start hunt countdown" under the countdown. It shows a countdown to legal light
in the Dynamic Island and on the lock screen. At legal light a second, scheduled Live Activity
(iOS 26 scheduled start) takes over with a countdown to close and an alert. Started during legal
hours, it begins with the countdown to close.

Alerts (gear → Alerts) are local notifications at legal light and before close. Settings also has
selectable alternate app icons.

## Screenshots (6.9", 1320 × 2868)

`tools/store-shots.sh` writes `tools/shots/store/`: 01 deer opener countdown, 02 duck-zone map,
03 hours-zone map, 04 the week, 05 icons and alerts. Plus a real lock screen (widgets + Live
Activity) from Jason's phone, resized to 1320 × 2868.

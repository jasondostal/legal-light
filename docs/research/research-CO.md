# Colorado: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations) is marked "derived" and is never VERIFIED on its own. An earlier, unfinished run left downloads in the sources folder; I re-fetched every file below from its live URL in this session (hashes or text compared) and trusted nothing from that run.

## Sources and how they were read

All files are saved under `shooting-hours-sources/CO/` and were read with `pdftotext -layout`. Page numbers are **PDF page numbers** unless marked "printed".

**Legal hierarchy, VERIFIED.** The legal text is the Colorado Parks and Wildlife Commission's regulations, 2 CCR 406-x, as filed with the Secretary of State (SOS). Every CPW brochure says it is not the law, e.g. [SGW] PDF p. 26: "This brochure is not a legal notice nor a complete collection of hunting regulations and laws." [TURKEY] PDF p. 18, [BG] and [LION] carry the same notice.

**Two editions of the regulations exist right now, VERIFIED.** CPW's website serves chapters W-0, W-2, W-3 and P-1 dated "11/04/2026" whose closing statement reads, e.g. W-3 (web): "THESE REGULATIONS SHALL BECOME EFFECTIVE JANUARY 1, 2027" (W-0 web: "EFFECTIVE APRIL 1, 2027"). The versions **in force on 2026-12-06** are the SOS filings below (SOS rule-info pages list no later effective date). I cite the SOS text as the law and the web text only for rules adopted but not yet effective. The hours rules (W-2 #202, W-3 #302, W-5 #501) read the same in both (compared).

| Key | Document | File -> URL | Edition check |
|---|---|---|---|
| [CCR0] | 2 CCR 406-0, Ch. W-0 General Provisions | `ccr-2-406-0-eff-2026-07-01.pdf` -> https://www.sos.state.co.us/CCR/GenerateRulePdf.do?ruleVersionId=12599&fileName=2%20CCR%20406-0 | SOS rule-info: "07/01/2026 (PDF) Permanent Rule 05/06/2026 06/10/2026 2026-00143", top row |
| [CCR2] | 2 CCR 406-2, Ch. W-2 Big Game | `ccr-2-406-2-eff-2026-07-01.pdf` -> ...ruleVersionId=12605&fileName=2%20CCR%20406-2 | eff 07/01/2026, top row |
| [CCR3] | 2 CCR 406-3, Ch. W-3 Furbearers and Small Game | `ccr-2-406-3-eff-2026-09-01.pdf` -> ...ruleVersionId=12661&fileName=2%20CCR%20406-3 | eff 09/01/2026, top row |
| [CCR5] | 2 CCR 406-5, Ch. W-5 Migratory Birds | `ccr-2-406-5-eff-2026-05-01.pdf` -> ...ruleVersionId=12518&fileName=2%20CCR%20406-5 | eff 05/01/2026, top row; season dates identical to CPW's web W-5 (dated 03/04/2026, "EFFECTIVE MAY 1, 2026") |
| [CCR9] | 2 CCR 406-9, Ch. W-9 Wildlife Properties | `ccr-2-406-9-eff-2026-09-01.pdf` -> ...ruleVersionId=12660&fileName=2%20CCR%20406-9 | eff 09/01/2026, top row |
| [SOS] | SOS rule-info pages | `sos-ccr-ruleinfo-{2127,2129,2130,2131,2132,2135}.html` -> https://www.sos.state.co.us/CCR/DisplayRule.do?action=ruleinfo&ruleId=2127&deptID=13&agencyID=134 (ruleId 2127=406-0, 2129=406-2, 2130=406-3, 2131=406-5, 2132=406-6, 2135=406-9) | fetched 2026-12-06 |
| [W0w] [W2w] [W3w] [W5w] [W6w] [W9w] [P1w] | CPW web chapters W-0, W-2, W-3, W-5, W-6, W-9, P-1 | `ch-w00-general-provisions.pdf` -> https://cpw.widen.net/s/zvhkgggcgh/chapter-w-0---general-provisions ; `ch-w02-big-game.pdf` -> https://cpw.widen.net/s/s97gq9wqrf/chapter-w-2---big-game-regulations ; `ch-w03-furbearers-small-game.pdf` -> https://cpw.widen.net/s/kmpdszcx6j/ch03 ; `ch-w05-migratory-birds.pdf` -> https://cpw.widen.net/s/dlkb8mwlm6/ch05 ; `ch-w06-raptors.pdf` -> https://cpw.widen.net/s/g6lhwfqjpv/chapter-w-6---raptors ; `ch-w09-wildlife-properties.pdf` -> https://cpw.widen.net/s/lslsz2gqlj/chapter-w-9---wildlife-properties ; `ch-p01-parks-outdoor-recreation-lands.pdf` -> https://cpw.widen.net/s/8dxfnw9vgl/chapter-p-1---parks-and-outdoor-recreation-lands | linked from https://cpw.state.co.us/rules-and-regulations (`cpw-rules-and-regulations-page.html`). Header dates: W-0/W-2/W-3/P-1 "11/04/2026" (effective 1/1/2027 or 4/1/2027), W-5 "03/04/2026", W-6 "07/17/2025", W-9 "07/16/2026" (eff 9/1/2026) |
| [SGW] | *2026 Colorado Small Game & Waterfowl* brochure | `brochure-small-game-waterfowl.pdf` -> https://cpw.widen.net/s/bklvf2bjmw/colorado-small-game--waterfowl-brochure | PDF Title "2026 Colorado Small Game & Waterfowl Brochure", created 2026-07-31; table headed "2026–2027 Sunrise/Sunset Table (Denver)", Sept. 2026–Mar. 2027 |
| [BG] | *2026 Colorado Big Game* brochure | `brochure-big-game-2026.pdf` -> https://cpw.widen.net/s/5wvx7rggrd/colorado-big-game-hunting-brochure | Title "2026 Big Game Web Brochure", created 2026-05-27; 106,753,049 bytes = live Content-Length, live Last-Modified 2026-05-27 (file from the earlier run kept on that match, not re-downloaded) |
| [TURKEY] | *2026 Colorado Turkey* brochure | `brochure-turkey.pdf` -> https://cpw.widen.net/s/cnnjzm8x85/colorado-turkey-hunting-brochure (also what cpw.state.co.us/turkey-brochure resolves to) | created 2025-12-04; covers spring and fall **2026**. The CPW turkey page (`cpw-turkey-hunting-page.html`, https://cpw.state.co.us/activities/hunting/turkey-hunting) still links "2026 Turkey Brochure" |
| [LION] | *2026–2027 Colorado Mountain Lion* brochure | `brochure-mountain-lion.pdf` -> https://cpw.widen.net/s/jtlhggpqnv/colorado-mountain-lion-hunting-brochure | "Season Dates: Nov. 23, 2026–March 31, 2027" |
| [SCHED] | *CPW 2027 Regulatory Schedule* | `cpw-regulatory-schedule.pdf` -> https://cpw.widen.net/s/hv8jnwptml/cpw-regulatory-schedule | created 2026-05-26 |
| [CRS] | C.R.S. Title 33, 2024 printout | `crs2024-title-33.pdf` -> https://content.leg.colorado.gov/sites/default/files/images/olls/crs2024-title-33.pdf | latest at that path; crs2025/crs2026 return 404. Amendments after 2024 **UNVERIFIED** |
| [CFR49] | 49 CFR part 71 | `ecfr-49cfr71-2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 | point-in-time 2026-12-03 |
| [CFR50] | 50 CFR 32.25 (Colorado refuges) | `ecfr-50cfr32.25-2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.25 | last amended "91 FR 56317, Sept. 1, 2026" |
| [GIS] | CPWAdminData FeatureServer | `gis-cpwadmindata-service.json`, `gis-cpwadmindata-layer5.json`, `gis-layer5-query-sites.json` -> https://services5.arcgis.com/ttNGmDvKQA7oeDQ3/arcgis/rest/services/CPWAdminData/FeatureServer | AGOL item 168fccb0583f42f1afe57de6c9ce846d, owner a CPW account |
| [PAGES] | CPW web pages | `cpw-waterfowl-hunting-page.html` -> https://cpw.state.co.us/activities/hunting/waterfowl-hunting ; `cpw-russell-lakes-swa-page.html` -> https://cpw.state.co.us/state-wildlife-areas/russell-lakes-swa | fetched 2026-12-06 |

Also in the folder but not relied on: `brochure-recreation-lands.pdf` (2026 State Recreation Lands brochure), `ecfr-50cfr20.133-2026-12-03.xml`.

---

## 1. How Colorado turns the sun into legal time

**Short answer: the regulations say bare "sunrise"/"sunset", undefined. The brochures print a Denver table with a short list of town corrections and call it a reference; three of the four brochures tell hunters to look up sunrise and sunset for their own location. Model: local sun at the hunter's spot. Confidence: high.**

- **VERIFIED: the rules use bare "sunrise"/"sunset".** [CCR2] #202, PDF p. 3: "Big game may be taken from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." [CCR3] #302.A, p. 3: "Small Game - from one-half (1/2) hour before sunrise to sunset." [CCR5] #501.A, p. 2: "One-half (1/2) hour before sunrise to sunset, except as otherwise provided in this chapter."
- **VERIFIED (absence): no definition, table, reference city or twilight rule in the law.** I searched [CCR0], [CCR2], [CCR3], [CCR5] text for "sunrise", "sunset", "twilight", "daylight saving", "Mountain Standard". [CCR2] has 2 sun mentions (#202 only), [CCR3] 3 (#302 only), [CCR5] 3 (#501, #516 light goose, a Sweitzer Lake reservation clause); [CCR0] mentions "legal sunset" only in a shed-antler rule and sun-based access limits for Walk-In Access (#023). No "twilight" anywhere. The statute defines only "Hours": [CRS] 33-1-102(25): "'Hours' means the designated period of the day or night when wildlife may be hunted or taken lawfully."
- **VERIFIED: the brochures print a Denver table plus town corrections, as a reference.** [SGW] PDF p. 8 (printed p. 4): "2026–2027 Sunrise/Sunset Table (Denver)", "Source: www.usno.navy.mil", and "Time adjustment for other Colorado cities ... These are approximate; use only as a reference. Consult a state map for more details." (Alamosa +3, Buena Vista +5, Burlington −10, Craig +9, Durango +11, Fort Morgan −4, Gr. Junction +13, Gunnison +7, La Junta −6, Lamar −9, Sterling −6, Walden +5). [BG] PDF p. 23: same table and towns, "For use only as a general reference." **DISPUTED: see 11.2**
- **VERIFIED: three brochures send hunters to local times.** [BG] PDF p. 23: "Legal hunting hours for big game are one-half hour before sunrise to one-half hour after sunset, unless specifically restricted. Go to gml.noaa.gov/grad/solcalc to pinpoint the sunrise/sunset time for your hunting location." [TURKEY] PDF p. 7 and [LION] PDF p. 7 say the same. [SGW] has no such pointer (searched "noaa", "solcalc").
- **VERIFIED: the printed tables have errors.** [BG] p. 23 Nov. 1 row reads "6:29 5:58" (sunrise already on standard time, sunset still on daylight time); [SGW] p. 8 marks "DST end" on the Nov. 2 row, though DST ended Sunday Nov. 1, 2026 (derived from the calendar). **DISPUTED: see 11.1** [TURKEY] p. 7 May 22 sunrise "5:30" between 5:40 and 5:39. These support treating the tables as a reference only.
- **Derived (my NOAA-approximation arithmetic; town coordinates from memory, UNVERIFIED): Denver table + town correction vs local sun.** My Denver times match the printed table (Dec. 21: 7:17/4:38 both). Near the equinoxes the town corrections are within about 1–2 minutes of local sun. Near the winter solstice they drift because they ignore latitude: Durango (+11) would open about 7 minutes later and close about 8 minutes earlier than local sun (stricter); Craig (+9) would open about 4 minutes **earlier** than local sunrise − 30 (looser). Local sun across the state spans about 20 minutes at sunrise and 37 minutes at sunset on Dec. 21 (Julesburg vs Cortez). **DISPUTED: see 11.3**
- **Recommendation:** `method: 'local'`. Both the law (bare "sunrise") and CPW's own guidance (NOAA calculator "for your hunting location") point to local sun; the table is labelled approximate. No guide-vs-law conflict on the hours themselves.

## 2. Time zones

- **VERIFIED: all of Colorado is Mountain time.** [CFR49] §71.8: "The fourth zone, the mountain standard time zone, includes that part of the United States that is west of the boundary line between the central and mountain standard time zones described in § 71.7 and east of the boundary line between the mountain and Pacific standard time zones described in § 71.9." §71.7(d) "Kansas-Colorado" runs the Central/Mountain line through western Kansas counties and "southerly along the Kansas Colorado boundary"; §71.9 names Montana, Idaho, Oregon, Nevada, Arizona and other western states, not Colorado (searched "Colorado": 7 hits, all in §71.7(d)-(e) and a railway exemption). No Colorado county is split or on another clock.
- **VERIFIED (absence): no Colorado place is placed on a different clock by wildlife rule.** Searched [CCR0], [CCR3], [CCR5], [CCR9] for "central time", "central standard", "pacific time", "pacific standard", "time zone", "mountain standard", "mountain daylight": no hits. The only clock named is Mountain, twice in [CCR3] (turkey application deadlines, "no later than 8:00 PM Mountain Time").
- **VERIFIED (from the official tables): Colorado observes daylight saving time.** [SGW] p. 8: "Sept. (DST)*", "Oct. (DST)*", "DST start" in the Mar. 14, 2027 row; "DST=(Daylight saving time)". The state DST statute was not opened (**UNVERIFIED** citation).
- **VERIFIED: the only fixed clock time that bounds hunting is Russell Lakes SWA's "1:00 p.m."** ([CCR9], section 6), on the Mountain clock by default. **DISPUTED: see 11.4** Sweitzer Lake's 5 a.m./12 p.m./1 p.m. reservation times do not bound hunting.
- **UNVERIFIED: tribal land.** The Southern Ute and Ute Mountain Ute reservations (southwest Colorado) keep Mountain time like the rest of the state, but hunting there is under tribal law, which was not researched. Searched [CCR0] and [SGW] for "Ute", "tribal", "Brunot": nothing.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, coots, mergansers, geese (regular seasons, youth/veteran days) | 30 min before sunrise | sunset | **VERIFIED** [CCR5] #501.A p. 2 (quoted §1); #500.B "'Migratory game birds' means sora, Virginia rail, sandhill crane, Wilson's snipe, mourning dove, white-winged dove, band-tailed pigeon, crows, ducks, coots, and geese." [SGW] p. 8: "Legal times to hunt small game and/or waterfowl are one-half hour before sunrise to sunset." |
| September teal (Lake and Chaffee counties and east of I-25) | 30 min before sunrise | sunset | **VERIFIED** [CCR5] #514 (dates only) falls under #501. **VERIFIED absence**: no sunrise-only teal rule (searched [CCR5] for "sunrise": three hits, none in #514). **DISPUTED: see 11.5** |
| Early Canada goose (west of the Divide) | 30 min before sunrise | sunset | **VERIFIED** [CCR5] #515 (dates only) under #501. |
| Light goose conservation order (east of I-25) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [CCR5] #516.A.4.b, p. 23: "Hunting of light geese is allowed from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." [SGW] p. 8 same. |
| Sandhill crane, sora and Virginia rail, snipe, mourning and white-winged dove, band-tailed pigeon | 30 min before sunrise | sunset | **VERIFIED** [CCR5] #501 + #500.B. **VERIFIED absence: no dove noon or late opener**: searched [CCR5] for "noon", "12:00", "1:00", "p.m."/"pm": only reservation rules (Sweitzer Lake, #504) appear. |
| Crow | 30 min before sunrise | sunset | **VERIFIED** [CCR5] #510 p. 15 (season) + #500.B (crow is a migratory game bird) + #501. |
| Falconry, migratory birds | as above | | **VERIFIED** [CCR5] #518.A.1.a, p. 24: "General hunting regulations prescribed in this chapter, including seasons and hunting hours, apply to falconry." |
| Falconry, small game | as small game | | **VERIFIED by structure**: [CCR3] #302.A applies to "Small Game" with no method exception; [W6w] (Ch. W-6, eff. 9/1/2025, matching SOS 406-6 eff 09/01/2025) has no hunting hours (searched "sunrise", "sunset", "hours"). |
| Deer, elk, pronghorn, moose, bighorn sheep, mountain goat, black bear, mountain lion | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CCR2] #202 p. 3 (quoted §1); [CRS] 33-1-102(2) "'Big game' means elk, white-tailed deer, mule deer, moose, rocky mountain bighorn sheep, desert bighorn sheep, rocky mountain goat, pronghorn antelope, black bear, mountain lion ..." [BG] p. 23; [LION] p. 7: "Legal hunting hours for mountain lion are one-half hour before sunrise to one half-hour after sunset." **VERIFIED absence** of any other big-game hours or clock times in [CCR2] (searched sun words, "noon", "a.m./p.m.", "night"). **DISPUTED: see 11.8** |
| Turkey, spring and fall (incl. late private-land season) | 30 min before sunrise | **sunset** | **VERIFIED** turkey is small game: [CCR3] #300.D.1 "Game birds, including ... Greater prairie-chicken and wild turkey"; #302.A.1 small game hours. [TURKEY] p. 7: "Legal hunting hours for turkey are one-half hour before sunrise to sunset." No noon close in spring (absence searched in [CCR3] and [TURKEY]: no "noon", "1 p.m."). **DISPUTED: see 11.6** |
| Upland birds (dusky grouse, ptarmigan, sage-grouse, sharp-tailed grouse, chukar, pheasant, quail, prairie-chicken) | 30 min before sunrise | sunset | **VERIFIED** [CCR3] #300.D.1 + #302.A.1, p. 3. |
| Small game mammals (cottontail, hares, jackrabbits, fox/pine/Abert's squirrel, marmot) | 30 min before sunrise | sunset | **VERIFIED** [CCR3] #300.D.2 + #302.A.1. |
| "Other small game": prairie dogs, Wyoming ground squirrel, prairie rattlesnake, snapping turtle | 30 min before sunrise | sunset | **VERIFIED** they are small game ([CCR3] #300.D.3) and #302.A.1 names "Small Game" without exception. That the hours bind prairie-dog shooting is my plain reading (**UNVERIFIED** as CPW practice; open question 6). |
| Furbearers by hunting (badger, foxes, skunks, beaver, bobcat, coyote, raccoon, mink, marten, weasels, opossum, ringtail, muskrat) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [CCR3] #302.A.2, p. 3: "Furbearers - from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset. Additionally; beaver, bobcat, coyote, gray fox, raccoon, red fox, striped skunk, and swift fox may be hunted at night in accordance with Regulation #'s 303(E)(7) and (E)(8)." |
| Night hunting of those 8 furbearers | any hour at night, with conditions | | **VERIFIED** [CCR3] #303.E.7, p. 7: "Artificial light (private land) may be used at night ... on private land with written permission of the landowner"; #303.E.8: on public land "by permit only", and "No permit will be valid during any deer, elk or pronghorn rifle season or during the 24-hour period prior to the opening weekend; nor during the opening weekend of any grouse, pheasant, quail, turkey, or waterfowl season in those areas where such seasons are in progress." Described in text, not modelled (standing ruling). |
| Trapping | day or night | | **VERIFIED** [CCR3] #302.B.1: "Small game, except game birds; game reptiles, and furbearers - day or night." Out of scope. |
| Terrestrial invasive species (Eurasian collared-dove, European starling, house sparrow, feral hog) | **no hours**, year-round, night allowed | | **VERIFIED** [CCR0] #002.M.2, p. 14: "Terrestrial invasive species may be taken year-round in any number by any method allowed for the take of big or small game. In addition, terrestrial invasive species may be taken at night with the use of artificial light and night vision equipment." [SGW] p. 4 repeats it. **DISPUTED: see 11.7** |

Night-vision note, **VERIFIED**: [CRS] 33-6-127(2)(a) makes it unlawful "to utilize electronic night vision equipment, electronically enhanced light-gathering optics, or thermal imaging devices as an aid in hunting or taking wildlife outside legal hunting hours according to commission rules", "Unless otherwise provided by commission rule". The only commission rule I found allowing night vision is the invasive-species rule (searched [CCR0], [CCR2], [CCR3] for "thermal", "night vision").

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: light goose conservation order, Feb. 15 – Apr. 30, 2027, east of I-25 only: close 30 min after sunset** ([CCR5] #516). The only date-scoped hours change in the migratory rules.
- **VERIFIED (absence): no opening-day late start, noon opener, early close, Sunday or weekday closure statewide**, for any species. Searched [CCR2], [CCR3], [CCR5] for "noon", clock times, "Sunday", "Saturday", "weekday": weekday and clock rules appear only on named properties (section 6). **DISPUTED: see 11.9**
- **VERIFIED: youth/veteran waterfowl days use the ordinary hours** ([CCR5] #513 gives dates and limits only; #501 applies).
- **VERIFIED: public-land night-light permits are void during deer/elk/pronghorn rifle seasons, the 24 hours before their opening weekend, and the opening weekend of grouse, pheasant, quail, turkey or waterfowl seasons "in those areas"** ([CCR3] #303.E.8.a, quoted §3). A methods rule, not an hours rule.
- **VERIFIED: zones change season dates, not hours.** Duck zones use I-25, I-70, the Continental Divide and counties ([CCR5] #511.A–E, e.g. "Central Flyway Northeast Zone – All areas east of Interstate 25 and north of Interstate 70"); goose zones add North Park, South Park, San Luis Valley ([CCR5] #512). Hours are #501 in every zone.

## 5. 2026-27 season dates

All **VERIFIED** from the in-force SOS text unless marked.

**Migratory birds** ([CCR5] pp. 11–23; dates identical in [W5w]):

| Season | Dates |
|---|---|
| Sora/Virginia rail | Sept. 1 – Nov. 9 "annually" (#505) |
| Sandhill crane (east of the Divide except North Park and San Luis Valley) | Oct. 3 – Nov. 29, 2026 (#506) |
| Snipe | Sept. 1 – Dec. 16 "annually" (#507) |
| Mourning/white-winged dove | Sept. 1 – Nov. 29 "annually" (#508) |
| Band-tailed pigeon | Sept. 1 – 14 "annually" (#509) |
| Crow | Nov. 1, 2026 – Feb. 28, 2027 (#510) |
| Ducks, Northeast Zone | Oct. 17 – Nov. 29, 2026; Dec. 11, 2026 – Jan. 31, 2027 (#511.A) |
| Ducks, Southeast Zone | Oct. 28, 2026 – Jan. 31, 2027 (#511.B) |
| Ducks, Mountain/Foothills Zone | Oct. 3 – Nov. 29, 2026; Dec. 25, 2026 – Jan. 31, 2027 (#511.C) |
| Ducks, Pacific Flyway Western Zone | Oct. 3 – 20, 2026; Nov. 6, 2026 – Jan. 31, 2027 (#511.D) |
| Ducks, Pacific Flyway Eastern Zone | Oct. 3, 2026 – Jan. 15, 2027 (#511.E) |
| Dark geese: North Park / South Park | Oct. 3, 2026 – Jan. 15, 2027 (#512.A, B) |
| Dark geese: San Luis Valley | Oct. 3 – 21, 2026; Nov. 21, 2026 – Feb. 14, 2027 (#512.C) |
| Dark geese: balance of Central Flyway | Nov. 2, 2026 – Feb. 14, 2027 (#512.D) |
| Light geese, Central Flyway zones | Oct. 31, 2026 – Feb. 14, 2027 (#512.A–D) |
| Geese, Pacific Western / Eastern | Oct. 3 – 11 and Nov. 6, 2026 – Jan. 31, 2027 / Oct. 3, 2026 – Jan. 6, 2027 (#512.E, F) |
| Youth/veteran days | NE Oct. 10–11; SE Oct. 17–18; Mountain/Foothills Sept. 26–27; Pacific Western Oct. 24–25; Pacific Eastern Sept. 26–27, 2026 (#513) |
| September teal | Sept. 12 – 20, 2026 (#514) |
| Early Canada goose (west of Divide) | Sept. 1 – 9 "annually" (#515) |
| Light goose conservation order (east of I-25) | Feb. 15 – Apr. 30, 2027 (#516) |

**Small game and furbearers** ([CCR3] pp. 8–14 and 40–41): cottontail/hares/jackrabbits Oct. 1 – end of Feb. annually (#306); Abert's squirrel Nov. 15 – Jan. 15 (#307); fox/pine squirrel Oct. 1 – end of Feb. (#308); Wyoming ground squirrel all year; prairie dogs on public land June 15 – end of Feb., private land all year (#309); marmot Aug. 10 – Oct. 15 (#311); dusky grouse Sept. 1 – Nov. 22, 2026 (#313); ptarmigan Sept. 12 – Oct. 4 or Nov. 22, 2026 by area (#314); greater sage-grouse Sept. 12 – 18, 2026 (North Park Sept. 12 – 13) (#315); sharp-tailed grouse Sept. 1 – 20, 2026 (#317); chukar Sept. 1 – Nov. 30 (#318); pheasant Nov. 14, 2026 – Jan. 31, 2027 east of I-25, to Jan. 3, 2027 west (#319); quail Nov. 14, 2026 – Jan. 31 or Jan. 3, 2027 by area (#320); prairie-chicken Oct. 1 – Jan. 31 (#321); most furbearers Nov. 1 – end of Feb. (#323); bobcat Dec. 1 – end of Feb. (#324); coyote all year (#325); beaver Oct. 1 – Mar. 31 (#326). Extended falconry seasons run Sept. 1 – Mar. 31 or Jan. 31 by species (same sections).

**Turkey.**
- Fall 2026 (in force, [CCR3] #322 tables, pp. 25–27): OTC fall "TE000U2R" 09/01/2026 to 10/04/2026 west of I-25 and GMU 140, to 10/23/2026 east of I-25; private-land late season "TF000U2R" 12/15/2026 – 01/15/2027 (GMUs 112, 113). **VERIFIED.**
- Spring 2027: **adopted but not yet in force.** [W3w] (CPW web W-3, "EFFECTIVE JANUARY 1, 2027") lists OTC spring "TM000U1R 04/10/2027 05/31/2027 Unlimited", limited spring codes from 04/10/2027 (some private-land codes 04/12/2027) to 04/30 or 05/31/2027, and fall 2027 "TE000U2R 09/01/2027" to 10/03 or 10/29/2027. **DISPUTED: see 11.10** **VERIFIED as adopted text**; not yet on the SOS site (latest SOS 406-3 is eff 09/01/2026). The [TURKEY] brochure in force is the 2026 edition (spring 2026: Apr. 11 – May 31 per the in-force CCR "TM000U1R 04/11/2026 05/31/2026"); **no 2027 turkey brochure is published** (CPW turkey page links "2026 Turkey Brochure").

**Big game** ([BG] p. 12, "Season Dates: 2026"): archery deer/elk Sept. 2 – 30; muzzleloader Sept. 12 – 20; Sept. rifle (bear) Sept. 2 – 30; 1st rifle Oct. 14 – 18; 2nd rifle Oct. 24 – Nov. 1; 3rd rifle Nov. 7 – 15; 4th rifle Nov. 18 – 22; plains rifle (deer) Oct. 24 – Nov. 3; pronghorn archery Aug. 15 – Sept. 20, muzzleloader Sept. 21 – 29, rifle Oct. 3 – 11; moose archery Sept. 12 – 30, muzzleloader Sept. 12 – 20, rifle Oct. 1 – 14 ("*Unless otherwise noted in the hunt code tables"). **VERIFIED** (brochure; not cross-checked against [CCR2] hunt-code tables). Mountain lion Nov. 23, 2026 – Mar. 31, 2027 ([LION] cover), "No April season in 2027". Late plains rifle deer dates were not found (**UNVERIFIED**); several SWAs close to other uses on its opening day and first weekend (section 6). Big-game hours are the same in every season, so dates matter only for the property closures and the night-permit blackout.

## 6. Land with its own hours or closures

### 6a. Properties whose rules change the daily hours

| Property | Legal cite | County | Clock | What changes | GIS ([GIS] layer 5) |
|---|---|---|---|---|---|
| **Russell Lakes SWA** | [CCR9] #901.227(d), pp. 88–89: "During the first split waterfowl season, Russell Lakes SWA shall close at 1:00 p.m. daily to all recreation." | Saguache | MT | Every hunt on the property ends at **1:00 p.m.** during the "first split waterfowl season" (undefined; open question 2). **VERIFIED** also [SGW] p. 25 "Closes at 1 p.m. during first split waterfowl season." and [PAGES] Russell Lakes page "Closed after 1 p.m. during first split waterfowl season." Also closed Feb. 15 – July 15 (#901.227(a)); Section 29 closed in waterfowl season (c). | `PropName` = "Russell Lakes SWA", FID 707, PropType "SWA", 4,732.7 acres, `LastUpdate` "Generated from CPWParcels on 11/03/2026". **VERIFIED present.** |
| **Sharptail Ridge SWA** | [CCR9] #901.241(a), (c), (d), p. 92: "Public access is allowed from sunrise to sunset." "Hunting is prohibited except for deer and elk hunting only." Deer/elk by separate drawn permit. | Douglas | MT | Access rule is narrower than big-game hours: the effective window is **sunrise to sunset**, not 30 min before/after (derived reading, open question 3). | "Sharptail Ridge SWA", FID 750, 723.5 acres. **VERIFIED present.** |
| **Runyon/Fountain Lakes SWA** | [CCR9] #901.226(a), p. 88: "Public access is prohibited from 9:30 p.m. - 7:30 a.m., except while fishing." | Pueblo | MT | If hunting happens there, no entry before **7:30 a.m.** (later than 30 min before sunrise from about early Oct. to Feb., derived). **DISPUTED: see 11.11** The entry neither allows nor bans hunting; the property is not in the [SGW] land-use lists (searched "Runyon"). Open question 4. | "Runyon/Fountain Lakes SWA", FID 705, 88.1 acres. **VERIFIED present.** |

GIS details, **VERIFIED** 2026-12-06: https://services5.arcgis.com/ttNGmDvKQA7oeDQ3/arcgis/rest/services/CPWAdminData/FeatureServer/5 "CPW Managed Properties (public access only)", polygons, 921 features, fields `FID, PropName, PropType, Acres, LastUpdate, GlobalID, CPW_URL, Shape__Area, Shape__Length, GlobalID_2`. Name field `PropName`; `CPW_URL` links the property page. No attribute carries hours. Same service: layer 6 GMU Boundary (Big Game), layer 12 Walk In Access Program, layer 29 CPW Fee Title Parcels.

### 6b. Federal land
- **VERIFIED (absence): no Colorado NWR sets its own shooting hours.** [CFR50] §32.25 covers Alamosa, Arapaho, Baca, Browns Park, Monte Vista, Rocky Flats (elk), Rocky Mountain Arsenal (fishing only); searched for "sunrise", "sunset", "shooting time", "p.m.": the only hunting time is Arapaho (b)(1)(ii) "We allow access to the refuge 1 hour prior to legal shooting time", and Arapaho migratory and upland hunting "closes annually on December 31". So refuges follow state hours.
- National forests, BLM, military reservations (Fort Carson, Piñon Canyon, USAF Academy) and Great Sand Dunes National Preserve were not researched (**UNVERIFIED**).

### 6c. Closures, access windows and weekday rules (summary, not drawn land)
**VERIFIED** from [CCR9] #901 and [CCR5] #504 unless noted. Most SWAs bar public access 9 p.m. – 4 a.m. or from 1 hour after sunset to 1 hour before sunrise, which is outside shooting hours but bars night furbearer hunting there. **DISPUTED: see 11.12** State Trust Lands leased by CPW: "Public access is prohibited from one-half (1/2) hour after sunset to one-half (1/2) hour before sunrise, except as posted" and closed Mar. 1 – Aug. 31 unless posted ([CCR9] #902.B.1, B.3); Walk-In Access land: "Public access is prohibited from 1 hour after sunset to 1 hour before sunrise, except that when hunting waterfowl, deer, elk, or pronghorn ... two (2) hours" ([CCR0] #023.A, p. 69). Weekday rules: Barr Lake SP waterfowl only opening day, Saturdays and Wednesdays, dove only opening day, Sundays and Mondays in September ([CCR5] #504); Highline Lake SP no waterfowl or small game on Saturdays and Sundays except the youth weekend; James M. Robb SP 34 Road Parcel waterfowl only Saturdays and Sundays; Sweitzer Lake waterfowl only Saturdays, Sundays, Wednesdays and holidays after Labor Day (reservations 5 a.m. – 12 p.m., first-come "from 1:00 pm until sunset"); Colorado River in Mesa County, Grand Avenue Bridge to the west end of Horsethief Canyon SWA, closed to waterfowl "Wednesday through Friday of each week, except Thanksgiving Day, Christmas Day and New Year's Day"; several SWAs limit access in duck season to Saturdays, Sundays, Wednesdays and holidays. Many eastern SWAs close "All recreational activities, except deer hunting ... on opening weekend of the regular plains rifle deer season and on the opening day and first weekend of the late plains rifle deer season". Dillon Reservoir: no geese Saturday through Monday of Labor Day weekend. State parks Barr Lake, Highline Lake and James M. Robb allow waterfowl "in the areas and at the times posted" ([P1w] Barr Lake (g), Highline Lake (c), Robb (2); in-force P-1 not opened); the posted times are not in any document I found.

## 7. Validity and publication timing

- **VERIFIED: licence year.** [SGW] p. 5: "Annual fishing, small-game and furbearer licenses, the furbearer harvest permit, the Colorado Waterfowl Stamps, and Habitat Stamps are valid March 1 through March 31 of the following year (13 months)." [CCR3] #304.G: "'season' means the period March 1 through March 31 of the following year" (HIP). Big-game and turkey licences run by season.
- **VERIFIED: when each chapter changes** ([SCHED], "2027 Regulatory Schedule"): W-5 "Open annually for all issues", heard "JAN & MAR", finalized "March"; W-3 annual review finalized "March", but "Annual changes to turkey seasons" finalized "November"; W-2 finalized January, with quota changes in May; W-9 finalized March (property additions July); W-0 finalized January; P-1 September. Observed in 2026: W-5 adopted 03/04/2026, effective 05/01/2026; W-3 turkey seasons for 2027 adopted 11/04/2026, effective 01/01/2027 ([SOS], [W3w]).
- **VERIFIED: brochure timing in 2026.** [SGW] PDF created 2026-07-31; [BG] 2026-05-27; [TURKEY] (2026 edition) 2025-12-04; [LION] 2026-03-11. A 2027 turkey brochure would follow the pattern of a December release (**UNVERIFIED**; none online 2026-12-06).
- **Fit to REGS_2026 (Aug. 1, 2026 – July 31, 2027):** all hours rules are standing text; the migratory, small-game and big-game dates above cover the window; spring 2027 turkey dates are adopted (effective Jan. 1, 2027) but not yet in the SOS code; the next W-5 (2027-28 migratory dates) will be adopted around March 2027 and take effect around May 1, 2027.

## 8. Official source list (pollable)

1. CPW rules landing page (links every chapter, brochure and the schedule): https://cpw.state.co.us/rules-and-regulations
2. SOS Code of Colorado Regulations, CPW chapters list: https://www.sos.state.co.us/CCR/NumericalCCRDocList.do?deptID=13&agencyID=134 ; rule-info (version history) pages: https://www.sos.state.co.us/CCR/DisplayRule.do?action=ruleinfo&ruleId={2127,2129,2130,2131,2132,2135}&deptID=13&agencyID=134 (406-0, -2, -3, -5, -6, -9). The PDF link carries a `ruleVersionId` that changes with each filing.
3. CPW chapter share links (stable Widen slugs; the file behind them is replaced): W-2 https://cpw.widen.net/s/s97gq9wqrf/chapter-w-2---big-game-regulations ; W-3 https://cpw.widen.net/s/kmpdszcx6j/ch03 ; W-5 https://cpw.widen.net/s/dlkb8mwlm6/ch05 ; W-9 https://cpw.widen.net/s/lslsz2gqlj/chapter-w-9---wildlife-properties ; W-0 https://cpw.widen.net/s/zvhkgggcgh/chapter-w-0---general-provisions
4. Brochures: small game and waterfowl https://cpw.widen.net/s/bklvf2bjmw/colorado-small-game--waterfowl-brochure ; big game https://cpw.widen.net/s/5wvx7rggrd/colorado-big-game-hunting-brochure ; turkey https://cpw.state.co.us/turkey-brochure (watch for the 2027 edition) ; mountain lion https://cpw.widen.net/s/jtlhggpqnv/colorado-mountain-lion-hunting-brochure
5. Regulatory schedule: https://cpw.widen.net/s/hv8jnwptml/cpw-regulatory-schedule
6. Species pages: https://cpw.state.co.us/activities/hunting/waterfowl-hunting , https://cpw.state.co.us/activities/hunting/turkey-hunting , https://cpw.state.co.us/activities/hunting/small-game , https://cpw.state.co.us/activities/hunting/hunting-furbearers (none states hours; checked)
7. Property pages, e.g. https://cpw.state.co.us/state-wildlife-areas/russell-lakes-swa (`CPW_URL` field in the GIS layer gives each)
8. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71 ; 50 CFR 32.25: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.25
9. GIS: https://services5.arcgis.com/ttNGmDvKQA7oeDQ3/arcgis/rest/services/CPWAdminData/FeatureServer (layer 5)
10. C.R.S. Title 33: https://content.leg.colorado.gov/sites/default/files/images/olls/crs2024-title-33.pdf (watch for a crs2025 file)

## 9. Open questions / not verified

1. **Sun model.** Recommend local sun at the hunter's spot (the law says bare "sunrise"; CPW points hunters to NOAA times "for your hunting location"; its Denver table is "approximate"). Rule: accept `method: 'local'`. High confidence.
2. **Russell Lakes "first split waterfowl season".** Undefined. Russell Lakes (Saguache County, San Luis Valley, east of the Divide) sits in the duck Mountain/Foothills Zone (first season Oct. 3 – Nov. 29, 2026) and the San Luis Valley goose zone (first season Oct. 3 – 21, 2026). Recommend the stricter, longer window **Oct. 3 – Nov. 29, 2026**, and apply the 1:00 p.m. close to every rule on the property, since it closes "to all recreation". Ruling needed.
3. **Sharptail Ridge SWA.** Should the sunrise-to-sunset access rule be shown as deer/elk hours there? Recommend yes (stricter): `SR(0)`–`SS(0)` on that site.
4. **Runyon/Fountain Lakes SWA.** Is it open to hunting at all? If so, the 7:30 a.m. access rule makes a late start. Recommend a site note only until CPW confirms.
5. **State-park "times posted"** (Barr Lake, Highline Lake, James M. Robb) for waterfowl: posted times are not in any regulation or brochure found. Recommend a note telling hunters to check the park's posted times.
6. **Prairie dogs and other "other small game".** #302.A.1 plainly gives them small-game hours (30 min before sunrise to sunset). Recommend showing those hours, not `none`. Ruling needed because many hunters assume varmints have no hours.
7. **Night furbearer hunting.** Legal at night for 8 species (light on private land with written permission; public land by permit), with permit blackout dates. Recommend headline `SR(-30)`–`SS(30)` and a text note (standing ruling: night windows are text). Night vision and thermal are not authorized for them by any commission rule found ([CRS] 33-6-127(2)); recommend saying so.
8. **Spring 2027 turkey.** Dates (Apr. 10 – May 31, 2027 OTC) are adopted in CPW's web W-3 effective Jan. 1, 2027, not yet in the SOS code. Recommend carrying them marked "adopted", and re-checking the SOS rule-info page after Jan. 1, 2027.
9. **Late plains rifle deer dates** not found; needed only for SWA closure notes.
10. **Tribal land** (Southern Ute, Ute Mountain Ute reservations), military land, national parks and preserves: hours not researched.
11. **DST statute** not opened; observance taken from CPW's tables.
12. **Statute currency**: only the 2024 C.R.S. printout was available; amendments since then unchecked.
13. **Big-game dates** read from the brochure, not the [CCR2] hunt-code tables.

**Needs hand download:** none. No official site refused automated fetches.

## 10. Engine fit

I read the header comment and helpers (lines 1–90) and the KY and PA entries (lines 664–814) of `ducktyping/public/shooting-hours-states.js`, read-only. `TZ_SHIFT` already has `MT: -60`.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'MT'`, no `tzCounties`, no `tzSplit` (section 2). `regs: REGS_2026`.
- Waterfowl / migratory: one `SR(-30)`→`SS(0)` rule for ducks, geese, coots, mergansers, teal, early goose, crane, dove, band-tailed pigeon, rails, snipe, crow and the youth/veteran days (no sunrise-only teal row, no dove opener).
- `lightgoose`: `SR(-30)`→`SS(30)`, `season: [D(2027, 2, 15), D(2027, 4, 30)]`, note "east of I-25 only".
- Big game: `SR(-30)`→`SS(30)` for deer, elk, pronghorn, moose, sheep, goat, bear, lion.
- Turkey and all small game (upland birds, rabbits, squirrels, prairie dogs): `SR(-30)`→`SS(0)`. Turkey `season` for fall 2026 and, once ruled, spring 2027.
- Furbearers: `SR(-30)`→`SS(30)` with the night-hunting text in `note`.
- Invasive species: `none: true` rule with a note (any hour, lights and night vision allowed).
- Russell Lakes: `siteRules` with `close: CLOCK(13)` on the site's clock (MT, same as the state), window per ruling 9.2, applied to every rule (`own: true` text like KY's `ky-waterfowl`), keyed to [GIS] layer 5 `PropName = 'Russell Lakes SWA'`.
- Sharptail Ridge: `siteRules` for the deer rule with `open: SR(0)`, `close: SS(0)` if ruling 9.3 is yes.
- `sources`/`watch` map onto section 8.

**Needs something new**
1. `weekday-site-closure`: Barr Lake, Highline Lake, James M. Robb, Sweitzer Lake and several SWAs open waterfowl or dove only on named weekdays. Site rules with `days` would cover them; today they can be notes.
2. `zone-scoped-override`: duck and goose zones, teal and the light goose order are bounded by I-25, I-70 and the Continental Divide, not county lines. Hours do not change, so this matters only for "is the season open here".
3. `site-access-window` (new label): property access rules that are narrower than legal hours (Sharptail Ridge sunrise–sunset, Runyon/Fountain 7:30 a.m.) are written as access limits, not hunting hours; they need a site rule that clips the window rather than replaces it.
4. `night-only-window` does not apply as a shape: Colorado night hunting is extra time for 8 furbearers, never a daytime ban; text only per the standing ruling.
5. `tribal-land`: two reservations in the southwest, not researched.
6. Not needed: `civil-twilight`, `no-dst`, `site-tz-override` (one zone, DST observed, no site on another clock).

## 11. Verification pass (independent, 2026-12-06)

Second agent, same day. I treated nothing above as true until I had seen the source say it. Page numbers are PDF pages (pdftotext page breaks) unless marked "printed".

### 11.0 What I opened and how

- **SOS (law in force).** Fetched the six live SOS rule-info pages (ruleId 2127, 2129, 2130, 2131, 2132, 2135). The top row of each still matches the sheet (406-0 and 406-2 eff 07/01/2026, 406-3 eff 09/01/2026, 406-5 eff 05/01/2026, 406-6 eff 09/01/2025, 406-9 eff 09/01/2026), and the current ruleVersionIds are 12599, 12605, 12661, 12518 and 12660. I downloaded each live PDF from `GenerateRulePdf.do`. The SHA-256 of each is identical to the saved `ccr-2-406-*.pdf`. I also fetched the in-force P-1 (2 CCR 405-1, ruleId 2126, ruleVersionId 12659, eff 09/01/2026) into my scratch folder; the researcher had not opened it.
- **CPW chapters and brochures.** I fetched https://cpw.state.co.us/rules-and-regulations (byte-identical to the saved copy) and resolved every Widen share link it gives for the sources in the table. Content-Length matched the saved file every time: W-0 920,293; W-2 2,835,354; W-3 395,367; W-5 314,595; W-6 258,799; W-9 862,364; P-1 328,192; SGW 28,151,737; BG 106,753,049; TURKEY 12,170,446; LION 5,582,401; SCHED 289,337. The CPW species pages link two *other* Widen copies: turkey page "2026 Turkey Brochure" -> `cpw.widen.net/s/dm7sggcmdk` (9,484,524 bytes), and waterfowl page "Download the Brochure" -> `cpw.widen.net/s/l2fgsjk9cr` (32,415,012 bytes). I saved them as `brochure-turkey-live.pdf` and `brochure-small-game-waterfowl-live.pdf`. Both are Ghostscript re-renders of the same edition, made the same day as the saved file. Their non-numeric word lists and every clock time (h:mm) are identical to the saved copies. The only differences are map labels that do not extract from the SGW re-render. So the edition is the same.
- **Statute.** `crs2025-title-33.pdf` and `crs2026-title-33.pdf` still return 404, so the 2024 printout is the latest at that path.
- **eCFR.** Re-fetched 49 CFR 71 and 50 CFR 32.25 (point-in-time 2026-12-03, which is the titles' "up to date as of" date). Both are byte-identical to the saved XML. The versions API shows that part 71 last changed 2016-10-17 and §32.25 last changed 2026-09-01.
- **Other pages.** Fetched the live Russell Lakes SWA page and the waterfowl page. I also ran a live GIS query on layer 5 (921 features). FID 705, 707 and 750 match the sheet's names, acres and "Generated from CPWParcels on 11/03/2026".
- **Text reading.** I read everything with `pdftotext -layout` in a scratch folder and ran a page-aware regex search. For W-9 I wrote a script that parses every #901 entry and lists each clause with a sun word, a clock time or a weekday, next to that entry's hunting clauses. Sun times were recomputed with the NOAA spreadsheet algorithm (refraction −0.833°). Town coordinates are standard approximate values; I did not take them from a survey source.
- **Coverage.** Every VERIFIED claim in sections 1–4 was checked. In section 5, every date row in the migratory table, all 19 small-game and furbearer items, the turkey and big-game paragraphs and the lion dates were checked. In section 6, all three 6a rows, the GIS paragraph and 6b were checked, plus every hours or clock claim and most of the weekday items in 6c. Confirmed without change, among others: every quote in §1 (#202, #302.A, #501.A, CRS 33-1-102(25)); the town corrections; the three NOAA pointers; the BG Nov. 1 "6:29 5:58" and TURKEY May 22 "5:30" misprints; all of §2's CFR text and the "Colorado" hit count; all of §3's rule quotes and definitions (#500.B, #300.B and D, #303.E.7 and E.8.a, #302.B.1, #002.M.2 p. 14, #518.A.1.a p. 24, #516.A.4.b p. 23); all migratory, small-game, furbearer and fall-2026 turkey dates; BG p. 12 big-game dates; the lion dates; the 6a quotes, counties and pages; 50 CFR 32.25; and the #504, #902.B and #023.A quotes.

### 11.1–11.12 Disputed claims

1. **§1, "[SGW] p. 8 marks 'DST end' on the Nov. 2 row" (cited as a table error).** In the layout, the word "DST" sits on a line *between* the Nov. 1 and Nov. 2 rows and "end" is on the Nov. 2 line, so the label straddles the two rows. The data change over at the right place: Oct. 31 "7:28 5:59", then Nov. 1 "6:28 4:57". That is a label position, not a data error. (The BG Nov. 1 "6:29 5:58" and TURKEY May 22 "5:30" errors are confirmed.)
2. **§1, "[BG] PDF p. 23: same table and towns".** The towns and corrections are the same, but the table is not. BG is headed "2026 Sunrise/Sunset Table (Denver)", covers Aug.–Jan., and says "Source: aa.usno.navy.mil". SGW covers Sept.–Mar. In about 90 day-cells where they overlap, BG is one minute later than SGW, e.g. Dec. 21 BG "7:18 4:39" vs SGW "7:17 4:38", and Dec. 2 BG "7:03 4:36" vs SGW "7:02 4:35". My NOAA value for Denver on Dec. 21 is 7:17:30 / 4:38:48. Rounded that is BG's 7:18/4:39; truncated it is SGW's 7:17/4:38. So "my Denver times match the printed table" holds only to within a minute and depends on which table is meant.
3. **§1 derived, "Local sun across the state spans about 20 minutes at sunrise and 37 minutes at sunset on Dec. 21 (Julesburg vs Cortez)".** Recomputed for Dec. 21, 2026, MST: Julesburg 7:11 / 4:24, Cortez 7:25 / 5:00. That is a **14**-minute spread at sunrise (not 20) and 36 at sunset. The true statewide spread is larger: sunrise runs from 6:58 at the SE corner (37.0, −102.04) to 7:38 at the NW corner (41.0, −109.05), and sunset from 4:23 at the NE corner to 5:03 at the SW corner, about **40 minutes each**. The Durango (+7 / −8 min) and Craig (−4 min) figures recompute correctly, and both are within about 1 minute at the equinoxes.
4. **§2, "the only fixed clock time that bounds hunting is Russell Lakes SWA's '1:00 p.m.'"** The sheet's own §6a contradicts this. [CCR9] #901.226(a), p. 88, says "Public access is prohibited from 9:30 p.m. - 7:30 a.m., except while fishing" at Runyon/Fountain Lakes SWA, and §6a treats that as a late start for any hunting there. The in-force P-1 also gives a statewide park access window: 2 CCR 405-1 #100.C.1, p. 2, "(Access to Parks and Outdoor Recreation lands and waters is generally allowed between 5:00 a.m. and 10:00 p.m. daily...)". Separately, Mitani-Tokuyasu SWA (#901.175(c)) ties hunting access to a parking reservation "from 4:00 a.m. until noon", and Tamarack Ranch SWA (#901.255(c)) says "After 9:00 a.m., hunters may hunt adjacent areas". These are clock times that govern access or where a hunter may hunt.
5. **§3 teal row, "searched [CCR5] for 'sunrise': three hits".** There are two: #501.A (p. 2) and #516.A.4.b (p. 23). The Sweitzer Lake clause has "sunset" only ("from 1:00 pm until sunset"). The conclusion still holds (no sunrise-only teal rule).
6. **§3 turkey row, "absence searched in [CCR3] and [TURKEY]: no 'noon', '1 p.m.'"** [TURKEY] has both: p. 13 "up until noon the day before the hunt date" (a reservation deadline) and p. 12 "All hunt codes will be released 11 a.m.–1 p.m. on Wed." (licence sales). Neither is an hours rule, so "no noon close" holds, but the search result as stated is wrong. [CCR3] does have a spring-turkey weekday rule (see 11.9).
7. **§3 invasive row, "[SGW] p. 4 repeats it".** PDF p. 4 is the table of contents. The text is at **PDF p. 11 (printed p. 7)**, "Hunting Invasive Birds": "...by any method of take approved for big- or small-game hunting. These species may be taken at night with the use of artificial light and night vision equipment." It covers only Eurasian collared-doves, European starlings and house sparrows; feral hog is not in that SGW passage.
8. **§3 big-game row, "VERIFIED absence of any other big-game hours or clock times in [CCR2]".** There are no other sunrise or sunset hours, so the hours result holds. But [CCR2] does have clock times and weekday limits that affect hunting. #242.B.3, p. 123: lion hunters must check the harvest-limit report "not earlier than 5:00 p.m. of the day before hunting", and "It shall be unlawful to hunt in a unit after it is closed." There are also "8:00 PM Mountain Time" application deadlines, and the weekday-only hunt codes in 11.9.
9. **§4, "VERIFIED (absence): no ... Sunday or weekday closure statewide, for any species ... weekday and clock rules appear only on named properties (section 6)".** False for [CCR2] and [CCR3]:
   - [CCR2] #220.E, p. 73: "Sheep hunters in S42, including auction and raffle hunters, are restricted to hunt weekdays only". Hunt codes SMS42O1R and SFS42O1R (11/30–12/04/2026) and SFS42O2R (12/07–12/11/2026) are marked "Weekdays Only" (pp. 66–67).
   - Mountain goat hunt codes in units G04 Mount Blue Sky, G07 Grays Peak, G10 Tenmile, G15 Jones Pass and G16 Mt Guyot are marked "Weekdays Only" (pp. 75–83). #228.C, p. 85: "auction and raffle hunters are also restricted to hunting weekdays only."
   - These are unit and hunt-code rules, not property rules.
   - [CCR3] #322 (p. 22) has a named-property weekday rule that is missing from section 6: "Hunting during the spring turkey season shall be permitted only on Saturdays, Sundays, Mondays and Tuesdays on the Spanish Peaks State Wildlife Area". Hunters with mobility impairments may hunt Wed.–Fri. after the second weekend, by access permit.
10. **§5 spring 2027 turkey, "limited spring codes from 04/10/2027 (some private-land codes 04/12/2027) to 04/30 or 05/31/2027".** [W3w] also has second-period limited codes that **open 05/01/2027** and close 05/31/2027: TM059O2R, TM091O2R, TM092O2R, TM096O2R, TM096P2R, TM101O2R and TM103O2R. Only one code opens 04/12/2027 (TM023P1R, "23 – private land only"); the other private-land codes (TM096P1R, TM444P1R) open 04/10.
11. **§6a Runyon/Fountain derived, "no entry before 7:30 a.m. (later than 30 min before sunrise from about early Oct. to Feb.)".** Recomputed for Pueblo (38.25 N, 104.61 W) for every day from Aug. 1, 2026 to July 31, 2027: the latest sunrise is 7:24 MDT on Oct. 31, so legal opening is never later than 6:54. A 7:30 a.m. entry limit is therefore later than legal opening **on every day of the year**, not only Oct.–Feb.
12. **§6c, "Most SWAs bar public access 9 p.m. – 4 a.m. or from 1 hour after sunset to 1 hour before sunrise".** Of the 285 property entries in [CCR9] #901, 26 have "9:00 p.m. – 4:00 a.m." and 19 have "one (1) hour after sunset to/until one (1) hour before sunrise", about 16% together. Others use different windows: "one (1) hour after sunset to 4:00 a.m." (Brower, Centennial Valley, Mitani-Tokuyasu, Webster), "sunset to sunrise", and "9:00 p.m. – 6:00 a.m.". Most entries set no access hours at all. Within that, the clauses that clip legal hours while hunting is allowed are only Sharptail Ridge and Runyon/Fountain (see 11.0). Chuck Lewis, Gypsum Ponds, Horsethief Canyon, Granada, Mike Higbee, Adobe Creek and Gunnison SWAs have sunset-side bans, but each exempts hunting.

### Could not re-open

None. Every cited source was reachable live by plain curl, with no refusals and no use of the Internet Archive. The researcher's US Naval Observatory and NOAA citations are pointers printed in the brochures, not sources the sheet relies on, so I did not open them.

### Omissions (hours-relevant rules in the official texts that the sheet does not mention)

1. **Tracking dogs after hours.** [CCR0] #004.A (aids, item 2), p. 21: "A dog may only be used to pursue or locate wounded big game during legal big game hunting hours. Provided however, that such pursuit may continue after legal big game hunting hours if the handler contacts and obtains the permission of a Wildlife Officer ... and may authorize the dispatch of the wounded animal after legal hunting hours."
2. **Landowner exception to the light and night-vision bans.** [CRS] 33-6-127(1)(a) and (2)(a) both open "Unless otherwise provided by commission rule and except as provided in section 33-6-107 (9) for persons owning or leasing land, members of their family, or their agents". Under 33-6-107(9), owners may take coyotes, bobcats, red foxes, raccoons, prairie dogs, beavers and others "causing damage" on their own land without a licence. The night-vision note in §3 and open question 7 leave this out.
3. **Weekday-only big-game hunts** (S42 sheep; goat units G04, G07, G10, G15, G16) and the **Spanish Peaks SWA spring-turkey Sat.–Tue. rule** (details in 11.9).
4. **Youth turkey extended season** ([CCR3] #322, p. 24): youths with an unfilled youth fall licence may hunt "from the Saturday before Thanksgiving through the Sunday after Thanksgiving". For 2026 that is Nov. 21–29 (Thanksgiving is Thu. Nov. 26). It is missing from §5's turkey dates. The hours are ordinary turkey hours.
5. **Weekday property rules missing from §6c:**
   - Playa Blanca SWA (#901.202(b)): public access "on Tuesdays, Thursdays, and Saturdays from July 16 through February 14".
   - Banner Lakes SWA (#901.12(d)): waterfowl only on "Saturdays, Sundays, Mondays and state and federal holidays" until pheasant opener.
   - Melon Valley SWA (#901.170(a)): "Hunting is prohibited on weekends, except for youth mentor hunting only".
   - Pastorius Reservoir SWA (#901.196(c)): "Hunting is prohibited, except on Saturdays, Sundays, and Wednesdays".
   - Higel SWA (#901.121(a)): Sept. 1–Feb. 14 access only Sat., Sun., Wed. and holidays.
6. **State parks.**
   - In-force 2 CCR 405-1 #100.C.1: park access "generally allowed between 5:00 a.m. and 10:00 p.m. daily".
   - #100.C.13: no occupying a parking site "between the hours of 10:00 p.m. and 5:00 a.m." unless fishing or boating.
   - Derived: on May 31 the legal turkey opening at Julesburg is about 4:50 a.m. MDT, before 5:00.
   - Highline Lake SP P-1 (d) also puts **small game** "in the areas and at the times posted", not only waterfowl.
   - Spinney Mountain SRA bars entry "between the hours of one hour after sunset and one-half hour before sunrise". That does not clip legal hours.
7. **Guide vs law, Horsethief Canyon SWA.** [CCR9] #901.128(b): "Public access is prohibited between sunset and sunrise, except while fishing and hunting." [SGW] land-use page: "Open for public access sunrise to sunset; no time restrictions for fishing". The brochure drops the hunting exception, so it suggests no waterfowl shooting from 30 minutes before sunrise.
8. **Guide vs law, Russell Lakes closure.** [CCR9] #901.227(a): closed "February 15 through July 15". The CPW Russell Lakes page says open "July 16–Feb. 14", which agrees. [SGW] p. 25 says "Public access is prohibited from Feb. 15−July 4". This does not affect the waterfowl hours.
9. **Late plains rifle deer dates.** These close open question 9. [CCR2] #250 late plains table (item "2. Late Plains Season"), p. 166: "Season Dates: 12/01 – 12/14 Annually". So the late-plains opening day is Tue. Dec. 1, 2026 and its first weekend is Dec. 5–6, 2026. The regular plains rifle opening weekend is Oct. 24–25, 2026 ([BG] p. 12 "Plains rifle (deer): Oct. 24–Nov. 3"). These dates drive the eastern SWA "all recreational activities, except deer hunting" closures.
10. **Season dates missing from §5** for two "other small game" species the sheet lists in §3: snapping turtle, [CCR3] #310 "April 1 - October 31 annually"; prairie rattlesnake, #312 "June 15 - August 15 annually".
11. **Evidence for open question 4 (Runyon/Fountain).** The CPW Recreation Lands brochure (`brochure-recreation-lands.pdf`, PDF p. 27) lists only fishing and "picnicking, hiking, wildlife viewing" there, and no hunting.

### Edition check per main source

| Source | Live check 2026-12-06 | In force? |
|---|---|---|
| [CCR0] 406-0 | SOS top row 07/01/2026, version 12599; live PDF SHA-256 identical | yes |
| [CCR2] 406-2 | 07/01/2026, version 12605; identical | yes |
| [CCR3] 406-3 | 09/01/2026, version 12661; identical | yes (spring-2027 turkey text effective 1/1/2027 is not yet filed) |
| [CCR5] 406-5 | 05/01/2026, version 12518; identical | yes |
| [CCR9] 406-9 | 09/01/2026, version 12660; identical | yes |
| 406-6 (W-6) | 09/01/2025 top row; web W-6 07/17/2025 eff 9/1/2025 | yes |
| 2 CCR 405-1 (P-1) | 09/01/2026, version 12659 (fetched by me; not in the sheet) | yes |
| [W0w] [W2w] [W3w] [P1w] | live = saved (sizes); header 11/04/2026, effective 4/1/2027 (W-0) or 1/1/2027 | adopted, **not yet in force**, as the sheet says |
| [W5w] [W9w] | live = saved; 03/04/2026 eff 5/1/2026, 07/16/2026 eff 9/1/2026 | yes |
| [SGW] | live = saved (28,151,737); a second CPW copy (`-live`) is the same edition | yes, 2026–27 |
| [BG] | live = saved (106,753,049) | yes, 2026 |
| [TURKEY] | live = saved (12,170,446); turkey-page copy (`-live`) is the same edition; still "2026 Turkey Brochure", no 2027 edition | yes for 2026; spring-2027 brochure not yet out |
| [LION] | live = saved (5,582,401) | yes, 2026–27 |
| [SCHED] | live = saved (289,337) | yes |
| [CRS] | 2024 is the latest at that path; 2025 and 2026 return 404 | latest available; later amendments unchecked |
| [CFR49] / [CFR50] | byte-identical to the 2026-12-03 point-in-time; part 71 unchanged since 2016; §32.25 last changed 2026-09-01 | yes |
| [GIS] | live query matches | current |

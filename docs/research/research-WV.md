# West Virginia: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun estimates) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

All files are saved under `shooting-hours-sources/WV/`. PDFs were read with `pdftotext`; scanned SOS rule PDFs were read from the SOS "Word" format of the same filing (converted with `textutil`). WVDNR's **HTML pages** (wvdnr.gov) answered 403 with a Cloudflare "Attention Required!" page to automated fetches, so I did not use them live (see 9, "Needs hand download"); WVDNR's **PDFs** on the same host downloaded normally (HTTP 200, `application/pdf`).

- **[HT]** `wv-hunttrap-2026-27-20260724.pdf` <- https://wvdnr.gov/wp-content/uploads/2026/07/Pub_Regs_HuntTrap_202627_DNR_WILD_20260724.pdf . WVDNR, *West Virginia Hunting and Trapping Regulations Summary, July 2026 – June 2027* (cover). 52 pp; PDF created 2026-07-24 (InDesign). Footer on every page "JULY 2026 - JUNE 2027 REGULATIONS SUMMARY". The WVDNR regulations page links this file (UNVERIFIED-live: seen only in the archive copy of 2026-11-29, [LAND]). **Printed page = PDF page − 4** (PDF 4 = p. iv, PDF 5 = p. 1); cited "p. 10 (PDF 14)".
- **[HT0629]** `wv-hunttrap-2026-27-20260629.pdf` <- https://wvdnr.gov/wp-content/uploads/2026/06/Pub_Regs_HuntTrap_202627_DNR_WILD_20260629.pdf . Earlier printing (created 2026-06-29). I diffed the text of both: the only content changes are a "Opposum" typo fixed and coyote added to the skunk/opossum/weasel trapping row on p. iv. No hours text differs.
- **[MB]** `wv-migbird-2026-27.pdf` <- https://wvdnr.gov/wp-content/uploads/2026/08/Pub_Regs_MigBird2026_DNR_WILD_Rdr_Sprds_ADA.pdf . PDF Title "West Virginia Migratory Bird Hunting Regulations Summary 2026-2027"; cover "SEPTEMBER 2026 - JANUARY 2027"; 5 pp (spreads); created 2026-08-27; imprint "10M 08/2026". State rules on PDF p. 3, federal summary PDF p. 4. Linked from [LAND].
- **[R45]** `58csr45-2026.pdf` <- https://apps.sos.wv.gov/adlaw/csr/readfile.aspx?DocId=59563&Format=PDF . 58 CSR 45, *Hunting and Trapping Rules* (legislative exempt), §1.3 "Filing Date. -- August 26, 2026", §1.4 "Effective Date. -- August 29, 2026". SOS rule list (https://apps.sos.wv.gov/adlaw/csr/rule.aspx?rule=58-45) shows it "Active" and the 9/1/2025 version "Historical".
- **[R55]** `58csr55.pdf` (SOS DocId 59564), 58 CSR 55 *Migratory Bird Hunting Rule*, effective September 1, 2026. **[R57]** `58csr57.pdf` (DocId 59565), 58 CSR 57 *Waterfowl Hunting Rule*, effective September 1, 2026. **[R59]** `58csr59.pdf` (DocId 59566), 58 CSR 59 *Special Waterfowl and Migratory Bird Hunting Areas*, effective September 1, 2026. All three filed August 26, 2026; URL pattern https://apps.sos.wv.gov/adlaw/csr/readfile.aspx?DocId={id}&Format=PDF .
- **[R46]** `58csr46.pdf` (DocId 58908), 58 CSR 46 *Defining the Terms Used in All Hunting and Trapping*, effective April 30, 2026. **[R50]** `58csr50.pdf` (DocId 58909), 58 CSR 50 *Deer Hunting Rule*, effective April 30, 2026. **[R47]** `58csr47.pdf` (DocId 58912, prohibitions, eff. 4/30/2026). **[R56]** `58csr56.pdf` (DocId 58910, special migratory, eff. 4/30/2026).
- Scanned rules, read from the Word copy of the same filing: **[R49]** `58csr49-word.docx` (DocId 58048, general hunting, eff. May 19, 2025; scan `58csr49.pdf`); **[R58]** `58csr58-word.doc` (DocId 58052, special waterfowl, eff. May 19, 2025); **[R51]** `58csr51-word.doc` (turkey, eff. July 1, 1993); **[R52]** `58csr52-word.doc` (wild boar, eff. April 20, 2016); **[R65]** `58csr65-word.docx` (falconry, eff. May 19, 2025); **[R43]** `58csr43-word.doc` (WMAs, eff. May 9, 1995); **[R31]** `58csr31-word.doc` (public use of parks/forests/WMAs, eff. June 1, 2006). Scans `58csr58.pdf`, `58csr65.pdf`, `58csr75.pdf`, `58csr43.pdf`, `58csr31.pdf`, `58csr51.pdf`, `58csr52.pdf` are saved alongside.
- **[CODE20-2]** `wvcode-20-2.pdf` <- https://code.wvlegislature.gov/pdf/20-2/ (W. Va. Code ch. 20 art. 2; page footer "December 6, 2026"). **[CODE20-1]** `wvcode-20-1.pdf` <- https://code.wvlegislature.gov/pdf/20-1/ . **[DST]** `wvcode-5-1-25.pdf` <- https://code.wvlegislature.gov/pdf/5-1-25/ . (`wvcode-2-2.pdf` was opened while looking for the time statute; nothing in it is cited.)
- **[CFR49]** `ecfr-49-71-2026-12-01.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71 . **[CFR32]** `ecfr-50-32.67-2026-12-01.xml` <- same API, `title-50.xml?part=32&section=32.67` (last amended "91 FR 56364, Sept. 1, 2026"). **[CFR20]** `ecfr-50-20.133-2026-12-01.xml` (crows, "91 FR 55815, Aug. 31, 2026").
- **[LAND]** `archive-20261129-wvdnr-hunting-regulations.html` <- http://web.archive.org/web/20261129181419/https://wvdnr.gov/hunting/hunting-regulations/ . **Archive copy of 2026-11-29, not the live file.**
- **[REL]** `archive-20260711-wvdnr-release-2026-27-regs.html` <- http://web.archive.org/web/20260711105851/https://wvdnr.gov/wvdnr-releases-hunting-and-trapping-regulations-summary-for-2026-2027-seasons/ . **Archive copy of 2026-07-11, not the live file.**
- **[GIS]** WV GIS Technical Center, service "dnrRec_hunting" (copyrightText "WVDNR"), https://services.wvgis.wvu.edu/arcgis/rest/services/Applications/dnrRec_hunting/MapServer (queried live 2026-12-06; not saved, re-query to verify).

Legal hierarchy, **VERIFIED**: [HT] PDF 3 (unnumbered contents page) "This pamphlet is a summary ... nothing contained herein shall be read to preempt or supercede the laws themselves. Instead, the West Virginia Code and the West Virginia Code of State Rules are, at all times, the controlling laws". [MB] PDF 2 says the same and adds the Code of Federal Regulations. The rules (58 CSR) are the legal text below.

---

## 1. How West Virginia turns the sun into legal time

**Short answer: bare "sunrise"/"sunset" with fixed offsets, in the rules themselves. No table, no reference city, no zone correction, no definition of sunrise, no civil twilight. Model: local sun at the hunter's spot. Confidence: high that no table or correction exists anywhere; the "at your location" reading is inference, as in KY/IN.**

- **VERIFIED: the hours are in the legislative rules, as plain offsets.** [R45] §3.12: "No person may hunt deer between 30 minutes after sunset and 30 minutes before sunrise on the following day." [R57] §5.1.1: "Shooting and falconry hours are from 30 minutes before sunrise until sunset." [R55] §5.1.1 (dove) "from 30 minutes before sunrise until sunset except on opening day when shooting and falconry hours are from noon until sunset."
- **VERIFIED (absence): no definition of sunrise, sunset or daylight.** [R46] §2 (all hunting definitions) defines "Prevailing Time" (§2.11) and "Public Lands" (§2.13) but no sun term (read in full). [CODE20-1] and [CODE20-2] contain no "sunrise", "sunset" or "daylight" in any hours sense (searched; the only hits are the light/night-vision rule and "daylight fluorescent orange").
- **VERIFIED (absence): no sunrise/sunset table, reference city or longitude correction.** Searched [HT] (52 pp) and [MB] (5 pp) for "sunrise", "table", "USNO", "local time": "sunrise" appears only in the hours sentences listed in section 3 (6 lines in [HT], 2 in [MB]); "table" appears only for the contents page and deer-county tables.
- **VERIFIED: guide and rule agree** on every hours rule I compared (section 3). No guide-vs-law conflict on hours was found.
- **UNVERIFIED (inference): sunrise/sunset at the hunter's location.** No WV document says "at your location" or names a sun model (upper limb, refraction). With no table, local sun is the only workable reading.
- **Derived, UNVERIFIED:** WV spans roughly 77.7°W (Jefferson Co.) to 82.6°W (Wayne Co.), about 20 minutes of solar time, all on one clock. A single statewide time would be wrong by up to ~20 minutes, so per-spot computation matters.

## 2. Time zones

- **VERIFIED: all of West Virginia is Eastern.** [CFR49] §71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30′ W. longitude and east of the boundary line described in § 71.5". §71.5's eastern/central line runs through Michigan, Indiana, Kentucky, Tennessee, Georgia/Alabama and Florida only; "West Virginia" does not occur anywhere in part 71 (searched, 0 hits). No minority-clock counties; no split county.
- **VERIFIED: the state observes DST.** [DST] W. Va. Code §5-1-25: "Daylight saving time shall be the statewide official time, commencing at two o'clock antemeridian on the second Sunday of March and terminating at two o'clock antemeridian on the first Sunday of November".
- **VERIFIED: the rules name their clock.** [R45] §1.5: "Opening and closing dates are inclusive and time periods are prevailing time unless otherwise noted in these rules." [R46] §2.11: "'Prevailing Time' means either Eastern Standard Time or Eastern Daylight Time as established by the United States Congress." Same "prevailing time" clause in [R55] §3.7, [R57] §3.8, [R58] §1.6. [MB] PDF 3 (McClintic): "until noon (prevailing time)".
- **VERIFIED (absence): no place pinned to another zone.** No rule in 58 CSR 45/46/47/49/50/55/57/58/59 names a zone other than prevailing Eastern (searched "Central", "CST", "Eastern"). Ohio-River reciprocity ([HT] p. 4, PDF 8) applies Ohio law on Ohio banks, which are also Eastern (no hours consequence).
- So the only fixed clock times (spring turkey 1 p.m., dove opener noon, McClintic/Green Bottom noon) are Eastern prevailing time.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, coots, gallinules, Canada/white-fronted/snow/blue geese, brant (all segments, incl. Sept. Canada goose and youth days) | 30 min before sunrise | sunset | **VERIFIED** [R57] §5.1.1 (quoted §1); [MB] PDF 3 "Shooting hours for rails, snipe, woodcock and waterfowl are from one-half hour before sunrise to sunset." Youth days use the same rule ([R57] §8). **DISPUTED: see 11.1** |
| Early teal | **no season** | | **VERIFIED absence**: [R57] §4 lists duck, merganser, coot, gallinule, goose, brant and swan seasons only; [MB] PDF 3 season table has no teal row. |
| Light-goose conservation order | **none** | | **VERIFIED absence**: no conservation order in [R57] (read in full) or [MB]; snow/blue geese are a regular season ending Jan. 31, 2027. |
| Mourning dove, first-segment opening day (Sept. 1, 2026) | **noon** | sunset | **VERIFIED** [R55] §5.1.1 (quoted §1); [MB] PDF 3 "Shooting hours for dove are from noon to sunset on opening day of the first segment". |
| Mourning dove, all other days | 30 min before sunrise | sunset | **VERIFIED** [R55] §5.1.1–5.1.2. |
| Sora/Virginia rail, Wilson's snipe, woodcock | 30 min before sunrise | sunset | **VERIFIED** [R55] §5.2.1, 5.3.1, 5.4.1 "Shooting and falconry hours are from 30 minutes before sunrise until sunset." |
| Falconry, migratory birds and waterfowl | same as shooting | | **VERIFIED** — every [R55]/[R57] hours clause reads "Shooting and falconry hours". |
| Falconry, other game | no hours | | **VERIFIED absence**: [R65] (falconry rule) has no "sunrise", "sunset" or hours clause (searched); §4.2 "Falconers may only hunt during seasons established by the Natural Resources Commission". |
| Crow | no hours stated | | **VERIFIED absence**: [R45] §8.12 gives dates only ("open from the first day of January through the first Saturday in March and the first day of October through the Saturday preceding the buck firearms deer season"); [HT] p. iv lists dates only; [CFR20] §20.133 sets no hours. **DISPUTED: see 11.2** |
| Deer, every season and weapon (archery, crossbow, buck firearms, antlerless, muzzleloader, youth/Class Q/XS, urban, state park, Mountaineer Heritage) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [R45] §3.12 (quoted §1); [HT] p. 10 (PDF 14) "You may hunt deer from 1/2 hour before sunrise until 1/2 hour after sunset." |
| Black bear, all seasons | 30 min before sunrise | 30 min after sunset | **VERIFIED** [R45] §4.8: "No person may hunt bear between 30 minutes after sunset and 30 minutes before sunrise on the following day, except that hunting dogs may be trained on bear during these hours in accordance with the provisions of W. Va. Code §20-2-5(22)." [HT] p. 33 (PDF 37). |
| Wild boar (Boone, Logan, Raleigh, Wyoming) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [R45] §6.4; [HT] p. 43 (PDF 47) "Shooting hours: 1/2 hour before sunrise to 1/2 hour after sunset." |
| Elk | **no open season** | | **VERIFIED** [R45] §7.1 "All elk hunting seasons are closed." |
| Fall turkey and Mountaineer Heritage turkey | 30 min before sunrise | 30 min after sunset | **VERIFIED** [R45] §5.5 second sentence: "No person may hunt wild turkey between 30 minutes after sunset and 30 minutes before sunrise during the fall turkey and Mountaineer Heritage seasons." [HT] p. 41 (PDF 45). |
| Spring turkey, youth and regular | 30 min before sunrise | **1:00 p.m.** (Eastern prevailing) | **VERIFIED** [R45] §5.5: "No person may hunt wild turkey between 1:00 p.m. and 30 minutes before sunrise during the spring wild turkey seasons." [HT] p. 42 (PDF 46) "Shooting hours: 1/2 hour before sunrise to 1 p.m." and "It is illegal to: • have an uncased firearm, bow or crossbow in your possession in the woods after 1 p.m." The plural "seasons" covers the youth season (§5.3). |
| Squirrel, rabbit, snowshoe hare, ruffed grouse, bobwhite quail, pheasant | **no hours stated** | | **VERIFIED absence**: [R45] §8 gives dates only; no hours clause in [R45], [R47], [R49], [R50] (searched "sunrise", "sunset", "hour", "night"); [HT] p. iv and the general pages list none. Squirrel/rabbit etc. are not "big game" ([HT] p. 8 definitions), so §3.12/§4.8 do not reach them. |
| Raccoon, opossum, skunk, weasel, woodchuck, bobcat (hunting) | no hours; **night hunting allowed** | | **VERIFIED absence** of hours, [R45] §8. Night: [CODE20-2] §20-2-5(a)(3) bans lights/night vision "Provided, That it is lawful to hunt or take coyote, fox, raccoon, opossum, or skunk by the use of artificial light or night vision technology". Raccoon bag runs "6:00 a.m. ... to 6:00 a.m." ([R45] §9.13). **DISPUTED: see 11.3** |
| Fox (gray, red) | no hours; lights/night vision **only Jan. 1 – Feb. 28** | | **VERIFIED** [R45] §8.3.1 "Fox may be hunted at night using any color artificial lights or night vision technology ... from the first day in January through the last day in February." [HT] p. iv. See question 9.4. |
| Coyote (year-round) | no hours; lights/night vision **Jan. 1 – Aug. 31 anywhere; Sept. 1 – Dec. 31 only on private land with written permission** | | **VERIFIED** [R45] §8.6.1 and §8.6.1.a ("on private property only from September 1 through December 31. Hunters must have written permission from the landowner"); [HT] p. 6 (PDF 10). [HT] p. 6: "During closed small game seasons, coyotes may only be hunted in open fields." |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: dove opener Sept. 1, 2026 starts at noon** ([R55] §5.1.1). Only the first segment's opening day; Nov. 2 and Dec. 7 openers use the normal hours (§5.1.2).
- **VERIFIED: spring turkey closes at 1:00 p.m. every day** of the youth (Apr. 17–18, 2027) and regular (Apr. 19 – May 23, 2027) seasons; no mid-season switch to an afternoon close ([R45] §5.5).
- **VERIFIED: small game closed the first three days of buck firearms season (Nov. 23–25, 2026).** [R50] §3.4: "The hunting of small game is permitted beginning on the fourth day after the opening date of the buck firearms deer season, with the exception that the hunting of coyotes is permitted during the entire buck firearms season." [HT] p. 1 (PDF 5) adds that waterfowl on "lakes, rivers and waterways" and bear "in specified counties" stay legal. [R58] §3.9 "Concurrent hunting of waterfowl on major rivers, lakes, reservoirs, and wetlands is legal during the bucks-only deer season". [HT] scopes the closure to "counties having a buck firearms season" (Logan, McDowell, Mingo, Wyoming have none, [R45] §3.1.1); [R50] §3.4 has no county scope (question 9.6).
- **VERIFIED: Sunday hunting is legal statewide, but on private land only with the landowner's written consent.** [CODE20-2] §20-2-5(b): "it is lawful to hunt throughout the State of West Virginia on private lands on Sundays with the written consent of the private landowner pursuant to §20-2-7 of this code, and it is lawful to hunt throughout the State ... on federal land where hunting is permitted, in state forests, on land owned or leased by the state for wildlife purposes, and on land managed by the state for wildlife purposes pursuant to a cooperative agreement." [HT] p. 6 (PDF 10) same. [MB] PDF 3: "Waterfowl hunting is permitted on private and public lands ... on Sundays." Hours on Sunday are unchanged; this is a permission gate (on other days written permission is needed only on "fenced, enclosed, purple paint marked or posted lands", [HT] p. 1).
- **VERIFIED: coyote lights/night vision on public land stop Sept. 1 – Dec. 31** ([R45] §8.6.1.a); fox lights only Jan. 1 – Feb. 28 ([R45] §8.3.1). Methods-at-night rules, not shooting hours.
- **VERIFIED: trapping clock rules** (not hunting hours): "No traps may be set before 8:00 a.m. on the first day of a trapping season or either set or left set after noon on the last day" ([R45] §10.1).
- **VERIFIED (absence): no opening-day late start for deer, bear, turkey or waterfowl; no weekday closures; no county- or zone-scoped hours.** Searched [R45], [R55], [R57], [R58], [R59], [HT], [MB] for "noon", "a.m.", "p.m.", "Sunday" and weekday names (weekday names in [R45] occur only in season-date formulas): the only fixed-clock hours are the dove opener, spring turkey, and the two WMA rules in section 6. Duck season is one statewide zone ([R57] §4.1, no zones).

## 5. 2026-27 season dates

**VERIFIED** against the cited document; "✓" = I also checked it against the [R45] formula (derived, using the 2026–27 calendar).

**Migratory birds and waterfowl** (dates are printed in the rules, [R55] §4 and [R57] §4, and match [MB] PDF 3):

| Season | Dates |
|---|---|
| Mourning dove | Sept. 1 – Oct. 11; Nov. 2 – 15; Dec. 7, 2026 – Jan. 10, 2027 |
| Sora/Virginia rail | Sept. 1 – Nov. 9, 2026 |
| Wilson's snipe | Sept. 1 – Dec. 16, 2026 |
| Woodcock | Oct. 17 – Nov. 21; Nov. 30 – Dec. 8, 2026 |
| Ducks, mergansers, coots | Oct. 3 – 11; Nov. 7 – 15; Dec. 21, 2026 – Jan. 31, 2027 |
| Gallinules | Oct. 3 – 11; Dec. 2, 2026 – Jan. 31, 2027 |
| September Canada goose | Sept. 1 – 13, 2026 |
| Canada/white-fronted and snow/blue geese | Oct. 3 – 18; Nov. 7 – 15; Dec. 8, 2026 – Jan. 31, 2027 |
| Brant | Jan. 2 – 31, 2027 |
| Youth waterfowl | Sept. 19 and Oct. 31, 2026 ([R57] §8.1) |

**Big game and turkey** ([HT] p. iv, PDF 4, unless noted):

| Season | Dates |
|---|---|
| Deer archery and crossbow | Sept. 26 – Dec. 31, 2026 ✓ (last Saturday in Sept.) |
| Deer buck firearms | Nov. 23 – Dec. 6, 2026 ✓ (Monday before Thanksgiving, 14 days); closed in Logan, McDowell, Mingo, Wyoming ([R45] §3.1.1) |
| Deer antlerless (selected counties) | Oct. 22 – 25; Nov. 23 – Dec. 6; Dec. 10 – 13; Dec. 28 – 31, 2026 |
| Deer muzzleloader | Dec. 14 – 20, 2026 ✓ |
| Deer youth / Class Q / Class XS | Oct. 17 – 18 and Dec. 26 – 27, 2026 ✓ |
| Mountaineer Heritage (deer, bear, turkey) | Jan. 14 – 17, 2027 ✓ (second Thursday of January, 4 days) |
| State park deer hunts (permit) | Beech Fork Nov. 9–11, 16–18; Pipestem Nov. 11–13, 16–18; Stonewall Resort Nov. 2–4, 9–11, 16–18; Twin Falls Nov. 9–11, 2026 ([HT] p. 9, PDF 13) |
| Bear archery and crossbow | Sept. 26 – Dec. 31, 2026 |
| Bear gun (selected counties, by segment) | Aug. 29 – Sept. 7; Sept. 19 – 25; Oct. 3 – 9; Oct. 22 – 25; Nov. 23 – Dec. 6; Dec. 7 – 31, 2026 |
| Bear youth / Class Q / XS | Sept. 12 – 13 and Oct. 17 – 18, 2026 |
| Wild boar archery/crossbow | Sept. 26 – Dec. 31, 2026 and Feb. 5 – 7, 2027 ✓; firearms Oct. 24 – 31, 2026 ✓ and Feb. 5 – 7, 2027 ([HT] p. 43) |
| Fall turkey | Oct. 10 – 18, 2026 ✓ (all fall counties); reopens Oct. 26 – Nov. 1 or Oct. 26 – Nov. 15 in listed counties ([HT] p. 41, PDF 45) |
| **Spring turkey 2027** | **Published**: regular Apr. 19 – May 23, 2027; youth Apr. 17 – 18, 2027 ([HT] p. iv and p. 42, PDF 46). ✓ [R45] §5.2 "opens on the third Monday in April and runs for 35 consecutive days"; §5.3 "the Saturday and Sunday prior to the third Monday of April". |

**Small game, furbearers, crow** ([HT] p. iv; ✓ all against [R45] §8): squirrel Sept. 12, 2026 – Feb. 28, 2027 (youth Sept. 5 – 6); ruffed grouse Oct. 17 – Feb. 28; quail Nov. 7 – Jan. 2 (closed on Tomblin WMA); rabbit and hare Nov. 7 – Feb. 28; pheasant Nov. 7 – Jan. 2 (Hillcrest WMA Nov. 14 – Dec. 5); raccoon hunting Oct. 17 – Feb. 28; fox and bobcat hunting Nov. 7 – Feb. 28 (fox at night with lights Jan. 1 – Feb. 28); crow Oct. 1 – Nov. 21, 2026 and Jan. 1 – Mar. 6, 2027; coyote, skunk, opossum, woodchuck, weasel year-round.

- **Derived, UNVERIFIED**: urban deer/bear archery ([R45] §3.3.2, §4.7) "21 days prior to" Sept. 26 = Sept. 5 – Dec. 31, 2026, plus "the second Monday in January ... through January 31" = Jan. 11 – 31, 2027. Not checked against a 2026 municipal list.

## 6. Land with its own hours or closures

### 6a. Land with different daily hours (drawn land)

Both rules are in [R59] (eff. Sept. 1, 2026) and both fall on **Oct. 3 – 11, 2026** (the first duck segment). Clock: Eastern prevailing (section 2). **Both windows have already passed** for 2026-27 but are inside the regulation year.

| Site | Rule | Legal cite | County ([GIS]) | Clock |
|---|---|---|---|---|
| **Green Bottom WMA** (whole WMA) | Waterfowl only on the WMA Oct. 3–11; hours 30 min before sunrise **until noon** | **VERIFIED** [R59] §4.2–4.3: "Hunting on the Green Bottom WMA is restricted to waterfowl hunting only during the period commencing on October 3, 2026 and ending on October 11, 2026" and "Shooting and falconry hours for waterfowl are from 30 minutes before sunrise until noon during the period commencing on October 3, 2026 and ending on October 11, 2026." [MB] PDF 3 same. | Cabell, Mason | ET |
| **McClintic WMA, controlled waterfowl hunting area only** | Permit blinds Oct. 3–11; hours 30 min before sunrise **until noon**; no permit and normal hours rest of season | **VERIFIED** [R59] §3.2–3.3: "Shooting and falconry hours in the controlled waterfowl hunting area are from 30 minutes before sunrise until noon during the period commencing on October 3, 2026 and ending on October 11, 2026." [MB] PDF 3 "until noon (prevailing time) Oct. 3-11, 2026". | Mason | ET |

- **GIS, VERIFIED (live query 2026-12-06)**: `https://services.wvgis.wvu.edu/arcgis/rest/services/Applications/dnrRec_hunting/MapServer/10` "Recreational Lands" (polygons; 119 features; `AreaType` ∈ {SF, WMA, NFWMA}; name field **`Name`**; also `County_1`–`County_4`, `Owner`, `hWaterfowl`, `hDove`, `WebsiteURL`). Layers 9, 11, 12 are the same data at other scale ranges (layer 10 minScale 250000, maxScale 0). Features found: "Green Bottom Wildlife Management Area" (Cabell, Mason; 1,116 acres) and "McClintic Wildlife Management Area" (Mason; 3,393 acres). It is a MapServer; I queried with `returnGeometry=false` only.
- **Not found**: any polygon for McClintic's **controlled waterfowl hunting area**. [R59] §3.2 says it "is marked by signs in the field which are outlined on maps provided by the Division to the successful applicant". No layer in the dnrRec_hunting service carries it (layer list read). Drawing the whole McClintic WMA would over-apply the noon close.
- **Same-hours special area (not drawn)**: Stonewall Jackson Lake WMA (Lewis Co.) controlled dove fields, Sept. 1–2, permit only; [R59] §6.3 "noon until sunset on September 1, 2026 and from 30 minutes before sunrise until sunset during the remainder of the season" — identical to statewide dove hours. **VERIFIED**.

### 6b. Closures and access rules (summary)

**VERIFIED** unless noted. Warden Lake WMA: no waterfowl hunting (deed, [R59] §5.1; [MB] says "all hunting"). Hunting is barred in state parks except designated hunts, in safety zones of state forests and WMAs, and in Harpers Ferry NHP ([HT] p. 1); New River Gorge National Park closed, National Preserve open ([HT] p. 7). State parks, forests and WMAs are closed to the public 10 p.m. – 6 a.m. but licensed hunters "while hunting" are exempt ([R31] §2.11). Ohio River Islands NWR: hunters "may enter the refuge 1 hour before legal sunrise and must exit ... no later than 1 hour after legal sunset" for migratory, upland and big game ([CFR32] §32.67(b)(1)(ii), (2), (3)(i)), which rules out night raccoon/coyote/fox there; big game archery only. Canaan Valley NWR: same 1-hour access window for migratory birds ((a)(1)(ii)); "You may hunt coyote, raccoon, opossum, skunk, and fox at night, but you must obtain a Special Use Permit" ((a)(2)(ii)); upland closed Mar. 1 – Aug. 31 ((a)(2)(iv)). Neither refuge sets different shooting hours. Green Bottom and Fox Forest WMAs: bows, crossbows, single-shot muzzleloaders or T-or-smaller shotshells only ([R49] §3.6). National forest WMAs follow USFS rules not researched (UNVERIFIED).

## 7. Validity and publication timing

- **VERIFIED: the booklet's window is July 1 – June 30.** [HT] cover "JULY 2026 – JUNE 2027"; bag-limit year [R45] §3.11 "during the period from July 1 to June 30 of the following year". Licence validity period itself: not found in [HT] (searched "valid", "expire"); **UNVERIFIED**.
- **VERIFIED: [MB] covers "SEPTEMBER 2026 - JANUARY 2027"**; the migratory rules [R55]/[R57]/[R59] print literal 2026–27 dates and were filed Aug. 26, effective Sept. 1, 2026.
- **VERIFIED: 58 CSR 45 is re-filed every late summer**: SOS history shows effective dates 9/1/2025, 9/3/2024, 9/1/2023, 9/1/2022, 8/28/2021 … and 8/29/2026 (current). Its season dates are formulas (section 5), so most dates roll forward; county lists and bear/antlerless segments are "designated by the Natural Resources Commission and published annually by the Director" (e.g. §3.2, §4.1).
- **UNVERIFIED-live (archive copy only): release date** — [REL] "June 26, 2026 ... (WVDNR) today released its Hunting and Trapping Regulations Summary for the upcoming 2026-2027 seasons" (the earlier [HT0629] printing was created 2026-06-29, consistent). **VERIFIED**: [HT] p. iv says the migratory regulations are "available in August" ([MB] created 2026-08-27). [HT] p. 2 (PDF 6): public meetings on "proposed 2027-2028 regulations" March 9 and 11, 2027.
- **Fit to REGS_2026 (Aug. 1, 2026 – July 31, 2027)**: WV's own year is July 1 – June 30, like PA's. Everything needed (including spring turkey 2027) is published now.

## 8. Official source list (pollable)

1. WVDNR hunting regulations landing page (links both current PDFs): https://wvdnr.gov/hunting/hunting-regulations/ (Cloudflare blocks scripts; poll by hand or via the archive)
2. WVDNR season dates page: https://wvdnr.gov/hunting-seasons (not opened; same block)
3. Current PDFs (filenames change every printing): [HT] https://wvdnr.gov/wp-content/uploads/2026/07/Pub_Regs_HuntTrap_202627_DNR_WILD_20260724.pdf ; [MB] https://wvdnr.gov/wp-content/uploads/2026/08/Pub_Regs_MigBird2026_DNR_WILD_Rdr_Sprds_ADA.pdf
4. SOS rule pages (version list with Active/Historical, stable URLs): https://apps.sos.wv.gov/adlaw/csr/rule.aspx?rule=58-45 , ...?rule=58-55 , ...?rule=58-57 , ...?rule=58-59 , ...?rule=58-50 , ...?rule=58-46 ; agency list https://apps.sos.wv.gov/adlaw/csr/rule.aspx?agency=Natural%20Resources
5. W. Va. Code ch. 20 art. 2: https://code.wvlegislature.gov/20-2-5/ (PDF https://code.wvlegislature.gov/pdf/20-2/); DST https://code.wvlegislature.gov/5-1-25/
6. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
7. 50 CFR 32.67 (WV refuges): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.67
8. GIS: https://services.wvgis.wvu.edu/arcgis/rest/services/Applications/dnrRec_hunting/MapServer/10

## 9. Open questions / not verified

1. **Sun model** — recommend local sunrise/sunset at the hunter's spot (no table, no correction, no definition anywhere; section 1). High confidence there is nothing else to model.
2. **Sunday on private land** — legal only with the landowner's **written** consent ([CODE20-2] §20-2-5(b)). Ruling: show as a note on every rule (recommended), or as a land choice whose stricter default closes Sunday? The note is enough: the hours do not change.
3. **Spring youth turkey 1 p.m.** — recommend 1 p.m. ([R45] §5.5 says "seasons"; [HT] p. 42 prints it on the page that also carries the youth season). Low doubt.
4. **Fox at night outside Jan. 1 – Feb. 28** — the statute allows lights for fox without a date ([CODE20-2] §20-2-5(a)(3)); the rule allows night fox with lights only Jan. 1 – Feb. 28 ([R45] §8.3.1). Stricter reading (recommended for the note): no lights/night vision for fox Nov. 7 – Dec. 31. Whether fox may be hunted at night without lights in that window is not addressed.
5. **Small game, crow, furbearers have no hours** — recommend `none: true` ("no shooting hours set"), the plain reading of [R45] and [HT]; no WVDNR text says "any hour" in so many words.
6. **Small-game closure Nov. 23–25 scope** — [R50] §3.4 is unscoped; [HT] p. 1 limits it to "counties having a buck firearms season" (so not Logan, McDowell, Mingo, Wyoming). Recommend the stricter rule text: statewide closure, with the guide's county exception in the note.
7. **McClintic controlled area polygon** — none published; recommend site text on the McClintic WMA polygon ("controlled area only") rather than a drawn noon close.
8. **Green Bottom / McClintic dates are past** for 2026-27 (Oct. 3–11); include them only if the build wants complete dated site rules.
9. **Licence validity period** not confirmed (section 7).
10. **USFS national forest WMAs, state park permit-hunt rules (58 CSR 75 has no hours, searched), Corps lakes**: no separate hours found; refuge brochures not opened.
11. **Needs hand download** (Cloudflare 403 to automated fetch; not circumvented): https://wvdnr.gov/hunting/hunting-regulations/ (archive copy of 2026-11-29 used, UNVERIFIED-live), https://wvdnr.gov/hunting-seasons , https://wvdnr.gov/wvdnr-releases-hunting-and-trapping-regulations-summary-for-2026-2027-seasons/ (archive copy of 2026-07-11 used, UNVERIFIED-live). Claims resting only on these: the landing page links the 0724 booklet and [MB]; the June 26, 2026 release date.

## 10. Engine fit

Read-only: the header comment and helpers (lines 1–90) and the KY (664–740) and PA (742–826) entries of `ducktyping/public/shooting-hours-states.js`.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`, no `tzCounties`, no `tzSplit` (section 2).
- `regs`: WV's own July 1 – June 30 window like PA's (`{ from: D(2026,7,1), through: D(2027,6,30) }`), or REGS_2026; all needed 2026-27 and spring 2027 dates are published.
- `waterfowl` `SR(-30)`→`SS(0)`: ducks, geese, brant, coots, gallinules, mergansers, Sept. goose, youth days, rails, snipe, woodcock. No `teal`, no `lightgoose` rule.
- `dove` `SR(-30)`→`SS(0)` with `adjust: [{ on: D(2026,9,1), open: CLOCK(12), why: 'Opening day: dove hunting starts at noon.' }]` and the three-segment `season` (KY's dove uses `adjust.open` already).
- `deer` (deer, bear, boar, fall and Mountaineer Heritage turkey) `SR(-30)`→`SS(30)`.
- `springturkey` `SR(-30)`→`CLOCK(13)`, `season: [D(2027,4,17), D(2027,5,23)]`.
- `small`/`nohours` `none: true` for squirrel, rabbit, hare, grouse, quail, pheasant, crow, raccoon, fox, coyote, bobcat, with an `adjust` `{ from: D(2026,11,23), to: D(2026,11,25), closed: true, why: ... }` for the buck-season small-game closure (coyote excepted in the note).
- Green Bottom: `siteRules` `{ rules: ['waterfowl'], windows: [[D(2026,10,3), D(2026,10,11)]], close: CLOCK(12) }` on the GIS `Name` polygon. McClintic: same window as site text only (6a).
- Sunday written-consent rule: note text (or, if ruled, a `choice` with `adjust` `{ days: [0], when: ..., closed: true }`).
- Night methods (coyote lights public/private by date, fox lights Jan–Feb, NWR access windows): note text per the standing ruling.
- `sources`/`watch` from section 8.

**Needs something new**
- Nothing required. The one data gap is McClintic's controlled-area polygon (no official layer); it is a missing boundary, not a missing shape.

## 11. Verification pass (independent, 2026-12-06)

Second agent, same day. Nothing in sections 1 to 10 was taken on trust; the researcher's text above is unchanged except for three " **DISPUTED: see 11.n**" tags.

### 11.0 What I opened and how

- **Rules (58 CSR)**: read 58 CSR 45, 55, 57 and 59 in full (`pdftotext -layout` of the saved PDFs); read 46, 47 and 50 in full; read the Word texts (`textutil`) of 49, 58, 65 in full and grepped 31, 43, 51, 52 for hours terms. For every series cited I fetched the live SOS rule page (`apps.sos.wv.gov/adlaw/csr/rule.aspx?rule=58-NN`) and its `ruleview.aspx` page to get the Active filing's DocId, then downloaded the Active PDF (and Word for 49, 58, 65) with `curl` and compared bytes to the saved copy.
- **WVDNR booklets**: split [HT] (52 pp) and [MB] (5 pp) per page with `pdftotext -f N -l N`, checked every cited page, quote and the printed-page = PDF − 4 mapping (footers: PDF 4 "iv", PDF 5 "1", PDF 14 "10", PDF 46 "42"). Re-downloaded both live PDF URLs and compared SHA-256.
- **WVDNR HTML**: `https://wvdnr.gov/hunting/hunting-regulations/`, `https://wvdnr.gov/hunting-seasons/` and the 2026-27 release page all answered **HTTP 200 to a plain `curl` request today** (no Cloudflare block on this run). Live copies saved as `wvdnr-hunting-regulations-20261206-live.html` and `wvdnr-release-2026-27-regs-20261206-live.html` beside the archive copies.
- **W. Va. Code**: re-downloaded `code.wvlegislature.gov/pdf/20-1/`, `/20-2/`, `/5-1-25/`; text identical to the saved copies apart from the page footer. Read §20-2-5(a)(1), (a)(3), (a)(22), (b), §20-1-2 definitions ("Game birds", "Small game", "Big game"), §5-1-25.
- **eCFR**: fetched 49 CFR part 71, 50 CFR 32.67 and 50 CFR 20.133 from the versioner API at 2026-12-03 (titles 49 and 50 are "up to date as of 2026-12-03"; that is the newest date the API serves). All three are byte-identical to the saved 2026-12-01 copies. Read part 71 headings and §§71.4–71.5 myself.
- **GIS**: re-queried `dnrRec_hunting/MapServer` live (layers 9–12, `returnGeometry=false`).
- **Arithmetic**: recomputed every formula date in section 5 and the longitude span in section 1 from a 2026-27 calendar (`python3 -I`, `calendar`).
- Omission sweep: searched 58 CSR 45/46/47/49/50/55/56/57/58/59/65/31/43/51/52, W. Va. Code 20-1 and 20-2, [HT] and [MB] for "sunrise", "sunset", "shooting hours", "legal hours", "hunting hours", "daylight", "a.m.", "p.m.", "noon", "midnight", "Sunday", "night", "light", "half hour", "dark".

Scope: every VERIFIED claim in sections 1 to 4 and 6, every row of section 5, the legal-hierarchy line, and the VERIFIED lines of section 7. 83 claims checked; 80 confirmed as worded; 3 disputed.

### 11.1–11.3 Disputed claims

1. **Section 3, ducks/geese row: "Youth days use the same rule ([R57] §8)."** The citation does not say that. [R57] §8 (58CSR57 p. 5) has only dates and bag limits: §8.1 "The youth waterfowl hunting season for taking ducks, geese, coots, mergansers, and gallinules is open on September 19, 2026 and on October 31, 2026." and §8.2 (bag). No hours sentence. The conclusion is still right, but it rests on [R57] §5.1.1, which sets hours for those species with no season qualifier ("Shooting and falconry hours are from 30 minutes before sunrise until sunset"). Re-cite to §5.1.1; no data change.
2. **Section 3, crow row: "[HT] p. iv lists dates only".** [HT] p. iv (PDF 4) crow row also says: "Crow - Split Season Nuisance Crows: crows committing depredations upon ornamental or shade trees, agricultural crops, home gardens, livestock, or wildlife, or when concentrated so as to constitute a health hazard and or other nuisance may be killed at any time." The live `hunting-seasons` page repeats it. "No hours stated" for the crow season still holds, but the page is not dates-only: it carries an "at any time" nuisance-crow exception that the sheet does not mention. Suggest one line in the crow note.
3. **Section 3, row "Raccoon, opossum, skunk, weasel, woodchuck, bobcat (hunting) | no hours; night hunting allowed".** The cited proviso does not cover three of the six species. W. Va. Code §20-2-5(a)(3) bans "any artificial light or any night vision technology ... while hunting ... any wild bird or wild animal: Provided, That it is lawful to hunt or take coyote, fox, raccoon, opossum, or skunk by the use of artificial light or night vision technology". [HT] p. 1 (PDF 5) lists the same five: "may be used for taking coyote, fox, raccoon, skunk and opossum". **Weasel, woodchuck and bobcat are not in either list**, so lights and night vision are unlawful for them, and §20-2-5(a)(1) bans shooting at anything not "plainly visible". "No hours" stands for all six (no hours clause found), but "night hunting allowed" is supported only for raccoon, opossum and skunk. For weasel, woodchuck and bobcat the note should say "no shooting hours set; artificial light/night vision not allowed".

### 11.4 Claims I could not re-open

- None of the claims in sections 1 to 6 had to be left unchecked: every source re-opened live or byte-matched.
- Not re-checked (outside the required scope): section 9.10's "58 CSR 75 has no hours, searched". `58csr75.pdf` is a scan with no text layer and SOS offers no Word copy for it; I ran no OCR. The [HT0629] diff in the source list was not repeated.

### 11.5 Omissions found

1. **Wilson's snipe falls inside the buck-season small-game closure.** W. Va. Code §20-1-2: "'Small game' includes all game animals, fur-bearing animals and game birds except elk, deer, black bears, wild boars and wild turkeys", and "game birds" includes "(c) the limicolae, commonly known as shorebirds, plover, snipe, woodcock". Snipe season runs Sept. 1 – Dec. 16, 2026 ([R55] §4.3.1), so it is open Nov. 23–25. The waterfowl carve-outs ([R58] §3.9; [HT] p. 1) cover waterfowl only. Section 10 puts the Nov. 23–25 `closed` adjust on the `small`/`nohours` group only; snipe sits in the `waterfowl` group (SR(-30)→SS(0)) and would show as open. (No duck, goose, coot, gallinule, rail, dove or woodcock season is open Nov. 23–25, 2026, so snipe is the only migratory species affected this year.) Same county-scope question as 9.6.
2. **The [R50] §3.4 wording does not match the "three days" reading on its own.** "Beginning on the fourth day after the opening date of the buck firearms deer season": read literally, Nov. 23 + 4 = **Nov. 27**, which would close small game Nov. 23–26. The three-day reading (closed Nov. 23–25, reopens Thursday Nov. 26) is supported by [R50] §3.5.3 ("the first three days of buck firearms season") and [HT] p. 1 ("during the first three days of this season"). I agree with Nov. 23–25, but the build should cite §3.5.3 and [HT] p. 1 rather than §3.4 alone.
3. **Nuisance crows "may be killed at any time"** ([HT] p. iv; live season page). See 11.2.
4. **[MB]'s Sunday line leaves out the written-consent condition.** [MB] PDF 3: "Waterfowl hunting is permitted on private and public lands ... on Sundays." It does not repeat the statute's private-land condition ("with the written consent of the private landowner", §20-2-5(b)). This is a guide-vs-statute gap, not an hours conflict; the statute controls. Section 4 quotes [MB] without noting it.
5. **McClintic controlled-area clock times beyond the noon close** ([R59] §3.4.4 "must report to the McClintic WMA Office prior to 6:00 a.m. on the morning of the hunt"; §3.4.5 "return their controlled area hunting permits ... prior to 1:00 p.m. on the day of the hunt"). These are permit-administration times, not shooting hours. List them as site text at most.
6. **[R31] §2.11 has a caveat.** The 10 p.m. – 6 a.m. closure applies "Unless other operating hours are posted at all park entrances". Section 6b leaves this out. Access only, not shooting hours.
7. Checked and found nothing else: no other sunrise/sunset/clock hours rule in any text searched. Other clock hits are administrative only: the raccoon 6 a.m. bag day (in the sheet), trap set/pull times (in the sheet), the dog-chase ban "day or night, between May 1 and August 15" (§20-2-5(a)(22), dog training, not hunting hours), and office hours.

Minor quote-accuracy notes (not disputes): §71.4 prints "67°30″" (double prime), not "67°30′". [R59] calls the dove site "Stonewall Wildlife Management Area", [MB] says "Stonewall jackson Wildlife Management Area" and GIS has "Stonewall Jackson Lake Wildlife Management Area" (Lewis); same place. [HT] has six "sunrise" lines as stated, but section 3 cites five of them; the sixth is the p. 1 (PDF 5) prohibition "hunt deer, bear or boar between 1/2 hour after sunset and 1/2 hour before sunrise", which agrees.

### 11.6 Derived arithmetic recomputed

All section 5 ✓ dates are correct against a 2026-27 calendar. Last Sat. Sept. = Sept. 26. Monday before Thanksgiving (Nov. 26) = Nov. 23, +14 days = Dec. 6. Second Monday after Dec. 6 = Dec. 14, through Dec. 20. Third Sat./Sun. Oct. = Oct. 17–18. Dec. 26–27. Second Thu. Jan. 2027 = Jan. 14–17. Fourth Sat. Oct. = Oct. 24–31. First Fri. Feb. 2027 = Feb. 5–7. Second Sat. Oct. = Oct. 10, +9 days = Oct. 18, reopening on the second Monday after = Oct. 26. Third Mon. Apr. 2027 = Apr. 19, 35 days inclusive = May 23; youth Apr. 17–18. Second/first Sat. Sept. = Sept. 12 / Sept. 5–6. Sat. nearest Oct. 15 (Thu.) = Oct. 17. First Sat. Nov. = Nov. 7. First Sat. Jan. 2027 = Jan. 2. Hillcrest second Sat. Nov. / first Sat. Dec. = Nov. 14 / Dec. 5. Crow: Sat. before Nov. 23 = Nov. 21; first Sat. Mar. 2027 = Mar. 6 (2027 not a leap year, so Feb. 28). Urban: Sept. 26 − 21 = Sept. 5; second Mon. Jan. 2027 = Jan. 11. Longitude span: about 77.72°W to 82.64°W = 4.92° × 4 min = about 19.7 min, consistent with "~20 minutes". Small-game closure: see 11.5 item 2.

### 11.7 Edition check per main source (live, 2026-12-06)

| Source | Live check | In force? |
|---|---|---|
| [HT] | Live URL `…/2026/07/…_20260724.pdf` HTTP 200, SHA-256 `1192a786…7058` = saved copy; linked ("Download") from the **live** regulations page today | Yes, July 2026 – June 2027 |
| [MB] | Live URL `…/2026/08/Pub_Regs_MigBird2026_…_ADA.pdf` HTTP 200, SHA-256 `d629312e…ddcf` = saved copy; linked from the live regulations page | Yes, Sept. 2026 – Jan. 2027 |
| [LAND] | Live page fetched (200); links exactly the two PDFs above. Section 9.11's "UNVERIFIED-live" for the landing-page links can be read as verified live | Current |
| [REL] | Live page fetched (200): "June 26, 2026 ... (WVDNR) today released its Hunting and Trapping Regulations Summary for the upcoming 2026-2027 seasons" | Matches the sheet; release date now verified live |
| 58 CSR 45 | SOS: 8/29/2026 "Legislative Exempt Active" (9/1/2025 Historical); DocId 59563 PDF byte-identical | Yes |
| 58 CSR 55 / 57 / 59 | SOS: 9/1/2026 Active; DocIds 59564 / 59565 / 59566 byte-identical | Yes |
| 58 CSR 46 / 47 / 50 / 56 | SOS: 4/30/2026 Active; DocIds 58908 / 58912 / 58909 / 58910 byte-identical | Yes |
| 58 CSR 49 / 58 / 65 | SOS: 5/19/2025 Active; DocIds 58048 / 58052 / 58051, PDF and Word byte-identical | Yes |
| 58 CSR 31 / 43 / 51 / 52 / 75 | SOS rule pages: Active 6/1/2006, 5/9/1995, 7/1/1993, 4/20/2016, 8/9/2018 (matching the sheet's dates); files not re-downloaded | Yes (by SOS status) |
| W. Va. Code 20-1, 20-2, 5-1-25 | Live PDFs re-downloaded; text identical to saved copies apart from the page footer | Yes |
| 49 CFR 71 | eCFR at 2026-12-03 byte-identical to the saved 2026-12-01 copy; last content change 2016-10-17 | Yes |
| 50 CFR 32.67 / 20.133 | eCFR at 2026-12-03 byte-identical; 32.67 last amended 2026-09-01 (91 FR 56364) | Yes |
| [GIS] | Live re-query: layer 10 "Recreational Lands", 119 features, AreaType {NFWMA, SF, WMA}; layers 9/11/12 same 119 features at other scales; Green Bottom (Cabell, Mason; 1,116 ac), McClintic (Mason; 3,393 ac) as stated; no controlled-area polygon | Current |

Every main source is the edition now in force. No live file differed from its saved copy, so no `-live` PDF was needed. Only the two archive-only HTML pages got live copies.

## Group picks by state (X41) 2026-12-09

Owner decision X41. The `waterfowl` pick carried rails, snipe and woodcock, which 58 CSR 55 sets apart from the waterfowl rule (58 CSR 57): sora and Virginia rails Sept. 1-Nov. 9 (sec. 4.2; no king or clapper season), Wilson's snipe Sept. 1-Dec. 16 (sec. 4.3), woodcock Oct. 17-Nov. 21 and Nov. 30-Dec. 8 (sec. 4.4), all 30 minutes before sunrise to sunset (sec. 5.2-5.4). Read again in 58csr55.pdf and the migratory bird summary, 2026-12-09. Three new picks `rails`, `snipe`, `woodcock`, kind waterfowl. Gallinules stay with the waterfowl (58 CSR 57 lists them with ducks and coots).

- `waterfowl` season is now the union of its own dates: Sept. 1-13 (September Canada goose), Sept. 19 (youth), Oct. 3-18, Oct. 31 (youth), Nov. 7-15, Dec. 2-Jan. 31. It showed Sept. 1-Jan. 31 before. The youth-day words no longer mention rails, snipe or woodcock.
- The Nov. 23-25 closure (sheet 11.5, snipe is small game in W. Va. Code 20-1-2) moved to the `snipe` pick. No duck, goose, gallinule, rail or woodcock season is open those days, so no other pick needs it.
- Land: the Green Bottom and McClintic "waterfowl only" closures (58 CSR 59 sec. 3.2, 4.2, Oct. 3-11) now also shut the three new picks.
- Dove and the no-hours rules are unchanged.

## Gap pass 2026-12-09

Punch row WV2 (draw Warden Lake, Ohio River Islands NWR and Canaan Valley NWR) and the other area facts on disk the app did not show. Read in the saved files only; no download, no new layer request. The only layer copy on disk (`land/WV/recreational-lands.geojson`) holds Green Bottom and McClintic, and no refuge layer was ever fetched, so every area below except Green Bottom is undrawn: an `undrawn` site rule with its words in the `site` text of each pick it speaks to.

- **VERIFIED** Warden Lake WMA, all hunting barred: [MB] PDF 3 "Deed restrictions prohibit all hunting, including waterfowl, at Warden Lake Wildlife Management Area." [R59] §5.1 bars waterfowl only; the stricter is shown (S1), on every pick.
- **VERIFIED** No hunting in state parks, wildlife refuges or safety zones: [R47] §3.1 "Hunting is prohibited in State Parks and wildlife refuges, in safety zones in State Forests, and in safety zones in State Wildlife Management Areas, except State Park controlled deer hunts"; §3.1.1 Harpers Ferry NHP. [HT] p. 1 (PDF 5) the same. [HT] p. 7 (PDF 11) "Hunting is permitted on New River Gorge National Preserve, but is prohibited on New River Gorge National Park."
- **VERIFIED** Stonewall Jackson Lake WMA controlled dove fields, Sept. 1-2, 2026: dove only, by permit, "even if other hunting seasons run concurrently" ([R59] §6.2, 6.4; [MB] PDF 3); hours as statewide dove ([R59] §6.3; [MB] "follow the statewide shooting hours for mourning doves"). Open those days besides dove: waterfowl (Sept. Canada goose), rails, snipe, the deer pick (bear) and the no-hours game; woodcock and both turkeys are not.
- **VERIFIED** Green Bottom and Fox Forest WMAs weapon limit: [R49] §3.6 "A hunter may only use bows, crossbows, single-shot muzzle-loading firearms, or shotguns loaded with T or smaller shot to hunt wildlife within the boundaries of the Green Bottom and Fox Forest Wildlife Management Areas." Deer: [HT] p. 11 (PDF 15) "anything other than a bow, crossbow or single-shot muzzleloader on Green Bottom and Fox Forest WMAs"; [HT] p. 17 (PDF 21) Green Bottom deer "only be hunted with bows, crossbows or muzzleloaders". Drawn on Green Bottom (cached outline), all year, words only.
- **VERIFIED** Bright McCausland Homestead WMA, no bows or crossbows: [R49] §3.10; [HT] p. 3 (PDF 7), p. 11 (PDF 15).
- **VERIFIED** Hillcrest WMA pheasant Nov. 14-Dec. 5, 2026, cock birds, one a day: [HT] p. iv (PDF 4); [R45] §8.7.1, §9.10.1 (printed dates, nothing calculated).
- **VERIFIED** Quail closed on Tomblin WMA: [R45] §8.8.1; [HT] p. iv (PDF 4).
- **VERIFIED** Tomblin WMA bear Aug. 29-Sept. 7, 2026 by limited permit: [HT] p. 34 (PDF 38) "Bear hunting will be closed to hunters not holding a valid permit during this period on the WMA."
- **VERIFIED** Wilson Cove Study Area (Hardy County, George Washington NF): no buck firearms season ([R45] §3.1.1; [HT] p. 29, PDF 33); Nov. 23-Dec. 6, 2026 "only single shot muzzleloaders ... are legal for deer hunting" ([HT] p. 29 and p. 31, PDF 33 and 35; p. 17, PDF 21 "only muzzleloaders may be used during this period"). [R45] §3.5.2.b also allows bows and crossbows for antlerless deer in that segment; both readings are in the words, the booklet's (stricter) first.
- **VERIFIED** Ohio River Islands NWR: enter 1 hour before legal sunrise, out (parking areas included) 1 hour after legal sunset, for migratory birds, upland and big game ([CFR32] §32.67(b)(1)(ii), (b)(2), (b)(3)(i)); big game archery only ((b)(3)(ii)). Its lists open every West Virginia pick. The exit time is the close (B5) only for the no-hours game; everything else ends sooner statewide.
- **VERIFIED** Canaan Valley NWR: upland game shut Mar. 1-Aug. 31 ((a)(2)(iv)); its upland list ((a)(2)) has no quail, pheasant or weasel, so they are not open there (B12; minor members of the small game pick, words); crow is in its migratory list ((a)(1)), so the Mar. 1-6, 2027 crow days are not shut by (a)(2)(iv); night coyote, raccoon, opossum, skunk and fox by Special Use Permit ((a)(2)(ii)); No Rifle Zones archery, shotgun or muzzleloader for upland and big game ((a)(2)(iii), (a)(3)(i)). The 1-hour access window is for migratory birds only ((a)(1)(ii)), inside the statewide hours.
- **VERIFIED** McClintic controlled area permit times (words, not hours, as 11.5 item 5 advised): report before 6:00 a.m., return the permit before 1:00 p.m. ([R59] §3.4.4, 3.4.5).
- **VERIFIED** Wild boar only in Boone, Logan, Raleigh and Wyoming counties: [HT] p. 43 (PDF 47); [R45] §6.6 (counties designated by the Commission). Added to the deer note.
- Still open: drawing any of these. Needs the WVDNR Recreational Lands layer (services.wvgis.wvu.edu Applications/dnrRec_hunting MapServer 10) for Warden Lake, Stonewall Jackson Lake, Fox Forest, Bright McCausland Homestead, Hillcrest and Tomblin WMAs, and an FWS refuge boundary layer for the two refuges; Stonewall's controlled dove fields and the Wilson Cove Study Area have no layer named anywhere on disk. USFS rules for national forest WMAs are still not on disk (9.10).

## Zones from Census roads 2026-12-09

Ruling X32 (zone lines from Census TIGER roads where the agency publishes no layer). Read in the saved files only (58csr57.pdf, wv-migbird-2026-27.pdf, wv-hunttrap-2026-27-20260724.pdf, 58csr45-2026.pdf); no download, no GIS request.

**No line built: West Virginia has no zone that anything the page shows depends on.**

- **VERIFIED** Waterfowl is one statewide zone. [R57] §4 sets every duck, merganser, coot, gallinule, goose and brant season with no place named, and [MB] says West Virginia's resident-goose strategy allows "more liberal hunting seasons compared to neighboring states with migratory zones". No youth, veterans or military day is placed by zone. Dove, rails, snipe and woodcock ([R55]) are statewide too.
- **VERIFIED** The only road-described lines in the 2026-27 rules are not zones of any pick the page shows:
  - Antlerless deer split counties, [HT] pp. 22-23 (PDF 26-27), deciding antlerless bag limits and Class N seasons: Fayette "starting at the Raleigh County line, U.S. Route 19N to New River, then follow New River north to the Gauley River (at Gauley Bridge), then along the Gauley River to the Nicholas County line"; Greenbrier "starting at the Fayette County line, U.S. Route 60E to CR9, CR9N to U.S. Route 219, U.S. Route 219N to CR 11 (at Renick), CR 11E to Greenbrier River, south along the Greenbrier River to I-64, I-64E to CR 60/14, CR 60/14S to Monroe County line"; Kanawha "starting at the Clay County line at the Elk River, west along the Elk River to Charleston (intersection of I-64 with Corridor G), south along Corridor G to Lincoln County line"; Mineral "starting at the West Virginia-Maryland state line, U.S. Route 220S to SR 972, SR 972S to U.S. Route 50, U.S. Route 50W 60 to SR 93, SR 93S to Grant County line"; Raleigh "starting at the Wyoming County line, SR 99E to intersection with SR 3 (at Glen Daniel), then SR 3E to intersection with I-77/64 (at Beckley), then I-77N to Fayette County line"; Wayne "starting at the Lincoln County line, CR 21N to CR 25, CR 25W to SR 37 (at East Lynn), SR 37S to CR 30, CR 30W to SR 152, SR 152S to CR 36, CR 36W to West Virginia-Kentucky state line". The `deer` pick (deer, bear, boar) claims no season and shows no bag limit, so nothing turns on these lines.
  - Bear firearms seasons by part-county, [HT] pp. 38-39 (PDF 42-43), [R45] §4.1.1, 4.2.1 ("in counties or portions of counties"): Barbour "West of Route 92 and Route 250 from Belington to southern border of Barbour County" / "East of Route 92 or south of U.S. Route 33"; Braxton "West of I-79" / "East of I-79"; Clay "North of Elk River" / "South of Elk River"; Mineral "East of New Creek" / "West of New Creek"; Monroe "West of Route 219" / "East of Route 219"; Upshur "West of Route 20" / "East of Route 20". Bear has no pick of its own (it is in `deer`, which claims no season), and bear archery and crossbow are statewide ([R45] §4.3, 4.4).
- Left as they are (nothing to wire). If a bear pick is ever split out, these would be the lines: Clay (Elk River) and Mineral (New Creek) follow water and stay words (B6); the Barbour pair of descriptions do not describe the same line (Route 92 and Route 250 from Belington vs Route 92 or U.S. Route 33); a first look at the TIGER graph (tl_2023_54_prisecroads) routes Braxton's I-79 (`I- 79`) from the Lewis line to the Kanawha line with off_km 0.019, but `US Hwy 219` and `State Rte 20` cross the Monroe and Upshur outlines only once each in the file, so those two would need checking before any build. Of the deer split lines, Raleigh's (SR 99, SR 3, I-77/64) is all highway; the others use county roads (CR 9, CR 11, CR 60/14, CR 21...) or rivers, and SR 972 (Mineral) is not in the TIGER file.

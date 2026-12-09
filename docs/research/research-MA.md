# Massachusetts: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Tags:

- **VERIFIED**: I opened the cited official source myself in this session, live. URL, section and a short verbatim quote are given.
- **VERIFIED (archive)**: I opened an Internet Archive copy of an official mass.gov file, because mass.gov refuses automated fetches (see below). The text is the agency's, but the live file was not seen, so every such claim is **UNVERIFIED-live** until someone opens the live page by hand (section 9, "Needs hand download").
- **UNVERIFIED**: everything else.
- **derived**: my own arithmetic (date formulas, sun calculations). Never VERIFIED on its own.

## Sources and how they were read

**mass.gov refuses automated fetches.** Every mass.gov URL I tried (hunting-regulations, the 321 CMR 3.00 page, /doc/ downloads) returned HTTP 403 with a page titled "Not allowed | Mass Gov". I did not try to get around it. All MassWildlife material below comes from Internet Archive copies, fetched with the `id_` (raw) form of each URL. The Legislature (malegislature.gov), the eCFR and the GIS servers answered normally.

All files are saved in `shooting-hours-sources/MA/`:

| Key | File | Source URL | Edition evidence |
|---|---|---|---|
| [CMR] | 321cmr3-archive-20261031.html | archive copy of 2026-10-31 of https://www.mass.gov/regulations/321-CMR-300-hunting (not the live file) | The page header reads "Date: 09/25/2026", "Official Version: Published by the Massachusetts Register", and "This is an unofficial version of Commonwealth regulations". 3.02(2) is "Last Revised: 7-3-2026" and carries the 2026-27 dates. 3.02(4) is "Last Revised: September 25, 2026". This is the latest capture in the archive index (CDX checked 2026-12-06). |
| [MIG] | mg-migratory-archive-20261107.html | archive copy of 2026-11-07 of https://www.mass.gov/info-details/migratory-game-bird-hunting-regulations | Headed "2026–2027 Duck seasons". This page is Table 1 of 321 CMR 3.02(2): [CMR] links "table 1" to `/info-details/migratory-game-bird-hunting-regulations#season-dates-and-limits`. |
| [DEER] | mg-deer-archive-20261103.html | archive copy of 2026-11-03 of https://www.mass.gov/info-details/deer-hunting-regulations | Lists "2026 season dates" and "2027 season dates". |
| [TURK] | mg-turkey-archive-20261120.html | archive copy of 2026-11-20 of …/info-details/wild-turkey-hunting-regulations | "2026 hunting season dates". |
| [BEAR] [PHEA] [COY] [FOX] | mg-bear-archive-20260831.html, mg-pheasant-archive-20260812.html, mg-coyote-archive-20260712.html, mg-fox-archive-20260809.html | archive copies (dates as named) of …/info-details/{black-bear,pheasant,coyote,fox}-hunting-regulations | Each shows 2026 or 2026-27 dates. |
| [GEN] | mg-general-hunting-archive-20261204.html | archive copy of 2026-12-04 of …/info-details/general-hunting-regulations | Live in Dec. 2026. Contains one stale line ("Youth Deer Hunt Day, (Oct. 2, 2021)"). |
| [WMA] | mg-wma-regs-archive-20260418.html | archive copy of 2026-04-18 of …/info-details/wildlife-management-area-regulations | |
| [IDX] | mg-hunting-regulations-archive-20261129.html | archive copy of 2026-11-29 of https://www.mass.gov/hunting-regulations | The index of the pages above. |
| [GL] | mg-guide-landing-archive-20260712.html | archive copy of 2026-07-12 of https://www.mass.gov/how-to/get-the-guide-to-hunting-freshwater-fishing-and-trapping | |
| [GUIDE] | guide-2026-archive-20251229.pdf | archive copy of 2025-12-29 of https://www.mass.gov/doc/2026-guide-to-freshwater-fishing-hunting-and-trapping/download (linked from [GL] as "Click here to view the 2026 guide") | 60 pp., 35 MB. PDF created 2025-10-14 (InDesign). Page 57 prints "Distribution Date: Nov 22, 2025". **DISPUTED: see 11.3** This is a **calendar-2026** guide. Printed page = PDF page − 2; cited as "p. 55 (PDF 57)". **The 2027 guide was not obtained**: no archive copy exists. |
| [MGL] | mgl-c131-s{1,5,31,57,59,67,68,70,73,75}.html, mgl-c4-s10.html | https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section{n} and …/PartI/TitleI/Chapter4/Section10 (live) | Fetched 2026-12-06. |
| [CFR49] | ecfr-49cfr71-20261203.xml | eCFR API, 49 CFR part 71, point-in-time 2026-12-03 | |
| [CFR50] | ecfr-50cfr32-40-20261203.xml | eCFR API, 50 CFR 32.40 (Massachusetts), 2026-12-03 | Last amended "88 FR 74064, Oct. 30, 2023". |
| [OS] | gis-openspace-usfws-refuge-towns.json, gis-census2020-towns-lookup.json | MassGIS https://arcgisserver.digital.mass.gov/arcgisserver/rest/services/AGOL/openspace/FeatureServer/0 and …/AGOL/Census2020_Towns/FeatureServer/2 (live queries) | |
| [FWS] | gis-fws-ma-refuges.json, gis-fws-conte-divisions.json | https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (live) | |

**Legal hierarchy.** The guide and the web pages say they are summaries.
- **VERIFIED (archive)** [MIG]: "This page is to be used as a reference, it is not the entire law and is subject to change." [DEER] has the same sentence.
- **VERIFIED (archive)** [GL]: "NOTE: The printed 2026 Guide to Hunting, Fishing, and Trapping contains outdated information about deer hunting seasons."

The legal text is M.G.L. c. 131 plus 321 CMR 3.00. Even then, mass.gov's CMR copy is "unofficial" (official = Massachusetts Register, which I did not obtain).

---

## 1. How Massachusetts turns the sun into legal time

**Short answer:**
- The law says bare "sunrise"/"sunset", with no definition, table or reference city.
- The calendar-year guide prints a **Worcester** table with three town corrections (Boston −3, Springfield +3, Pittsfield +7).
- The agency's web pages send hunters to a third-party by-town sunrise site.
- **Recommended model: `local` (sun at the hunter's spot).** Confidence: fairly high. The table is not in the regulation, and it covers calendar 2026 only.

- **VERIFIED (archive): the rules use bare "sunrise"/"sunset".**
  - [CMR] 3.02(4)(c): "A person shall not hunt a deer during any period of the season except between ½ hour before sunrise and ½ hour after sunset Eastern Standard Time."
  - [CMR] 3.02(2)(c): "The hunting hours for migratory game birds shall be from ½ hour before sunrise to sunset".
  - Every other hours clause in 3.02 uses the same form (section 3).
- **VERIFIED (archive) absence: no definition anywhere in [CMR].** I searched the full 321 CMR 3.00 text for "sunrise", "sunset", "twilight" and "daylight". The only hits are hours clauses, "daylight fluorescent orange" (3.01(2)), and a falconry field-trial licence "valid only during daylight hours" (3.04). **DISPUTED: see 11.5**
- **VERIFIED absence: no definition in the statute.** In c. 131 §1 (definitions) I searched for "sunrise", "sunset" and "daylight" and found 0 hits. The statute itself uses the bare words, e.g. c. 131 §67: "between the hours of one half hour after sunset to one half hour before sunrise of any day throughout the year."
- **VERIFIED (archive): the guide prints a reference-town table.** [GUIDE] p. 55 (PDF 57), "2026 SUNRISE-SUNSET TABLE":
  - "Table shows Eastern Standard Time and daylight savings time—seen in bold."
  - "Data shown above is for Worcester, Massachusetts."
  - "BOSTON subtract 3 minutes; SPRINGFIELD add 3 minutes; PITTSFIELD add 7 minutes."
  - The same page, "HUNTING HOURS": "Generally, hunting hours are from 1/2 hour before sunrise to 1/2 hour after sunset on each day of open season. There are exceptions".
  - [GUIDE] p. 46 (PDF 48), migratory: "See page 55 for sunrise-sunset table."
- **VERIFIED (archive): the web pages point to a third-party by-town table, not the guide's.** [MIG], [DEER], [TURK], [BEAR], [COY], [FOX] and [PHEA] each say "Click here for a sunrise/sunset table." The link is `https://www.sunrisesunset.com/USA/Massachusetts/` (not an official site, not opened).
- **VERIFIED (archive) absence: nothing says the table is binding.** Searched [GUIDE] p. 55 and [CMR]. The table is not in 321 CMR 3.00, and no text calls it legal or official.
- **Derived, UNVERIFIED: the table is plain geometric sunrise and sunset at Worcester, converted to daylight time.** My NOAA-approximation values for Worcester (42.263 N, 71.802 W) are 7:16/4:26 on Jan. 1 and 7:13/4:18 on Dec. 21. The table prints the same. On Oct. 10 I get 6:54/6:14 EDT against the table's 6:54/6:13.
- **Derived, UNVERIFIED: how far the guide's method drifts from local sun.** The four printed corrections are whole-minute, town-only and year-round; elsewhere there is none.
  - The correct offset changes with season, because latitude matters too.
  - **Nantucket** sunrise is about 10 minutes *earlier* than Worcester's near the winter solstice (Dec. 21: −10.0 min). A Nantucket hunter using the Worcester or Boston table would start up to about 7–10 minutes later than local legal time. That error is conservative.
  - **Williamstown** (NW Berkshire) solstice sunset is about +4 min against Worcester. The "Pittsfield +7" correction would let a hunter shoot about 3 minutes past local sunset (+30). That error is not conservative.
  - Boston (−2.6 to −3.3) and Springfield (+2.6 to +3.7) fit their printed corrections within about 1 minute.
- **Recommendation:** use `local` (sun at the spot), with fidelity text saying Massachusetts law says only "sunrise"/"sunset".
  - The Worcester table is a calendar-2026 aid in a summary booklet.
  - The 2027 table (Jan.–Jul. 2027) was not obtained.
  - Open question 1.

## 2. Time zones

- **VERIFIED: the whole state is Eastern.** [CFR49] §71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5".
  - "Massachusetts" does not appear anywhere in part 71 (searched).
  - §71.5's line runs through MI/IN/KY/TN/GA/FL, far to the west.
  - **Derived:** Massachusetts' easternmost land (Nantucket, about 69.9° W) is west of 67°30′. So there are no counties on a minority clock and no split county.
- **VERIFIED (absence): no place legally sits in one zone but keeps another.** Searched [CFR49] and [CMR]; [CMR] never names any zone except "Eastern Standard Time" in the deer rule.
- **VERIFIED: Massachusetts observes daylight saving time by statute.** c. 4 §10: "the standard time in this commonwealth shall be one hour in advance of the United States standard eastern time" between the switch dates.
  - **The statute's dates are obsolete.** It says "the last Sunday in April" and "the last Sunday in October".
  - The actual dates (Nov. 1, 2026; Mar. 14, 2027) come from the federal Uniform Time Act (15 U.S.C. 260a, **not opened, UNVERIFIED**). The guide table's bold DST rows follow the federal dates (VERIFIED (archive): the March column turns to DST times from the 8th of March 2026; [GUIDE] p. 55).
- **VERIFIED (archive): one rule names its clock.** The deer rule says "½ hour after sunset **Eastern Standard Time**" ([CMR] 3.02(4)(c), quoted in section 1).
  - The deer seasons run during daylight time: early season from Sept. 21, youth Oct. 2–3, archery from Oct. 5, all before the Nov. 1 switch.
  - Sun-relative instants do not depend on the clock label. **Derived:** reading it as "an hour earlier on the wall clock" would be absurd.
  - Treat it as the ordinary local clock (open question 4).
- **Other fixed clock times name no zone** and are read on the local Eastern clock (EDT or EST as in force). All VERIFIED (archive):
  - spring turkey "12:00 P.M." (3.02(9)(d))
  - youth turkey "5:00 p.m."
  - coyote and fox "midnight" (3.02(3)(c))
  - WMA raccoon "9:00 P.M. to 3:00 A.M." (3.01(1)(m)2.)
  - Delaney and Ludlow "12:00 P.M." (3.03(1)(e), 3.03(3)(f))

## 3. Per-game shooting hours (statewide)

**Sunday is closed to all hunting by statute.** **VERIFIED** c. 131 §57: "Every Sunday shall be a closed season. Except as otherwise provided in sections four, thirty-one and thirty-seven, a person, on Sunday, shall not hunt any bird or mammal". The exceptions are §4 (Director's permits), §31 (commercial shooting preserves) and §37 (owner or tenant killing game damaging property). Falconry training and exercising are allowed on Sunday; falconry hunting of ducks is not ([CMR] 3.02(2)(d) "Hunting with falconry on Sundays is prohibited").

**Shotgun deer season (Nov. 30–Dec. 12, 2026) closes most other hunting.** **VERIFIED (archive)** [CMR] 3.02(4)(l): "During the shotgun deer season a person shall not hunt any bird or mammal … except for the hunting of deer or for the hunting of migratory game birds … for the hunting of coyote … or for the hunting of bear".

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, brant, mergansers, sea ducks, coot (regular, late goose, late snow goose, youth and veteran days) | 30 min before sunrise | sunset | **VERIFIED (archive)** [CMR] 3.02(2)(c) (quoted §1). Youth and veteran days: 3.02(2)(b) note C, "from ½ hour before sunrise to sunset". [MIG] "Hunting hours begin ½ hour before sunrise and end at sunset." |
| **Early Canada goose (Sept. 1–25, 2026)** | 30 min before sunrise | **30 min after sunset** | **VERIFIED (archive)** [CMR] 3.02(2)(c): "except that hunting hours for the Early Canada Goose seasons shall be from ½ hour before sunrise to ½ hour after sunset." The late Canada goose season keeps the sunset close (same clause). |
| Early teal | no season | | **VERIFIED (archive) absence**: [MIG] 2026-27 tables list no teal season. |
| Light-goose conservation order | none | | **VERIFIED (archive) absence**: [MIG] lists only regular and late snow goose seasons (sunset close). |
| Doves | no season | | **VERIFIED (archive) absence**: [CMR] 3.02(2)(a) defines migratory game birds as Anatidae, Rallidae and Scolopacidae only; [MIG] lists no dove. |
| Woodcock, snipe, Virginia and sora rail | 30 min before sunrise | sunset | **VERIFIED (archive)** [CMR] 3.02(2)(a), (c) (Rallidae and Scolopacidae are migratory game birds). |
| Crow (Mon, Fri, Sat only) | 30 min before sunrise | **30 min after sunset** | **VERIFIED (archive)** [CMR] 3.02(8)(b): "from ½ hour before sunrise to ½ hour after sunset"; (a) "every Monday, Friday, and Saturday of each week except during the period of April 11 through June 30, and except during the season when deer may be legally taken by means of a shotgun." 50 CFR 20.133 not opened. |
| Deer, every season and implement | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** [CMR] 3.02(4)(c) (quoted §1); [DEER] "Hunting hours begin ½ hour before sunrise and end ½ hour after sunset." |
| Black bear | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** [CMR] 3.02(1)(c); [BEAR] same. |
| Elk, moose, other big game | no season | | **VERIFIED** c. 131 §73: "A person shall not hunt a moose." No elk section in [CMR] 3.02 (VERIFIED (archive) absence; searched). |
| **Spring turkey** | 30 min before sunrise | **12:00 noon** | **VERIFIED (archive)** [CMR] 3.02(9)(d): "A person shall not hunt a wild turkey on any day during the spring season except during the period from ½ hour before sunrise to 12:00 P.M." [TURK] "end at noon." Applies on all land (no land split found). |
| **Youth turkey hunt day** (one Saturday) | 30 min before sunrise | **5:00 p.m.** | **VERIFIED (archive)** 3.02(9)(d): "…shall not hunt wild turkey except during the period from ½ hour before sunrise until 5:00 p.m." |
| Fall turkey | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** 3.02(9)(d) (fall clause); [TURK]. |
| **Pheasant, bobwhite quail** | **sunrise** | **sunset** | **VERIFIED (archive)** [CMR] 3.02(6)(f): "The hunting hours for pheasant and bobwhite quail on each calendar day of the open season shall begin at sunrise and end at sunset." [PHEA]. |
| Ruffed grouse | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** 3.02(6)(f). |
| Gray squirrel | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** 3.02(7)(d). |
| **Cottontail, snowshoe hare** | 30 min before sunrise | **conflict: CMR gives no close; guide and agency say midnight** | **VERIFIED (archive) both**. [CMR] 3.02(10)(e): "The hunting hours each calendar day of the open season shall begin at ½ hour before sunrise." (no end). [GUIDE] p. 44 (PDF 46): "Hunting hours begin 1/2 hour before sunrise and ends at midnight." p. 55: "Rabbit, hare, fox, and coyote hunting hours close at midnight." Stricter reading: **midnight** (open question 3). |
| **Coyote** | 30 min before sunrise | **midnight**; **30 min after sunset during shotgun deer season** | **VERIFIED (archive)** [CMR] 3.02(3)(c): "for coyote shall end at midnight; except during the shotgun deer season when the hunting hours shall end at ½ hour after sunset." [COY] same. |
| **Fox** (red, gray) | 30 min before sunrise | **midnight** | **VERIFIED (archive)** 3.02(3)(c) "for fox shall end at midnight". Fox hunting is closed in shotgun deer season (3.02(3)(b)). |
| Bobcat | 30 min before sunrise | 30 min after sunset | **VERIFIED (archive)** 3.02(3)(c). Zones 1–8 only. |
| **Raccoon, opossum** | **no hours (24 h)**, night hunting with lights allowed | | **VERIFIED (archive)** [GUIDE] p. 43 (PDF 45): "Raccoon and opossum may be hunted 24 hours per day. Exception: WMAs stocked with pheasant or quail during the pheasant or quail season, the hunting hours for raccoon and opossum are from 9:00 P.M. to 3:00 A.M." [CMR] 3.02(5)(b) gives seasons only (absence of hours searched). **VERIFIED** c. 131 §68: "A person shall not hunt any bird or mammal except raccoon or opossum by the aid or use of any artificial light". The WMA night window is in section 4 and section 6. |
| Unprotected species (English sparrow, starling, chipmunk, flying and red squirrel, porcupine, skunk, weasel, woodchuck) | **conflict: CMR none; guide's general rule 30/30** | | **VERIFIED (archive)** [CMR] 3.02(5)(b): they "may be hunted throughout Massachusetts from January 1 to the following December 31, except during the shotgun deer season" (no hours). [GUIDE] p. 55 "Generally, hunting hours are from 1/2 hour before sunrise to 1/2 hour after sunset". Stricter: 30/30 (open question 5). **DISPUTED: see 11.6** |
| Falconry | the quarry's hours | | **VERIFIED (archive)** [CMR] 3.04(10): falconers "shall abide by … all seasons, bag limits, hunting hours and other regulations". |
| **Night caliber rule (all game)** | | | **VERIFIED** c. 131 §67: no rifle larger than .22 LR or handgun larger than .38 "between the hours of one half hour after sunset to one half hour before sunrise". A methods rule, not hours, but it is what makes 24-hour raccoon and midnight coyote/fox legal only with small calibers. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: every Sunday is closed** (c. 131 §57). The agency pages repeat it: "Hunting is prohibited on Sundays." ([MIG], [DEER], [TURK]; VERIFIED (archive)).
  - **Exceptions:** commercial shooting preserves (§31; the preserve rules in 321 CMR 2.05 were not opened, so whether preserves hunt on Sunday in practice is UNVERIFIED), §4 permits, and §37 landowner damage kills.
  - Coyote and fox "midnight" closes on Saturday nights therefore end exactly at the start of the Sunday closure.
- **VERIFIED (archive): shotgun deer season, Nov. 30–Dec. 12, 2026 (Monday–Saturday; Sundays closed by statute).**
  - **Closed:** all hunting except deer, bear, coyote and migratory game birds ([CMR] 3.02(4)(l)). This covers pheasant, quail, grouse (3.02(6)(c)), rabbit and hare (3.02(10)(c)), squirrel (3.02(7)(b)), crow (3.02(8)(a)), fox (3.02(3)(b)), raccoon and opossum hunting (3.02(5)(b) "may be taken only by trapping during the shotgun deer season"), and the unprotected species (3.02(5)(b)).
  - **Coyote** closes at 30 min after sunset that fortnight, not midnight (3.02(3)(c)).
  - [GEN]: "During shotgun deer season all game hunting seasons are closed statewide except for deer, bear, coyote, and waterfowl."
- **VERIFIED (archive): Early Canada goose, Sept. 1–25, 2026**, closes 30 min after sunset (3.02(2)(c)). It is the only migratory exception. There is no teal season, no light-goose order and no noon opener ([MIG] tables, searched).
- **VERIFIED (archive): spring turkey closes at noon on every day of its season**, with no mid-season switch. The youth turkey Saturday closes at 5:00 p.m. (3.02(9)(d)).
- **VERIFIED (archive): WMA raccoon and opossum night window.** On every WMA not named in 3.01(1)(m)1. (and except Delaney and Flint Pond): "During the period from the first Friday after Columbus Day through the Saturday following Thanksgiving, night hunting of raccoon and opossum shall be permitted on these areas only between the hours of 9:00 P.M. to 3:00 A.M." (3.01(1)(m)2.).
  - **Derived:** Oct. 16–Nov. 28, 2026.
  - The guide words it differently (section 6 and open question 6).
- **VERIFIED (archive): crow is open only on Monday, Friday and Saturday**, and closed Apr. 11–June 30 and during shotgun deer season (3.02(8)(a)).
- **VERIFIED (archive) absence: no opening-day late start for any game.** Searched [CMR] for "noon", "12:00", "P.M." and "A.M.". The only clock times are spring turkey noon, youth turkey 5 p.m., the WMA raccoon window, the Delaney and Ludlow permit periods, trap-tending hours and bait-period ends. There are no fixed-clock openers and no county-scoped hours.
- **Zones change seasons, not hours.**
  - Waterfowl zones (Berkshire/Central/Coastal, plus a "Northern portion of coastal zone" for late goose) and wildlife management zones 1–14 are highway-bounded polygons ([CMR] 3.02(2)(a), 3.02(4)(o); VERIFIED (archive)).
  - Zones 13 (Dukes) and 14 (Nantucket) are whole counties.
  - Hours are identical in every zone.

## 5. 2026-27 season dates

"✓" means I checked the date against the [CMR] formula (derived). All rows are **VERIFIED (archive)** against the cited agency page unless marked.

| Season | Dates | Source |
|---|---|---|
| Early Canada goose (all zones) | Sept. 1–25, 2026 | [MIG] |
| Youth waterfowl; veterans/active-military waterfowl | Sept. 26 and Oct. 3, 2026 | [CMR] 3.02(2)(b) note C; [MIG] |
| Ducks, mergansers, sea ducks, coot, snow goose: Berkshire | Oct. 12–Nov. 28 and Dec. 14, 2026–Jan. 2, 2027 | [MIG] |
| Same: Central | Oct. 10–Nov. 28 and Dec. 15, 2026–Jan. 2, 2027 | [MIG] |
| Same: Coastal | Oct. 10–17 and Nov. 27, 2026–Jan. 27, 2027 | [MIG] |
| Canada goose, regular | as the duck dates (Berkshire Oct. 12–Nov. 28 only) | [MIG] |
| Canada goose, late | Berkshire Dec. 15, 2026–Feb. 13, 2027; Central Jan. 16–Feb. 13; Coastal (north coastal only) Jan. 28–Feb. 13, 2027 | [MIG] |
| Snow goose, late | Central Jan. 16–Feb. 13; north coastal Jan. 28–Feb. 13, 2027 | [MIG] |
| Brant | Coastal Nov. 27–Dec. 31, 2026 | [MIG] |
| Falconry ducks and coot | Oct. 10, 2026–Feb. 9, 2027 | [CMR] 3.02(2)(d); [MIG] |
| Woodcock | Oct. 1–Nov. 21, 2026 | [MIG] |
| Sora and Virginia rail | Sept. 1–Nov. 6, 2026 | [MIG] |
| Snipe | Sept. 1–Dec. 15, 2026 | [MIG] |
| Deer, early (zones 13–14) | Sept. 21–Oct. 1, 2026 ✓ | [DEER]; 3.02(4)(b) |
| Deer, youth | Oct. 2–3, 2026 ✓ (fourth Friday after Labor Day, and the Saturday) | [DEER] |
| Deer, archery | Oct. 5–Nov. 28, 2026 ✓ | [DEER] |
| Deer, paraplegic | Oct. 29–31, 2026 | [DEER] |
| Deer, shotgun | Nov. 30–Dec. 12, 2026 ✓ | [DEER] |
| Deer, primitive firearms | Dec. 14–31, 2026 ✓ | [DEER] |
| Deer, winter | zones 9, 10, 11: Jan. 1–30, 2027; zones 13–14: Jan. 1–Feb. 13, 2027 ✓ (the CMR's Jan. 31 and Feb. 14 are Sundays) | [DEER]; 3.02(4)(b)(i)–(ii) |
| Black bear | Sept. 7–Dec. 12, 2026 ✓ | [BEAR] |
| Fall turkey | Oct. 5–Nov. 28, 2026 (shotgun allowed Oct. 19–31) ✓ | [TURK] |
| **Spring turkey 2027** | **Not published.** [TURK] shows only 2026 (Apr. 25 youth; Apr. 27–May 23). By the rule (3.02(9)(b), (l)): youth **Apr. 24, 2027**, spring **Apr. 26–May 22, 2027**. **Derived, UNVERIFIED.** | |
| Pheasant, quail (zones 11–14) **DISPUTED: see 11.2** | Oct. 17–Dec. 31, 2026 ✓ (first Saturday after Columbus Day) | [PHEA]; [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |
| Ruffed grouse | Oct. 17–Nov. 28, 2026 | [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |
| Rabbit, hare | Oct. 17, 2026–Feb. 27, 2027 | [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |
| Gray squirrel | to Feb. 27, 2027. Opening conflict: [GUIDE] says Sept. 2, 2026; the rule's "first Tuesday after Labor Day" gives Sept. 8 (derived). Moot now. | [GUIDE]; 3.02(7)(b) |
| Crow | July 1, 2026–Apr. 10, 2027, Mon/Fri/Sat only | [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |
| Coyote | Oct. 17, 2026–Mar. 8, 2027 ✓ | [COY] |
| Fox | Nov. 2, 2026–Feb. 27, 2027 ✓ | [FOX] |
| Bobcat (zones 1–8) | Dec. 21, 2026–Mar. 8, 2027 ✓ | [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |
| Raccoon, opossum (hunting) | Oct. 1, 2026–Jan. 30, 2027 ✓ | [GUIDE] p. 55 (PDF 57) **DISPUTED: see 11.3** |

The [GUIDE] rows are from the calendar-2026 guide, printed in Oct. 2025. They match the CMR formulas except squirrel. The 2027 guide was not seen.

## 6. Land with its own hours or closures

Clock everywhere: Eastern (section 2).

### 6a. National wildlife refuges: upland and big game close at 30 min after sunset

**VERIFIED** [CFR50] 50 CFR 32.40, for each refuge below: "Upland and big game hunting hours are 1/2 hour before legal sunrise to 1/2 hour after legal sunset." Waterfowl hours there match the state's ("1/2 hour before legal sunrise to legal sunset"). **DISPUTED: see 11.1**

These refuges are drawn land because the state lets coyote and fox run to midnight, rabbit and hare to midnight, and raccoon and opossum 24 hours, while the refuges stop them at sunset + 30.

| Refuge | Cite | Species open there with state hours longer than the refuge's | Counties ([OS] town lookup) |
|---|---|---|---|
| Assabet River NWR | 32.40(a)(2)(ii) | fox, coyote, cottontail | Middlesex (Hudson, Maynard, Stow, Sudbury) |
| Great Meadows NWR | 32.40(b)(2)(ii) | coyote | Middlesex (Bedford, Billerica, Carlisle, Concord, Lincoln, Sudbury, Wayland) |
| Mashpee NWR | 32.40(c)(2)(ii) | coyote, fox, raccoon, opossum (also pheasant/quail, where the state's sunrise–sunset is stricter and governs) | Barnstable (Mashpee) |
| Oxbow NWR | 32.40(f)(2)(ii) | coyote, fox, cottontail | Middlesex (Ayer, Shirley), Worcester (Harvard, Lancaster) |
| Parker River NWR | 32.40(g)(2)(ii) | cottontail, hare, coyote, fox, raccoon, opossum; crow only Sept. 1–Feb. 28 (g)(1)(vi) | Essex (Ipswich, Newbury, Newburyport, Rowley) |
| Silvio O. Conte NFWR (MA units) | 32.40(h)(2)(ii) | "upland game" (species not listed) | Berkshire (Becket); Hampden (Chester, Holyoke, Longmeadow, Westfield); Hampshire (Chesterfield, Hadley, Middlefield, Northampton); Franklin (Greenfield, Sunderland) |

Notes on the table:
- Monomoy NWR allows waterfowl by boat only (32.40(d)), with no upland hours rule.
- Nantucket NWR (32.40(e)) has no hunting.
- Refuge spring turkey stays at the state's noon close, because both rules apply.

**GIS (VERIFIED, queried live 2026-12-06).**
- [FWS] FeatureServer/0, name field `ORGNAME`. All nine MA refuges are present, including "SILVIO O. CONTE NATIONAL FISH AND WILDLIFE REFUGE" (ORGCODE 53590). **DISPUTED: see 11.7**
- Conte spans four states; its MA units are among `DIVNAME`/`UNITNAME` values such as "Fort River Grasslands Division", "Mill River Division", "Westfield River Division" and "Quonatuck Division". Clip to the state boundary.
- MassGIS [OS] layer 0 also carries them: field `SITE_NAME` (e.g. "Parker River National Wildlife Refuge"), `MANAGR_ABRV` = 'USFWS', `TOWN_ID`.
- Counties come from `TOWN_ID` → Census2020_Towns/FeatureServer/2 `COUNTY20`.

### 6b. Wildlife management areas: raccoon and opossum night window

- **VERIFIED (archive)** [CMR] 3.01(1)(m)1.: on about 85 named WMAs (by district, e.g. Breakneck Brook, Hockomock Swamp, Savoy, Satan's Kingdom), night raccoon and opossum hunting is "permitted … between 1/2 hour after sunset and 1/2 hour before sunrise" with a handgun ≤ .38 or rifle ≤ .22.
- **VERIFIED (archive)** 3.01(1)(m)2.: on **all other WMAs** (except Delaney and Flint Pond, where it is barred), from the first Friday after Columbus Day through the Saturday after Thanksgiving, it is allowed **only 9:00 P.M.–3:00 A.M.** **Derived:** Oct. 16–Nov. 28, 2026.
- **VERIFIED (archive): the guide states the rule differently.** [GUIDE] p. 43 (PDF 45) ties the 9 p.m.–3 a.m. window to "WMAs stocked with pheasant or quail during the pheasant or quail season" (Oct. 17–Dec. 31, 2026). The guide has no list of stocked WMAs on that page.
  - The stricter union is: every WMA not on the (m)1 list, Oct. 16–Dec. 31.
  - This is a night-only window; per the standing ruling it is described in text, not modelled (open question 6).
- **GIS:** [OS] layer 0 has DFG-owned polygons, `FEE_OWNER` LIKE '%Fish and Game%' with `SITE_NAME` containing "WMA" (2,973 polygons, VERIFIED count query).
  - (m)1 names found: Breakneck Brook, Hockomock Swamp, Lake Warner, Mashpee Pine Barrens, Savoy, Satan's Kingdom.
  - "Salisbury Marsh WMA" was not found under that owner.
  - No attribute marks the (m)1 list or "stocked" status, so the split would be a hand-built name list.

### 6c. Closures and access rules (summary)

- **Delaney WMA** (Bolton and Harvard, Worcester; Stow, Middlesex; [OS] "Delaney Flood Control Site"). On designated early waterfowl days ("the first four days of the open waterfowl season" plus the first Saturday after the opener), permit hunters get either "½ hour before sunrise to 12:00 P.M." or "12:00 P.M. to sunset". Legal hours stay those of 3.02(2) (3.03(1)(a), (e), (i); VERIFIED (archive)). **Derived (Central zone):** Oct. 10, 12, 13, 14 and 17, 2026.
- **Ludlow WMA** (Hampden; "Stony Brook Wetlands Area").
  - It has the same AM/PM permit periods on opening day and on Tuesdays, Thursdays and Saturdays through the second Saturday after the opener.
  - "there shall be no hunting on Sundays, Mondays, Wednesdays, and Fridays" in that period. That is a weekday site closure. **Derived:** Oct. 10–24, 2026.
  - Hunting is allowed only Sept. 1–end of February.
  - All of this is valid "only during such time as there is a current and active Memorandum of Understanding between the Town of Ludlow and the Division" (3.03(3)(a), (m), (o)). MOU status is UNVERIFIED, and no polygon was found in [OS].
- **No hunting** at Flint Pond WMA in Tyngsborough (3.03(6)). Martin H. Burns WMA special rules are "(Reserved)" (3.03(2)).
- **Public land generally.** c. 131 §59 bars hunting on state, municipal and other public land unless the controlling authority permits it. It does not apply to state forests and parks (VERIFIED). DCR park and forest hunting rules, the Quabbin and Wachusett watershed hunts, Joint Base Cape Cod and other military land were **not researched**.
- **Tribal land.** **VERIFIED (archive)** 3.02(2)(i): "The Wampanoag Tribe of Gay Head (Aquinnah), a federally recognized tribe, may set migratory game bird seasons on Settlement Lands". [OS] has at least one parcel with `FEE_OWNER` "Wampanoag Tribe of Gay Head (Aquinnah)" (`OWNER_TYPE` 'G'). Whether the tribe sets hours, and Mashpee Wampanoag lands, were not checked.

## 7. Validity and publication timing

- **VERIFIED (archive): the state licence year is the calendar year.** [MIG]: "Unlike state licenses and stamps which are valid January 1–December 31, federal duck stamps are valid July 1–June 30." [DEER] ties Jan. 1, 2027 winter hunting to "2027 licenses/permits".
- **VERIFIED (archive): guides are calendar-year and come out around Dec. 1.** [GL]: "Every year, MassWildlife updates its summary of laws and regulations. … Guides for the next calendar year are available around December 1."
  - The 2026 guide was printed in Oct. 2025 (PDF metadata) and distributed in Nov. 2025 ([GUIDE] p. 55). **DISPUTED: see 11.3**
  - A 2027 guide is therefore probably out now, but it was not obtained (UNVERIFIED).
- **VERIFIED (archive): migratory dates are posted each summer.** [MIG]: "Seasons and bag limits for the upcoming season will be posted on this page in summer." 3.02(2) was revised 7-3-2026.
- **VERIFIED (archive): the CMR is amended mid-cycle.** 3.02(4) was revised Sept. 25, 2026 (winter deer season, the new youth deer formula). [GL] warns the printed 2026 guide's deer seasons are outdated.
- **Most dates are standing formulas in the CMR** (deer, bear, turkey, upland, furbearers), so 2027 dates can be derived. Waterfowl dates are re-adopted each year.
- **Fit to REGS_2026 (Aug. 1, 2026–July 31, 2027).** All fall and winter rules are in hand. Spring 2027 turkey is unpublished but formula-derived. The 2027 sunrise table is not seen (irrelevant under `local`).

## 8. Official source list (pollable)

1. MassWildlife hunting regulations index: https://www.mass.gov/hunting-regulations
2. 321 CMR 3.00 (unofficial copy): https://www.mass.gov/regulations/321-CMR-300-hunting
3. Guide landing page (stable; the PDF slug carries the year): https://www.mass.gov/how-to/get-the-guide-to-hunting-freshwater-fishing-and-trapping
4. Migratory game bird page (= CMR Table 1): https://www.mass.gov/info-details/migratory-game-bird-hunting-regulations
5. Species pages: https://www.mass.gov/info-details/deer-hunting-regulations , …/wild-turkey-hunting-regulations , …/black-bear-hunting-regulations , …/pheasant-hunting-regulations , …/coyote-hunting-regulations , …/fox-hunting-regulations , …/bobcat-hunting-regulations , https://www.mass.gov/topics/other-small-game
6. General rules and WMA rules: https://www.mass.gov/info-details/general-hunting-regulations , https://www.mass.gov/info-details/wildlife-management-area-regulations
7. Season summary (slug carries the year): https://www.mass.gov/info-details/2026-hunting-and-freshwater-fishing-season-summary
8. M.G.L. c. 131: https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131 (§57 Sundays, §67 night calibers, §68 lights); c. 4 §10: https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section10
9. 50 CFR 32.40: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.40 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
10. GIS: https://arcgisserver.digital.mass.gov/arcgisserver/rest/services/AGOL/openspace/FeatureServer/0 ; https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0

## 9. Open questions / not verified

1. **Local sun or the Worcester table?** The law says only "sunrise"/"sunset". The table is in a summary guide, and the web pages point to a by-town third-party site.
   - Recommend **local sun**. The table's town corrections err by up to about 7–10 min on the Islands (conservative) and about 3 min in the NW Berkshires (not conservative), derived. **DISPUTED: see 11.4**
2. **No definition of sunrise** (upper limb, refraction). Recommend the standard −0.833° geometric sunrise, which the guide table matches at Worcester (derived).
3. **Rabbit and hare close.** The CMR text states only an opening time. The guide and agency say midnight.
   - Recommend **midnight**: stricter than "no close", and the agency's stated rule.
   - Have someone read the official Massachusetts Register text; the mass.gov HTML copy may be truncated (its turkey section is visibly garbled).
4. **Deer "Eastern Standard Time."** Recommend reading it as the local clock, since sun-relative instants do not change. Ruling: confirm the app shows EDT before Nov. 1 with no note, or adds one.
5. **Unprotected species (woodchuck etc.).** The CMR has no hours; the guide's general rule is 30/30. Recommend **30/30** (stricter, per the standing ruling) with a note.
6. **WMA raccoon window scope.**
   - The CMR says all WMAs not on the (m)1 list, Oct. 16–Nov. 28, 2026.
   - The guide says stocked WMAs during pheasant season (to Dec. 31).
   - Recommend text stating the stricter union (non-listed WMAs, Oct. 16–Dec. 31, 9 p.m.–3 a.m.). Not modelled.
7. **Spring 2027 turkey dates** are not published. Recommend no spring window until the agency posts 2027 dates; the derived Apr. 24 / Apr. 26–May 22 can go in a note marked unconfirmed.
8. **Squirrel opener conflict** (guide Sept. 2 vs rule Sept. 8, 2026). Past; no action except to treat the guide's dates as lower authority.
9. **Commercial shooting preserves on Sunday** (c. 131 §57 exception for §31): 321 CMR 2.05 not opened. Recommend a note, not a rule.
10. **Ludlow WMA MOU status, DCR lands, Quabbin/Wachusett hunts, military land, tribal lands**: not researched.
11. **15 U.S.C. 260a** (DST dates) not opened. The state statute's own dates are obsolete.
12. **50 CFR 20.133 (crow)** and the federal frameworks were not opened. The state's crow and waterfowl hours were taken from the CMR.

**Needs hand download** (mass.gov returned "Not allowed", HTTP 403, to automated fetches; every agency claim above rests on archive copies):
- https://www.mass.gov/regulations/321-CMR-300-hunting (confirm the text matches the 2026-10-31 archive)
- https://www.mass.gov/how-to/get-the-guide-to-hunting-freshwater-fishing-and-trapping and the **2027 guide** PDF it links (expected around Dec. 1, 2026; not archived)
- https://www.mass.gov/info-details/migratory-game-bird-hunting-regulations , …/deer-hunting-regulations , …/wild-turkey-hunting-regulations , …/coyote-hunting-regulations , …/fox-hunting-regulations , …/pheasant-hunting-regulations , …/black-bear-hunting-regulations , https://www.mass.gov/topics/other-small-game
- https://www.mass.gov/doc/2026-guide-to-freshwater-fishing-hunting-and-trapping/download (confirm it matches the archive copy of 2025-12-29)

## 10. Engine fit

I read (read-only) the header comment and helpers (lines 1–90) and the KY and PA entries (lines 664–814) of `ducktyping/public/shooting-hours-states.js`, and grepped for `clock` handling.

**Fits existing shapes**
- `method: 'local'`, `tz: 'ET'`, no `tzCounties`, no `tzSplit` (section 2). `regs: REGS_2026` covers the fall and winter rules.
- Sun offsets:
  - waterfowl/woodcock/snipe/rails `SR(-30)`–`SS(0)`
  - early Canada goose `SR(-30)`–`SS(30)` with `season: [D(2026,9,1), D(2026,9,25)]`
  - deer/bear/fall turkey/grouse/squirrel/bobcat/crow `SR(-30)`–`SS(30)`
  - pheasant/quail `SR(0)`–`SS(0)`
- Spring turkey `close: CLOCK(12)`. Youth turkey: `adjust {on: D(2027,4,24), close: CLOCK(17)}`, but only once 2027 dates are published.
- Sunday: `adjust {days: [0], closed: true}` on every rule (as PA).
- Shotgun deer season closures: `adjust {from: D(2026,11,30), to: D(2026,12,12), closed: true}` on upland/small game, crow and fox. Coyote gets `{from…to…, close: SS(30)}` instead.
- Crow: `days: [0,2,3,4]` closed, plus the Apr. 11–June 30 and shotgun-season closures.
- Raccoon/opossum: `none: true`, with a note covering lights, the §67 caliber limit and the WMA window.
- NWR upland close at `SS(30)`: `siteRules` with `own: true` text, keyed to the FWS layer (as KY's `ky-refuge`).
- `sources`/`watch` map to section 8.

**Needs something new**
1. **midnight-close**: coyote, fox and (ruled) rabbit/hare close at midnight. `CLOCK(24)` (1440 min) is not used by any state today. Whether `E.centralToUtc(…, 1440)` rolls to the next day correctly is unverified; it needs a check, or a 23:59 workaround with a note.
2. **night-only-window**: WMA raccoon/opossum 9 p.m.–3 a.m. (text only, per ruling).
3. **weekday-site-closure**: Ludlow WMA (no hunting Sun/Mon/Wed/Fri, Oct. 10–24, 2026), if the MOU holds.
4. **zone-scoped-override**: waterfowl zones and the north-coastal late-goose area are highway-bounded. They change only which seasons are open, not hours, so they are needed only if the page reports "season open". WMZ 1–14 (deer winter season, bobcat, quail) are similar.
5. **tribal-land**: Aquinnah Settlement Lands may set their own migratory seasons.
6. **Guide/CMR conflicts carried as stricter defaults** (rabbit midnight, unprotected species 30/30): no new shape needed, but the rule notes must say which source gives the time.

## 11. Verification pass (independent, 2026-12-06)

### 11.0 What I opened and how

- **mass.gov live:** `curl` of the 321 CMR 3.00 page, the guide landing page and the migratory page returned HTTP 403 "Not allowed" again. I did not try to get around it. So every agency claim below was checked against Internet Archive copies only.
- **Archive copies:** I queried the Wayback CDX index for each mass.gov page. In every case the saved file is still the newest 200 capture. I re-downloaded the `id_` copies of [CMR] (2026-10-31) and [MIG] (2026-11-07); after gunzip they are byte-identical to the saved files. The SHA-1 digests of [COY], [GL], [WMA] and [GUIDE] match their CDX entries.
- **Text:** I converted every saved HTML file to text and ran `pdftotext` on guide pages PDF 45, 46, 48, 57 and 58. I read 321 CMR 3.01 to 3.04 in full.
- **Live fetches:**
  - malegislature.gov: c. 131 §§1, 4, 5, 31, 37, 57, 59, 67, 68, 70, 73, 75 and c. 4 §10. All saved sections are text-identical to the live pages.
  - eCFR: 49 CFR part 71 and 50 CFR 32.40, point-in-time 2026-12-03 (both titles are "up to date as of 2026-12-03"). Both are byte-identical to the saved files.
  - GIS: FWS FeatureServer/0, and MassGIS openspace/0 and Census2020_Towns/2.
- **My own arithmetic:** a NOAA-algorithm sun script (−0.833°), and the calendar formulas.
- **Coverage:** I checked every claim in sections 1 to 4, every hours or clock claim in sections 5 and 6, and the large majority of the other section 5 and 6 claims (all section 5 dates, all refuge citations and town lists, and the GIS counts and names).

**Confirmed (selected):**
- Every hours quote in sections 1, 3 and 4 is at the cited CMR paragraph and says what the sheet says:
  - 3.02(1)(c), (2)(c), (3)(c), (4)(c), (6)(f), (7)(d), (8)(b), (9)(d) and (10)(e)
  - 3.01(1)(m) and (m)2.
  - 3.03(1)(e) and 3.03(3)(f)
- Statute and federal quotes: c. 131 §§57, 67, 68, 73 and 59; c. 4 §10; 49 CFR 71.4. "Massachusetts" does not appear in part 71. §71.5 covers only MN/MI/WI, IN/IL, KY, TN, GA/AL and FL.
- Guide quotes: pp. 43, 44, 46 and 55, including the Worcester table with Jan. 1 7:16/4:26, Dec. 21 7:13/4:18 and Oct. 10 6:54/6:13, and the DST switch on Mar. 8 and Nov. 1, 2026.
- Season dates: every [MIG], [DEER], [TURK], [BEAR], [COY] and [FOX] date in section 5.
- Formulas I recomputed and that agree with the sheet:
  - Labor Day Sept. 7 and Columbus Day Oct. 12, 2026; Thanksgiving Nov. 26, 2026.
  - Deer: youth Oct. 2–3, early Sept. 21–Oct. 1, archery Oct. 5–Nov. 28, shotgun Nov. 30–Dec. 12, primitive Dec. 14–31.
  - Fall turkey shotgun period Oct. 19–31.
  - 2027 spring turkey: youth Apr. 24, season Apr. 26–May 22.
  - WMA raccoon window Oct. 16–Nov. 28; Ludlow Oct. 10–24.
  - Days that are Sundays: Jan. 31 and Feb. 14, Feb. 28, Dec. 20 and Nov. 1.
  - DST: Nov. 1, 2026 and Mar. 14, 2027.
- Refuges: all six refuge "Upland and big game hunting hours" citations, their species lists and their town and county lists (live GIS), plus the openspace count of 2,973.

### 11.1–11.7 Disputed claims

1. **§6a: "Waterfowl hours there match the state's."** That is wrong during the Early Canada goose season (Sept. 1–25, 2026).
   - The state allows ½ hour after sunset that season. [CMR] 3.02(2)(c): "except that hunting hours for the Early Canada Goose seasons shall be from ½ hour before sunrise to ½ hour after sunset."
   - Every refuge that allows waterfowl hunting stops it at sunset: "Migratory waterfowl hunting hours are 1/2 hour before legal sunrise to legal sunset." This is 50 CFR 32.40(a)(1)(vii), (b)(1)(vii), (c)(1)(vi), (f)(1)(vii), (g)(1)(vii) and (h)(1)(iv).
   - So on Assabet River, Great Meadows, Mashpee, Oxbow, Parker River and Conte, early-goose shooting ends 30 minutes earlier than the state's rule. The §6a refuge rules need an early-goose `SS(0)` close as well as the upland `SS(30)` close.
2. **§5 row "Pheasant, quail (zones 11–14)."** Only quail is limited to zones 11–14; pheasant is statewide.
   - [CMR] 3.02(6)(b): "Pheasants may be hunted throughout Massachusetts from the first Saturday after Columbus Day to December 31; … Bobwhite quail may be hunted in Zones 11 through 14".
   - [GUIDE] p. 56 (PDF 58) has the same split: "Pheasant  Zones 1–14  Oct. 17–Dec. 31"; "Quail  Zones 11–14  Oct. 17–Dec. 31".
3. **Guide page citations.** These claims cite [GUIDE] "p. 55 (PDF 57)" (§5 rows for pheasant, grouse, rabbit and hare, crow, bobcat and raccoon), "Page 57 prints 'Distribution Date: Nov 22, 2025'" (source table), and "([GUIDE] p. 55)" (§7).
   - Printed p. 55 (PDF 57) has only the sunrise-sunset table and the "HUNTING HOURS" list. It has no season dates and no distribution date.
   - The dates and "Distribution Date: Nov 22, 2025" are on printed p. 56 (PDF 58), "HUNTING SEASONS SUMMARY".
   - The dates themselves match. Only the page citation is wrong.
4. **§9 OQ1: Island error "(conservative)".** This is true only for the morning start. I recomputed it (derived).
   - Nantucket sunset is earlier than Worcester's by 6.9 min on Sept. 21, 6.0 on Oct. 10, 3.6 on Dec. 21 and 10.2 on June 21.
   - A Nantucket hunter using the Worcester table would close about 4–7 minutes late in Sept.–Oct. With the Boston −3 correction it is about 1–4 minutes late. That is not conservative.
   - §1's sunrise statement (Dec. 21: −10.0 min) is correct as far as it goes. I reproduce it, Williamstown's +4.1 sunset, and Boston and Springfield within 1 minute.
5. **§1 absence claim: "The only hits are hours clauses, 'daylight fluorescent orange' … and … 'valid only during daylight hours'."** [CMR] has other sunrise/sunset hits that are neither hours clauses nor the two named:
   - 3.02(5)(b): "During the period from sunset of one day to sunset of the following day, a person shall not kill or take by hunting more than three raccoons".
   - 3.02(4)(b): slug and buckshot shells may be possessed only "on a skeet, trap or target range between sunrise and sunset".
   - The conclusion still stands: there is no definition of sunrise or sunset.
6. **§3 unprotected-species row.** The sheet puts English sparrow and starling under the [CMR] 3.02(5)(b) quote ("they may be hunted throughout Massachusetts from January 1…").
   - 3.02(5)(b) covers only "those mammals named in the last paragraph of G.L. c. 131, § 5".
   - The birds' year-round status comes from c. 131 §5 (live): "this section shall not be construed to prohibit the hunting … of any English sparrow, crow, jay, starling, chipmunk, fox, …". It also comes from [GEN] and [GUIDE] p. 56.
   - The hours conclusion (no CMR hours; guide general rule 30/30) is unaffected.
7. **§6a GIS: "All nine MA refuges are present."** The FWS layer has ten Massachusetts refuges by `ORGNAME`. They include NOMANS LAND ISLAND NWR (also in MassGIS, Chilmark, Dukes) and MASSASOIT NWR (Plymouth). Neither is listed in 50 CFR 32.40, so this does not change any hours.

### 11.8 Could not re-open

- **Live mass.gov:** every page and the guide PDF return HTTP 403 to automated fetches. Every "VERIFIED (archive)" claim is still unconfirmed against the live file. Under could-not-re-open-live: [CMR], [MIG], [DEER], [TURK], [BEAR], [PHEA], [COY], [FOX], [GEN], [WMA], [IDX], [GL] and [GUIDE].
- **The 2027 guide** and a 2027 season summary: no capture exists. CDX prefix searches for `www.mass.gov/doc/2027-` and `…/info-details/2027-hunting-and-freshwater-fishing-season-summary` returned nothing.
- **The official Massachusetts Register text of 321 CMR 3.00:** not freely available online; not obtained.
- **Not opened by the researcher and not opened by me:** sunrisesunset.com (not an official source), 15 U.S.C. 260a, 50 CFR 20.133 and 321 CMR 2.05. Those claims stay UNVERIFIED as the sheet already says.

### 11.9 Omissions (hours-related rules in the sources that the sheet does not carry)

1. **c. 4 §10 settles open question 4.** Its second sentence (live) says: "in all laws, statutes, orders, decrees, rules and regulations relating to the time … it shall be understood and intended that the time shall be United States standard eastern time as changed by this section."
   - So the deer rule's "Eastern Standard Time" (3.02(4)(c)) means the clock in force, including daylight time.
   - This supports the sheet's recommendation with a statute, not just an argument.
2. **Crow closure may cover more than the shotgun season.** 3.02(8)(a) closes crow "during the season when deer may be legally taken by means of a shotgun".
   - Read literally, that also covers the Youth Deer Hunt (Oct. 2–3, 2026) and the paraplegic hunt (Oct. 29–31, 2026). Both allow shotguns for deer (3.02(4)(b)).
   - The sheet applies the closure to Nov. 30–Dec. 12 only. [GUIDE] p. 56 says only "closed during shotgun deer season".
   - Crow days affected: Fri. Oct. 2, Sat. Oct. 3, Fri. Oct. 30 and Sat. Oct. 31. This needs a ruling.
3. **Youth upland training days are missing from §5.** 3.02(6)(d) allows them "on the first six Saturdays preceding Columbus Day". [GUIDE] p. 56 lists the pheasant "Youth Hunt Sept. 5, 12, 19 and Oct. 3, 10" (2026).
   - The CMR gives no separate hours for those days. If they count as open-season days, pheasant and quail hours are sunrise to sunset (3.02(6)(f)).
4. **A former WMA hours rule was repealed.** [GUIDE] p. 55 says: "Hunters targeting game other than pheasant and quail on pheasant and quail-stocked WMAs are no longer restricted to hunting from sunrise to sunset … Pheasant and quail hunting hours on all public and private land statewide are now from sunrise to sunset."
   - No such restriction appears in the current [CMR]. This confirms that no stocked-WMA hours rule should be modelled.
5. **Raccoon bag day.** The raccoon bag-limit day runs "from sunset of one day to sunset of the following day" (3.02(5)(b); [GUIDE] p. 43). It is sun-anchored, but it is not a shooting-hours rule.
6. **Range-only ammunition.** Slug, buckshot and lettered-shot possession is allowed outside the deer shotgun seasons only "on a skeet, trap, or target range between sunrise and sunset" (3.02(4)(b); [GEN]).
7. **More Sunday rules.**
   - c. 131 §57 also bars carrying "a rifle, shotgun or bow and arrow" on Sunday "in any place where birds or mammals might be found". It expressly allows "the taking of mammals by means of traps" on Sunday.
   - [GEN]: "Target shooting on Sunday except on one's own property or on a recognized shooting range" is prohibited.
8. **Refuge access windows (not shooting hours).**
   - Hunters may enter 1½ hours before legal shooting hours and must exit 1½ hours after them at Assabet, Great Meadows, Mashpee and Oxbow (32.40(a)(1)(i), (b)(1)(i), (c)(1)(i), (f)(1)(i)).
   - Parker River: ½ hour ((g)(1)(i)).
   - Conte: "1 1/2 hours before legal sunrise until 1 1/2 hours after legal sunset" ((h)(1)(i)).
   - Parker River's Plum Island deer hunt is "the first Wednesday and Thursday of the State shotgun deer season" ((g)(3)(ii)(A)). That is Dec. 2–3, 2026 (derived).
9. **Trapping clock times** (not hunting): no trap on another's land "between April 16 of any year and 6:00 A.M. on the following November 1", and traps must be visited "between the hours of 4:00 A.M. and 10:00 P.M." (3.02(5)(e)).
10. **Note on the derived Delaney dates.** "Oct. 10, 12, 13, 14 and 17" assumes Sunday Oct. 11 does not count as one of "the first four days of the open waterfowl season" (3.03(1)(a)). If it does count, the designated days are Oct. 10, 12, 13 and 17. This is ambiguous; I did not count it as a dispute.

### 11.10 Edition check per main source

| Source | Live landing reachable? | Edition evidence | In force? |
|---|---|---|---|
| [CMR] 321 CMR 3.00 | No (403) | Newest capture 2026-10-31 = saved file (byte-identical). Page "Date: 09/25/2026"; 3.02(2) revised 7-3-2026, 3.02(4) revised Sept. 25, 2026. | Latest available; not confirmed live. A Register amendment after Oct. 31 cannot be ruled out. |
| [MIG] | No (403) | Newest capture 2026-11-07 = saved (byte-identical); "2026–2027" tables. | Latest available, 2026–27 edition; not confirmed live. |
| [DEER], [TURK], [GEN], [IDX] | No (403) | Newest captures 2026-11-03, 2026-11-20, 2026-12-04 and 2026-11-29 = saved. | Latest available; not confirmed live. |
| [BEAR], [PHEA], [COY], [FOX], [WMA] | No (403) | Newest captures 2026-08-31, 08-12, 07-12, 08-09 and 2026-04-18 = saved ([COY] and [WMA] digests match). | 2026 editions; older captures, not confirmed live. |
| [GL] guide landing | No (403) | Newest capture 2026-07-12. That is before the ~Dec. 1 release of next year's guide ([GL]: "Guides for the next calendar year are available around December 1"). | Probably out of date now (likely links the 2027 guide); current page not seen. |
| [GUIDE] 2026 guide | No (403) | Digest matches the 2025-12-29 capture; calendar-2026 edition. No 2027 guide in the archive. | In force only to Dec. 31, 2026. For Jan.–Jul. 2027 it is probably superseded by a 2027 guide that was not seen. |
| [MGL] c. 131, c. 4 §10 | Yes | Re-fetched 2026-12-06; identical to the saved copies. | Current. |
| [CFR49] 49 CFR 71 | Yes | eCFR up to date as of 2026-12-03; part 71 last changed 2016-10-17; identical to saved. | Current. |
| [CFR50] 50 CFR 32.40 | Yes | eCFR up to date as of 2026-12-03; last amended 88 FR 74064 (Oct. 30, 2023); identical to saved. | Current. |

## 12. Live check from hand downloads (2026-12-07)

mass.gov refuses automated requests, so the owner saved these pages by hand on 2026-12-07 (print to PDF) and they were compared with the archive copies used above. Files are in `shooting-hours-sources/MA/hand/`.

**Result: every hours and date claim in this sheet matches the live pages.** The sheet's "VERIFIED (archive)" claims for [CMR], [MIG], [DEER], [TURK], [BEAR], [PHEA], [COY], [FOX] and [GUIDE] are now confirmed live.

| Source | Live copy | Compared with | Result |
|---|---|---|---|
| [CMR] 321 CMR 3.00 | page date 09/25/2026 | archive 2026-10-31 | Same text. Differences are list numbering only. |
| [GUIDE] 2026 guide | `2026-Guide_final_julyupdate.pdf`, modified 2026-07-22 | archive 2025-12-29 | One change: gray squirrel opens **Sept. 8, 2026**, with the note "The printed version of the guide contains an error. The squirrel season dates have been corrected in this online PDF." The hours page (printed p. 55) is unchanged. |
| [MIG] | live | archive 2026-11-07 | Same season table. |
| [DEER] | live | archive 2026-11-03 | Same dates and hours. New notice only (Martha's Vineyard check station moved, Dec. 1, 2026). |
| [TURK], [COY], [FOX], [PHEA] | live | archive | Same dates and hours. |
| [BEAR] | live | archive 2026-08-31 | Same season (Sept. 7-Dec. 12, 2026) and hours. The implement table was re-laid out by date segment. |

Pages with no archive copy, read live for the first time:

- **Rabbit and hare:** "Hunting hours begin ½ hour before sunrise and ends at midnight." The live [CMR] 3.02(10)(e) still gives only the opening ("shall begin at ½ hour before sunrise"). Open question 2 stands as recommended: midnight.
- **Raccoon and opossum:** "may be hunted 24 hours per day. Exception: WMAs stocked with pheasant or quail during the pheasant or quail season, the hunting hours for raccoon and opossum are from 9 p.m. – 3 a.m." Same as the guide; the CMR wording differs as described in open question 4.
- **Crow:** hours ½ hour before sunrise to ½ hour after sunset. The page says "Crow hunting season may coincide with the Youth Deer Hunt restrictions apply" and "You cannot hunt crow during the 2-week shotgun deer season." The agency therefore reads 3.02(8)(a) as the two-week shotgun season only. The literal text ("during the season when deer may be legally taken by means of a shotgun") also covers the Youth Deer Hunt and the paraplegic hunt. Ruling needed (verifier omission 2).
- **Gray squirrel:** Sept. 8, 2026 – Feb. 27, 2027; hours ½ hour before sunrise to ½ hour after sunset. This settles open question 8 in favour of the rule.
- **Quail and ruffed grouse:** hours as in the sheet (quail sunrise to sunset; grouse ½ hour before sunrise to ½ hour after sunset). Both pages still show 2025 season dates, so they are not a source for 2026 dates.

Still not seen: a 2027 guide (the 2026 guide expires Dec. 31, 2026), spring 2027 turkey dates, and the Massachusetts Register print of 321 CMR 3.00.

Note 2026-12-07 (afternoon): the owner saved the deer hunting regulations page a second time at 12:40 PM. Its text is the same as the copy read this morning (2026 and 2027 season dates, including Winter Deer Season from Jan. 1, 2027; "Hunting hours begin ½ hour before sunrise and end ½ hour after sunset"). No 2027 guide is published yet; nothing in this sheet depends on it, since the 2027 dates come from this page and the regulation.

## Top-up 2026-12-08

Read from the saved sources (321cmr3-archive-20261031.html, ecfr-50cfr32-40-20261203.xml, mgl-c131-s57.html, mg-turkey-archive-20261120.html, hand/2026-Guide_final_julyupdate.pdf p. 56 (PDF 58)) and the agency GIS layers named. Calculated dates are marked "calculated (B14)".

- 50 CFR 32.40(a)(1), (2), (3): Assabet River opens "waterfowl and woodcock"; "ruffed grouse, fox, coyote, gray squirrel, and cottontail rabbit"; "white-tailed deer, turkey, and bear". Not opened: snipe, rails, crow, pheasant, quail, hare, raccoon, opossum, bobcat and the unprotected species.
- 50 CFR 32.40(b): Great Meadows opens "waterfowl"; "coyote" (archery only); "archery hunting of whitetail deer, turkey, and bear". Everything else not opened.
- 50 CFR 32.40(c): Mashpee opens "migratory game bird hunting"; "coyote, fox, raccoon, opossum, gray squirrel, quail, pheasant, crow, and ruffed grouse"; "white-tailed deer and wild turkey". Not opened: bear, cottontail, hare, bobcat and the unprotected species.
- 50 CFR 32.40(f): Oxbow opens "waterfowl, woodcock, and Wilson's snipe"; "ruffed grouse, gray squirrel, coyote, fox, and eastern cottontail rabbit"; "white-tailed deer, turkey, and bear". Not opened: rails, crow, pheasant, quail, hare, raccoon, opossum, bobcat and the unprotected species.
- 50 CFR 32.40(g): Parker River opens "duck, goose, brant, coot, crow, merganser, rail, snipe, and woodcock"; "ruffed grouse, pheasant, cottontail rabbit, hare, gray squirrel, coyote, fox, raccoon, and opossum"; "white-tailed deer and wild turkey". Not opened: bear, quail, bobcat and the unprotected species.
- 50 CFR 32.40(g)(3)(ii)(A): Plum Island deer "during a designated 2-day hunt on the first Wednesday and Thursday of the State shotgun deer season". Shotgun season opens Mon. Nov. 30, 2026, so Dec. 2-3, 2026 (calculated (B14)).
- 50 CFR 32.40(h): Conte opens "migratory game birds", "upland game" and "big game" "on designated areas", naming no species and no areas. Nothing on disk says which species or areas. Document that would settle it: the refuge's own hunting regulations for its Massachusetts divisions (Silvio O. Conte NFWR hunt page and hunt brochure, USFWS; not on disk).
- 50 CFR 32.40(h)(1)(ii): "We prohibit access to Third Island between January 1 and June 30." Third Island is a unit of Conte in the FWS layer (FWSInterest_Simplified_Authoritative/FeatureServer/0, UNITNAME 'Third Island Unit', one polygon, Franklin County). (h)(2)(i) applies it to upland game; (h)(3) does not repeat it for big game, but access to the island is barred, so every game is closed there Jan. 1-June 30.
- 321 CMR 3.03(1), preamble: Delaney's special rules govern hunting "during the prescribed hunting season for waterfowl as established in 321 CMR 3.02(2)". (f): "All shooting shall be from the specific blind sites only. This shall apply to designated and non designated days alike." (i): "the legal shooting hours shall be in compliance with 321 CMR 3.02(2) established for the hunting of migratory game birds". Delaney (Bolton, Harvard, Stow) is in the Central Zone (3.02(2)(a)); the Central Zone waterfowl season runs Sept. 1, 2026 (early Canada goose) to Feb. 13, 2027 (late goose).
- 321 CMR 3.03(1)(a) designated days: "the first four days of the open waterfowl season", plus "the first Saturday immediately following the opening day" if it is not one of them. M.G.L. c. 131 sec. 57: "Every Sunday shall be a closed season." So Sunday Oct. 11, 2026 is not a day of the open season; the first four days are Oct. 10, 12, 13, 14 and the Saturday after the opener, Oct. 17, is added. (c): applications by October 4, so the designated days follow the duck opener, not the September goose season.
- 321 CMR 3.03(3)(l): on Ludlow WMA "the legal shooting hours shall be in compliance with the regulations established for the hunting of migratory game birds as set forth in 321 CMR 3.02(2)"; (m) hunting only Sept. 1 to the last day of February; (o) only while the town's agreement is in force. MassGIS open space layer: no polygon for "Ludlow WMA", "Ludlow Wildlife" or "Stony Brook Wetland" (queried 2026-12-08).
- 321 CMR 3.03(6): Flint Pond WMA, Tyngsborough: "hunting or the discharge of firearms ... is prohibited". MassGIS open space layer: no parcel named Flint Pond WMA; the Division's parcels at Flint Pond, Tyngsborough are "Flint Pond Access" (OS_TYPE Access Area, one mostly underwater).
- 321 CMR 3.02(9)(b): spring turkey "shall begin on the last Monday in April and shall end on the fourth Saturday following"; 2027: Apr. 26-May 22 (calculated (B14)). 3.02(9)(l): mentored youth turkey hunt "on the first Saturday prior to the last Monday in April": Apr. 24, 2027 (calculated (B14)). 3.02(9)(d): youth hunt to 5:00 p.m.
- 321 CMR 3.02(9)(c): turkey "except in Zones 01 through 13" only; Zone 14 "shall consist of Nantucket County" (3.02(4)(o)). Turkey page: "Zones 1–13: Oct. 5 – Nov. 28, 2026". No spring or fall turkey on Nantucket.
- 321 CMR 3.02(8)(a): crow "every Monday, Friday, and Saturday of each week except during the period of April 11 through June 30": July 2027 Mon/Fri/Sat days (calculated (B14)).
- 321 CMR 3.02(6)(b): "Bobwhite quail may be hunted in Zones 11 through 14". Zones 11-14 (3.02(4)(o)) cover Bristol, Barnstable, Dukes and Nantucket counties and parts of Plymouth and Norfolk.
- 321 CMR 3.02(1)(b): bear season "first Monday in September" to the close of the shotgun deer season; bear page: Sept. 7-Dec. 12, 2026.
- Falconry: 3.02(6)(e) grouse, pheasant, quail "from the first Saturday after Columbus Day to March 15"; 3.02(7)(c) gray squirrel "to the following March 15th"; 3.02(10)(d) rabbit and hare "to the following March 15th". Guide p. 56 (PDF 58): "Falconers may hunt pheasant, bobwhite quail, ruffed grouse, cottontail rabbit, snowshoe hare, and gray squirrel from the respective opening day through March 14". The two disagree; the earlier, March 14, 2027 (a Sunday), is shown. 3.02(4)(l) closes them in the shotgun deer season.
- 321 CMR 3.02(2)(a): the Berkshire, Central and Coastal zones are described along roads; no official waterfowl zone map layer was found (scouted 2026-12-08).

## Season audit fixes 2026-12-09

- `waterfowl`: no official zone layer exists (B16 looked), so the rule now asks `wfzone`. First answer "Not sure" closes every day any zone is closed (open only Oct. 12-17, Nov. 27-28, Dec. 15-Jan. 2, Jan. 16-27); Berkshire closes Oct. 10 and Nov. 29-Dec. 13; Central Nov. 29-Dec. 14 and Jan. 3-15; northern coastal Oct. 18-Nov. 26; the rest of Coastal also Jan. 28-Feb. 13. Source: the migratory page's 2026-27 duck, goose and other-bird tables (archive 2026-11-07). Falconry for ducks and coots (Oct. 10-Feb. 9) is open on most of these days; the closed-day reason says so. A question cannot carry a tell, so falconry-only days show closed with words, not in season with a tell: a person may want to decide that.
- `crow`: NOT changed. July 1 falls before the regulation year (Aug. 1); the July 2027 days are already carried and labelled projected.

## Documents read 2026-12-09

Read from the facts file ~/working/shooting-hours-sources/MA/facts/docs-20261208.jsonl and confirmed on page 1 of the saved PDF (MA/dl-20261208/conte-ma-info/socnfwr-massachusetts-hunting-fishing-info-sheet_0.pdf, USFWS "Silvio O. Conte National Fish and Wildlife Refuge, Hunting and Fishing in Massachusetts", dated "August 2025", https://www.fws.gov/sites/default/files/documents/2025-09/socnfwr-massachusetts-hunting-fishing-info-sheet_0.pdf). Page 2 is a map only and was not read.

- Conte species (Upland Game): "Coyote, fox, raccoon, opossum, gray squirrel, snowshoe hare, cottontail rabbit, pheasant, quail, ruffed grouse, and bobcat can be hunted according to the Commonwealth of Massachusetts regulations throughout the refuge, with the exception of no night hunting or the use of electronic calls." Not opened: woodchuck and the other unprotected species (skunk, porcupine, weasel, red and flying squirrel, chipmunk, English sparrow, starling). This settles the 2026-12-08 line above that Conte names no species.
- Conte species (Migratory Game): "Migratory bird species including ducks, geese, crows, rail, snipe, and American woodcock can be hunted during the migratory game bird hunting season", in accordance with the state's migratory bird regulations.
- Conte species (Big Game): "Big game (White-tailed deer, wild turkey, and black bear) can be hunted according to the Commonwealth of Massachusetts regulations throughout the refuge, with the exception of refuge specific regulations."
- Conte reminders: "Refuge lands are closed to night hunting." "No recorded or electronic calls can be used." "Third Island unit is closed from January 1 through June 30 to protect nesting bald eagles." (same as 50 CFR 32.40(h)(1)(ii)).
- Conte unit table, hunting: Dead Branch Division Open (100 acres); Fort River Division Open (206 acres), Closed (84 acres) (no location given); Hatfield Unit Open (20 acres); Honey Pot Wetlands Unit Open (21 acres); Mill River Division Open (252 acres); Mt. Toby Unit Open (29 acres); Mt. Tom Unit Open (141 acres); Third Island Unit Open (4 acres), "Closed January 1- June 30"; Westfield River Division Open (551 acres); "Fannie Stebbins Unit Closed (363 acres)"; "Wissatinnewag Unit Closed (21 acres)".
- Bobcat season, for the Conte reading: 2026 guide (hand/2026-Guide_final_julyupdate.pdf, PDF p. 57): "Bobcat Zones 1–8 Dec. 21, 2026–Mar. 8, 2027". 321 CMR 3.02(4)(o): Zone 09 is bounded "westerly by Zones 05 and 08", so Berkshire, Franklin, Hampshire and Hampden counties, where all of Conte's Massachusetts land lies, are in Zones 1-8.
- FWS layer (gis-fws-conte-divisions.json, saved 2026-12-06, attributes only): UNITNAME values "Fannie Stebbins Wildlife Refuge Unit" and "Wissatinnewag Unit" exist (DIVNAME "Quonatuck Division"); their outlines are not saved on disk.
- The Connecticut sheet in the same folder (socnfwr-connecticut-hunting-fishing-info-sheet_0.pdf) is for Conte's Connecticut units and has no Massachusetts fact.

## Zones from Census roads 2026-12-09

Ruling X32: a zone line the regulation describes as named highways, with no agency layer, is built from U.S. Census TIGER 2023 primary/secondary roads (tl_2023_25_prisecroads) and the Census 1:500,000 county file, both on disk (ducktyping scripts/shooting_hours_roads.py; land file scripts/shooting-hours-land/MA.py, layer `ma_wf`). No download, web page or GIS request.

### Built: the Berkshire Zone

- Text (321 CMR 3.02(2)(a), saved archive 321cmr3-archive-20261031.html, the 2026-27 regulation: it names the Sept. 26 and Oct. 3, 2026 youth and veterans days): "Berkshire Zone means that portion of Massachusetts west of a boundary line running south from the Vermont border along Route I-91 to Route 9, west on Rte. 9 to Rte. 10, south on Rte. 10 to Rte. 202, and south on Rte. 202 to the Connecticut border." The migratory page (archive 2026-11-07) says the same in other words.
- Legs (TIGER FULLNAME; each concurrent route is filed as its own edge here, so each leg's own route is its whole name set):
  1. 'I- 91', from its northernmost node (the Vermont line, -72.570265, 42.730128) to its interchange with 'State Rte 9' (Northampton, -72.621205, 42.333255): 48.5 km, off_km 0.000.
  2. 'State Rte 9', west to its first node shared with 'State Rte 10' (-72.629699, 42.319523): 1.7 km, off_km 0.000.
  3. 'State Rte 10', south to its first node shared with 'US Hwy 202' (-72.726349, 42.182866): 19.4 km, off_km 0.000.
  4. 'US Hwy 202', south to its southernmost node (the Connecticut line, -72.794866, 42.00015): 22.8 km, off_km 0.000.
- The state (Census county file) is cut by the line; the zone is the piece holding Pittsfield. Berkshire County lies wholly inside, Worcester County wholly outside; the line runs through Franklin, Hampshire and Hampden counties only (all asserted). Stored at 0.0002-degree simplification: the stored edge strays from the routed road at most 24 m, median 6 m.
- Proof places (Census 2023 gazetteer internal points, `check_sides`, 18 pass; repeated in the checks against the data pack):
  - inside: Pittsfield city, North Adams city, Williamstown CDP, Lee CDP, Great Barrington CDP (Berkshire County, wholly in the zone); Shelburne Falls CDP, Russell CDP, Huntington CDP, Blandford CDP (hill towns 11-15 km west of every road the line follows).
  - outside: Worcester city (Worcester County, wholly out); Holyoke city (within 1.5 km of US 202 east of its meeting with Route 10, where the line does not run); Amherst Town city (within 2.5 km of Route 9 east of I-91, where the line does not run); Deerfield CDP (1.7 km east of the line), South Deerfield CDP (2.3 km), Hatfield CDP (2.5 km), Turners Falls CDP, West Springfield Town city, Agawam Town city.
- Wired (scripts/shooting-hours-states/MA.js, rule `waterfowl` only: the other migratory rules are statewide): `seasonBy` claims Oct. 12-Nov. 28 and Dec. 14-Feb. 13 (and the statewide Sept. 26 and Oct. 3 youth and veterans days) inside the zone, the old span elsewhere; zone closures Oct. 10-11 and Nov. 29-Dec. 13 with `zone: ['ma_wf', 'Berkshire']`; every `wfzone` answer entry carries `exceptZone: ['ma_wf', 'Berkshire']`, so inside the drawn zone the layer places the hunter and the answer is not read, and east of the line every answer, "Not sure" first, works as before. The youth, veterans and military days are "in all counties of the state" (3.02(2)(b) C), so they stay statewide tells. Words on the rule, its closed days and the state note: the line follows I-91, Route 9, Route 10 and Route 202 as the regulation names them; near the line, the road itself is the boundary.
- Opened (inside the drawn zone only, each inside the printed Berkshire season, migratory page 2026-27 duck and goose tables: ducks and snow geese Oct. 12-Nov. 28 and Dec. 14-Jan. 2, Canada geese Oct. 12-Nov. 28 and late Dec. 15-Feb. 13): with no answer or "Not sure", Oct. 19-Nov. 26, Dec. 14, Jan. 4-15 and Jan. 28-Feb. 13 (Sundays stay closed). A hunter there who had answered another zone now gets the Berkshire days: "Central" opens Dec. 14 and Jan. 4-15; "northern coastal" Oct. 19-Nov. 26; "Coastal, the rest" Oct. 19-Nov. 26 and Jan. 28-Feb. 13 (and those answers close Oct. 10 and Nov. 30-Dec. 12 there, stricter). Compared day by day, Aug. 1, 2026-July 31, 2027, every rule, every answer, at the 18 proof places and 118 points 300 m either side of the line: nothing else opened, no window widened, no land line changed.

### Left as words

- Central Zone ("that portion of Massachusetts lying between the Berkshire Zone and the Coastal Zone") and Coastal Zone ("east and south of a boundary line running south from the New Hampshire border along Route I-95 south to Rte. 1, to Rte. I-93, south along I-93 to Rte. 3, south on Rte. 3 to Rte. 6, west on Rte. 6 to Rte. 28, west on Rte. 28 to Rte. I-195, Rte. I-195 west to Rte. 79, Rte. 79 north to Rte. 24, Rte. 24 north to N. Main St., N. Main St. north to Friend St., Friend St. west to Bayview Ave., Bayview Ave. north to Elm St., Elm St. west to Center St., Center St. west to Rte. 138, Rte. 138 south to Riverside Ave., Riverside Ave. south to Walker St., Walker St. south to Rte. I-195, and west on Rte. I-195 to the Rhode Island border"): the stretch from Route 24 to I-195 by way of N. Main St., Friend St., Bayview Ave., Elm St., Center St., Riverside Ave. and Walker St. is town streets; the road file has no Friend St. or Bayview Ave. anywhere, and around this stretch (a box from Somerset to Freetown) it has pieces of Elm St. and Riverside Ave. only, no N. Main St., Center St. or Walker St. The Coastal line does not close, so neither zone is drawn: east of the Berkshire line the hunter still answers `wfzone`.
- Northern coastal area for the late Canada and snow goose seasons ("Portion of the Coastal Zone lying north of the Cape Cod Canal and east of the Sagamore Bridge/Route 3 and extending north to the New Hampshire line", migratory page): it follows the Cape Cod Canal, which is in neither the road file nor the county file (Barnstable County is one polygon across the canal). Words, as before.

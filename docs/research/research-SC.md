# South Carolina: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page/section and a short quote given) or **UNVERIFIED**. My own arithmetic (date formulas, sun calculations) is marked "derived" and is never VERIFIED on its own. An earlier, cut-off run left some downloads in the source folder but no draft sheet; I re-opened or re-downloaded every file cited below.

## Sources and how they were read

Saved under `shooting-hours-sources/SC/` (filename -> URL). PDFs read with `pdftotext` (layout and raw); HTML stripped of tags.

- **[GUIDE]** `scdnr-regs-2026-27.pdf` -> https://www.dnr.sc.gov/regs/pdf/Regs2627.pdf . *South Carolina Hunting & Fishing Laws and Regulations Guide*, cover "August 14, 2026-August 14, 2027"; 124 pp; PDF created/modified 2026-06-26 (InDesign); p. 4 "Published July 2026". **Printed page = PDF page − 2**; cited "p. 56 (PDF 58)". The file is from the earlier run: I confirmed it is the live file (HEAD: content-length 44,792,763 = local size, last-modified 2026-07-30; first 100,000 and last 92,763 bytes byte-identical to ranged fetches of the live URL). Produced "through a partnership with Kalkomey" (p. 2); hosted on dnr.sc.gov, so it is the agency guide.
- **[LANDING]** `scdnr-regulations-landing.html` -> https://www.dnr.sc.gov/regulations.html (re-fetched 2026-12-06): links "regs/pdf/Regs2627.pdf" as "The 2026–2027 South Carolina Hunting and Fishing Laws and Regulations Guide" and says "The current 2025-2026 Regulations Book is valid until August 15, 2026." Also links the online version at https://www.eregulations.com/southcarolina (contracted publisher; not used as evidence; `eregs-sc-landing.html` in the folder is an earlier-run file I did not use).
- **[REGSCODE]** `scdnr-regscode.html` -> https://www.dnr.sc.gov/regscode.html (links Title 50 and Code of Regulations ch. 121/123).
- **[T50C11]** `sc-code-t50c011.html` -> https://www.scstatehouse.gov/code/t50c011.php (S.C. Code Title 50 ch. 11). Current through the 2026 session: history lines include "2026 Act No. 146 (H.4189), SECTION 256, eff May 15, 2026" and "2026 Act No. 143 (H.3872), SECTION 2, eff January 1, 2027".
- **[T50C1]** `sc-code-t50c001.html` -> https://www.scstatehouse.gov/code/t50c001.php (definitions 50-1-5, game zones 50-1-60).
- **[T1C1]** `sc-code-t01c001.html` -> https://www.scstatehouse.gov/code/t01c001.php (§ 1-1-30, daylight saving time).
- **[R123]** `sc-regs-ch123.pdf` -> https://www.scstatehouse.gov/coderegs/Chapter%20123.pdf . Code of Regulations ch. 123 (DNR); PDF created 2026-01-27; latest amendments in it "SCSR 49–5 … eff May 23, 2025". **Not current for 123-40 and 123-51**, which were reprinted in full in 2026 (next item). Used only for regulations not touched in 2026 (123-50 crow, 123-53 bear).
- **[SR50-5]** `sc-state-register-50-5.pdf` -> https://www.scstatehouse.gov/state_register.php?first=FILE&pdf=1&file=Sr50-5.pdf . *S.C. State Register* Vol. 50 Issue 5, "Published May 22, 2026", Document No. 5441, FINAL REGULATIONS pp. 222-257: full reprint of **Reg. 123-40 (WMA regulations) and 123-51 (turkey)** ("Print the regulation as shown below"). PDF p. 4 ("EFFECTIVE DATE OF REGULATIONS"): "Final Regulations take effect on the date of publication in the State Register unless otherwise noted". So these texts are in force from 2026-05-22. Cited "123-40 § 10.9 (SR50-5 p. 248)".
- **[CFR49]** `ecfr-49cfr71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71
- **[CFR20]** `ecfr-50cfr20.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-50.xml?part=20 (part 20 recast "91 FR 55810, Aug. 31, 2026").
- **[CFR32]** `ecfr-50cfr32-59.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-50.xml?part=32&section=32.59 (South Carolina refuges; last amendment "90 FR 41920, Aug. 28, 2025").
- **[GIS]** `scdnr-gis-public-properties-layer3.json`, `scdnr-gis-waterfowl-dove-query.json` -> https://services.arcgis.com/acgZYxoN5Oj8pDLa/arcgis/rest/services/DEV_-_SCDNR_Public_Lands_Viewer/FeatureServer/3 (SCDNR ArcGIS Online org "South Carolina Department of Natural Resources", id acgZYxoN5Oj8pDLa). `fws-interest-sc-refuges-query.json` -> https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 .

Legal hierarchy, **VERIFIED** [GUIDE] p. 4 (PDF 6): "Discrepancies between this book and any statute or regulation shall be governed by the statute or regulation." p. 2 (PDF 4): "The information contained in this brochure is provided as summary information. The specific laws governing fish and wildlife may be found in Title 50". Unusually, **seasons on private land are statute** (set by the General Assembly), and WMA rules are DNR regulation: [GUIDE] p. 55 (PDF 57): "The SC General Assembly establishes seasons, limits and methods for private land statewide."

---

## 1. How South Carolina turns the sun into legal time

**Short answer: the law says "official sunrise"/"official sunset" (and once "official sundown") and never defines them. The guide prints a daily Charleston table ("Zone B") plus six longitude zones with fixed minute corrections (−4 to +17), drawn on a map with no stated boundaries. The table is not in any statute or regulation. Recommended model: local sun at the hunter's spot, medium confidence; ruling 9.1 decides whether the table also binds.** **DISPUTED: see 11.1**

- **VERIFIED: the statutes say "official sunrise/sunset", undefined.** [T50C11] § 50-11-700(1): "'Night' means the period of time between one hour after official sundown of a day and one hour before official sunrise of the following day." § 50-11-500(6): "It is unlawful for a person to shoot any wild turkey between thirty minutes after official sunset and thirty minutes before official sunrise." § 50-11-120(D): "'day' means the time between one hour before official sunrise of a day and one hour after official sunset of the same day."
- **VERIFIED (absence): no definition of "official sunrise", "sunset" or "sundown".** Searched [T50C1] (§ 50-1-5 definitions, all text) and [T50C11] for "sunrise", "sunset", "sundown", "official": only the uses above and access/trapping rules. Reg. 123-40 ([SR50-5]) uses "official sunset", "legal sunrise" and bare "sunrise" interchangeably without defining any.
- **VERIFIED: the guide's table.** [GUIDE] p. 120 (PDF 122), "2026-2027 SUNRISE/SUNSET TIMES", daily rise/set for July 2026-Aug. 2027: "Eastern Standard Time. One hour added for daylights saving time. Daylight saving time ends at 2:00 AM Sunday, November 1, 2026 and begins at 2:00 AM Sunday, March 14, 2027. Location: W079 55, N32 77 — Charleston, South Carolina — National Oceanic and Atmospheric Administration Global Monitoring Laboratory". Text: "The map shows six time zones for our state. Sunrise and sunset for Zone B are shown in the ZONE B table. To determine the exact sunrise and sunset time for zones A, C, D, E, and F, add or subtract the minutes shown for each zone on the map". Map labels: "+17Min. Zone F", "+12 Min. Zone E", "+ 8 Min. Zone D", "+ 4 Min. Zone C", "See Table Zone B", "- 4 Min. Zone A" (read from the rendered page image).
- **VERIFIED (absence): the guide never says the table is binding.** p. 120 frames it only as "Knowing the exact times of sunrise and sunset is critical to setting hunting activities by the natural time clock." No statute or regulation mentions a table (searched [T50C11], [T50C1], [SR50-5], [R123] for "table").
- **UNVERIFIED (derived from the map image): zone boundaries.** The map draws zone lines as north-south strokes, several incomplete, with no longitudes. Scaling the map, the lines fall near 79°, 80°, 81°, 82° and 83° W: A east of ~79°W (eastern Horry), B ~79-80°W (Charleston, Georgetown, most of Horry), C ~80-81°W, D ~81-82°W (Columbia, Aiken, Rock Hill), E ~82-83°W (Greenwood, Greenville), F west of ~83°W (western Oconee). Steps are 4 min per degree except F (+5). The lines cut counties.
- **Derived, UNVERIFIED: table quality.** My NOAA-spreadsheet (Meeus) computation for Charleston (32.776°N, 79.931°W) gives times 1-2 min later than the table on every day checked (392 days). The table matches 79.55°W, i.e. "W079 55" was read as decimal degrees, about 0.38° east of Charleston.
- **Derived, UNVERIFIED: table + zone vs local sun** (all days July 2026-Aug. 2027; negative open / positive close = table more liberal):

| Place (zone assumed) | Open: table − local | Close: table − local |
|---|---|---|
| Charleston (B) | −2 to −1 | −2 to −1 |
| Myrtle Beach (A) | −4 (Dec.) to +1 | −4 to +1 (Dec.) |
| Aiken (D) | −3 to +2 | −3 to +2 |
| Rock Hill (D) | −4 (late Dec.) to +8 (June) | −4 (June) to **+8 (late Dec.)** |
| Greenville (E) | **−5 (late Dec.)** to +7 | −5 to +6 (late Dec.) |
| Walhalla (F) | −3 to +9 | −3 to +8 (late Dec.) |

  So in winter in the upstate the table lets a hunter start up to ~5 minutes early and stay up to ~8 minutes late against local sun; in summer it is up to ~9 minutes stricter. The cause is latitude (table is Charleston's) plus the decimal-degree slip.
- **UNVERIFIED (recommendation): use local sun.** Basis: the law's "official sunrise" with no table or reference point; the guide's own statement that the statute governs; and federal migratory-bird hours (50 CFR 20) are local by nature. Confidence medium: "official" invites a reading of "as published", and DNR publishes only this table. Under the owner's standing ruling (guide vs legal text: record both, recommend stricter) the alternative is "stricter of table+zone and local sun" (ruling 9.1).

## 2. Time zones

- **VERIFIED: all of South Carolina is Eastern.** [CFR49] § 71.4: "the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5". The § 71.5 line runs through Michigan, Indiana, Kentucky, Tennessee, then "(e) Georgia-Alabama … southerly along that boundary and the Florida-Georgia boundary". "Carolina" does not occur anywhere in part 71 (searched). No county split; no minority-clock counties.
- **VERIFIED: DST observed.** [GUIDE] p. 120 table note (quoted in §1). [T1C1] § 1-1-30: "If the United States Congress amends 15 U.S.C. Section 260a to authorize states to observe daylight saving time year round, it is the intent of the South Carolina General Assembly that daylight saving time be the year-round standard of the entire State". No exemption, so DST applies; 2026-27 transitions Nov. 1, 2026 and Mar. 14, 2027.
- **VERIFIED (absence): no hunting rule names a clock zone.** Fixed times in [SR50-5] (e.g. "11:00 am", "1 PM", "12:00 pm", "6:00 pm") and [CFR32] ("12 p.m. (noon)") carry no zone; whole state is Eastern, so they read on the local Eastern clock. No place keeps another clock (none found in any source).

## 3. Per-game shooting hours (statewide)

Key structural fact: **most South Carolina game has no hours rule of its own; the limit is the statutory night-hunting ban.** [T50C11] § 50-11-705(A): "Except as otherwise provided in this article, night hunting in this State is unlawful." "Night" = 1 h after official sundown to 1 h before official sunrise (§ 50-11-700). So anything not given hours and not exempted from the night ban is legal from 1 h before sunrise to 1 h after sunset (derived; ruling 9.3).

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese (incl. Sept. Canada goose), coots, mergansers, brant, rails/marsh hens, gallinules, snipe, woodcock | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 72 (PDF 74) table "Ducks, Geese, American Coots, Mergansers, Marsh Hens, Snipe, Woodcock & Brant ½ Hour before Sunrise until Sunset"; p. 79 (PDF 81) "Shooting hours for waterfowl are 1/2 hour before sunrise until sunset except where noted during early seasons. Shooting hours are uniform statewide." Federal: [CFR20] § 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." **DISPUTED: see 11.2** |
| Early teal (Sept. 19-27) | **sunrise** | sunset | **VERIFIED** [GUIDE] p. 72 "Early Teal Sunrise until Sunset". |
| Youth / veteran waterfowl days | 30 min before sunrise | sunset | **VERIFIED** dates p. 73 (PDF 75); no separate hours given (searched page), so the general row applies. |
| Mourning dove (and Eurasian collared dove) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 72 "Mourning Dove ½ Hour before Sunrise until Sunset". **No noon opener on private land** (VERIFIED absence: pp. 72-75, 82 searched for "noon", "12:00"; the noon start is public dove fields only, §6). **DISPUTED: see 11.3** |
| Light goose conservation order | none in SC | | **VERIFIED absence**: "conservation order"/"light goose" not found in [GUIDE]; snow geese have a regular season to Mar. 1 (p. 72). |
| Falconry, migratory birds (extended season) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 73: "Statewide hunting hours shall be one-half hour before sunrise to sunset." [CFR20] § 20.109(b)(4) "Hawking hours: One-half hour before sunrise until sunset". |
| Falconry, other game | no hours stated; night ban applies | | **UNVERIFIED** (no falconry hours found; searched [GUIDE] "falconry"). |
| Crow | no hours stated → 1 h before sunrise to 1 h after sunset (derived) | | **VERIFIED absence**: [R123] 123-50 (season, aircraft, WMA rules only); [GUIDE] p. 74 (PDF 76) crow text has no hours; [CFR20] § 20.133 sets none. Crow is not on the night-hunting exception lists. Close reading is derived (9.3). |
| Deer (all seasons, weapons, zones; private and WMA) | **1 h before sunrise** | **1 h after sunset** | **VERIFIED** [GUIDE] p. 58 (PDF 60): "Legal hunting time for deer is the time between one hour before official sunrise until one hour after official sunset (50-11-710)." p. 108 (PDF 110) FAQ same. Legal basis: § 50-11-700/705 (the guide's cite "50-11-710" is the raccoon section; the definition is § 50-11-700). |
| Black bear | 1 h before sunrise | 1 h after sunset | **UNVERIFIED (derived)** from § 50-11-705 (night hunting for bear is the aggravated offence in § 50-11-705(C)); no bear hours in [GUIDE] p. 66 (PDF 68) or [R123] 123-53 (searched "hour", "sunrise"). |
| Elk | no season | | **VERIFIED** [T50C11] § 50-11-360: "It is unlawful to take or attempt to take elk". |
| Wild turkey, spring (only season; incl. youth weekends) | **30 min before sunrise** | **30 min after sunset** | **VERIFIED** § 50-11-500(6) (quoted §1); [GUIDE] p. 62 (PDF 64) "Unlawful to shoot any turkey between 30 minutes after official sunset and 30 minutes before official sunrise." No noon close anywhere (VERIFIED absence: § 50-11-580, 123-51 in [SR50-5], [GUIDE] pp. 62-64 searched "noon", "p.m."). No fall season (none listed, p. 62-64). |
| Rabbit (guns and dogs season) | 1 h before sunrise | 1 h after sunset | **VERIFIED** § 50-11-120(A)(1)(a),(2)(a) "with weapons and dogs, day only" + (D) "day" definition. |
| Squirrel, quail, ruffed grouse (Zone 1) | 1 h before sunrise (derived) | 1 h after sunset (derived) | **VERIFIED absence** of hours in § 50-11-120 and [GUIDE] p. 68 (PDF 70) chart; limit is the night ban (derived, 9.3). |
| Raccoon, opossum, fox, mink, skunk | **no hours: day or night** | | **VERIFIED** § 50-11-710(B): "Raccoons, opossums, foxes, minks, and skunks may be hunted at night on property on which a person has a lawful right to hunt"; no lights except "when treed or cornered with dogs", no shot larger than No. 4 or rifle larger than .22 rimfire. |
| Bobcat, otter, muskrat, weasel, beaver | 1 h before sunrise (derived) | 1 h after sunset (derived) | **VERIFIED** not on the § 50-11-710/715 night lists; no own hours ([GUIDE] p. 68). Close is derived. **DISPUTED: see 11.4** |
| Coyote, feral hog, armadillo, private land | **any hour on property registered for night hunting; otherwise day only** | | **VERIFIED** § 50-11-715(B)(1) "may be hunted at night on registered property … with or without the aid of bait, electronic calls, artificial light, or night vision devices"; [GUIDE] p. 71 (PDF 73) "no closed season on hunting feral hogs, coyotes, and armadillos on private land statewide during daylight hours" and "It is unlawful to hunt feral hog, coyotes, and armadillos at night on property not registered with SCDNR." No night firearm hunting within 300 yd of a residence without permission (§ 50-11-715(B)(2)(a)). |
| Coyote, hog, armadillo, WMA land | daylight only | | **VERIFIED** 123-40 § 2.14 "On WMA lands, hunting armadillos and coyotes at night is prohibited … during daylight hours"; § 2.16 "Hogs may not be hunted at night." ([SR50-5] p. 245-246). "Daylight hours" undefined (9.4). |
| House sparrow, starling, pigeon | no hours stated | | **VERIFIED** [GUIDE] p. 55 (PDF 57) excludes them from protected birds; hours UNVERIFIED (night ban presumably applies). |

Night hunting: allowed (as above) for raccoon, opossum, fox, mink, skunk statewide, and for coyote, hog, armadillo only on registered private property. Deer, bear and turkey at night carry the heaviest penalties (§ 50-11-705(C)-(D), § 50-11-740 forfeiture). **VERIFIED.**

Waterfowl tolerance in state law, **VERIFIED** § 50-11-10(B)(3): it is unlawful to "take or attempt to take waterfowl more than fifteen minutes before or after regularly designated hunting hours". This sets the state-offence threshold only; § 50-11-10(A) adopts the federal regulations ("are the law of this State"), and [CFR20] § 20.23 bars taking outside the prescribed hours at all. Show the federal minute (9.6).

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: early teal Sept. 19-27, 2026 opens at sunrise** ([GUIDE] p. 72). Only sunrise-open rule statewide.
- **VERIFIED: Sunday.** Private land: [GUIDE] p. 56 (PDF 58) "On private lands statewide, Sunday hunting for all game is legal." VERIFIED absence of a Sunday ban in [T50C11] (searched "Sunday"; the guide's turkey cite "SC 50-11-555" does not exist in ch. 11). WMA land: 123-40 § 2.5 "No Sunday hunting is permitted on any WMA lands unless otherwise specified." Eleven WMA entries open Sundays "beginning October 15 and continuing through the last day of January" (Sumter NF in Zones 1 and 2, Belfast, Liberty Hill, Francis Marion NF, Webb, Edisto River, Palachucola, Hamilton Ridge, Woodbury; [SR50-5]); the guide adds "No waterfowl hunting on Sunday" to those listings (e.g. p. 96, PDF 98). Turkey on WMAs: "No Sunday hunting allowed on WMA land (Reg. 123-51)" ([GUIDE] p. 62).
- **VERIFIED (absence): no noon or fixed-clock opener, no early close, no weekday rule on private land** for any species (searched [GUIDE] hunting pp. 55-87 and [T50C11] for "noon", "a.m.", "p.m.", weekday names). All fixed clocks are site rules (§6).
- **VERIFIED: youth days keep normal hours** (no hours in [GUIDE] p. 60-61, 62, 68, 73 youth entries; § 50-11-590 none).
- **VERIFIED: free hunting days** Jan. 9-10, 2027 private, Jan. 9 WMA ([GUIDE] p. 55): licence waiver only.
- **VERIFIED: zones change seasons, not hours.** Game Zones by § 50-1-60 ([T50C1]); Zone 1 is "all properties north of the main line of the Norfolk Southern Railroad" through Oconee, Pickens and Greenville, so Zone 1/2 is **not** a county line. Waterfowl hours "uniform statewide" (p. 79). **DISPUTED: see 11.5**
- **VERIFIED: running seasons** (dogs only, no gun) for rabbit, squirrel, fox, quail, raccoon/opossum outside the gun seasons (§ 50-11-120; [GUIDE] p. 67 "it is illegal to hunt such game when carrying on one's person any firearm"). Method rules, not hours.
- **VERIFIED: bear quota closures** in Zones 2 and 4 "season will close 24 hours following season closure notice" ([GUIDE] p. 66). Live, not calendar.

## 5. 2026-27 season dates

All **VERIFIED** against [GUIDE] unless marked; ✓ = I checked against the statute formula (derived).

| Season | Dates | Source |
|---|---|---|
| Mourning dove | Sept. 5-Oct. 3; Nov. 13-28; Dec. 18, 2026-Jan. 31, 2027 | p. 72 |
| Early teal | Sept. 19-27, 2026 | p. 72 |
| Ducks, coots, mergansers | Nov. 21-28 and Dec. 12, 2026-Jan. 31, 2027 | p. 72 |
| Canada geese | Sept. 1-30; Nov. 21-28; Dec. 12-Jan. 31; Feb. 15-Mar. 1, 2027 | p. 72 |
| White-fronted and snow geese | Nov. 21-28; Dec. 12-Jan. 31; Feb. 15-Mar. 1, 2027 | p. 72 |
| Brant | Jan. 2-31, 2027 | p. 72 |
| Rails, moorhen, gallinule | Sept. 10-15 and Sept. 26-Nov. 28, 2026 | p. 72 |
| Snipe / woodcock | Nov. 14, 2026-Feb. 28, 2027 / Dec. 18, 2026-Jan. 31, 2027 | p. 72 |
| Youth waterfowl | state day Nov. 14, 2026; federal youth and veteran/military days Feb. 6 and 13, 2027 | p. 73 |
| Falconry extended (ducks, coots, mergansers) | Oct. 28-Nov. 20 and Dec. 1-11, 2026 | p. 73 |
| Crow | Nov. 1, 2026-Mar. 1, 2027 private; Nov. 2-Mar. 1 WMA | p. 68 chart; 123-50 |
| Deer, Zone 1 | primitive Oct. 1-10; gun Oct. 11, 2026-Jan. 1, 2027 | p. 61 (PDF 63) ✓ § 50-11-310 |
| Deer, Zone 2 | archery Sept. 15-30; primitive Oct. 1-10; gun Oct. 11-Jan. 1 | p. 61 ✓ |
| Deer, Zone 3 | archery and gun Aug. 15, 2026-Jan. 1, 2027 | p. 61 ✓ |
| Deer, Zone 4 | archery Aug. 15-31; gun Sept. 1, 2026-Jan. 1, 2027 | p. 61 ✓ |
| Deer youth days | Z1 Sept. 26; Z2 Sept. 12; Z3-4 Aug. 8; all zones Jan. 2, 2027 | p. 61 |
| Bear, private land | Z1 still Oct. 11-23, dogs Oct. 17-30; Z2 (named counties) still Oct. 17-30, quota 20; Z4 (Florence, Georgetown, Horry, Marion, Williamsburg) still Oct. 17-30, quota 40 | p. 66 |
| Turkey, spring 2027 | **Apr. 3-May 3, 2027** private and WMA (some WMAs fewer days); youth private Mar. 27-28 and May 8-9; WMA youth days Mar. 27 and May 8 | p. 62, 64; **VERIFIED** statute § 50-11-580(A) "April 3 through May 3" and § 50-11-590(A) ✓. Both sections are "effective until May 11, 2028" (zone-based versions follow). Spring 2027 is **published**. |
| Quail | Nov. 23, 2026-Mar. 1, 2027 (Monday before Thanksgiving ✓) | p. 68; § 50-11-120 |
| Rabbit, fox, bobcat, otter, mink, muskrat, skunk, weasel | Nov. 26, 2026-Mar. 1, 2027 (Thanksgiving ✓) | p. 68 |
| Squirrel | Oct. 1, 2026-Mar. 1, 2027 | p. 68 ✓ |
| Grouse (Zone 1) | Nov. 26, 2026-Mar. 1, 2027 | p. 68 |
| Raccoon, opossum | Sept. 15, 2026-Mar. 15, 2027 guns and dogs | p. 68 ✓ |
| Beaver; coyote, hog, armadillo | year-round (WMA beaver Oct. 1-Mar. 1) | p. 68, 71; 123-40 § 2.17 |
| Small-game youth days | raccoon Sept. 12, squirrel Sept. 26, quail Nov. 21, 2026; rabbit Mar. 6, 2027 | p. 68 |

Federal confirmation of the migratory selections (Federal Register) was **not opened** (UNVERIFIED).

## 6. Land with its own hours or closures

All clocks Eastern. Category II waterfowl rules apply "during duck seasons including September seasons for Canada Goose and Teal" and "are not open for the late (Feb.-Mar.) goose season except for Parr Reservoir and Monticello Reservoir" ([GUIDE] p. 80, PDF 82). **VERIFIED.**

### 6a. WMA waterfowl areas with a morning-only or clock close (Reg. 123-40 § 10)

"AM Only" is undefined anywhere (VERIFIED absence: [SR50-5] 123-40, [GUIDE] pp. 80-81, 88-95 searched "noon", "12:00", "AM only"); the plain reading is a **12:00 noon** close (9.2). Legal cite for days/AM: 123-40 § 10.12 list ([SR50-5] pp. 249-251), unless noted. Counties from [GUIDE] pp. 80-81 table. GIS = present in [GIS] layer 3 by `PropertyName` or `PropertyTract` (VERIFIED by query); `WaterfowlCatII`='Yes' unless noted.

| Area | Days and close | County | GIS |
|---|---|---|---|
| **Hickory Top Greentree Reservoir** | Sat.; **30 min before legal sunrise to 11:00 a.m.** (§ 10.15 "Hunting hours are from 30 minutes before legal sunrise until 11:00 am") | Clarendon | tract "Greentree Reservoir Waterfowl Area" of Hickory Top WMA |
| **Hatchery WMA** | Sat. AM; "hunters must leave the area by 1 PM, except on the last Saturday of the waterfowl season when hunters may hunt until sunset" (§ 10.9); last Saturday = Jan. 30, 2027 (derived) | Berkeley | tract "Hatchery WMA" of Moultrie Hunt Unit |
| Biedler (Beidler) Impoundment | Sat. AM | Sumter | tract of Manchester State Forest |
| Carr Creek; Little Carr Creek (in Samworth) | Wed., Sat. AM | Georgetown | tracts of Samworth WMA |
| Coosawhatchie (Cat. II part) | Wed., Sat. AM, "beginning after the last lottery hunt in December" (guide: Dec. 16-Jan. 31) | Jasper | yes |
| Ditch Pond HP | Wed. AM | Barnwell (guide) / Aiken (GIS) | yes |
| Donnelley (Cat. II part) | Wed. AM, Nov.-Jan. (§ 10.19) | Colleton | yes (whole WMA flagged) |
| Dunaway; Duncan Creek; Enoree River; Tyger River | Sat. AM | Union; Laurens; Newberry; Union | tracts of Sumter NF Enoree RD |
| Dungannon HP | Wed. AM | Charleston | yes |
| Fant's Grove | Wed., Sat. AM (§ 10.10) | Anderson, Pickens | yes |
| Great Pee Dee River HP; 40-Acre Rock; Santee Cooper WMA | Sat. AM | Darlington; Lancaster; Orangeburg | yes |
| Hamilton Ridge; Palachucola; Webb; Tillman Sand Ridge; Meyer Lake HP | Mon.-Sat. AM, only on small-game days and Thanksgiving week (§ 10.10); guide: Hamilton Ridge, Palachucola, Webb "Open only Nov. 23-28 Dec. 15 - Jan 31" **DISPUTED: see 11.6** | Hampton; Hampton; Hampton; Jasper; Jasper | yes (Meyer Lake: no flag set) |
| Lake Blalock | Wed. AM ([GUIDE] p. 81 only; not in § 10.12) | Spartanburg | yes |
| Lake Cunningham | Wed. AM | Greenville | yes |
| Lancaster Reservoir | Mon., Fri. AM | Lancaster | yes |
| Little Pee Dee River Complex; Marsh; Turtle Island; Waccamaw River HP; Wee Tee; Woodbury | Fri., Sat. AM | Marion/Horry; Marion; Jasper; Horry; Williamsburg; Marion | yes |
| Monticello Reservoir | Mon.-Sat. AM | Fairfield | yes |
| Russell Creek; Sampson Island Unit (Bear Island) | Wed., Sat. AM | McCormick; Colleton | yes |
| Sumter National Forest | "Wednesday and Saturday mornings only" | 11 counties | ranger-district polygons |
| Crackerneck WMA | Fri., Sat. and Thanksgiving Day, not Dec. 25 (§ 10.10); no clock | Aiken | yes (not flagged) |

**Conflicts, VERIFIED both sides:** Ditch Pond county (Barnwell in guide, Aiken in GIS); Lake Blalock in the guide table but not in 123-40 § 10.12. **DISPUTED: see 11.7**

### 6b. Other WMA rules that change daily hours (VERIFIED, [SR50-5] 123-40)

- **Public dove fields** (§ 10.2): "Entry by hunters is prohibited before 12:00 pm on scheduled hunt dates … Shooting hours end at 6:00 pm during the first segment of the statewide dove season." [GUIDE] p. 82 (PDF 84) is stricter: "Dove hunting on all public fields is 'Afternoon Only.' No entry onto fields before noon" and "No shooting after 6:00 p.m. during the first segment of the season (Sept. 5 - Oct. 3)". So: **noon open every hunt day; 6 p.m. close Sept. 5-Oct. 3**. Fields are listed by county with hunt days on pp. 82-85 (some are USFS, Duke Energy, Corps or Forestry land). GIS: `Dove`='Yes' exists on several properties (e.g. Coosawhatchie, Donnelley, Palachucola, Webb, Santee Cooper, Samworth, Fant's Grove, Sumter NF); whether every listed field is covered was **not checked** (UNVERIFIED).
- **WMA quail hunts closing 30 min before official sunset**: Draper (York), Webb (Hampton), Palachucola (Hampton/Jasper), Hamilton Ridge (Hampton), Coosawhatchie (Jasper), Marsh (Marion): "(iii) Shooting hours end 30 minutes prior to official sunset." Hunt days by formula ("1st Sat. following Thanksgiving, 1st, 3rd, and 4th Wed. in Dec., 3rd Sat. in Dec., 1st and 4th Sat. in Jan., 3rd Wed. in Jan., 2nd Wed. in Feb., 3rd Sat. in Feb.") = Nov. 28, Dec. 2, 16, 19, 23, Jan. 2, 20, 23, Feb. 10, 20 (derived ✓; matches [GUIDE] p. 96 Draper list). **Conflict, VERIFIED:** [GUIDE] p. 96 (PDF 98) gives Draper quail "sunrise until 30 min. before official sunset"; the regulation gives only the close. Stricter = sunrise open. All six WMAs are in [GIS] by name; the `Quail` field is "No" for them (it marks quail focal areas, not this rule). **DISPUTED: see 11.8**
- **WMA dogs for fox/raccoon/bobcat/opossum: night only** — § 5.3 "only between thirty (30) minutes after official sunset and thirty (30) minutes before official sunrise"; most WMA raccoon seasons "night only"; Webb-area raccoon hunts "1 hour after official sunset to midnight" ([GUIDE] p. 99, PDF 101). Text only (night-only windows). **DISPUTED: see 11.9**
- Man drives for deer on WMAs only 10:00 a.m.-2:00 p.m. (§ 4.3); Woodbury youth dog hunts (Nov. 21, Dec. 12) 8:00 a.m.-2:00 p.m. ([GUIDE] p. 104, PDF 106). Method/hunt rules; note text.
- Crackerneck turkey: "Main gate opens at 4:30 am and closes at 1:00 pm" (123-51, [SR50-5] p. 253); guide p. 64 says "opens at 5:30 AM". Access, not hours; conflict noted.

### 6c. National wildlife refuges ([CFR32] 50 CFR 32.59, VERIFIED quotes)

| Refuge | Rule | Cite |
|---|---|---|
| Ernest F. Hollings ACE Basin | waterfowl "until 12 p.m. (noon) each day during the State waterfowl season"; deer/turkey "from 1/2 hour before official sunrise until 1/2 hour after official sunset" (stricter than state's 1 h) | 32.59(c)(1)(iii), (c)(3)(iv) |
| Waccamaw | "waterfowl hunting only until 12 p.m. (noon) each Saturday and Wednesday during the State waterfowl season", off by 2 p.m. | 32.59(g)(1)(iii) |
| Carolina Sandhills | "Legal shooting hours for September dove hunts are 12 p.m. (noon) to 6 p.m." | 32.59(b)(1)(vi) |
| Santee | deer/hog "Shooting hours are from 1/2 hour before legal sunrise until 1/2 hour after legal sunset"; Cuddo Unit Plantation Islands "only from 5 a.m. until 2:30 p.m."; raccoon/opossum "only during night hunting from the hours of 6 p.m. to 6 a.m.", not Saturday or Sunday nights | 32.59(e)(3)(viii), (vii), (e)(2)(x) |
| Cape Romain, Pinckney Island | no hours override | 32.59(a), (d) |
| Savannah | "Refer to § 32.29(h)" (Georgia section, not opened) | 32.59(f) |

Counties: UNVERIFIED (not checked). GIS: all seven refuge names returned by `ORGNAME` in the USFWS layer (VERIFIED query).

### 6d. Plain closures and access (summary)

123-40 § 10.7 closes impoundments on 13 WMAs (Bear Island, Bonneau Ferry, Santee Coastal Reserve, Santee Delta, etc.) to all access Nov. 1-Feb. 8 except drawn hunts; Category I areas are lottery-only (§ 10.11); Potato Creek Hatchery closes a week before to two weeks after the season (§ 10.8); Hickory Top Greentree Nov. 1-Mar. 1 except hunts (§ 10.15); many WMAs restrict entry (no entry before 5:00 a.m.; access 1 h before sunrise to 1 h after sunset, Belfast ½ h); statutory sanctuaries and lakes with residence buffers ([T50C11] §§ 50-11-860 to -890; [GUIDE] p. 79 list). Turkey on many WMAs only Thu.-Sat., Fri.-Sat. or Saturdays ([GUIDE] p. 64; 123-51). Francis Marion NF, Moultrie, Parr, Hickory Top: Mon.-Sat. full day; Potato Creek Fri.-Sat. **VERIFIED** (cites as given).

### 6e. GIS layer

- **VERIFIED**: SCDNR "SCDNR Public Properties View", polygons, 576 features, https://services.arcgis.com/acgZYxoN5Oj8pDLa/arcgis/rest/services/DEV_-_SCDNR_Public_Lands_Viewer/FeatureServer/3 . Name fields `PropertyName` and `PropertyTract` (sub-areas such as "Carr Creek Waterfowl Area", "Hatchery WMA", "Greentree Reservoir Waterfowl Area", "Beidler Impoundment Waterfowl Area", "Dunaway Waterfowl Management Area" are separate tracts); flags `WaterfowlCatI`, `WaterfowlCatII`, `Dove`, `Quail` ("Yes"/"No"), `WildlifeManagementArea`, `County`, `SCDNR_GameZone`, `prop_page_url`. Data last edited 1791385537498 ms (≈2026-10-07, derived). Every area in 6a and 6b was found by name. **Caveat**: the service name begins "DEV_-_"; I found no non-DEV twin in the org's service list (searched names for wma/land/public/hunt). Whether it is the production source behind https://public-lands-scdnr.hub.arcgis.com/ is UNVERIFIED.
- No layer carries closing times or weekdays; those are hand data.

## 7. Validity and publication timing

- **VERIFIED**: guide valid "August 14, 2026-August 14, 2027" ([GUIDE] cover); prior book "valid until August 15, 2026" ([LANDING]). The 2026-27 PDF was up by the summer ([LANDING]: "pdf is now available. The online and in print versions will be availble in early August 2026"); PDF created 2026-06-26.
- **VERIFIED**: no fixed licence year: "Annual recreational hunting and fishing licenses are valid for one year from the date of purchase"; tags and migratory permits "valid for the season indicated" ([GUIDE] p. 8, PDF 10).
- **VERIFIED**: private-land seasons are statute and roll forward by formula (Thanksgiving, fixed dates); turkey statute changes on May 11, 2028 (outside this window). WMA rules (123-40, 123-51) are re-filed each year: 2026 text published May 22, 2026, "Notice of Drafting … Volume 49, Issue No. 9 … September 26, 2025" ([SR50-5] Doc. 5441). Expect a notice of drafting ~autumn 2026 and final text ~May 2027 (UNVERIFIED timing).
- **VERIFIED**: migratory seasons set annually by the DNR board under § 50-11-10(A) ("the board annually may set seasons, bag limits, and methods").
- **Fit to REGS_2026 (Aug. 1, 2026-July 31, 2027)**: whole window is covered by this guide (to Aug. 14, 2027); spring 2027 turkey is published. Aug. 1-13, 2026 fell under the 2025-26 book (past).

## 8. Official source list (pollable)

1. SCDNR regulations landing (links the current PDF): https://www.dnr.sc.gov/regulations.html — PDF filename changes yearly (2025-26 `regs/pdf/25SCAB-PP2-RE.pdf`, 2026-27 `regs/pdf/Regs2627.pdf`).
2. SCDNR laws/regs page: https://www.dnr.sc.gov/regscode.html
3. Title 50 ch. 11 / ch. 1 / Title 1 ch. 1: https://www.scstatehouse.gov/code/t50c011.php , https://www.scstatehouse.gov/code/t50c001.php , https://www.scstatehouse.gov/code/t01c001.php
4. State Register index (123-40/123-51 notices and finals): https://www.scstatehouse.gov/state_register.php
5. Code of Regulations ch. 123 (lags the Register): https://www.scstatehouse.gov/coderegs/Chapter%20123.pdf
6. Online guide (agency-linked, contracted publisher): https://www.eregulations.com/southcarolina
7. Public lands hub / GIS: https://public-lands-scdnr.hub.arcgis.com/ ; layer in 6e
8. eCFR: 49 CFR 71 https://www.ecfr.gov/current/title-49/subtitle-A/part-71 ; 50 CFR 20 https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 50 CFR 32.59 https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.59
9. Night-hunt property registration (cited in [GUIDE] p. 71, not opened): https://www.dnr.sc.gov/nighthunt

## 9. Open questions / not verified

1. **Table or local sun?** Law says "official sunrise", undefined; DNR prints only the Charleston table + six longitude zones (map-only boundaries, +17 step anomaly, decimal-degree slip). Up to ~5 min early / ~8 min late vs local sun in the upstate in December (derived). Recommendation: local sun; if the owner wants the guide honoured, show the stricter of the two.
2. **"AM Only" close time** on ~30 Category II waterfowl areas: undefined. Recommendation: 12:00 noon Eastern, labelled as the plain reading.
3. **Hours for game without its own rule** (crow, squirrel, quail, grouse, bobcat, beaver, bear): the only limit found is the night ban, giving 1 h before sunrise to 1 h after sunset. Recommendation: adopt it (DNR states it for deer); confirm with SCDNR.
4. **"Daylight hours"** (WMA coyote/hog/armadillo, guide's private-land hog/coyote text) undefined. Recommendation: use the statutory "day" (1 h before sunrise to 1 h after sunset), § 50-11-120(D).
5. **Public dove fields**: regulation bars *entry* before noon; guide says hunting is "Afternoon Only". Recommendation: noon open (stricter).
6. **Waterfowl 15-minute statute** (§ 50-11-10(B)(3)) vs federal hours. Recommendation: show federal hours; mention the state threshold nowhere in the headline.
7. **Draper quail open** (guide sunrise vs regulation none). Recommendation: sunrise.
8. **GIS service is named "DEV"**; ask SCDNR for the production layer or accept it.
9. Zone boundaries for the table (if ruling 1 adopts it) must be digitised from a schematic map; the near-whole-meridian reading is mine.
10. Not done: Federal Register SC migratory selections; Savannah NWR (50 CFR 32.29(h)); refuge counties; full check of public dove fields against GIS; SC state parks and Corps/utility lands beyond the WMA program; military bases (Fort Jackson, etc.); Catawba reservation (no SC hunting rules found or searched).

Needs hand download: none (no official site refused a fetch).

## 10. Engine fit

Read-only: `ducktyping/public/shooting-hours-states.js` header (lines 1-88: `SR`/`SS`, `CLOCK`, `CLOCK_IN`, `adjust`, `closed`, `choice`/`when`, `tz`/`tzCounties`/`tzSplit`, `REGS_2026`) and the KY and PA entries (lines 664-825).

**Fits existing shapes**
- `method: 'local'`, `tz: 'ET'`, no `tzCounties`, no `tzSplit` (section 2). `regs: REGS_2026`.
- Waterfowl/other migratory `SR(-30)`-`SS(0)`; teal `SR(0)`-`SS(0)` season [Sept. 19-27]; dove `SR(-30)`-`SS(0)` with three windows.
- Deer/bear `SR(-60)`-`SS(60)`; small game "day" `SR(-60)`-`SS(60)` (ruling 9.3); turkey `SR(-30)`-`SS(30)` season [Apr. 3-May 3, 2027].
- Raccoon/opossum/fox/mink/skunk `none: true`; coyote/hog/armadillo `none: true` with a note, or a `choice` ("registered for night hunting?" — stricter "no" first) if the page should say "daylight only".
- WMA Sunday closures and Category II weekdays: `siteRules` with `own: true` text (KY pattern), polygons from the SCDNR layer; ACE Basin, Waccamaw (noon) and Sandhills (dove noon-6 p.m.) via the USFWS layer.
- Hickory Top Greentree 11:00 a.m., Hatchery 1 p.m. (sunset on Jan. 30, 2027), AM-only noon: `close: CLOCK(...)` site rules on the local (Eastern) clock.
- `sources`/`watch` map onto section 8.

**Needs something new**
1. `weekday-site-closure`: Category II areas open only on named weekdays (Wed., Sat., Fri.-Sat., Mon.-Sat.), WMA Sundays shut except Oct. 15-Jan. 31 on 11 WMAs and never for waterfowl.
2. `site-clock-open`: public dove fields open at noon (all hunt days) and Sandhills dove noon; current site rules show only clock closes.
3. `site-sun-offset`: sites whose sun offsets differ from statewide (WMA quail `SS(-30)` with Draper `SR(0)` open; ACE Basin and Santee deer `SR(-30)`/`SS(30)` against the state's 60).
4. `night-only-window` (text only per standing ruling): WMA fox/raccoon dogs, WMA raccoon hunts, Santee 6 p.m.-6 a.m., registered-property night hunting.
5. `meridian-band-table` (only if ruling 9.1 adopts the table): a daily reference table (Charleston, ET with DST) plus per-band signed minutes `[-4, 0, 4, 8, 12, 17]` on near-whole meridians 79-83°W; PA's `meridian` takes one step size and starts at the reference meridian, so it cannot express a band east of the reference or the +5 last step. A "stricter of table and local" combinator would also be new (same as PA's question).
6. `zone-scoped-override`: Game Zone 1/2 split follows a railroad, not counties; affects deer/bear seasons only, not hours.

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** Every main source was re-fetched live with curl (generic user agent) and compared with the saved copy; PDFs read with `pdftotext` (layout and raw), HTML and eCFR XML stripped of tags, all in a scratch folder (nothing written to the sources folder). Guide pages located by PDF page (printed = PDF − 2, confirmed). Sun times recomputed with my own NOAA-spreadsheet (Meeus) implementation.
- [GUIDE] live `Regs2627.pdf`: HEAD content-length 44,792,763 and last-modified 2026-07-30 = saved copy; a ranged 100,000-byte read from offset 20,000,000 is byte-identical to the saved file. Every guide page cited in sections 1-6 was re-read.
- [LANDING], [REGSCODE]: live pages byte-identical to the saved copies.
- [T50C11], [T50C1], [T1C1]: live pages (now served at `/code/t50c011` etc. after a 301 redirect) byte-identical to the saved copies.
- [R123]: live `Chapter 123.pdf` byte-identical to the saved copy.
- [SR50-5]: live issue byte-identical. I also downloaded State Register Vol. 50 Issues 1-4 and 6-11 (the latest is No. 11, published Nov. 27, 2026) and searched them for 123-40, 123-50, 123-51 and 123-53: no later final or emergency amendment, and no new notice of drafting for the 2027 WMA rules yet (Issue 6's list of regulations submitted to the General Assembly shows Doc. 5441 as the only hunting one).
- eCFR: versioner API says titles 49 and 50 are current to 2026-12-03; latest amendments are part 20: 2026-08-31, § 32.59: 2025-08-28, part 71: 2016-10-17, so the 2026-12-01 snapshots are current. I read 49 CFR 71.4-71.5 myself.
- [GIS]: the live layer still returns 576 features with the same data-edit date (2026-10-07); the USFWS layer returns all seven SC refuge names.
- Coverage: sections 1-4 in full; in sections 5 and 6 every hours/clock claim and most of the rest (every section 5 row, every 6a row and county, 6b, 6c, the 6d counts, 6e).

**Recomputed arithmetic (all confirmed).** NOAA times for 32.776 N 79.931 W run 1-2 min later than the guide table on sampled days; 32.77 N 79.55 W reproduces the table exactly on 8 sampled days (Jul. 1, Sep. 1, Nov. 1, Dec. 1, 2026; Jan. 1, Mar. 14, Apr. 16, Jun. 1, 2027). Using that as the table, the table+zone vs local ranges for all six places match the section 1 table to the minute (e.g. Greenville open −5 Dec./Jan. to +7 June; Rock Hill close −4 summer to +8 Dec./Jan.). DST Nov. 1, 2026 and Mar. 14, 2027 are Sundays; Thanksgiving Nov. 26, 2026, Monday before = Nov. 23; youth turkey weekends Mar. 27-28 and May 8-9, 2027 (Apr. 3 is a Saturday, May 3 a Monday); WMA quail dates Nov. 28, Dec. 2, 16, 19, 23, Jan. 2, 20, 23, Feb. 10, 20; Hatchery's last Saturday of the regular duck season = Jan. 30, 2027; GIS edit stamp = 2026-10-07.

**Disputed claims**

1. **§1 short answer**: says the law uses "official sundown" "once". Source: [T50C11] uses it three times: § 50-11-120(D) ("'night' means the time between one hour after official sundown of a day…"), § 50-11-700(1) and § 50-11-700(2) ("'Night hunting' means hunting during the period of time between one hour after official sundown…"). Minor; the conclusion is unaffected.
2. **§3 waterfowl row** lists "gallinules" as VERIFIED at ½ h before sunrise to sunset. Source: [GUIDE] p. 72 (PDF 74) hours table names only "Ducks, Geese, American Coots, Mergansers, Marsh Hens, Snipe, Woodcock & Brant"; the season table on the same page lists "Marsh Hens/Rails, Common Moorhens & Purple Gallinules" separately, so gallinules/moorhens are not in the hours row. p. 79 (PDF 81) covers "waterfowl" only. [CFR20] § 20.117(f) sits in "Duck season regulatory alternatives" and governs duck seasons only. No source opened gives gallinule hours; the ½ h rule is a likely reading, not a verified one.
3. **§3 dove row** extends the VERIFIED hours to "Eurasian collared dove". Source: [GUIDE] p. 72 (PDF 74) row is "Mourning Dove ½ Hour before Sunrise until Sunset" only; p. 55 (PDF 57) excludes "Eurasian collard doves" from protected non-game birds, and p. 82 (PDF 84) allows them during public dove hunts. No hours rule names collared doves; treat as the night-ban default (like starlings), or the dove-field rule on public fields.
4. **§3 bobcat/otter/muskrat/weasel/beaver row**: "no own hours ([GUIDE] p. 68)". Source: [GUIDE] p. 69 (PDF 71), Furbearers: "Coyotes and beaver may be hunted during daylight hours year 'round on private lands by licensed hunters." So beaver on private land has a "daylight hours" rule (undefined, same problem as 9.4), not merely the night-ban default.
5. **§4 game zones** (and §10 item 6, "follows a railroad"): Zone 1 is not simply "north of the main line of the Norfolk Southern Railroad". [T50C1] § 50-1-60(1): "…north of the main line of the Norfolk Southern Railroad from the Georgia state line to South Carolina Highway 183 in Westminster, then north of South Carolina Highway 183 to intersection of South Carolina Highway 183 and the Norfolk Southern Railroad main line in Greenville and then north of the main line of the Norfolk Southern Railroad to the Spartanburg County line." Part of the line is SC Hwy 183. Seasons only, not hours.
6. **§6a Hamilton Ridge / Palachucola / Webb / Tillman Sand Ridge / Meyer Lake row** cites "(§ 10.10)" for all five. [SR50-5] 123-40 § 10.10 (p. 248) names only "Palachucola WMA, Tillman Sand Ridge WMA, Hamilton Ridge WMA and Webb WMA"; Meyer Lake HP is not in § 10.10 or the § 10.12 list. It appears in 123-40 only inside the joint entry "20. Tillman Sand Ridge Heritage Preserve WMA/Meyer Lake Heritage Preserve WMA" (Game Zone 3, p. 235). Meyer Lake's AM-only schedule is guide-stated ([GUIDE] p. 81, PDF 83, "Meyer Lake HP WMA Mon. thru Sat. AM Only") and reaches the regulation only if § 10.10's "Tillman Sand Ridge WMA" is read as the joint entry. It belongs with Lake Blalock as a guide-only/inferred item.
7. **§6a conflicts, Ditch Pond county** ("Barnwell in guide, Aiken in GIS"). The guide is not one-sided: p. 80 (PDF 82) table says "Barnwell", but the WMA listing p. 99 (PDF 101) heads it "Ditch Pond Heritage Preserve WMA Aiken/Barnwell County". GIS (`County`='Aiken') is consistent with the guide's own listing; the conflict is inside the guide.
8. **§6b WMA quail 30-min close** lists six WMAs. There are seven: [SR50-5] 123-40 Game Zone 4 "13. Oak Lea WMA" (pp. 242-243) has the same quail days and "(iii) Shooting hours end 30 minutes prior to official sunset"; [GUIDE] p. 103 (PDF 105), "Oak Lea WMA Clarendon County … Quail Hunts Nov. 28, Dec. 2, 16, 19, 23, Jan. 2, 20, 23, Feb. 10, 20. Shooting hours end 30 minutes before official sunset." Oak Lea is in [GIS] (tract "Oak Lea WMA Quail Hunt Area", `Quail`='Yes', so the "Quail field is No for them" remark does not hold for it). Oak Lea also bars deer hunting "during scheduled quail hunts".
9. **§6b raccoon hours**: "Webb-area raccoon hunts '1 hour after official sunset to midnight' ([GUIDE] p. 99, PDF 101)". That text is under **Crackerneck WMA (Aiken County)**: "Hunt hours are as follows: 1 hour after official sunset to midnight. Hunters must exit gate by 1:00 AM"; regulation 123-40 Game Zone 3 "2. Crackerneck WMA and Ecological Reserve" (p. 228): "raccoon hunters must cease hunting by midnight and exit the gate by 1:00am", nights "3rd Sat. night in Oct. - Jan. 1, Sat. nights only, except closed Dec. 25, 1st Fri. night in Jan. to last Fri. or Sat. night in Feb." The Webb/Palachucola/Hamilton Ridge rule is different: Tues. and Sat. nights (and set periods) with "(ii) On Saturdays prior to Dec. 15, no entry onto WMA until 1 hour after official sunset" (pp. 233, 235, 236); no midnight close.

**Could not re-open:** none. Every cited source opened live without refusal. Not re-done (outside the sampling requirement): the full public-dove-field vs GIS comparison the sheet itself left UNVERIFIED.

**Omissions found (hours or day rules in the official texts that the sheet does not carry)**
- Oak Lea WMA quail close 30 min before official sunset (11.8).
- Beaver (and coyote) on private land "during daylight hours" ([GUIDE] p. 69, PDF 71) (11.4).
- Crackerneck WMA raccoon/opossum: 1 h after official sunset to midnight, Sat. nights (Fri.+Sat. Jan.-Feb.) (11.9).
- Manchester State Forest WMA dove: "Sat. afternoons only during 1st season in designated fields only. Any day during 2nd and 3rd seasons on general forest and designated fields" ([GUIDE] p. 103, PDF 105; not in 123-40). This also means dove shooting on WMA general forest in later segments is not limited to the public-field noon start.
- Cape Romain NWR: "We prohibit hunting on Sundays" (50 CFR 32.59(a)(1)(ii), carried into (a)(2) and (a)(3) by cross-reference) and raccoon/deer hunts only "on days designated annually by the refuge"; the sheet says only "no hours override".
- Santee NWR: "We open hunting areas from 5 a.m. until 8:30 p.m. during designated hunt periods" ((e)(2)(viii), applied to deer by (e)(3)(i)); this sits oddly with the raccoon/opossum "6 p.m. to 6 a.m." night window in (e)(2)(x) and should be shown with it.
- Santee Island WMA waterfowl "Monday thru Saturday during regular season" (123-40 § 10.12 item 46, p. 251; [GUIDE] p. 81, Georgetown) is missing from the 6a/6d weekday lists.

**Edition check per main source**
- [GUIDE] 2026-27 guide: current edition (cover "August 14, 2026-August 14, 2027"), live file identical to saved. The landing page still carries stale wording ("current 2025-2026 Regulations Book is valid until August 15, 2026") and still links the 2025-26 PDF, but the 2026-27 PDF is the one in force.
- [T50C11], [T50C1], [T1C1]: current (live = saved; history lines through 2026 acts).
- [SR50-5] Doc. 5441 (123-40, 123-51): in force since May 22, 2026; nothing later in Vol. 50 Issues 6-11.
- [R123]: live = saved (compiled 2026-01-27); superseded for 123-40/123-51 as the sheet says; current for 123-50 and 123-53 (no 2026 amendment in Vol. 50 Issues 1-11).
- [CFR49], [CFR20], [CFR32]: 2026-12-01 snapshots are current (no amendments after the dates above; eCFR current to 2026-12-03).
- [GIS] (secondary): live layer unchanged (576 features, data edit 2026-10-07).

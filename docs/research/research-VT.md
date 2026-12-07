# Vermont: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations, table comparisons) is marked **derived** and is never VERIFIED on its own.

## Sources and how they were read

All files are saved in `shooting-hours-sources/VT/`. PDFs were read with `pdftotext` (with and without `-layout`), HTML by stripping tags. Several files came from the cut-off earlier run; each was re-checked this session (same byte size and Last-Modified on a fresh HEAD request for the PDFs; HTML pages re-fetched and overwritten).

- **[G27]** `27VTHD_LR.pdf` <- https://www.eregulations.com/assets/docs/guides/27VTHD_LR.pdf . *2027 Vermont Hunting Laws & Guide* ("VERMONT HUNTING & Trapping Guide ... OFFICIAL REGULATIONS 2027"). 52 pp; PDF created 2026-11-23; server Last-Modified 2026-12-02; footer "12/2026". **Printed page = PDF page − 2.** Published by the agency's contracted publisher (eRegulations); the agency links it: VFWD https://www.vtfishandwildlife.com/hunt/hunting-regulations lists "Vermont Guide to Hunting & Trapping Laws ... Complete guide to Vermont's hunting and trapping regulations" with href `https://www.eregulations.com/vermont/hunting/` (file `vtfw-hunting-regulations.html`). In force for calendar 2027 (Jan. 1-July 31, 2027 of the app window).
- **[G26]** `26VTHD-PP2.pdf` <- https://www.eregulations.com/assets/docs/guides/26VTHD-PP2.pdf . *2026* edition, 52 pp; created 2025-11-03, modified 2025-12-15; cover "2026". Printed page = PDF − 2. In force for calendar 2026 (Aug. 1-Dec. 31, 2026 of the app window).
- **[EREG-SUN]** `ereg-vt-sunset-sunrise-table.html` <- https://www.eregulations.com/vermont/hunting/sunset-sunrise-table (title "Vermont Hunting Sunset/Sunrise Table 2027", "Last Updated: December 4, 2026"). `ereg-vt-hunting-index.html` <- https://www.eregulations.com/vermont/hunting (links the 2027 PDF).
- **[SYL]** `migratory-bird-syllabus-2026-WEB-v2.pdf` <- https://www.vtfishandwildlife.com/sites/fishandwildlife/files/documents/Hunt/waterfowl/migratory-bird-syllabus-2026-WEB-v2.pdf . "2026-2027 SYLLABUS OF STATE AND FEDERAL HUNTING REGULATIONS FOR MIGRATORY BIRDS IN VERMONT"; 4 pp; created 2026-06-24, Last-Modified 2026-07-07; p.4 "(regulations in effect September 1, 2026 through March 10, 2027)". Linked from the VFWD waterfowl page.
- **[APP]** `vsa-10app-ch1-full.html` <- https://legislature.vermont.gov/statutes/fullchapter/10APPENDIX/001 (Fish and Wildlife Board rules, 10 V.S.A. App. ch. 1). Page banner: "The Statutes below now include the actions of the 2026 session ... NOTE: The Vermont Statutes Online is an unofficial copy". This is the legislature's copy; it can lag Board rule changes (see §7).
- **[VSA]** Title 10 chapters 101, 105, 113, 115 and Title 1 chapter 9: `vsa-10-ch101-full.html`, `vsa-10-ch105-full.html`, `vsa-10-ch113-full.html`, `vsa-10-ch115-full.html`, `vsa-01-ch009-full.html` <- https://legislature.vermont.gov/statutes/fullchapter/10/101 (…/10/105, …/10/113, …/10/115, …/01/009). Same "2026 session" banner.
- **[DATES26]** `2026-hunt-trap-dates.pdf` <- https://www.vtfishandwildlife.com/sites/fishandwildlife/files/documents/Seasons/2026-hunt-trap-dates.pdf.pdf . "2026 Vermont Hunting & Trapping Seasons (dates inclusive)", dated "7/8/2025", Last-Modified 2026-01-05. Linked from the seasons page.
- **[SEASONS]** `vtfw-hunting-and-trapping-seasons.html` <- https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-seasons
- **[WFOWL]** `vtfw-waterfowl.html` <- https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-opportunities/waterfowl ; **[WHERE]** `vtfw-controlled-hunts.html` <- https://www.vtfishandwildlife.com/node/114 (redirects to https://www.vtfishandwildlife.com/where-to-hunt-waterfowl).
- **[DC]** `2026_Deadcreek_controlled_hunt_application.pdf` and **[MC]** `2026_MudCreek_controlled_hunt_application.pdf` <- https://www.vtfishandwildlife.com/sites/fishandwildlife/files/documents/Hunt/waterfowl/controlled%20hunt%20application/2026_Deadcreek_controlled_hunt_application.pdf (…/2026_MudCreek_controlled_hunt_application.pdf). Both created 2026-08-05; each reprints a Board regulation (#945, #944).
- **[OLDSYL]** `Migratory_Waterfowl_laws.pdf` <- https://www.vtfishandwildlife.com/sites/fishandwildlife/files/documents/Hunt/waterfowl/Migratory_Waterfowl_laws.pdf . The **2024-25** syllabus (created 2024-06-19), still linked from [WHERE] as "Migratory Bird Regulations". Cited only as a stale link.
- **[SNOW]** `vtfw-snow-goose.html` <- https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-opportunities/waterfowl/spring-snow-goose-hunt
- **[COY]** `vtfw-trapping-bmps-and-coyote-hunting-regulations-updates.html` <- https://www.vtfishandwildlife.com/trapping-bmps-and-coyote-hunting-regulations-updates ; **[COYDOG]** `vtfw-hunting-coyotes-aid-dog.html` <- https://www.vtfishandwildlife.com/hunt/hunting-regulations/hunting-coyotes-aid-dog
- **[BOARD]** `vtfw-board-rules.html` <- https://www.vtfishandwildlife.com/about-us/fish-and-wildlife-board/board-rules ; from it: **[MIGPROP]** `2026-mig-bird-season-proposal.pdf`, **[BEAR26]** `Bear_Management_Rule_Final_Proposed_Annotated.pdf`, **[FUR26]** `Proposed-furbearer-rule_Annotated-2026.pdf` <- https://www.vtfishandwildlife.com/sites/fishandwildlife/files/documents/VFWD-Board-Documents/2026/{2026-mig-bird-season-proposal.pdf, Bear_Management_Rule_Final_Proposed_Annotated.pdf, Proposed-furbearer-rule_Annotated-2026.pdf}
- **[CFR49]** `ecfr-49-71-2026-12-01.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71
- **[CFR20]** `ecfr-50-20-2026-12-01.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-50.xml?part=20 (§ 20.23 "[91 FR 55810, Aug. 31, 2026]")
- **[CFR32]** `ecfr-50-32.64-2026-12-01.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-50.xml?part=32&section=32.64 ; `ecfr-50-32.64-versions.json` <- https://www.ecfr.gov/api/versioner/v1/versions/title-50.json?section=32.64 (last substantive amendment 2023-10-30).
- **GIS** (queried this session): `anr-waterfowl-zones-layer183-attrs.json`, `anr-waterfowl-zones-layer183-meta.json` <- https://anrmaps.vermont.gov/arcgis/rest/services/Open_Data/OPENDATA_ANR_BOUNDARIES_SP_NOCACHE_v2/MapServer/183 ; `anr-refuges-cha-layer181-meta.json`, `anr-refuges-cha-layer181-attrs.json` <- https://anrmaps.vermont.gov/arcgis/rest/services/Open_Data/OPENDATA_ANR_CADASTRAL_SP_NOCACHE_v2/MapServer/181 ; `anr-wma-layer20-creek.json` <- https://anrmaps.vermont.gov/arcgis/rest/services/map_services/MAP_ANR_ANRATLASFISHWILDLIFE_WM_NOCACHE/MapServer/20 ; `fws-NWRS_HQ_PublicHuntUnits-layer0-meta.json`, `fws-FWS_NWRS_HQ_PublicHuntUnits_view-missisquoi.json`, `fws-missisquoi-11am-units.json` <- https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWS_NWRS_HQ_PublicHuntUnits_view/FeatureServer/0 ; `fws-interest-missisquoi-conte.json`, `fws-interest-layer0-meta.json` <- https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 ; `tigerweb-county-sites.json` <- https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/State_County/MapServer/1 .
- Present in the folder but not cited: `vsa-10app-ch1-toc.html`, `vtfw-moose.html`, `fws-FWS_National_Hunt_Units_2025-2026-missisquoi.json` (an older FWS layer, same Missisquoi unit names).

**Legal hierarchy.** [G27] p.48 (PDF 50) "About this digest": "This Guide provides the Vermont Fish & Wildlife Department's interpretation of these laws. ... For a complete wording of Vermont's fish and wildlife statutes and regulations, consult Vermont Statutes Annotated, Part 4, Title 10". **VERIFIED.** So the statute and Board rules are the legal text; the guide is the agency's reading.

---

## 1. How Vermont turns the sun into legal time

**Short answer: the law says bare "sunrise"/"sunset". The agency prints one statewide Montpelier sunrise/sunset table with no location correction, and the migratory-bird syllabus prints a statewide waterfowl hours table, Montpelier-based, that it calls the "correct shooting hours". The agency applies those clock times unchanged at its own north-west controlled hunt. Recommended model: the stricter of local sun and the printed table (later open, earlier close). Confidence: medium. Whether the table binds is open question 1.**

- **VERIFIED: statute uses bare sun words, no definition.** 10 V.S.A. § 4701(b) [VSA ch.113]: "A person shall not take game between one-half hour after sunset and one-half hour before sunrise unless otherwise provided by statute or by the rules of the Board." § 4745: big game only "between one-half hour before sunrise and one-half hour after sunset." § 4001 [VSA ch.101] defines "(9) Game: game birds or game quadrupeds, or both", "(10) Game birds: quail, partridge, woodcock, pheasant, plover ..., Wilson snipe, other shore birds, rail, coot, gallinule, wild ducks, wild geese, and wild turkey", "(12) Game quadruped: caribou, elk, moose, deer, gray squirrel, rabbit, and black bear", and "(14) Fur-bearing animals" as a separate class. It has no definition of sunrise or sunset (searched ch. 101 for "sun"). § 4001(3)(B): "Legal day ... Hunting: as provided by regulations of the Fish and Wildlife Board."
- **VERIFIED: the Board rules also use bare words.** Examples: [APP] § 7 ¶4.2, § 22 ¶4.2 and ¶5.2. The one exception is § 23a ¶9.0, which says "one-half hour before legal sunrise to one-half hour after legal sunset". "Legal sunrise" is defined nowhere: I searched the [APP] text for "legal sunrise" and got that line only.
- **VERIFIED: the guide prints one Montpelier table and points every non-migratory hours rule at it.** **DISPUTED: see 11.2** [G27] p.48 (PDF 50) "Sunrise/Sunset Table", a daily Jan.-Dec. grid, footed "Eastern Standard Time—Montpelier, VT / March 14 – Eastern Standard Time changes to Daylight Savings Time / November 7 – Daylight Savings Time changes to Eastern Standard Time" (the 2027 dates). [G26] has the same table with "March 8" and "November 1". Hours lines cross-refer to it, e.g. [G27] p.19 (PDF 21): "All Other Game / One-half hour before sunrise to one-half hour after sunset. (See Sunrise/Sunset Tables.)". [EREG-SUN] reproduces it for 2027.
- **VERIFIED (absence): no location correction.** I searched [G27], [G26] and [EREG-SUN] for "subtract", "add … minute", "minutes … east/west" and "Montpelier". Montpelier appears only in the table footer and in addresses; neither guide says how to adjust for location.
- **VERIFIED: the waterfowl table in the syllabus is presented as the correct hours, statewide.** [SYL] p.3: "2026 - 2027 LEGAL SHOOTING HOURS TABLE / Legal shooting hours for the taking of waterfowl begin one-half hour before sunrise and end at sunset daily. Correct shooting hours are shown below." It is one table for Sept.-Jan., with no zones and no correction. Footnote: "**Start of Eastern Standard Time" on Nov. 1. Youth days are given as fixed clock times, [SYL] p.2: "Shooting hours on September 26 shall be between 6:12 AM and 6:40 PM. Shooting hours on September 27 shall be between 6:14 AM and 6:38 PM." [SYL] p.1 ties the syllabus to the rules: "the Vermont Fish and Wildlife Board has adopted the Migratory Bird Regulations set by the U.S. Fish and Wildlife Service which became a part of the Vermont Fish and Wildlife Regulations, Title 10, App. Sec. 23."
- **Derived: the syllabus table is the guide's Montpelier table minus 30 minutes.** I compared every Sept.-Dec. 2026 row of the [SYL] table with [G26] (sunrise − 30 / sunset). They match to the minute, except Nov. 1, where [G26] still prints daylight-time values (7:28/5:40) although it says DST ends Nov. 1. Jan. 2027 rows match [G27] within 0-2 minutes.
- **VERIFIED: the agency applies the statewide times at its north-west site.** [MC] p.2 "HUNTING DATES, STANDBY TIMES, AND LEGAL MORNING SHOOTING TIMES - 2026" for Mud Creek (Alburgh) gives "13 Tues ... 6:33" and "Dec. 1 Tues ... 6:36". These equal the [SYL] statewide table (Oct. 13 6:33; Dec. 1 6:36).
- **Derived, UNVERIFIED (NOAA-approximation arithmetic, mine): how far the statewide table drifts from local sun.** This is local minus Montpelier, same formula, EST:
  - Dec. 1 and 21, Alburgh/Swanton: sunrise **+5 to +6 min**. The table therefore opens about 4-6 minutes *before* local "30 minutes before sunrise" at Mud Creek and Missisquoi. Example: Mud Creek Dec. 1, printed 6:36; local ≈ 6:40.
  - Dec. 21, Canaan (NE corner): sunset **−7 min**, so a 30-after-sunset close by the table runs about 7 minutes late there.
  - Dec. 21, Bennington: sunset **+7 min**. Brattleboro: sunrise −5.
  - Near the equinoxes, ±2-5 min.
  So the gap is up to about 6-7 minutes, in both directions.
- **UNVERIFIED (inference): model.** The legal text is bare "sunrise". The guide and syllabus give one statewide reference-city table and call it correct, and the agency uses it at its own site. Under the owner's standing ruling (guide vs legal text: stricter), the safe model is **later of (table, local) for opens and earlier of (table, local) for closes**. Pure `local` is the alternative if a human rules the table to be only an aid.

## 2. Time zones

- **VERIFIED: all of Vermont is Eastern.** [CFR49] § 71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5". § 71.5 describes the line through Minnesota-Michigan-Wisconsin, Indiana, Kentucky, Tennessee and southward. "Vermont" does not appear anywhere in part 71 (searched). No county is on another clock, and nothing is split.
- **VERIFIED: Vermont observes DST.** 1 V.S.A. § 431(a) [VSA ch.9]: "The standard time within the State of Vermont shall be based on the mean astronomical time of 75° of longitude west from Greenwich, known and designated as 'U.S. Eastern Standard Time,' except as provided in 15 U.S.C. § 260a, when standard time shall be advanced one hour." § 431(b) lets the Governor shorten or lengthen DST by proclamation "to make the time accord with the time in effect in any of the states whose boundaries adjoin Vermont" (none seen; UNVERIFIED that none was issued).
- **VERIFIED: clocks named in rules.** The guide table is headed "Eastern Standard Time—Montpelier" but its Mar. 14-Nov. 6, 2027 rows are daylight time per its own footnote ([G27] p.48). Fixed-clock rules (turkey noon and 5 p.m., the 11 a.m. closes in section 6) name no zone. Statewide Eastern makes that moot.
- **VERIFIED (absence):** no place in Vermont legally keeps a different clock. [CFR49] never names Vermont, and searching [VSA] chs. 101-115 and [APP] for "time zone", "standard time" and "Atlantic" hit only Atlantic salmon and goose taxonomy.

## 3. Per-game shooting hours (statewide)

"Table" in the Open/Close columns means the Montpelier figures under the section 1 model.

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, brant, mergansers, coots (incl. Sept. Canada goose, youth days, regular snow goose season) | 30 min before sunrise | sunset | **VERIFIED** [SYL] p.3 (quoted §1), and the [SYL] table for Sept. 1-Jan. 31. Federal: [CFR20] § 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." [APP] § 23(f): "No person shall take migratory game birds except during the hours open to shooting." **DISPUTED: see 11.1** |
| Early teal | — | — | **VERIFIED absence**: [SYL] p.4 season table lists no teal season (searched "teal"). |
| Light goose conservation order (spring) | 30 min before "legal sunrise" | **30 min after "legal sunset"** | **VERIFIED** [APP] § 23a ¶9.0 (quoted §1). Season ¶5.1: "March 11 - Friday before Youth Turkey Hunting Weekend, annually." |
| Woodcock, Wilson's snipe | 30 min before sunrise | sunset | **VERIFIED** only as a framework statement: [MIGPROP] p.16 Table 7 (geese, brant, merganser, coot, snipe, woodcock): "SHOOTING HOURS - ½ HOUR BEFORE SUNRISE TO SUNSET (all days – all species)". [SYL] gives no woodcock hours beyond "hours open to shooting as prescribed", and its table is labelled "for the taking of waterfowl". **UNVERIFIED** as a final Vermont rule (open question 4). |
| Doves | no season | | **VERIFIED absence**: [SYL] p.4 lists no dove season (searched "dove"). |
| Crow | **conflict**: no hours in rule or statute; guide "All Other Game" 30/30 may reach it | | **VERIFIED**: [APP] § 21(h) "Crow / Friday through Monday only, inclusive, January 15 — April 11 and August 19 — December 19" gives no hours. Crow is not "game" under § 4001(9)-(10), so § 4701(b) does not reach it. [CFR20] § 20.133 sets no hours. Recommend 30 before sunrise to 30 after sunset (stricter; open question 5). |
| Deer, all seasons and weapons | 30 min before sunrise | 30 min after sunset | **VERIFIED** § 4745; [G27] p.23 (PDF 25) "Hunting hours are one-half hour before sunrise to one - half hour after sunset." [APP] § 37 (deer rule) sets no other hours (searched). |
| Moose | 30 min before sunrise | 30 min after sunset | **VERIFIED** § 4745 (big game, § 4001(31) includes moose). [APP] § 33 sets no other hours (searched "hour", "sunrise"). |
| Elk, caribou | no season | | **VERIFIED** [APP] § 31(d)-(e) "No open season". |
| Black bear | 30 min before sunrise | 30 min after sunset | **VERIFIED** [APP] § 7 ¶4.2 "Shooting hours: One half hour before sunrise until one half hour after sunset." [BEAR26] (adopted Nov. 2, 2026, in force Dec. 1, 2026 per [BOARD]) keeps ¶4.2 word for word. [G27] p.32 (PDF 34) same. |
| Spring turkey (May 1-31) | 30 min before sunrise | **12:00 noon** | **VERIFIED** [APP] § 22 ¶4.2 "Shooting hours: One-half hour before sunrise to twelve noon." [G27] p.35 (PDF 37) "One-half hour before sunrise to 12:00 noon." |
| Youth and novice turkey weekend | 30 min before sunrise | **5:00 p.m.** | **VERIFIED** [APP] § 22 ¶7.1 "Legal shooting hours shall be one half hour before sunrise until 5 p.m."; ¶8.1 novice concurrent; [G27] p.34-35 "One-half hour before sunrise to 5:00 p.m. for this weekend season only." |
| Fall turkey | 30 min before sunrise | 30 min after sunset | **VERIFIED** [APP] § 22 ¶5.2; [G27] p.35. |
| Small game: gray squirrel, rabbit/hare, ruffed grouse, pheasant, quail, chukar | 30 min before sunrise | 30 min after sunset | **VERIFIED** § 4701(b) (all are "game"); [G27] p.19 "All Other Game". [APP] §§ 21, 31 give dates only. |
| Raccoon | **any hour** in season | | **VERIFIED** [G27] p.19 "Raccoon / Any hour within hunting season." [APP] § 44 ¶4.19(b): "A light may be used to illuminate and shoot a raccoon once treed by a dog, or dogs, during the raccoon hunting season." Night hunting allowed. |
| Coyote, without dogs (no closed season) | **any time, natural light only** | | **VERIFIED** [COY] and [COYDOG]: "coyotes may be hunted at any time under natural light. Artificial lights and sighting devices that project a beam of any kind of light are prohibited when shooting at a coyote." [G27] p.19 "Coyote / Check our website for the current regulation." Night hunting allowed. **DISPUTED: see 11.4** |
| Coyote with dogs (permit; Dec. 15-Mar. 31) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [APP] § 44 ¶4.20.4(c): "Legal hours for taking coyote with the aid of dogs: One half hour before sunrise until one half hour after sunset." [COYDOG] same. |
| Fox, bobcat, muskrat, skunk, weasel, opossum (hunting) | **conflict**: statute none (not "game"); guide 30/30 | | **VERIFIED both**: § 4001(14) puts them outside "game", so § 4701(b) does not apply, and [APP] § 44 gives seasons only (searched). [G27] p.19 lists Raccoon and Coyote as the exceptions and gives "All Other Game" 30/30. Lights banned except for raccoon/skunk per Board rules (§ 4702). Recommend 30/30 (stricter; open question 5). |
| Falconry | quarry's hours; migratory: 30 min before sunrise to sunset | | **VERIFIED** [CFR20] § 20.109(a): "General hunting regulations, including seasons and shooting hours, apply to falconry"; § 20.109(b)(4), for extended falconry seasons: "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations"; [SYL] p.2 "may take migratory game birds only during open seasons and within designated shooting times as prescribed herein". [APP] § 11 (falconry) sets no hunting hours (searched "sunrise", "sunset"). |
| Dog training (not take) | sunrise | sunset | **VERIFIED** 10 V.S.A. § 5001(a) [VSA ch.115]: bear, rabbits and game birds "only from sunrise to sunset"; raccoon "any time of day or night". Not shooting hours. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: turkey hours change by season, not by weekday.** The youth/novice weekend (Apr. 24-25, 2027) closes at 5 p.m. The spring season (May 1-31, 2027) closes at noon every day ([APP] § 22 ¶¶4.2, 7.1). There is no mid-season switch: § 22 has no date-split hours (read in full).
- **VERIFIED: youth waterfowl days Sept. 26-27, 2026 used fixed printed times** (6:12 a.m.-6:40 p.m. and 6:14 a.m.-6:38 p.m., [SYL] p.2). These equal the statewide table (derived), so no different hours.
- **VERIFIED: crow open Friday through Monday only** ([APP] § 21(h); [SEASONS] "Fridays - Mondays Only"; [G27] p.3 "Friday – Monday only, closed Tues – Thurs"). This is a weekday closure, not an hours change.
- **VERIFIED: coyote with dogs** keeps 30/30 only Dec. 15-Mar. 31. Coyote without dogs is any hour all year ([APP] § 44 ¶4.20.4; [COYDOG]).
- **VERIFIED (absence): no Sunday closure, no noon opener, no opening-day late start, no county-scoped hours.** I searched [VSA] chs. 105 and 113 and [APP] for "Sunday": hits were only season-date formulas, the youth weekends and range hours. I searched [APP] for "noon": only spring turkey. I searched [SYL] for "noon", "a.m." and "p.m.": only the youth-day times, the table header and the HIP phone-line hours. All weekday and late-start limits are site rules (section 6).
- **UNVERIFIED: Connecticut River Zone.** [SYL] p.3 says that zone's "seasons and rules ... are announced by the New Hampshire Fish & Game Department under their 'Inland Zone' rules". Whether NH rules could change *hours* there was not checked (open question 6).

## 5. 2026-27 season dates

✓ = I checked the date against the rule formula (derived).

**Waterfowl zones, VERIFIED** [APP] § 23b ¶3.1-3.3. "Lake Champlain Zone: The U.S. portion of Lake Champlain and that area north and west of the line extending from the New York border along U.S. 4 to VT 22A at Fair Haven; VT 22A to U.S. 7 at Vergennes; U.S. 7 to VT 78 at Swanton; VT 78 to VT 36; VT 36 to Maquam Bay on Lake Champlain; along and around the shoreline of Maquam Bay and Hog Island to VT 78 at the West Swanton Bridge; VT 78 to VT 2 in Alburg; VT 2 to the Richelieu River in Alburg; along the east shore of the Richelieu River to the Canadian border." Interior: "east of the Lake Champlain Zone and west of a line extending from the Massachusetts border at Interstate 91; north along Interstate 91 to US 2; east along US 2 to VT 102; north along VT 102 to VT 253; north along VT 253 to the Canadian border." Connecticut River Zone: "The remaining portion of Vermont east of the Interior Zone". The lines follow highways and cut counties.

| Season | Dates | Source |
|---|---|---|
| Ducks, coots, mergansers | LC Oct. 10-Nov. 1 & Nov. 21-Dec. 27; Interior Oct. 10-Dec. 8; CT River Oct. 13-Nov. 11 & Nov. 25-Dec. 24, 2026 | **VERIFIED** [SYL] p.4 |
| Canada geese | LC & Interior Sept. 1-25, Oct. 10-Nov. 23, Dec. 1, 2026-Jan. 4, 2027; CT River Sept. 1-25, Oct. 13-Nov. 11, Nov. 25-Dec. 24, Dec. 25-Jan. 4 ("applies to land, not CT River waters") | **VERIFIED** [SYL] p.4 |
| Snow geese (regular) | LC & Interior Oct. 1-Dec. 31, 2026 and Feb. 26-Mar. 10, 2027; CT River Oct. 13-Nov. 11, Nov. 25-Dec. 24 | **VERIFIED** [SYL] p.4. ([MIGPROP] p.3 had proposed Feb. 24; the syllabus is final.) |
| Brant | LC & Interior Oct. 10-Nov. 8; CT River Oct. 13-Nov. 11, 2026 | **VERIFIED** [SYL] p.4 |
| Youth waterfowl | Sept. 26-27, 2026 | **VERIFIED** [SYL] p.2 |
| Woodcock, snipe | Sept. 26-Nov. 9, 2026, statewide | **VERIFIED** [SYL] p.4 |
| Spring light goose conservation order 2027 | **Mar. 11-Apr. 23, 2027** by rule (derived from § 23a ¶5.1 plus youth turkey Apr. 24-25). **Not announced**: [SNOW] still says "Check back in early March 2025 for season details." | formula **VERIFIED**; dates **UNVERIFIED (derived)** |
| Deer | expanded archery Sept. 15-30; archery Oct. 1-Dec. 15; Oct. muzzleloader (permit) Oct. 29-Nov. 1; youth & novice Nov. 7-8; regular Nov. 14-29 ✓ ("16 consecutive days commencing 12 days prior to Thanksgiving", [APP] § 37 ¶6.1); Dec. muzzleloader Nov. 30-Dec. 13, 2026 ✓ (¶8.1) | **VERIFIED** [DATES26]; [SEASONS] |
| Black bear | early Sept. 1-Nov. 13; late Nov. 14-22, 2026 ✓ (§ 7 ¶4.1(b) "through the second Sunday of the Regular Deer Season"); hound permits from Sept. 1 (resident) / Sept. 15 (nonresident) to Nov. 22 | **VERIFIED** [DATES26]; [SEASONS]. See open question 7 on the Dec. 1, 2026 rule text. |
| Moose | archery Oct. 1-7; regular Oct. 17-25, 2026 ("if permits are issued") | **VERIFIED** [SEASONS] |
| Fall turkey | bow/crossbow Oct. 1-Nov. 13 statewide; shotgun or bow Oct. 24-Nov. 1 (WMUs B, D, G, H, I, J, L, M, O, P, Q) ✓ and Oct. 24-Nov. 8 (F, K, N) ✓, 2026 | **VERIFIED** [DATES26]; formulas [APP] § 22 ¶5.1 |
| Spring turkey 2027 | youth & novice **Apr. 24-25, 2027** ✓; spring **May 1-31, 2027** | **VERIFIED** [G27] p.3 and p.34-35 ("April 24 – 25, 2027"; "Spring Turkey Season May 1 – 31, 2027") |
| Gray squirrel | Sept. 1-Dec. 31, 2026 | **VERIFIED** [SEASONS]; [APP] § 31(a) |
| Rabbit, hare | Sept. 26, 2026-Mar. 14, 2027 ✓; WMUs D & E through Mar. 31, 2027 | **VERIFIED** [G27] p.3, p.38; [APP] § 31(b) |
| Ruffed grouse, pheasant | Sept. 26-Dec. 31, 2026 ✓ (last Saturday in Sept.) | **VERIFIED** [DATES26] (grouse); [APP] § 21(b)-(c) |
| Bobwhite, chukar | no closed season | **VERIFIED** [G27] p.36 "No Closed Season" |
| Crow | Fri-Mon only: Aug. 21-Dec. 18, 2026 and Jan. 15-Apr. 11, 2027 | **VERIFIED** [DATES26] "Jan. 16-April 10 & Aug. 21-Dec. 18"; [SEASONS] "August 21 - December 18, 2026"; [G27] p.3 "Jan. 15 – April 11". **Conflict:** the rule's "August 19 — December 19" makes Sat. Dec. 19, 2026 open; the agency lists end Dec. 18. Stricter: Dec. 18. |
| Raccoon (hunting) | Oct. 10-Dec. 31, 2026 ✓ (second Saturday in Oct.) | **VERIFIED** [SEASONS]; [APP] § 44 ¶5.5 |
| Fox (hunting) | Oct. 24, 2026-Feb. 14, 2027 | **VERIFIED** [SEASONS]; [G27] p.3 |
| Bobcat (hunting) | Jan. 10-Feb. 7, 2027 | **VERIFIED** [G27] p.3; [APP] § 44 ¶5.6 |
| Muskrat (hunting) | Mar. 20-Apr. 19, 2027 | **VERIFIED** [G27] p.3 |
| Coyote | no closed season; with dogs Dec. 15, 2026-Mar. 31, 2027 | **VERIFIED** [SEASONS]; [APP] § 44 ¶5.10, ¶4.20.4(b) **DISPUTED: see 11.5** |
| Skunk, weasel, opossum | open year-round | **VERIFIED** [G27] p.3 |

## 6. Land with its own hours or closures

### 6a. Drawn land: different daily hours

| Site | Legal cite | County | Clock | Hours / days (2026-27) | GIS |
|---|---|---|---|---|---|
| Dead Creek WMA, posted "Goose Management Area" (Addison) | Board Reg. #945, reprinted in [DC] p.5: "Shooting is permitted only from legal shooting time until 11:00 A.M." **VERIFIED** | Addison | ET | Controlled hunts only, by lottery: Tue and Thu Oct. 13-Nov. 12, 2026 plus youth day Fri. Oct. 23 ([DC] p.1-3; [WHERE] "from legal shooting time until 11:00 A.M. every Tuesday and Thursday from October 13 through November 12, 2026"). Check-out by noon. **VERIFIED** | ANR layer 181, `Name`='Dead Creek', `Type`='Controlled hunting area' (8 polygons; `SourceNotes` are parcel names). That these 8 polygons are the posted GMA is **UNVERIFIED**. |
| Mud Creek WMA Controlled Hunting Area (Alburgh) | Board Reg. #944 ¶2(b), in [MC] p.4: "Shooting hours on the CHA shall be from legal morning starting time until 11:00 AM." **VERIFIED** | Grand Isle | ET | Closed Oct. 10, 2026 (opening day). Lottery Oct. 13 and 15. Then self-registration Tue, Thu, Sat only "within the season set annually for the Interior Vermont Zone" (last listed date Dec. 8). [MC] p.1-2; times table p.2 **VERIFIED** | ANR layer 181, `Name`='Mud Creek' (1 polygon). Matches the Reg. #944 CHA by name; boundary equivalence **UNVERIFIED**. |
| Missisquoi NWR, Junior Waterfowl Hunting Area (Swanton) | [CFR32] § 32.64(a)(1)(viii)(B)-(C): "Shooting hours end at 11 a.m." and "We limit hunting to Saturdays, Sundays, and Wednesdays throughout the waterfowl hunting season for duck." **VERIFIED** | Franklin | ET | Permit per blind and day. | FWS `FWS_NWRS_HQ_PublicHuntUnits_view` layer 0, name field `Hunt_Unit_Name`: 'Junior Waterfowl Area' and 'Long Marsh Bay Junior Waterfowl Area' (13 Missisquoi features). Which match the CFR area is **UNVERIFIED**. |
| Missisquoi NWR, Long Marsh Channel and Metcalfe Island | § 32.64(a)(1)(ix)(A)-(D): "We limit hunting to Tuesdays, Thursdays, and Saturdays throughout the waterfowl hunting season for duck"; "Shooting hours end at 11 a.m."; closed "during split seasons when geese are the only waterfowl that hunters may legally take." **VERIFIED** | Franklin | ET | Permit per blind and day. | Same layer: 'Long Marsh Channel', 'Long Marsh and Metcalfe Island', 'Metcalfe Pothole'. Mapping **UNVERIFIED**. |

- **VERIFIED: counties** from Census TIGERweb point queries at each site's extent centre (`tigerweb-county-sites.json`): Dead Creek → "Addison County", Mud Creek → "Grand Isle County", Missisquoi 11 a.m. units → "Franklin County".
- **VERIFIED: no layer carries the hours.** Layer 181 fields: `OBJECTID, ANRDept, SourceNotes, Type, Name, DesgDate`. The FWS layer has `Huntable` = "Special Regulations Apply" for every unit and no hours field. **DISPUTED: see 11.3**
- **VERIFIED: § 32.64 last changed 2023-10-30** (eCFR versions). Refuge hunt brochures, which § 32.64(a)(2)(ii) requires hunters to sign, were not opened (UNVERIFIED for extra hours).

### 6b. Closures and access rules (summary)

- Missisquoi NWR: other units need permits and stake-based hunting; upland hunting is barred "from the end of the State snowshoe hare and rabbit season (early March) until September 1" (§ 32.64(a)(2)(iv)). **VERIFIED**
- Silvio O. Conte NFWR: [SYL] p.2 "follows state regulations and has no special regulations". [CFR32] § 32.64(b)(2)(iii): "We require hunters hunting at night to possess a Special Use Permit". **VERIFIED**
- State game refuges: East Creek, Sandbar and Dead Creek refuges are in ANR layer 181 (`Type`='Refuge'). Their hunting status was not checked (**UNVERIFIED**).
- WMA public-use rule [APP] § 15: I searched it for "hour", "sunrise", "sunset", "a.m.", "p.m." and found no hunting-hours limit; the only hits were camping and range rules. **VERIFIED absence**
- State parks and the Green Mountain National Forest: not researched.

## 7. Validity and publication timing

- **VERIFIED: licences run by calendar year.** 10 V.S.A. § 4263 [VSA ch.105]: "Annual licenses shall be valid from January 1 of the calendar year ... All annual licenses shall expire on December 31 of the year for which they were issued or 365 days after the date on which they are issued, as determined by the Commissioner." The state duck stamp "is good for the calendar year" ([G27] p.8). So the app's Aug. 1, 2026-July 31, 2027 window needs **two guides**: [G26] through Dec. 31, 2026 and [G27] from Jan. 1, 2027. Both are in hand and their hours text is the same ([G26] p.19 and [G27] p.19 hours blocks compared).
- **VERIFIED: the migratory syllabus runs Sept. 1, 2026-Mar. 10, 2027** ([SYL] p.4). The spring conservation order is a separate rule with no 2027 announcement yet ([SNOW]).
- **VERIFIED, publication pattern from metadata:** next-year guide in late Nov./Dec. ([G27] created 2026-11-23, served from 2026-12-02; [G26] created 2025-11-03). Syllabus in June-July ([SYL] created 2026-06-24). Board season recommendation in Feb. ([MIGPROP] created 2026-02-03). Season-dates sheet a year ahead ([DATES26] dated 7/8/2025).
- **VERIFIED: mid-year rule changes happen.** [BOARD]: "The Board approved the final adopted rule language for the Bear Management Rule on November 2, 2026. The amended rule language will go into effect on December 1, 2026." Four other rules took effect Sept. 19, 2026. "The Board considered draft technical corrections to 10 App. V.S.A. § 44, Furbearing Species, during the August 19, 2026 meeting." Neither [BEAR26] nor [FUR26] changes hours (¶4.2 and ¶4.20.4(c) unchanged).
- **UNVERIFIED: whether [APP] (the legislature's copy) already shows the Dec. 1, 2026 bear rule.** Its § 7 ¶4.1 still reads Early/Late Season only.
- **VERIFIED: a stale file is still linked.** [WHERE] links [OLDSYL], titled "2024-2025 VERMONT MIGRATORY BIRD HUNTING SEASONS".

## 8. Official source list (pollable)

1. VFWD hunting regulations hub (links the current guide): https://www.vtfishandwildlife.com/hunt/hunting-regulations
2. eRegulations guide landing (PDF filename changes yearly, e.g. `27VTHD_LR.pdf`): https://www.eregulations.com/vermont/hunting ; table: https://www.eregulations.com/vermont/hunting/sunset-sunrise-table ; PDF link page: https://www.eregulations.com/vermont/hunting/pdf
3. Season dates: https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-seasons
4. Waterfowl page (links the yearly syllabus PDF): https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-opportunities/waterfowl
5. Controlled hunts (Dead Creek, Mud Creek): https://www.vtfishandwildlife.com/where-to-hunt-waterfowl
6. Spring snow goose: https://www.vtfishandwildlife.com/hunt/hunting-and-trapping-opportunities/waterfowl/spring-snow-goose-hunt
7. Coyote: https://www.vtfishandwildlife.com/hunt/hunting-regulations/hunting-coyotes-aid-dog and https://www.vtfishandwildlife.com/trapping-bmps-and-coyote-hunting-regulations-updates
8. Board rules and proposals: https://www.vtfishandwildlife.com/about-us/fish-and-wildlife-board/board-rules
9. Statutes: https://legislature.vermont.gov/statutes/fullchapter/10APPENDIX/001 ; …/10/101 ; …/10/105 ; …/10/113 ; …/10/115 ; …/01/009
10. eCFR: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.64 ; https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; https://www.ecfr.gov/current/title-49/subtitle-A/part-71
11. GIS: ANR `Open_Data/OPENDATA_ANR_CADASTRAL_SP_NOCACHE_v2/MapServer/181` (refuges and controlled hunting areas), `Open_Data/OPENDATA_ANR_BOUNDARIES_SP_NOCACHE_v2/MapServer/183` (waterfowl zones, `ZoneName`: Lake Champlain / Interior Vermont / Connecticut River Zone), `map_services/MAP_ANR_ANRATLASFISHWILDLIFE_WM_NOCACHE/MapServer/20` (WMA parcels, `NAME` e.g. 'Dead Creek WMA', 'Mud Creek WMA'), all on https://anrmaps.vermont.gov/arcgis/rest/services ; FWS `FWS_NWRS_HQ_PublicHuntUnits_view/FeatureServer/0` and `FWSInterest_Simplified_Authoritative/FeatureServer/0` on https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services

## 9. Open questions / not verified

1. **Does the Montpelier table bind?** The law says "sunrise". The guide and syllabus print one statewide Montpelier table with no correction, call the waterfowl version "correct", and the agency uses it at Mud Creek. Recommendation: **stricter of table and local sun** (owner's standing ruling). Alternative: `local`, if the table is ruled an aid. The gap is up to about 6-7 minutes (derived).
2. **"Legal sunrise" in the conservation order (§ 23a ¶9.0)** is undefined. Recommendation: treat it the same as question 1.
3. **Table quality.** [G26] prints Nov. 1, 2026 in daylight time against its own footnote. [G27] has visible row glitches (e.g. Nov. 2, 2027 rise 7:27 between 7:28 and 7:30; Mar. 8, 2027 set 5:46 between 5:47 and 5:49). Recommendation: never hard-code the guide table; take the syllabus for Sept.-Jan. waterfowl, and compute Montpelier sun elsewhere if the table method is ruled in.
4. **Woodcock/snipe hours** rest on a Board proposal citing the federal framework, not a final Vermont text. Recommendation: show 30 min before sunrise to sunset.
5. **Crow and non-game furbearers (fox, bobcat, muskrat, skunk, weasel, opossum):** the statute sets no hours; the guide's "All Other Game" says 30/30. Recommendation: show 30/30 (stricter), with a note.
6. **Connecticut River Zone:** seasons are set by New Hampshire's Inland Zone rules. Whether NH hours or the Vermont table govern there is unchecked. Recommendation: Vermont hours plus a note; research NH separately.
7. **Bear rule in force Dec. 1, 2026:** [BEAR26] ¶4.1 contains "The bear season shall extend from September 1st through the last day of the regulated deer hunting seasons". The annotations (inserted vs struck text) are not readable in text extraction, and [G27] still prints late season "Nov. 13 – 21, 2027". Hours are unaffected. Ruling needed only if the app shows bear season status for Dec. 2026.
8. **Crow end date 2026:** the rule allows Sat. Dec. 19; the agency lists Dec. 18. Recommendation: Dec. 18.
9. **Drawn-land polygons:** whether ANR layer 181 'Dead Creek' CHA polygons are the posted Goose Management Area, and which FWS hunt units are the CFR "Junior Waterfowl Hunting Area" and "Long Marsh Channel and Metcalfe Island". Recommendation: draw only after the agency or refuge confirms; until then, text notes.
10. **Spring 2027 conservation order** dates are derived (Mar. 11-Apr. 23), and it depends on USFWS keeping the order. Recommendation: no window until VFWD posts it.
11. **Not researched:** state game refuge hunting status, state parks, Green Mountain NF, Missisquoi hunt brochure, the Governor's DST proclamation power (§ 431(b)) use.
12. **Needs hand download:** none. No official site refused an automated fetch.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: the header comment, helpers (lines 1-90), and the KY (664-740) and PA (742-806) entries.

**Fits existing shapes**
- `tz: 'ET'`, no `tzCounties`, no `tzSplit` (section 2).
- Sun offsets, if `method: 'local'` is ruled in: waterfowl and woodcock `SR(-30)`→`SS(0)`; deer, moose, bear, fall turkey, small game and (by ruling) crow and furbearers `SR(-30)`→`SS(30)`; light goose order `SR(-30)`→`SS(30)` with `season: [D(2027,3,11), D(2027,4,23)]` only once posted.
- Spring turkey `close: CLOCK(12)`, `season: [D(2027,5,1), D(2027,5,31)]`; youth/novice weekend as an `adjust` `{from: D(2027,4,24), to: D(2027,4,25), close: CLOCK(17)}` (PA's youth noon pattern) with the weekend inside the season list.
- Crow: `adjust {days: [2,3,4], closed: true}` (PA crow pattern) and the season list.
- Raccoon and coyote: `none: true` with note text (coyote natural light only; with dogs 30/30 Dec. 15-Mar. 31). Alternatively, coyote could use `choice` (with dogs / without) with "with dogs" first as the stricter option.
- 11 a.m. closes at Dead Creek, Mud Creek and Missisquoi: `siteRules` with `close: CLOCK(11)` and `windows`, as WI's `mead` / KY's `own: true`.
- `regs`: the shared `REGS_2026` works if the 2026 and 2027 guides are both treated as sources.
- Sources/watch map onto section 8.

**Needs something new**
1. **statewide-table-no-correction**: if the table is ruled binding, a daily reference-city table (Montpelier) applied statewide with zero correction. `meridian` (PA) has weekly rows plus a band. `mitable` adds per-zone minutes. Both could carry Vermont with a zero offset, but the row format differs.
2. **stricter-of-table-and-local**: if question 1 goes the recommended way, open = later of (table, local) and close = earlier of (table, local). No existing method combines two.
3. **weekday-site-closure**: Dead Creek (Tue/Thu plus one Friday youth day), Mud Creek (Tue/Thu/Sat; closed Oct. 10), Missisquoi Junior area (Sat/Sun/Wed) and Long Marsh (Tue/Thu/Sat, also closed in goose-only splits). Site rules need `days` plus a "closed other days" meaning.
4. **zone-scoped-override**: duck, goose and brant seasons differ by waterfowl zone, whose lines follow highways and cut counties. The Connecticut River Zone follows New Hampshire. Hours are the same; season status needs the ANR layer 183 polygons.
5. **night-only-window**: none. Raccoon and coyote are any-hour, and are described in text.
6. **civil-twilight**, **no-dst**, **site-tz-override**, **tribal-land**: not needed.

## 11. Verification pass (independent, 2026-12-06)

**What was opened and how.** Every main source was re-read from the saved copies in `shooting-hours-sources/VT/` (PDFs with `pdftotext`, with and without `-layout`, plus `-bbox` for the two sun tables; HTML stripped of tags; eCFR XML stripped of tags). Each main source was then checked against the live site on 2026-12-06:
- HEAD requests (size + Last-Modified) for [G27], [G26], [SYL], [DATES26], [DC], [MC], [BEAR26], [MIGPROP]: all identical to the saved copies.
- Fresh GETs of the VFWD pages ([HREG] hunting-regulations, [WFOWL], [SEASONS], [WHERE], [BOARD], [SNOW], [COY], [COYDOG]): byte-identical to the saved copies. eRegulations landing and sun-table pages: identical except an obfuscated e-mail token. `https://www.eregulations.com/vermont/hunting/pdf` redirects to `.../assets/docs/resources/VT/27VTHD_LR.pdf`, same MD5 as the saved [G27].
- Fresh GETs of the legislature chapters ([APP], 10 V.S.A. chs. 101, 105, 113, 115, 1 V.S.A. ch. 9): identical except script nonces.
- eCFR versioner API: titles 49 and 50 up to date as of 2026-12-03; 49 CFR part 71 last changed 2016-10-17, 50 CFR part 20 last changed 2026-08-31, § 32.64 last changed 2023-10-30. The saved 2026-12-01 snapshots are current.
- Also fetched (scratch only, not saved to the sources folder) the agency's own copy of the conservation order linked from [SNOW], `10-VSA-Appendix-23-Spring-Snowgoose-Order.pdf` (created 2024-12-31): ¶5.1 and ¶9.0 read the same as [APP] § 23a.
- No site refused an automated fetch. No `-live` copies were needed because nothing differed.

**Sun and date arithmetic recomputed** (NOAA solar-position algorithm, zenith 90.833°, Montpelier 44.2601 N 72.5754 W):
- [G27] table vs computed Montpelier 2027 (DST Mar. 14-Nov. 6): all 730 values within ±1 min except Nov. 2 (−1/+2). [G26] vs computed 2026: within ±1 min except Mar. 8 (+1/−2), Nov. 1 (+61/+60, i.e. daylight-time values printed on the first standard-time day, as the sheet says) and Nov. 2 (−2/+3). The table is Montpelier.
- [SYL] table vs [G26] (sunrise − 30 / sunset), Sept.-Dec. 2026: exact match on every day except Nov. 1 (the [G26] DST error; [SYL] has the correct EST value). Jan. rows vs [G27]: open 0-1 min earlier, close 1-2 min earlier. The sheet's derived claim stands.
- Drift, local minus Montpelier, EST: Dec. 1/21 sunrise Alburgh +5.3/+5.5, Mud Creek +5.2/+5.4, Swanton +4.4/+4.6 (the sheet's "+5 to +6" is about 1 min high for Swanton); Canaan sunset −6.6/−6.9; Bennington sunset +6.9/+7.3; Brattleboro sunrise −4.6/−5.0; equinox ±2-4. Mud Creek Dec. 1 local legal open ≈ 6:41 vs printed 6:36. The "up to about 6-7 minutes" conclusion stands.
- Date formulas: regular deer Nov. 14-29 (Thanksgiving Nov. 26), Oct. muzzleloader Oct. 29-Nov. 1, Dec. muzzleloader Nov. 30-Dec. 13, youth deer Nov. 7-8, late bear Nov. 14-22, fall turkey Oct. 24-Nov. 1 / Oct. 24-Nov. 8 / archery to Nov. 13, rabbit Sept. 26-Mar. 14, grouse/pheasant from Sept. 26, raccoon from Oct. 10, fox Oct. 24-Feb. 14, youth turkey Apr. 24-25, 2027 (May 1, 2027 is a Saturday), conservation order Mar. 11-Apr. 23, 2027, DST dates Mar. 8/Nov. 1, 2026 and Mar. 14/Nov. 7, 2027: all reproduce. Crow: Aug. 19, 2026 is a Wednesday (first open day Fri. Aug. 21); Dec. 19, 2026 is a Saturday, so the rule does leave it open, as the sheet says.

**Clock zones.** 49 CFR § 71.4 read in full: Eastern is the part of the U.S. west of 67°30′ W and east of the § 71.5 line; § 71.3 Atlantic covers 52°30′-67°30′ W only. "Vermont" appears nowhere in part 71. Vermont lies about 71.5-73.4° W, so it is all Eastern. Confirmed.

### Disputed claims

1. **§3 waterfowl row: "the [SYL] table for Sept. 1-Jan. 31".** The [SYL] p.3 table stops at **Jan. 19**: the JAN. column has 19 rows (bbox extraction: 19 values at x≈563/593; rows 20-31 have no Jan. entries). It also does not cover the regular snow goose segment **Feb. 26-Mar. 10, 2027** ([SYL] p.4) or the spring conservation order. For those dates the only printed source is the [G27] Montpelier table (p.48), not the syllabus. The hours *rule* in the row (30 before sunrise to sunset) is right; the table range is wrong.
2. **§1: "the guide ... points every non-migratory hours rule at it".** In [G27] only three hours lines cross-refer to the table: p.19 "All Other Game ... (See Sunrise/Sunset Tables.)", p.32 bear "(See Sunrise/ Sunset Tables.)", p.35 fall turkey "(See Sunrise/Sunset Tables.)". The deer line, p.23 (PDF 25), reads only "Hunting hours are one-half hour before sunrise to one - half hour after sunset." with no reference, and the spring and youth turkey lines (p.34-35) have none either. "Every" overstates it; the deer rule, the one most users need, carries no pointer to the table.
3. **§6a: "The FWS layer has `Huntable` = "Special Regulations Apply" for every unit".** In `fws-FWS_NWRS_HQ_PublicHuntUnits_view-missisquoi.json`, 12 of the 13 Missisquoi features say "Special Regulations Apply", but the unit `Hunt_Unit_Name`='No Hunting' has `Huntable`='No'. That unit has to be drawn as closed, not as "special regulations". (No hours field: confirmed.)
4. **§3 coyote row: quote attributed to [COY] and [COYDOG].** The sentence "Artificial lights and sighting devices that project a beam of any kind of light are prohibited when shooting at a coyote" is only on [COY] ("What Has Not Changed Regarding Hunting Coyotes"). [COYDOG] has only "coyotes may be hunted at any time under natural light" (in its NOTE line). The substance is right; the attribution is half wrong.
5. **§5 coyote row: "with dogs Dec. 15, 2026-Mar. 31, 2027 ... VERIFIED [SEASONS]".** [SEASONS] lists only "December 15, 2025 - March 31, 2026 / Coyote Hunting with Dogs - Permit required". The 2026-27 dates follow from [APP] § 44 ¶4.20.4(b) "Coyote Dog Hunting Season December 15 through March 31, all dates inclusive" (and ¶5.10), so they are right by rule, but [SEASONS] does not show them.

### Claims that could not be re-opened

None of the VERIFIED claims. Every cited file and page re-opened and matched the live source.

### Omissions (hours rules in official sources that the sheet does not mention)

1. **1 V.S.A. § 432** ([VSA] ch. 9): in all laws, rules and regulations "the time shall be the time designated in section 431", i.e. Eastern with DST. This is the legal basis for reading the fixed clock times (turkey noon and 5 p.m., the 11 a.m. site closes, the [SYL] youth-day times) as local clock time. §2 says only "statewide Eastern makes that moot".
2. **Leashed tracking dogs, [APP] § 12 ¶4.2-4.3** (amended eff. Sept. 19, 2026, and in the [APP] copy): only "during legal hunting periods" may the hunter carry a firearm or bow while tracking with a licensee, or dispatch the animal; "the licensee must dispatch the wounded or injured animal if the legal hunting period has ended". [G27] p.20 (PDF 22) adds: "A permitted bear houndsman may not pursue any bear for any hunter beyond a half-hour after sunset." These are after-hours limits tied to the same 30-after-sunset close.
3. **Captive hunt facility, [APP] § 19a ¶7.1(a):** "There is no closed season for taking of white-tailed deer and moose within the relevant captive hunt facility subject to ... (a) Shooting Hours: 1/2 before sunrise - 1/2 after sunset". Same hours as statewide, but it is a separate hours rule with a year-round season.
4. **Regulated shooting grounds, [APP] § 13 ¶13.5:** released game birds may be taken "from January 1st to December 31st". There are no hours in the rule, so § 4701(b) 30/30 applies. The sheet does not cover shooting preserves.
5. **Field trials, 10 V.S.A. § 5003:** released birds "shot for such purposes during daylight hours". Not hunting, but it is a shooting-hours rule.
6. **Crows under [APP] § 23:** § 23(a)(1)-(2) says the section covers "migratory game birds, and crows" and that "Crows may be taken ... only in accordance with subsections 32.0 through 34.0 of this section". Those subsections are not in the legislature's copy. The sheet's "no hours in rule or statute" for crow does not mention this gap. Also 10 V.S.A. § 4904: "A person shall not take a bird with the aid of a jack or other light."
7. **Board-rule falconry and youth details: none missing.** The [SYL] p.2 falconry line is in the sheet. Missisquoi § 32.64(a)(4)(v) "legal sunrise to legal sunset" is fishing only, and Conte § 32.64(b)(1)(ii) dog training "during daylight hours" is not take. Both are noted here for completeness, not as hunting-hours gaps.

Searched for these omissions: [APP], [VSA] chs. 101, 105, 113, 115, 1 V.S.A. ch. 9, [G27] full text and [SYL], for "sunrise", "sunset", "shooting hours", "legal hours", "hunting hours", "daylight", "a.m.", "p.m.", "noon", "Sunday", "night", "hour". All other hits are already in the sheet, or are range hours, importation weeks or business hours.

### Edition check per main source

| Source | Live check 2026-12-06 | Verdict |
|---|---|---|
| [G27] 2027 guide | eReg `/vermont/hunting/pdf` → same file (MD5 match); `assets/docs/guides/27VTHD_LR.pdf` 11,643,859 B, Last-Modified 2026-12-02; landing "Vermont Hunting Regulations 2027", "Last Updated: December 4, 2026"; VFWD hub still links eRegulations | Current; governs calendar 2027 |
| [G26] 2026 guide | 18,345,845 B, Last-Modified 2025-12-15, unchanged | Superseded for 2027, correct for Aug.-Dec. 2026 |
| [SYL] 2026-27 syllabus | 387,525 B, Last-Modified 2026-07-07; linked from live [WFOWL] and [SEASONS] | Current (Sept. 1, 2026-Mar. 10, 2027) |
| [APP] Board rules (legislature copy) | Live = saved; §§ 22, 37 show 2025 amendments eff. Jan. 1, 2026; § 12 shows eff. Sept. 19, 2026; § 7 bear history ends 2019, so the Dec. 1, 2026 amendment is **not** in this copy | Current as an unofficial copy; bear lags (as §7 says) |
| [VSA] chs. 101/105/113/115, 1 V.S.A. ch. 9 | Live = saved ("2026 session" banner) | Current |
| [DATES26] | Unchanged, still linked from [SEASONS]; no 2027 dates sheet posted yet | Current for 2026 |
| [SEASONS], [WFOWL], [WHERE], [SNOW], [COY], [COYDOG], [BOARD], [HREG] | Byte-identical to saved | Current (the [SNOW] page is stale in content, "early March 2025", as the sheet notes) |
| [DC], [MC] | Unchanged (Last-Modified 2026-08-05), linked from [WHERE] | Current for 2026 |
| [BEAR26] | Unchanged (Last-Modified 2026-09-30). The file is "Final_Proposed_Annotated", PDF created 2026-09-18, before the Nov. 2 adoption; [BOARD] links it as the adopted rule. ¶4.2 hours unchanged either way | Accept with that caveat |
| [MIGPROP] | Unchanged (Last-Modified 2026-02-13); proposal, superseded by [SYL] for dates. Its p.16 Table 7 is headed "USFWS Framework for **2025** ..." | Background only |
| [CFR49], [CFR20], [CFR32] | eCFR up to date as of 2026-12-03; no change after the 2026-12-01 snapshots | Current |
| [OLDSYL] | Still linked from [WHERE] as "Migratory Bird Regulations"; 2024-2025 edition | Stale link, confirmed |

**Tally:** 74 VERIFIED claims checked in sections 1-6 (all of sections 1-4; every hours or clock claim and every season-date row in section 5; all of section 6). 69 confirmed, 5 disputed (above), 0 could not be re-opened. All main sources are the edition in force.

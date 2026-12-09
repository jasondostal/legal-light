# New York: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations, GIS intersections) is marked **derived** and is never VERIFIED on its own. Claims that rest only on an Internet Archive copy, or on a copy that can no longer be re-opened live, are tagged **UNVERIFIED-live**.

This sheet replaces an unfinished draft from an earlier run. I re-opened every source behind every claim kept here. Draft claims I could not re-source were dropped (for example a Region 7 cooperative-area rule whose page was never saved).

## Sources and how they were read

All files are under `shooting-hours-sources/NY/` (filename -> URL). PDFs were read with `pdftotext` (plain and `-layout`); the sunrise map was extracted as an image and looked at. Helper scripts live in my scratchpad, not in the sources folder.

**Edition check for the guide.** DEC publishes the *2026-2027 New York Hunting & Trapping Regulations Guide* as section PDFs at fixed `2024-07` paths. They are linked from https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations, which reads "2026-27 Official Guide to Laws and Regulations". The same page links the contracted publisher's copy (https://www.eregulations.com/newyork/hunting, "e-regulations link"); I used the DEC-hosted PDFs. How I know they are the 2026-27 edition: PDF Title metadata says "2026-2027" (Big Game: "2026-27"); CreationDate 2026-08-03; every page footer reads "2026–2027 New York Hunting & Trapping Guide"; and on 2026-12-06 a HEAD request to each live URL returned the same byte size as my saved copy (Last-Modified 2026-08-05, except furbearer 2026-10-02 and summary 2026-09-14). Cited by printed page (PDF page in brackets where it helps).

- [TABLE] `htgsunrisesunset.pdf` -> https://dec.ny.gov/sites/default/files/2024-07/htgsunrisesunset.pdf (1 p., printed p. 80; the map is an embedded image).
- [GEN] `htggeneralinfo.pdf` -> …/2024-07/htggeneralinfo.pdf . [ACCESS] `htghuntaccess.pdf` -> …/htghuntaccess.pdf (pp. 18-27). [BIG] `htgbiggame.pdf` -> …/htgbiggame.pdf (pp. 20-38). [SMALL] `htgsmallgamehunting.pdf` -> …/htgsmallgamehunting.pdf (pp. 46-49). [TURKEY] `htgturkey.pdf` -> …/htgturkey.pdf (pp. 50-52). [MIG] `htgonlinemigratorygamebirds.pdf` -> …/htgonlinemigratorygamebirds.pdf (pp. 53-58; printed = PDF + 52). [FUR] `htgfurbearer.pdf` -> …/htgfurbearer.pdf (pp. 59-66). [SUM] `htgsummarypullout.pdf` -> …/htgsummarypullout.pdf. [YOUTH] `htgyouthopportunities.pdf` -> …/htgyouthopportunities.pdf (searched only).

**DEC web pages** (saved by the earlier run at 17:19-17:27 on 2026-12-06; dec.ny.gov answered plain curl all day):
- [LAND] `dec-hunting-trapping-regulations.html` -> https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations ; [SEASONS] `dec-hunting-trapping-seasons.html` -> https://dec.ny.gov/things-to-do/hunting/hunting-trapping-seasons
- [TABLEWEB] `dec-sunrise-sunset-table.html` -> https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations/sunrise-sunset-table
- [DECMIG] `dec-migratory-regulations.html` -> https://dec.ny.gov/things-to-do/hunting/migratory-game-bird/regulations ; [FALC] `dec-falconry-regulations.html` -> …/migratory-game-bird/falconry-regulations ; [SETTING] `dec-waterfowl-season-setting.html` -> …/migratory-game-bird/waterfowl-season-setting-places-to-hunt ; [PLACES] `dec-places-to-hunt-waterfowl.html` -> …/migratory-game-bird/places-to-hunt-waterfowl ; [TURKWEB] `dec-turkey-regulations.html` -> https://dec.ny.gov/things-to-do/hunting/turkey/regulations
- [SGFAQ] `snowgoosefaq.pdf` -> https://dec.ny.gov/sites/default/files/2026-11/snowgoosefaq.pdf (3 pp.; created 2026-11-13, modified 2026-11-17). [ENB-SG] `dec-enb-2026-11-18-snow-goose.html` -> https://dec.ny.gov/news/environmental-notice-bulletin/2026-11-18/public-notice/statewide-notice-of-proposed-rulemaking-part-230-snow-goose . [PR-SG] `dec-press-2026-11-snow-goose.html` -> https://dec.ny.gov/news/press-releases/2026/11/dec-proposes-rulemaking-to-repeal-special-spring-conservation-order-snow-goose-season
- [FWREV] `dec-fish-wildlife-rulemaking.html` -> https://dec.ny.gov/regulatory/regulations/proposed-emergency-recently-adopted-regulations/fish-wildlife-revisions ; [WMAET] `expresstermspropregswmasmngmt.pdf` -> https://dec.ny.gov/sites/default/files/2026-11/expresstermspropregswmasmngmt.pdf ; [WMARIS] `rispropregswmasmngmt.pdf` -> …/2026-11/rispropregswmasmngmt.pdf ; [P51] `p51expressterms.pdf` -> https://dec.ny.gov/docs/wildlife_pdf/p51expressterms.pdf ("6 NYCRR Part 51 … (Effective 1/1/2022)")
- [REGIDX] `dec-regulations-index.html` -> https://dec.ny.gov/regulatory/regulations ; [CH1] `dec-6nycrr-chapter-i-index.html` -> https://dec.ny.gov/regulatory/regulations/chapter-i
- WMA pages -> https://dec.ny.gov/places/{slug}: [PERCH] `dec-perch-river-wildlife-management-area.html`, [WILSON] `dec-wilson-hill-wildlife-management-area.html`, [ULL] `dec-upper-and-lower-lakes-wildlife-management-area.html`, [OAK] `dec-oak-orchard-and-tonawanda-wildlife-management-areas.html`, [NMONT] `dec-northern-montezuma-wildlife-management-area.html`

**Statute (all UNVERIFIED-live).** nysenate.gov now answers curl with a Cloudflare "Just a moment..." challenge. I did not try to get past it.
- [ECL0909] `ecl-11-0909-archive-20250714.html`: archive copy of 2025-07-14, not the live file, of https://www.nysenate.gov/legislation/laws/ENV/11-0909 . Earlier in this session I read the earlier run's live copy (fetched 2026-12-06 17:19) and then overwrote it by mistake with the challenge page. Its § 11-0909 text, which I had quoted, is word for word the same as the archive copy.
- [ECL0103] `ecl-11-0103-archive-20251215.html`: archive copy of 2025-12-15 of …/ENV/11-0103 (definitions).
- [ECL0901] `ecl-11-0901.html` -> …/ENV/11-0901 and [GCN52] `gcn-52.html` -> https://www.nysenate.gov/legislation/laws/GCN/52 . These are live copies saved by the earlier run on 2026-12-06. I read them but could not re-open the live pages.

**Regulation, 6 NYCRR (all UNVERIFIED-live, and known to be stale).** The only online text is Westlaw's "Unofficial New York Codes, Rules and Regulations", and govt.westlaw.com returned **403** to curl on 2026-12-06. Each file is an Internet Archive copy, and each says "Current through October 15, 2021". [REGIDX] warns: "DEC's regulations on the Westlaw site are updated with changes as of December 31, 2021."
- [NYCRR1.40] `nycrr-1.40-archive-20250508.html` (archive copy of 2025-05-08) -> https://govt.westlaw.com/nycrr/Document/I21beec6ac22211ddb7c8fb397c5bd26b ; [NYCRR2.1] `nycrr-2.1-archive-20250508.html` -> …/I21bf1377c22211ddb7c8fb397c5bd26b ; [NYCRR2.20] `nycrr-2.20-archive-20250508.html` -> …/I21bf137dc22211ddb7c8fb397c5bd26b ; [NYCRR2.25] `nycrr-2.25-archive-20250113.html` -> …/I21bf3a85c22211ddb7c8fb397c5bd26b ; [NYCRR2.30] `nycrr-2.30-archive-20241008.html` -> …/I21bf3a8bc22211ddb7c8fb397c5bd26b

**Federal.** [CFR49] `ecfr-49cfr71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71 . [CFR32] `ecfr-50cfr32.51.xml` -> …/title-50.xml?part=32&section=32.51. The eCFR versions API lists 2026-09-01 as the latest § 32.51 version, matching the history line "91 FR 56351, Sept. 1, 2026".

**GIS** (queried live on 2026-12-06 with `f=json`; dumps saved). DEC hosted layers are under `https://services6.arcgis.com/DZHaqZm9cxOD4CWM/arcgis/rest/services/`. The files are `gis-Small_Game_Seasons-attrs.json`, `gis-WFL_zones-attrs.json`, `gis-NY_CAGO_zones-attrs.json`, `gis-NYS_DEC_Lands-3wmas.json`, `gis-WMA-layer17-3wmas.json`, `gis-WFL-places-attrs.json`, `gis-Stocking_Day_Hunting_Closure-attrs.json`, `gis-wma-zone-intersects.txt`, `gis-FWS-3refuges-attrs.json` (USFWS) and `gis-tiger-refuge-counties.txt` (Census TIGERweb intersection).

The folder also holds files from the earlier run that this sheet does not cite (`ecfr-50cfr21.xml`, `sunrisesunset2017.jpg`, `arcgis-item-*.json`, `gis-FWS-3refuges.json`, `gis-NWRs-attrs.json`, `gis-NYS_DEC_Lands-region8-wmas.json`).

**Legal hierarchy.** **VERIFIED** [GEN] p. 1 [PDF 2]: "This guide is a summary that is intended for convenience only. For complete references, consult the New York State Environmental Conservation Law and Volume 6 of the Codes, Rules and Regulations of New York State." So the ECL and 6 NYCRR bind wherever the guide differs, but I could read both only through archive copies.

---

## 1. How New York turns the sun into legal time

**Short answer: the statute and the regulations say bare "sunrise"/"sunset" and define neither. DEC's guide prints a daily Albany sunrise/sunset table with a stepped correction: plus 3 minutes for each blue line west of an orange line, minus 3 for each blue line east of it. Nothing says the table binds. Recommended model: local sun at the hunter's spot (`method: 'local'`), with the Albany table noted as DEC's aid. Confidence: moderate. The legal texts could only be read from archive copies, and the table-vs-sun question needs a human ruling (question 1).**

- **UNVERIFIED-live: the statute says bare sunrise/sunset.**
  - [ECL0909] § 11-0909(3)(a): "Wild deer and bear, wild upland game birds, and small game other than bobcat, mink, muskrat, raccoon, coyote, fox and skunk, taken in any open season, shall be taken only between the hours of sunrise and sunset, unless otherwise provided in regulations of the department."
  - (1): "Bobcat, mink, muskrat, raccoon, coyote, fox and skunk may be taken at any hour, day or night."
  - (2): "Migratory game birds shall be taken only during the hours specified in regulations adopted by the department pursuant to section 11-0307."
  - (3)(d): DEC may set "different hours of hunting in different areas … and … for a part or parts of any open season".
  - (3)(e): "A summary of regulations adopted pursuant to this subdivision shall be published each year in the hunting and fishing syllabus".
- **UNVERIFIED-live (absence): no statutory definition.** I searched [ECL0103] (definitions) for "sunrise", "sunset", "daylight" and "night" and found no hits. Only those two sections were searched.
- **UNVERIFIED-live: the regulations say bare sunrise/sunset too, with no definition or table.**
  - [NYCRR2.1]: "hunting hours daily shall be from 30 minutes before sunrise to 30 minutes after sunset."
  - [NYCRR2.30](f): "from one-half hour before sunrise to sunset daily, for all species and seasons, except as follows".
  - [NYCRR2.20](b), [NYCRR2.25](e) and [NYCRR1.40](e) use the same words (quoted in section 3).
- **VERIFIED: the guide prints an Albany table with a stepped meridian correction.** [TABLE] p. 80, embedded map titled "Sunrise-Sunset Albany, New York". The caption reads: "To determine sunrise or sunset at your location: • West of orange line: add 3 minutes for each blue line • East of orange line: subtract 3 minutes for each blue line".
  - The orange line is labelled "0" and runs north-south just east of Albany.
  - The blue lines are labelled +3, +6, +9, +12, +15, +18, +21 and +24 going west to Chautauqua, and −3 and −6 on Long Island.
  - The daily table runs from Sept. 1, 2026 through May 31, 2027. **There are no June-August rows.**
- **VERIFIED: the same page opens with DEC's default rule.** [TABLE] p. 80: "When Hunting for Wildlife, All Shooting Hours are Sunrise to Sunset, Except: • Unprotected wildlife — any hour. • Furbearers — after sunrise on the opening day of each respective season, bobcat, raccoon, skunk, red fox, gray fox, opossum, and coyote may be taken at any time of day or night. • For most migratory game bird species, including ducks, geese, snipe, rails — ½ hour before sunrise to sunset. • Spring turkey — ½ hour before sunrise to noon. • Big game — ½ hour before sunrise to ½ hour after sunset."
- **VERIFIED: [TABLEWEB] carries the same 546 time values** (I compared the sorted lists; they are identical) and the map image (alt text "Sunrise-Sunset chart for Albany, New York").
  - Its furbearer line differs: "Furbearers (e.g., coyote, raccoon, fox, bobcat) - any hour". It has no opening-day caveat (see section 3).
- **VERIFIED: the guide points big-game hours at the table.** [BIG] p. 20: "Big game hunting hours are 1/2-hour before sunrise to 1/2-hour after sunset (see page 80)."
- **VERIFIED: the table is in prevailing clock time.**
  - [TABLE]: Oct. 31 "7:27 / 5:48", then Nov. 1 "6:28 / 4:47". Nov. 1, 2026 is the DST end.
  - Mar. 13 "6:10 / 5:58", then Mar. 14 "7:09 / 7:00". Mar. 14, 2027 is the DST start.
- **VERIFIED (absence): nothing says the table binds.** I searched [TABLE], [TABLEWEB], [BIG], [GEN] and [MIG] for "legal", "official" and "binding" near the table and found none. The table is not in any regulation text I could read (UNVERIFIED-live, archive copies only).
- **Derived, UNVERIFIED: the table is ordinary Albany sunrise and sunset.**
  - My NOAA-formula times for Albany (42.653°N, 73.756°W, −0.833° altitude) match all 546 printed values within −2.8 to +1.3 min (mean −0.4).
- **Derived, UNVERIFIED: how far the table method drifts from local sun.**
  - **Assumption, not from any source:** the map is schematic. I put the orange line at Albany's longitude and the blue lines every 0.75° (3 min) from it, and counted only whole lines crossed.
  - Results, Sept.-May, given as table method minus local time:

| Place | Lines | Sunrise | Sunset |
|---|---|---|---|
| Massena | +3 | −10 to +6 min (worst Dec. 16) | −9 to +7 |
| Plattsburgh | 0 | −7 to +8 | −6 to +9 |
| Watertown | +6 **DISPUTED: see 11.5** | −8 to +2 | −7 to +3 |
| NYC | 0 | −8 to +5 | −9 to +6 |
| Montauk | −6 | −5 to +7 | −5 to +7 |
| Buffalo | +18 **DISPUTED: see 11.5** | −5 to −1 | −5 to −1 |
| Ripley (Chautauqua) | +21 **DISPUTED: see 11.5** | −5 to −1 | −6 to −1 |

  - A negative sunrise figure means the table lets the hunter start before local legal time; a positive sunset figure means the table lets the hunter shoot past it. The table ignores latitude, and New York spans about 40.5°N to 45°N.
- **Recommendation:** use local sun. The legal text says "sunrise"; the table is an aid in a self-described summary. If a human instead treats the table as a conflicting guide, the owner's standing rule (stricter wins) gives the later of the two opens and the earlier of the two closes each day, a difference of up to about 10 minutes (derived).

## 2. Time zones

- **VERIFIED: all of New York is Eastern.** [CFR49] § 71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30′ W. longitude and east of the boundary line described in § 71.5". **DISPUTED: see 11.6**
  - I searched the part 71 text for "New York": 0 hits.
  - § 71.5's subsections are (a) Minnesota-Michigan-Wisconsin, (b) Indiana-Illinois, (c) Kentucky, (d) Tennessee, (e) Georgia-Alabama and (f) Florida, all west of New York.
  - No county is on a minority clock and no county is split.
- **VERIFIED: the federal DST rule.** [CFR49] § 71.2(a): "the standard time of each State observing Daylight Saving Time shall be advanced 1 hour beginning at 2 a.m. on the second Sunday in March of each year and ending at 2 a.m. on the first Sunday in November."
- **VERIFIED (via the table): New York observes DST on the federal dates.** The [TABLE] times jump on Nov. 1, 2026 and Mar. 14, 2027 (section 1).
- **UNVERIFIED-live: the state statute is stale.** [GCN52] § 52(1): "The standard time throughout this state is that of the seventy-fifth meridian of longitude west from Greenwich". § 52(2) still prints DST from "the last Sunday in April" to "the last Sunday in October". The federal dates govern in practice.
- **VERIFIED (absence): no hours rule names a clock zone.** The fixed clock times found are:
  - spring turkey "noon" ([TURKEY] p. 51)
  - Perch River and Wilson Hill "12:00 noon" and Upper and Lower Lakes "9:00 AM to 4:00 PM" ([PERCH], [WILSON], [ULL])
  - Iroquois NWR "12 p.m. (noon)" and Montezuma NWR "by 1 p.m." ([CFR32])

  None names a zone. With one zone statewide they read as local Eastern time (EDT or EST).
- **UNVERIFIED: no place keeps a different clock.** [ACCESS] p. 19 says "New York State shares borders with nine sovereign Indigenous Nations" and that state licence privileges "do not extend to Indigenous Nations lands". The Nations' own clocks and rules were not researched (question 10).

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, brant, coots, mergansers; youth and military/veteran days | 30 min before sunrise | sunset | **VERIFIED** [MIG] p. 54: "All other migratory game birds may be taken from one-half hour before sunrise until sunset in all hunting zones." [DECMIG]: "Shooting Hours: one-half hour before sunrise to sunset". UNVERIFIED-live [NYCRR2.30](f). **No teal season**: no "teal" anywhere in [MIG] (searched) and none in the p. 56 table. |
| Canada goose, September season | 30 min before sunrise | **30 min after sunset**, only "when all other waterfowl hunting seasons are closed" | **VERIFIED** [MIG] p. 54: "Canada geese may be taken until one-half hour after sunset during the Sept. seasons, when all other waterfowl hunting seasons are closed. Otherwise, shooting hours end at sunset." [DECMIG]: "except when other waterfowl seasons are open (e.g. Youth Waterfowl Season)". UNVERIFIED-live [NYCRR2.30](f)(3) "(3) Canada geese may be taken from one-half hour before sunrise to one-half hour after sunset during the September season." (no condition). Derived: in 2026-27 no other waterfowl season overlaps (upstate Sept. 1-25 vs youth Sept. 26-27; Long Island Sept. 8-30 vs youth Nov. 7-8; snow geese open Oct. 1 at the earliest). |
| Canada goose, regular and late seasons | 30 min before sunrise | sunset | **VERIFIED** [DECMIG]: "½ hour before sunrise to sunset during regular season." |
| Snow and Ross's geese | 30 min before sunrise | sunset; **conflict over a later close from Jan. 15/16** | Guide: **VERIFIED** [MIG] p. 54 "Snow geese may be taken until one-half hour after sunset during Jan. 15–Apr. 15 whenever all other waterfowl hunting seasons are closed (note: extended shooting hours may be repealed prior to the Snow Goose Conservation Order Season…)". Regulation: UNVERIFIED-live [NYCRR2.30](f)(2) "snow geese and Ross' geese may be taken from one-half hour before sunrise to one-half hour after sunset during the Special Snow Goose Harvest Program", which (e)(1)(iii) runs "from January 16 through April 15 annually" in the Western, Northeastern, Southeastern and Lake Champlain zones. Repeal pending: **VERIFIED** [ENB-SG] proposes "to repeal subparagraph (iii) of paragraph 2.30(e)(1) and paragraph (2) of subdivision 2.30(f)", published in the State Register of Nov. 18, 2026; [PR-SG] "Public Comments Accepted through January 19, 2027". DEC's position: **VERIFIED** [SGFAQ] p. 3 "the Snow Goose season in New York cannot extend later than March 10 … hunting 30 minutes after sunset, unplugged shotguns and electronic calls will no longer be legal while Snow Goose hunting" and "the Conservation Order is suspended for the 2026-2027 season". Stricter reading: sunset close and no snow goose hunting after Mar. 10, 2027 (question 2). |
| Woodcock | **sunrise** | sunset | **VERIFIED** [MIG] p. 54 "Woodcock may be taken from sunrise to sunset."; p. 55 table "Sunrise to Sunset". UNVERIFIED-live [NYCRR2.30](f)(1). |
| Crow | **sunrise** | sunset; **Fri, Sat, Sun, Mon only** | **VERIFIED** [MIG] p. 55 table: "Sunrise to Sunset"; "Hunting on Fri., Sat., Sun. & Mon. ONLY". UNVERIFIED-live [NYCRR2.30](e)(2) "any Friday, Saturday, Sunday or Monday falling on or between September 1 through March 31 annually". |
| Snipe, Virginia and sora rails, gallinules | 30 min before sunrise | sunset | **VERIFIED** [MIG] p. 55 table "1/2-Hr Before Sunrise to Sunset". Clapper and king rail "Closed". |
| Mourning dove | no season | | **VERIFIED** [MIG] p. 53: "they are not defined as such under New York State law so no hunting season has been established for this species." |
| Falconry, migratory birds | same as shooting | | **VERIFIED** [FALC]: "Hunting hours for taking migratory game birds with trained raptors are the same as for shooting." |
| Falconry, small game (Oct. 1-Mar. 31) | none printed | | **VERIFIED absence**: [SMALL] p. 47 "Falconry Seasons" gives dates only. UNVERIFIED-live [NYCRR2.20](b) "No person shall hunt or take … except from sunrise to sunset" names no method, so it plausibly reaches falconry (inference, question 7). |
| Deer and bear, every season and implement (bow, crossbow, muzzleloader, regular, youth, early antlerless, Suffolk special firearms) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [BIG] p. 20 (quoted section 1); p. 27 "Hunting Hours: 30 minutes before sunrise to 30 minutes after sunset" (regular, bowhunting and muzzleloading boxes); p. 38 black bear, same words. UNVERIFIED-live [NYCRR2.1]. This is a regulatory extension of the statute's sunrise-sunset (ECL 11-0909(3)(a) "unless otherwise provided in regulations"). |
| Elk, moose | no season | | **VERIFIED absence**: [BIG] has deer and bear seasons only. "Moose" appears only as "Big Moose Lake" and a sightings request ([GEN]); "elk" appears only in a CWD import rule. **DISPUTED: see 11.1** |
| Turkey, spring (youth and regular) | 30 min before sunrise | **noon** | **VERIFIED** [TURKEY] p. 51 "Hunting Hours: 1/2 hour before sunrise to noon" (in both the Spring Season and Spring Youth boxes); [TURKWEB] "Shooting hours are from 1/2-hour before sunrise to noon." UNVERIFIED-live [NYCRR1.40](e)(2). |
| Turkey, fall | **sunrise** | sunset | **VERIFIED** [TURKEY] p. 51 "Fall Season … Hunting Hours: Sunrise to sunset"; [TURKWEB] "Shooting hours are from sunrise to sunset." UNVERIFIED-live [NYCRR1.40](e)(1). |
| Cottontail, varying hare, gray/black/fox squirrel | sunrise | sunset | **VERIFIED** [SMALL] p. 48: the Cottontail Rabbit, Varying Hare and Squirrel Hunting boxes each read "Hunting Hours: Sunrise to sunset"; [SUM] "Gray, Black & Fox Squirrel Hunting / Hunting Hours: Sunrise to sunset". UNVERIFIED-live [NYCRR2.20](b). |
| Pheasant (incl. youth), bobwhite quail, ruffed grouse | sunrise | sunset | **VERIFIED** [SMALL] p. 49: "Pheasant Hunting / Hunting Hours: Sunrise to sunset", "Bobwhite Quail Hunting / Hunting Hours: Sunrise to sunset", "Ruffed Grouse Hunting / Hunting Hours: Sunrise to sunset". UNVERIFIED-live [NYCRR2.25](e) "Hunters may take gray partridge, pheasant, quail and ruffed grouse from sunrise to sunset." |
| Raccoon, red and gray fox, skunk, opossum, bobcat | **after sunrise on opening day**; then any hour, day or night | | **VERIFIED** [FUR] p. 59, bobcat: "Hunting Hours: After sunrise on opening day; and at any hour, day or night, for the rest of the open season." Weasel/opossum/skunk/raccoon/fox box: "Hunting Hours: After sunrise on opening day; and at any hour, day or night, for the rest of the hunting season." UNVERIFIED-live [NYCRR2.20](b): "after sunrise on the opening day of each respective season, bobcat, raccoon, skunk, red fox, gray fox, opossum and coyote may be taken at any time of day or night." **Conflict:** [SUM] says "They may be hunted during the day or night" and [TABLEWEB] "any hour", with no opening-day caveat. Night hunting is legal; it is described here, not modelled (standing ruling). |
| Weasel | sunrise | sunset | **VERIFIED** [FUR] p. 59 "Weasel may only be hunted from sunrise to sunset."; [SUM] "except weasel, which may only be hunted from sunrise to sunset." |
| Coyote | **conflict**: guide "day or night"; regulation and p. 80 "after sunrise" on opening day | | **VERIFIED** [FUR] p. 59 "They may be hunted during the day or night." [TABLE] p. 80 lists coyote under "after sunrise on the opening day". UNVERIFIED-live [NYCRR2.20](b) includes coyote. Stricter reading: no coyote hunting before sunrise on Oct. 1 (question 4). |
| Night methods for furbearers | spotlights, night vision, thermal allowed | | **VERIFIED** [FUR] p. 60: "Spotlights, night vision, and thermal and laser devices are permitted for furbearer hunting." |
| Unprotected species (porcupine, red squirrel, woodchuck, chipmunk, English sparrow, starling, rock pigeon, monk parakeet) | any hour | | **VERIFIED** [GEN] p. 17: "Unprotected species may be taken at any time without limit."; [TABLE] "Unprotected wildlife — any hour." |
| Snapping turtle, frogs | any hour (no gun for frogs at night) | | **VERIFIED** [SMALL] p. 46. Out of scope. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Sunday hunting is legal everywhere.** [BIG] p. 20: "Sunday hunting is allowed in all areas of New York State. Before hunting on State lands, confirm regulations for the area."
- **VERIFIED: crow is open only Friday through Monday**, Sept. 1, 2026 to Mar. 31, 2027 ([MIG] p. 55). The GIS `crow` field reads "Sept. 1 - Mar. 31 (Fridays, Saturdays, Sundays, and Mondays only)".
- **VERIFIED: furbearer opening days start at sunrise, not at midnight** (section 3).
  - 2026-27 opening days: coyote Oct. 1, 2026 (statewide except Long Island and NYC); raccoon, fox, skunk, opossum and weasel Oct. 25 (upstate) and Nov. 1 (Long Island and NYC); bobcat Oct. 25 where open ([FUR] p. 59; [SUM]).
  - Weasel keeps sunrise-sunset every day anyway.
- **VERIFIED: the September Canada goose half-hour-after-sunset close holds only while no other waterfowl season is open** ([MIG] p. 54; [DECMIG]). Derived: there is no overlap in 2026-27.
- **VERIFIED: the snow goose half-hour-after-sunset close (Jan. 15/16-Apr. 15) is proposed for repeal**, and DEC treats it as gone (section 3; question 2).
- **VERIFIED (absence): no noon opener, no opening-day late start, no weekday rule beyond crow.**
  - I searched every guide section for "noon", "a.m."/"AM", "p.m."/"PM", "opening day", "teal" and "Sunday".
  - Hits relevant to hours: spring turkey "noon" ([TURKEY]); "After sunrise on opening day" ([FUR]); the Sunday sentence above; crow's weekdays ([SUM]). The other AM/PM hits are office hours, form timestamps and the furbearer trap-setting time ("You may not set or stake a trap prior to 7:00 AM on opening day", [FUR] p. 62, a trapping rule).
  - Site-specific opening and weekday rules are in section 6.
- **VERIFIED: hours never differ by zone, county or WMU.** Waterfowl zones, goose areas, the Northern/Southern big-game zones and WMUs change only **season dates**. No hours sentence in [MIG], [BIG], [SMALL], [TURKEY] or [FUR] is scoped by area.
- **VERIFIED: youth hunts keep the adult hours.** [TURKEY] p. 51 spring youth box: "1/2 hour before sunrise to noon". [YOUTH] prints no hours of its own (searched "hours", "sunrise", "sunset": no hits).

## 5. 2026-27 season dates

All **VERIFIED** against the cited document unless marked; "✓" means I also checked the date against DEC's printed formula myself (derived).

**Waterfowl** ([MIG] p. 56; the GIS `WFL_zones` attributes match). There are five zones (Western, Northeast, Southeast, Lake Champlain, Long Island) plus New York City, which is closed ([MIG] p. 55 note 3; GIS "New York City - Closed"). Boundaries follow roads and rivers ([MIG] p. 57).

| Season | Western | Northeast | Southeast | Lake Champlain | Long Island |
|---|---|---|---|---|---|
| Youth days | Sept. 26-27 | Sept. 26-27 | Sept. 26-27 | Sept. 26-27 | Nov. 7-8 |
| Military/veteran days | Nov. 7-8 | Sept. 26-27 | Sept. 26-27 | closed | Nov. 7-8 |
| Ducks, coots | Oct. 10-Nov. 1; Dec. 5-Jan. 10 | Oct. 10-Nov. 29; Dec. 12-20 | Oct. 10-18; Nov. 7-Dec. 27 | Oct. 10-Nov. 1; Nov. 21-Dec. 27 | Nov. 21-29; Dec. 12-Jan. 31 |
| Snow geese | Nov. 24-Mar. 10 | Oct. 1-Dec. 31; Feb. 26-Mar. 10 | Nov. 24-Mar. 10 | Oct. 1-Dec. 31; Feb. 26-Mar. 10 | Nov. 24-Mar. 10 |
| Brant | Oct. 10-Nov. 8 | Oct. 10-Nov. 8 | Oct. 10-Nov. 8 | Oct. 10-Nov. 8 | Jan. 2-31 |

**Canada goose areas** ([MIG] p. 58; GIS `NY_CAGO_zones` matches):

| Area | September | Regular | Late |
|---|---|---|---|
| South | Sept. 1-25 | Oct. 24-Jan. 11 | none |
| West Central | Sept. 1-25 | Nov. 7-Dec. 21 | none |
| East Central | Sept. 1-25 | Oct. 24-Nov. 20; Dec. 5-21 | none |
| Hudson Valley | Sept. 1-25 | Nov. 7-Dec. 21 | none |
| Lake Champlain | Sept. 1-25 | Oct. 10-Nov. 23 | Dec. 1-Jan. 4 |
| Northeast | Sept. 1-25 | Oct. 24-Nov. 29; Dec. 12-19 | none |
| Eastern Long Island | Sept. 8-30 | Nov. 21-29; Dec. 5-Jan. 24 | none |
| Central Long Island | Sept. 8-30 | Nov. 21-29; Dec. 5-Feb. 3 | none |
| Western Long Island | none | Nov. 7-Feb. 21 | none |

**Other migratory birds** ([MIG] p. 55):
- Woodcock: Oct. 1-Nov. 14, upstate and Long Island.
- Snipe, Virginia/sora rail, gallinule: Sept. 1-Nov. 9 upstate; closed on Long Island.
- Crow: Sept. 1-Mar. 31, Fri-Mon.
- All are closed in NYC (WMU 2A).

**Falconry:**
- Ducks: UNVERIFIED-live [NYCRR2.30](e)(3): Oct. 1-Jan. 13 in the Western, Northeastern and Southeastern Zones; Nov. 1-Feb. 13 on Long Island; regular seasons only in Lake Champlain.
- Small game: Oct. 1-Mar. 31 (**VERIFIED** [SMALL] p. 47).

**Big game** ([BIG] p. 27 deer, p. 38 bear; formulas on p. 36 "Future Big Game Season Dates"): **DISPUTED: see 11.2**

| Season | 2026-27 dates | Check |
|---|---|---|
| Youth deer and bear (all zones) | Oct. 10-12 | ✓ "3 consecutive days beginning on the Saturday of Columbus/Indigenous Peoples' Day Weekend" (Columbus Day = Oct. 12) |
| Northern Zone early bowhunting (deer) | Sept. 27-Oct. 23 | ✓ |
| Northern Zone early muzzleloading | Oct. 17-23 | ✓ 7 days from the first Saturday after Columbus Day |
| Northern Zone regular | Oct. 24-Dec. 6 | ✓ 44 days from the second Saturday after Columbus Day |
| Northern Zone late bow/muzzleloader (WMUs 5A, 5G, 5J, 6A, 6C, 6G, 6H) | Dec. 7-13 | ✓ |
| Northern Zone bear: bow Sept. 19-Oct. 23, muzzleloader Oct. 17-23, regular Oct. 24-Dec. 6 | ✓ the early bear season starts on the first Saturday after the second Monday in Sept. (Sept. 19) **DISPUTED: see 11.3** |
| Southern Zone early antlerless (listed WMUs) | Sept. 12-20 | ✓ 9 days from the second Saturday of Sept. |
| Southern Zone early bear firearms (some WMUs) | Sept. 12-27 | ✓ 16 days from the first Saturday after Labor Day |
| Southern Zone early bowhunting | Oct. 1-Nov. 20 | ✓ |
| Southern Zone regular | Nov. 21-Dec. 13 | ✓ 23 days from the third Saturday in Nov. |
| Southern Zone late bow/muzzleloader | Dec. 14-22 and Dec. 26-Jan. 1 | ✓ |
| Westchester (3S), bowhunting only | Oct. 1-Dec. 31 | |
| Suffolk (1C): bowhunting only / special firearms (permit) | Oct. 1-Jan. 31 / Jan. 3-31, 2027 | ✓ "First Sunday in Jan." = Jan. 3 |

**Turkey** ([TURKEY] p. 51; WMU split from GIS `Small_Game_Seasons`):
- Fall 2026: Oct. 1-14 in the 14 Northern WMUs; Oct. 17-30 in 75 WMUs; Nov. 21-Dec. 4 in WMU 1C (Suffolk); closed in 1A and 2A.
- **Spring 2027 is published:** youth Apr. 24-25, 2027; regular May 1-31, 2027.
  - ✓ The youth dates fit the rule in UNVERIFIED-live [NYCRR1.40](c)(3)(i)(a): May 1, 2027 is a Saturday, so the youth hunt is "the last full weekend (Saturday and Sunday) of April".
  - Spring is **open in Suffolk (1C)** (VERIFIED: [TURKWEB] "no more than one bearded bird may be taken in WMU 1C"; GIS 1C `springturk` "May 1 - May 31"). It is closed in 1A and 2A.
  - **This shows the archive 6 NYCRR text is out of date.** [NYCRR1.40](c)(2) lists spring as "Closed" in "1A, 1C and 2A".
  - GIS quirk: `springturk` for WMUs 3H, 3J and 3K still reads "May 1 - May 31, 2026" (a stale label).

**Small game and furbearers** ([SMALL] pp. 48-49; [FUR] p. 59; [SUM]; WMU detail in GIS `Small_Game_Seasons`, 92 WMU polygons):
- Squirrel: Sept. 1-Feb. 28 (Nov. 1-Feb. 28 on Long Island and in NYC).
- Cottontail: Oct. 1-Feb. 28 (Oct. 1-Mar. 21 in 14 WMUs; Nov. 1-Feb. 28 in 3 WMUs).
- Varying hare: Oct. 1-Mar. 21, Dec. 14-Feb. 28 or Jan. 1-31 by WMU; closed in 14 WMUs.
- Ruffed grouse: Oct. 1-Feb. 28 (Sept. 20-Feb. 28 in 15 WMUs).
- Pheasant: Oct. 1-Feb. 28 (51 WMUs), Oct. 17-Feb. 28 (26), Oct. 17-Dec. 31 (12), Nov. 1-Dec. 31 (Long Island). Youth pheasant: Sept. 26-27, Oct. 10-11 or Oct. 24-25.
- Raccoon, fox, skunk, opossum, weasel: Oct. 25-Feb. 15 (Nov. 1-Feb. 25 on Long Island and in NYC).
- Coyote: Oct. 1, 2026-Mar. 28, 2027, statewide except Long Island and NYC.
- Bobcat: Oct. 25-Feb. 15 (39 WMUs) or Oct. 25-Nov. 20 (25); closed in 28.

## 6. Land with its own hours or closures

### 6a. State WMAs with different daily hours ("drawn land")

All three are in 6 NYCRR **Part 54**. **VERIFIED** [CH1]: "Part 54: Public Use Of The Perch River, Wilson Hill, and Upper &Lower Lakes Wildlife Management Areas". The Part 54 text was not read: Westlaw returns 403, and no archive copy was available.

**Part 54 is proposed for repeal.** **VERIFIED** [WMAET] p. 1: "Parts 54, 71, 104, 105, and 106 are repealed." [FWREV]: "Comments will be accepted through December 14, 2026." [WMARIS] gives the aim "to address redundancy and inconsistency between Part 51 and 6 NYCRR Parts 54, 63, …". After repeal the base rule would be **VERIFIED** [P51] § 51.1: hunting is "permitted on wildlife management areas … except as specifically restricted by posted notice."

The hours below are therefore **VERIFIED from DEC's WMA pages**, not from regulation text. Every rule applies only inside the posted "WETLANDS RESTRICTED AREA", not the whole WMA.

Counties come from GIS DEC Lands `COUNTY`. Zones are derived by intersecting each WMA polygon with `WFL_zones` and `NY_CAGO_zones`: all three are in the Northeast waterfowl zone and the Northeast goose area. All three are on Eastern time.

| Site | Rule, verbatim from the DEC page | County |
|---|---|---|
| **Perch River WMA** | [PERCH]: "September Canada Goose Hunting Season: Hunting is permitted from one-half hour before sunrise until 12:00 noon and hunters must leave the area by 2:00 PM." "Northeastern Zone Waterfowl Hunting Season: … Hunting is permitted from one-half hour before sunrise until 12:00 noon and hunters must leave the restricted area by 2:00 PM." | Jefferson |
| **Wilson Hill WMA** | [WILSON]: open "on Tuesdays, Thursdays, Saturdays, and Sundays only". "September Goose Season: Hunting is permitted from one-half hour before sunrise until 12:00 noon." "Northeastern Zone Waterfowl Hunting Season: Hunting is permitted from one-half hour before sunrise until 12:00 noon." "All other Hunting: Hours are from sunrise to sunset on Tuesdays, Thursdays, Saturdays, and Sundays only, from 1 October until 31 March." The area "is CLOSED to all hunting from 1 APRIL until 31 AUGUST". Archery deer is allowed "each day of any Northern Zone bow, muzzleloader, or regular deer season". | St. Lawrence |
| **Upper and Lower Lakes WMA** | [ULL], Northeastern Zone waterfowl: "Opening day hunting hours are from 9:00 AM to 4:00 PM. On all other days of the waterfowl and September goose season, statewide hunting hours are in effect." Derived: the 2026 Northeast duck opener is Oct. 10; whether the youth days (Sept. 26-27) count as the "opening day" is question 6. | St. Lawrence |

- **VERIFIED, Wilson Hill whole-WMA rule:** [WILSON] "Prohibited activities at Wilson Hill WMA include: hunting after sunset". Read literally, this cuts deer (normally 30 min after sunset) and furbearers to a sunset close across the whole WMA, not just the restricted area (question 5).
- **VERIFIED GIS:**
  - DEC Lands `NYS_DEC_Lands/FeatureServer/0` (3,243 polygons; name field `FACILITY`): "Perch River Wma" (Jefferson, 3 parts), "Wilson Hill Wma" and "Upper And Lower Lakes Wma" (St. Lawrence) are all present.
  - `Wildlife_Management_Areas/FeatureServer/17` (132 polygons; name field `WMA`; also `WMU`, `COMMENTS`, `URL`): "PERCH RIVER" (6G, "Other is refuge"), "WILSON HILL" (6A, "Other is refuge; use FWMR bnds") and "UPPER AND LOWER LAKES" (6A) are present.
  - **No layer has the Wetlands Restricted Area sub-polygons.** I searched the names of all 735 services in the DEC org (keywords wma, wildlife, refuge, restrict, hunt, zone, closure) and found no restricted-area or refuge-unit layer. The `Waterfowl_Places_to_Hunt___Working_WFL1` layer (85 polygons) flags these WMAs `Spec_Reg_1` "Yes", with the note "Not all units are open to hunting… See WMA webpage", and has no hours fields.

### 6b. National wildlife refuges with their own hours

**VERIFIED** from [CFR32] 50 CFR 32.51 (latest version Sept. 1, 2026).

- **Iroquois NWR** § 32.51(d)(1)(ii), ducks, geese and coots:
  - "(E) We allow hunting from legal starting time until 12 p.m. (noon)."
  - "(B) We allow hunting Tuesdays, Thursdays, and Saturdays during the regular waterfowl season, excluding opening day of deer firearms season" and "(A) We allow hunting on Saturday of the New York State Youth Days."
  - (d)(2)(iii): "For furbearer hunting, we prohibit hunting from legal sunset to legal sunrise."
  - County (derived from the USFWS polygon intersected with Census TIGERweb counties): Genesee and Orleans. Western waterfowl zone (UNVERIFIED; inferred from location).
- **Montezuma NWR** § 32.51(e)(1)(ii), regular waterfowl season and Oct.-Jan. Canada goose:
  - "(B) We allow hunting only on Tuesdays, Thursdays, and Saturdays during the established refuge season set within the State western zone season, and during New York State's established special hunts, which can occur any day of the week".
  - "(C) Hunters may not enter the refuge earlier than 5 a.m. and must exit the hunt area by 1 p.m."
  - This is an exit time; the CFR sets no separate shooting close. Recommend treating 1 p.m. as the latest possible close (question 8).
  - Counties (derived): Seneca, Cayuga, Wayne.
- **GIS, VERIFIED:** USFWS `https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0`, name field `ORGNAME`. "IROQUOIS NATIONAL WILDLIFE REFUGE" has 2 features and "MONTEZUMA NATIONAL WILDLIFE REFUGE" 7; use `INTTYPE1` 'O' (owned) for the main polygon. DEC's own `NWRs_Dissolve_8_14_25/FeatureServer/0` has the same 2 refuges.

### 6c. Closures, night bans and access rules (summary, not drawn land)

**Wallkill River NWR** (Orange County NY, also Sussex NJ; derived) bans night hunting: "We prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise the following day" (§ 32.51(j)(2)(ii), VERIFIED). (j)(3)(i) applies the same ban to big game. Iroquois bans night furbearer hunting (above). Great Thicket and Shawangunk Grasslands set only access times, e.g. "Hunters may access the refuge 2 hours before legal sunrise and must leave no later than 2 hours after legal sunset" (VERIFIED, § 32.51(c)(3)(iii)). Seatuck allows archery deer "on specific days between November 1 and January 31" and Wertheim archery and shotgun deer "during specific days between November 1 and January 31", by permit, with no hours printed (VERIFIED, § 32.51(g)(3)(i), (k)(3)(i)).

On the state side, pheasant hunting is closed on Tuesdays and Fridays at Oak Orchard and Tonawanda WMAs (VERIFIED [OAK]: "Pheasant hunting is prohibited on Tuesdays and Fridays") and at Northern Montezuma and Lake Shore Marshes WMAs (VERIFIED [NMONT], "Starting with the 2025 pheasant season (October 18-December 31)"). The pending rule would replace the Oak Orchard/Tonawanda/John White weekday closure with a closure "on pheasant stocking days" (VERIFIED [WMAET] proposed § 115.2(c)). Oak Orchard and Tonawanda also run an opening-weekend waterfowl lottery and have posted "Waterfowl Refuge" units.

Suffolk County DEC areas would get a rule barring anyone "to enter or remain upon the area … between the period one-half hour after sunset to one-half hour before sunrise" without permission. That text sits in the amended Part 102 in [WMAET] (VERIFIED). Which area Part 102 covers was not checked. **DISPUTED: see 11.4**

DEC's `Stocking_Day_Hunting_Closure` layer holds only two whole-region polygons (Regions 8 and 9) and no rule fields; its meaning is unknown. State parks (OPRHP), Fort Drum, West Point and county parks were not researched.

## 7. Validity and publication timing

- **VERIFIED: the licence year is Sept. 1-Aug. 31.**
  - [GEN] p. 12: "Licenses and permits are valid from Sept. 1 through Aug. 31."
  - [SUM] p. 1: "Most regulations are in effect Sept. 1, 2026 through Aug. 31, 2027".
  - [SEASONS]: "the current license year, which runs from September 1 to August 31."
- **VERIFIED: the editions in hand cover the whole year.** The guide PDFs were created 2026-08-03; [SUM] was revised 2026-09-14 and [FUR] 2026-10-02. The guide already prints the spring 2027 turkey dates and the Mar. 10, 2027 snow goose close.
- **VERIFIED: rules in motion that could change hours mid-year.**
  - Snow goose 2.30 repeal: comments close Jan. 19, 2027 ([PR-SG]).
  - Part 54 repeal: comments close Dec. 14, 2026 ([FWREV]).
  - [FWREV]: "There are no current emergency regulations for the Division of Fish and Wildlife."
- **VERIFIED: how dates are set.** [SETTING]: "DEC established duck season dates for a three-year period" and "decisions regarding Canada Goose seasons will be made annually". [PLACES]: "This mapper is updated annually, prior to the start of the regular duck seasons". Big-game dates follow printed formulas ([BIG] p. 36). **DISPUTED: see 11.2**
- **UNVERIFIED: release cadence.** The 2026 PDFs appeared Aug. 3-5. I infer the 2027-28 guide about August 2027; no official schedule was found.
- **Fit to the app's REGS_2026 window (Aug. 1, 2026-July 31, 2027):** New York's year starts Sept. 1. Use `regs: { label: '2026-27', from: D(2026, 9, 1), through: D(2027, 8, 31) }`, the way PA uses its own year.

## 8. Official source list (pollable)

1. Guide landing page (stable; links every section PDF): https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations
2. Section PDFs. The `2024-07` paths are overwritten in place each year, so watch Last-Modified and size: https://dec.ny.gov/sites/default/files/2024-07/htgsunrisesunset.pdf , …/htgbiggame.pdf , …/htgsmallgamehunting.pdf , …/htgturkey.pdf , …/htgonlinemigratorygamebirds.pdf , …/htgfurbearer.pdf , …/htggeneralinfo.pdf , …/htghuntaccess.pdf , …/htgsummarypullout.pdf
3. Sunrise-sunset page: https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations/sunrise-sunset-table
4. Seasons: https://dec.ny.gov/things-to-do/hunting/hunting-trapping-seasons
5. Migratory: https://dec.ny.gov/things-to-do/hunting/migratory-game-bird/regulations ; …/waterfowl-season-setting-places-to-hunt ; turkey: https://dec.ny.gov/things-to-do/hunting/turkey/regulations
6. Rulemaking (watch for the snow goose and Part 54 outcomes): https://dec.ny.gov/regulatory/regulations/proposed-emergency-recently-adopted-regulations/fish-wildlife-revisions ; ENB: https://dec.ny.gov/news/environmental-notice-bulletin
7. 6 NYCRR index (links to Westlaw): https://dec.ny.gov/regulatory/regulations/chapter-i
8. WMA pages: https://dec.ny.gov/places/perch-river-wildlife-management-area , …/wilson-hill-wildlife-management-area , …/upper-and-lower-lakes-wildlife-management-area , …/oak-orchard-and-tonawanda-wildlife-management-areas , …/northern-montezuma-wildlife-management-area
9. 50 CFR 32.51: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.51 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
10. GIS (DEC org `DZHaqZm9cxOD4CWM`): `Small_Game_Seasons/FeatureServer/0` (season attributes, refreshed yearly), `WFL_zones/FeatureServer/0`, `NY_CAGO_zones/FeatureServer/3`, `NYS_DEC_Lands/FeatureServer/0`, `Wildlife_Management_Areas/FeatureServer/17`; USFWS `FWSInterest_Simplified_Authoritative/FeatureServer/0`
11. Statute (curl is blocked; poll by hand): https://www.nysenate.gov/legislation/laws/ENV/11-0909

## 9. Open questions / not verified

1. **Local sun or the Albany table?** The law says "sunrise"; the guide (a summary) prints the Albany table with ±3 minutes per blue line. **Recommend local sun**, with DEC's table time shown as a note if wanted. If the table is ruled a conflicting guide, the stricter combination (later open, earlier close) differs from local sun by up to about 10 minutes (derived). Adopting the table would also need the blue-line longitudes, which DEC does not publish; it is not recommended.
2. **Snow goose from Jan. 15/16.** 6 NYCRR 2.30(f)(2) (half an hour after sunset, Jan. 16-Apr. 15) stays in force until the repeal is adopted, and the guide prints a Jan. 15 start. DEC's FAQ says the order is suspended and the season ends Mar. 10. **Recommend the stricter reading:** sunset close, and no snow goose hunting after Mar. 10, 2027. Re-check after Jan. 19, 2027.
3. **September goose condition.** "When all other waterfowl seasons are closed" appears in the guide and on the web page, not in the 2021 rule text. **Recommend keeping the condition** (stricter); it changes nothing in 2026-27 (derived).
4. **Coyote on opening day (Oct. 1).** The guide's coyote box says "day or night"; the regulation (archive) and p. 80 say after sunrise on opening day. The same split applies to raccoon and others in [SUM]/[TABLEWEB]. **Recommend a sunrise start on each opening day** (stricter), stated in the note.
5. **Wilson Hill "hunting after sunset" prohibited**, read as WMA-wide, versus statewide deer hours that run to 30 minutes after sunset. **Recommend the stricter reading:** a sunset close for all hunting on Wilson Hill WMA, as a site note.
6. **Upper and Lower Lakes "opening day"**: the Oct. 10 regular duck opener, or the first youth day (Sept. 26)? **Recommend applying 9 a.m.-4 p.m. to both** (stricter) until DEC clarifies.
7. **Falconry small-game hours** are not printed. **Recommend** applying each species' sunrise-sunset hours.
8. **Montezuma NWR**: is "exit the hunt area by 1 p.m." also the shooting close? **Recommend** showing it as a 1 p.m. latest close, with text saying hunters must be out by then.
9. **Part 54 repeal.** If it is adopted mid-season, the Perch River and Wilson Hill noon closes and the Upper and Lower Lakes 9-4 opener would rest only on posted notice ([P51] § 51.1). **Recommend** keeping them as site rules with a watch on [FWREV].
10. **Indigenous Nations' territories** (nine Nations, [ACCESS] p. 19): state rules and licences do not apply there; their own clocks and hours were not researched. **Recommend** a "Nation land: state rules do not apply" note (`tribal-land`).
11. **Restricted-area polygons** for the three Part 54 WMAs are in no layer found. **Recommend** using the whole-WMA polygon with "inside the posted Wetlands Restricted Area" in the text.
12. **6 NYCRR currency.** Every regulation quote rests on archive copies "Current through October 15, 2021", and 1.40 is demonstrably stale (spring turkey in 1C). Hours text matched the 2026-27 guide wherever checked, but later amendments to the hours paragraphs are not ruled out.
13. **Not researched:** state parks (OPRHP), Fort Drum, West Point, county parks; the `Stocking_Day_Hunting_Closure` layer's meaning; Part 102's area; refuge brochures.

### Needs hand download
- ECL § 11-0909: https://www.nysenate.gov/legislation/laws/ENV/11-0909 (Cloudflare challenge to curl; archive copy of 2025-07-14 used). Also …/ENV/11-0103, …/ENV/11-0901 and https://www.nysenate.gov/legislation/laws/GCN/52
- 6 NYCRR (403 to curl): 1.40 https://govt.westlaw.com/nycrr/Document/I21beec6ac22211ddb7c8fb397c5bd26b ; 2.1 …/I21bf1377c22211ddb7c8fb397c5bd26b ; 2.20 …/I21bf137dc22211ddb7c8fb397c5bd26b ; 2.25 …/I21bf3a85c22211ddb7c8fb397c5bd26b ; 2.30 …/I21bf3a8bc22211ddb7c8fb397c5bd26b
- 6 NYCRR Part 54: https://govt.westlaw.com/nycrr/Browse/Home/NewYork/UnofficialNewYorkCodesRulesandRegulations?guid=Ia5d57ed0b5a011dda0a4e17826ebc834 (no archive copy available)

## 10. Engine fit

I read (read-only) the header comment and helpers of `ducktyping/public/shooting-hours-states.js` (lines 1-89: `D`, `REGS_2026`, `SR`/`SS`, `CLOCK`, `CLOCK_IN`, `TZ_SHIFT`, `zoneOf`, `looseZones`) and the KY and PA entries (lines 664-814).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`; no `tzCounties` and no `tzSplit` (section 2). Use `regs: { label: '2026-27', from: D(2026, 9, 1), through: D(2027, 8, 31) }` (section 7), as PA does.
- Waterfowl `SR(-30)`→`SS(0)`. Snipe, rails and gallinules use the same rule.
- Woodcock `SR(0)`→`SS(0)`, `season: [D(2026, 10, 1), D(2026, 11, 14)]`.
- Crow `SR(0)`→`SS(0)`, `season: [D(2026, 9, 1), D(2027, 3, 31)]`, `adjust: [{ days: [2, 3, 4], closed: true, why: … }]` (PA's crow pattern).
- September goose `SR(-30)`→`SS(30)`, `season: [D(2026, 9, 1), D(2026, 9, 30)]` (PA's `earlygoose`). Long Island runs Sept. 8-30 and upstate Sept. 1-25; that split is not county-exact, so note it.
- Snow goose: no separate rule under the stricter ruling (9.2); it sits under waterfowl, with a note.
- Deer/bear `SR(-30)`→`SS(30)`.
- Fall turkey `SR(0)`→`SS(0)`, `season: [D(2026, 10, 1), D(2026, 12, 4)]`.
- Spring turkey `SR(-30)`→`CLOCK(12)`, `season: [[D(2027, 4, 24), D(2027, 4, 25)], [D(2027, 5, 1), D(2027, 5, 31)]]`.
- Small game and upland birds `SR(0)`→`SS(0)`; weasel the same.
- Raccoon, fox, skunk, opossum, bobcat and coyote: `none: true` with note text. Night hunting is described in text, not modelled (standing ruling).
- Drawn land: `siteRules` with `own: true` for Perch River and Wilson Hill (noon close), Upper and Lower Lakes (9 a.m.-4 p.m. on opening day) and Iroquois (noon) / Montezuma (out by 1 p.m.), like KY's `ky-waterfowl`/`ky-refuge`. One clock statewide, so `CLOCK(12)` is unambiguous.
- `sources`/`watch` map onto section 8.

**Needs something new**
1. **`weekday-site-closure`**: Iroquois and Montezuma waterfowl only Tue/Thu/Sat (Iroquois also the youth Saturday, and not on the deer firearms opener); Wilson Hill restricted area Tue/Thu/Sat/Sun; pheasant closed Tue/Fri at four WMAs. `adjust.days` exists for statewide rules, but the KY/PA site rules carry no `days`.
2. **Opening-day sunrise start on a no-hours rule** (new label `none-opening-sunrise`): furbearers are "after sunrise on opening day; then any hour". `none: true` has no open bound. It needs either an `adjust` that turns the rule into `SR(0)`→midnight on the opening dates, or note text only. The dates are Oct. 1 for coyote; Oct. 25 upstate / Nov. 1 in Nassau, Suffolk and NYC for the others (county-scopable).
3. **`zone-scoped-override`** (seasons only, not hours): waterfowl zones, goose areas and WMU-based turkey, pheasant, hare and bobcat seasons follow roads and WMU lines, not counties. Hours are the same everywhere, so this matters only for "is the season open here"; DEC's GIS layers carry the dates as attributes.
4. **Site rule scoped to a sub-polygon that has no layer** (the Part 54 Wetlands Restricted Areas). The whole-WMA polygon over-covers it, so the honest form is text (9.11).
5. **Site-level fixed clock open** (Upper and Lower Lakes 9 a.m. on one day). `CLOCK` opens exist only on statewide rules in the entries read.
6. **`tribal-land`**: nine Nations' territories (9.10).
7. **Reference-table method**, only if ruling 9.1 goes to the table: a daily Albany table (Sept.-May only), a ±3-minute step per schematic line, and negative steps east of the reference. PA's `meridian` method has weekly rows, +4 per degree and no negative side, so it would need a variant. Not recommended.
8. **Pending mid-year repeals** (snow goose 2.30(f)(2); Part 54) need no new shape, but the `watch` list must include [FWREV] and the ENB, since the regs window alone will not catch them.

## 11. Verification pass (independent, 2026-12-06)

A second agent checked this sheet on 2026-12-06 and did not rely on the researcher's notes. Scratch work (text extracts, renders, scripts, live downloads) is in the verifier's scratchpad. Nothing was written to `shooting-hours-sources/NY/` because no live file differed from its saved copy.

### What was opened and how

- **Guide PDFs (all ten sections).** I fetched the live landing page https://dec.ny.gov/things-to-do/hunting/hunting-trapping-regulations; it still reads "2026-27 Official Guide to Laws and Regulations" and links the same `2024-07/htg*.pdf` paths. I downloaded each live PDF at 1 MB/s and compared it byte for byte with the saved copy: **all ten are identical**. I read them with `pdftotext` (plain and `-layout`) and checked the tables and maps against page renders (`pdftoppm`) of [MIG] p. 58, [BIG] pp. 27, 36, 37 and 38, [SMALL] pp. 46-49, [SUM] pp. 2-4 and the p. 80 map image.
- **DEC web pages.** I re-fetched all 17 pages ([TABLEWEB], [SEASONS], [DECMIG], [FALC], [SETTING], [PLACES], [TURKWEB], [ENB-SG], [PR-SG], [FWREV], [REGIDX], [CH1] and the five WMA pages). Their visible text is identical to the saved copies apart from a trailing newline. [SGFAQ], [WMAET] and [WMARIS] are byte-identical live. [P51] now answers with a 301 to `https://extapps.dec.ny.gov/docs/wildlife_pdf/p51expressterms.pdf` (Last-Modified 2023-06-27), and the file is byte-identical.
- **eCFR.** I fetched 49 CFR part 71 and 50 CFR 32.51 from the versioner API at 2026-12-03, the current "up to date as of" date for both titles. Both are text-identical to the saved copies. The latest part 71 amendments are 2016-10-17; the latest § 32.51 version is 2026-09-01 ("91 FR 56351, Sept. 1, 2026").
- **GIS.** I re-queried these live: `NY_CAGO_zones/3` (all nine areas' dates match [MIG] p. 58); `WFL_zones/0` (all six rows match [MIG] p. 56); `Small_Game_Seasons/0` (count 92); `NYS_DEC_Lands/0` (Perch River ×3 Jefferson; Wilson Hill and Upper And Lower Lakes, St. Lawrence); `Wildlife_Management_Areas/17` (the three WMAs, with WMU and COMMENTS as stated); USFWS `FWSInterest_Simplified_Authoritative/0` (Iroquois 2 features, Montezuma 7); and the DEC org service list (735 services; the name keywords find no restricted-area layer). The saved `Small_Game_Seasons` attributes give the WMU counts in section 5 exactly.
- **Archive copies** of ECL 11-0909 and 11-0103 and of 6 NYCRR 1.40, 2.1, 2.20, 2.25 and 2.30: every UNVERIFIED-live quote in sections 1, 3 and 5 is in them word for word, as is the 1.40(c)(3)(i)(a) youth-weekend rule.
- **Recomputed** with my own scripts: every big-game formula date, the youth turkey weekend, the DST dates, the Albany table and the drift table (see "Derived re-checks" below).

### Disputed claims

11.1 **Elk/moose absence wording (section 3), minor.** The sheet says: "'Moose' appears only as 'Big Moose Lake' and a sightings request ([GEN]); 'elk' appears only in a CWD import rule." What the sources show: "moose" also appears in that same CWD import rule, [BIG] p. 20: "whole carcasses or intact heads of deer, elk, moose, or caribou that they harvest anywhere outside of New York State". "Big Moose Lake" is in [BIG] (p. 26 area description), not [GEN]. The conclusion (no elk or moose season) stands.

11.2 **Wrong page for the big-game formulas (sections 5 and 7).** The sheet cites "[BIG] p. 36 'Future Big Game Season Dates'". The source has it on **printed p. 37** (PDF p. 18): the table headed "Future Big Game Season Dates" carries the footer "2026–2027 New York Hunting & Trapping Guide 37". Printed p. 36 (PDF p. 17) is the "Want Older Bucks" panel and two adverts. The dates themselves check out (see the re-checks below).

11.3 **Northern Zone bear dates are incomplete (section 5).** The sheet says: "Northern Zone bear: bow Sept. 19-Oct. 23, muzzleloader Oct. 17-23, regular Oct. 24-Dec. 6", with the Sept. 19 start called "the early bear season". [BIG] p. 38 "Black Bear Hunting" prints two Northern Zone schedules: "Regular Sept. 19 - Dec. 6" (yellow, the Adirondack WMUs) and "Bowhunting Sept. 19 - Oct. 23 / Muzzleloading Oct. 17 - Oct. 23 / Regular Oct. 24 - Dec. 6" (orange, the western periphery). [BIG] p. 37 confirms it: Adirondacks "(WMUs 5A, 5C, 5F, 5G, 5H, 5J, 6C, 6F, 6H, and 6J) Regular: First Saturday after the second Monday in Sept. through the Sunday immediately following the first Saturday in Dec.", while early bowhunting and muzzleloading apply only to the "Western Periphery (WMUs 6A, 6G, 6K, 6N)". So in most of the Northern Zone, regular (firearm) bear season runs Sept. 19-Dec. 6, 2026. Hours are unaffected (30 minutes before sunrise to 30 minutes after sunset throughout), but any "is bear season open" logic built on the sheet's row would be wrong in the Adirondacks from Sept. 19 to Oct. 23.

11.4 **Part 102 is not a Suffolk County rule (section 6c).** The sheet says: "Suffolk County DEC areas would get a rule barring anyone 'to enter or remain upon the area … between the period one-half hour after sunset to one-half hour before sunrise' without permission. That text sits in the amended Part 102 in [WMAET]." What the sources say:
- [CH1]: "Part 102: Public Use Of The Tillman Road Wildlife Management Area". Tillman Road WMA is in Erie County, Region 9. [WMAET] moves the Part 102 permission address from "270 Michigan Avenue, Buffalo" to "182 East Union Street, Suite 3, Allegany".
- The Suffolk text in [WMAET] is the replacement **Part 63** ("Fish and Wildlife Management Areas and Facilities in Suffolk County"), which has no hours or sunset rule.
- The Part 102 sentence is not new. In the express terms it reads "[(g) … (h)] (d) enter or remain upon the area for any purposes whatsoever between the period one-half hour after sunset to one-half hour before sunrise without written permission of the department". The brackets delete only the old labels. The text is kept, so it is the current § 102.2(h), now in force at Tillman Road WMA (see omission 1).

11.5 **Drift-table line counts contradict the printed map (section 1, derived).** The sheet assigns Watertown +6, Buffalo +18 and Ripley +21 by assuming the blue lines sit every 0.75° from Albany's longitude. I measured the line positions in the embedded map image (699 × 560 px): orange at x≈525, blue at x≈468, 411, 354, 296, 237, 178, 118 and 58, so about 58 px apart, which is about 0.68-0.71° at the map's scale. On that map:
- Buffalo, at the north-west corner of Erie County, lies west of the +21 line, which runs through the middle of Erie County.
- Ripley, at the far west of Chautauqua County, lies west of the +24 line.
- Watertown, in mid-Jefferson County, lies west of the +9 line, which runs along Jefferson's eastern edge.

So the map gives Buffalo +21, Ripley +24 and Watertown +9. With those counts my recomputed table-minus-local spreads (Sept.-May) are: Watertown sunrise −5.2 to +4.6 and sunset −5.0 to +4.9; Buffalo −1.3 to +1.2 and −1.2 to +1.3; Ripley −2.0 to +1.3 and −2.1 to +1.3. Under the sheet's own assumption I reproduce its figures to within about 1 minute (for example Massena sunrise −10.5 to +6.0). The worst case (Massena, about 10 minutes) and the recommendation in 9.1 are unchanged.

11.6 **49 CFR 71.4 quote not verbatim (section 2), trivial.** The sheet quotes "west of 67°30′ W. longitude". The eCFR text reads "west of 67°30″ W. longitude" (double prime), and the sentence goes on: "and includes all of the State of Maine, but does not include any part of the Commonwealth of Puerto Rico." Substance unchanged: all of New York lies west of 67°30′ W and east of the § 71.5 line, so it is all Eastern.

### Confirmed without dispute (summary)

Every other VERIFIED claim in sections 1-4 was re-opened and is supported as worded. That covers:
- the p. 80 default-hours box and map caption, and the line labels +3 to +24, 0, −3 and −6;
- the table's Sept.-May span and the DST jumps (Oct. 31 "7:27 / 5:48" then Nov. 1 "6:28 / 4:47"; Mar. 13 "6:10 / 5:58" then Mar. 14 "7:09 / 7:00");
- [TABLEWEB] matching the PDF table cell by cell (546 values) and its "any hour" furbearer line;
- every per-game hours quote in the section 3 table;
- the Sunday, crow, opening-day, youth and zone-scope statements in section 4.

In sections 5 and 6 every hours or clock claim was checked and holds (WMA pages, 50 CFR 32.51 (c), (d), (e), (g), (j) and (k), [P51] § 51.1, and [WMAET] § 115.2(c)). All season tables in section 5 were checked against the pages or renders: waterfowl p. 56, Canada goose p. 58, webless p. 55, deer p. 27, bear p. 38, turkey p. 51, small game pp. 48-49 and furbearer p. 59. All of them match except 11.3.

### Derived re-checks

- **Formula dates, all ✓.** 2026: Labor Day Sept. 7, Columbus Day Oct. 12, second Monday in Sept. Sept. 14, so the first Saturday after it is Sept. 19. Youth Oct. 10-12. NZ muzzleloader Oct. 17-23. NZ regular Oct. 24 + 43 days = Dec. 6, and NZ late Dec. 7-13. SZ early antlerless Sept. 12-20 and early bear Sept. 12-27. SZ regular Nov. 21-Dec. 13, SZ late Dec. 14-22. First Sunday in Jan. 2027 = Jan. 3. May 1, 2027 is a Saturday, so the youth turkey weekend is Apr. 24-25. DST ends Sun. Nov. 1, 2026 and starts Sun. Mar. 14, 2027 (first Sunday in Nov. and second Sunday in Mar.). Sept. 1, 2026 is a Tuesday and Mar. 31, 2027 a Wednesday (crow window).
- **September goose overlap, ✓ no overlap in 2026-27.** [DECMIG] defines "Other waterfowl seasons" as "youth, snow goose, duck, coot, and brant seasons". Western Long Island goose area has no September season.
- **Albany table vs NOAA, ✓, tighter than stated.** My NOAA implementation at 42.653°N, 73.756°W, −0.833°, gives table minus computed = −1.04 to +0.03 min (mean −0.5) over all 546 values; 529 of them fall in (−1, 0], consistent with truncated times. The sheet's "−2.8 to +1.3" holds but is looser than needed.

### Could not re-open live

- ECL §§ 11-0909, 11-0103 and 11-0901 and GCN § 52: www.nysenate.gov returned **403** to a single curl on 2026-12-06, and the Open Legislation API returned **401** (it needs a key). Not pursued further. The archive copies' text matches every quote in the sheet.
- 6 NYCRR 1.40, 2.1, 2.20, 2.25 and 2.30 (and Part 54, for which no copy exists): govt.westlaw.com returned **403**. The Internet Archive copies match every quote but say "Current through October 15, 2021". [FWREV] lists 2025-2026 amendments to other Chapter I sections (1.11, 1.18-1.21, 2.3, 180.8), which confirms the archive text is not current, though none of those listed amendments is an hours paragraph.
- The ECL 11-0909 "live copy" the researcher says they read earlier and then overwrote cannot be checked; only the 2025-07-14 archive copy exists.

### Omissions found

1. **Tillman Road WMA (6 NYCRR Part 102, Erie County).** The current § 102.2(h), carried forward as (d) in [WMAET], bars anyone to "enter or remain upon the area for any purposes whatsoever between the period one-half hour after sunset to one-half hour before sunrise without written permission of the department". § 102.2(a) also bars hunting or trapping there "except by written permission". In effect there is no night furbearer hunting there and nobody on the area before 30 minutes before sunrise. This is a site rule the sheet does not list.
2. **Iroquois NWR, 50 CFR 32.51(d)(1)(iii).** "we close rail, gallinule, snipe and woodcock hunting during refuge waterfowl hunt days to hunters without a refuge waterfowl permit". This is a day-based closure for webless birds. Also (d)(2)(ii)(A): small game (including coyote and fox) only "from opening day of the State season until the last day of February", which cuts coyote there from the statewide Mar. 28 close.
3. **Montezuma NWR clock and access times not carried.** (e)(1)(ii)(C) "may not enter the refuge earlier than 5 a.m." (a fixed clock time missing from section 2's list). (e)(1)(iii)(C): September Canada goose entry "no earlier than 2 hours before legal sunrise" and snow goose "4 hours before legal sunrise". (e)(2)(iii) and (e)(3)(iii): upland and deer/turkey access "from 2 hours before legal sunrise until 2 hours after legal sunset". (e)(1)(iii)(A): September goose and snow goose hunting only during "portions of" the State seasons.
4. **Wilson Hill WMA details.** Hunters "must leave the area by 2:00 PM" also applies at Wilson Hill during the September goose and Northeastern Zone waterfowl seasons; the sheet quotes it only for Perch River. "The Wetlands Restricted Area portion of the East Pool (sometimes referred to as Zone A) will be CLOSED during this season" (September goose). "On opening weekend only - hunters may begin entering the area no earlier than one (1) hour before legal hunting hours". All other hunters and archers must leave "by one (1) hour after sunset".
5. **Upper and Lower Lakes WMA.** "Open for youth waterfowl and youth pheasant hunting on designated dates" bears on question 6. "Hunters must leave the area two (2) hours after shooting hours end each day."
6. **Falconry.** [SMALL] p. 47: "Common crow may only be taken during the open firearms season" (falconry). The falconry duck dates in section 5 (tagged UNVERIFIED-live from 6 NYCRR 2.30(e)(3)) are printed in the current guide, [SMALL] p. 47 ("Northeast, Southeast, and Western Waterfowl Zones: Oct. 1–Jan. 13; Long Island Waterfowl Zone: Nov. 1–Feb. 13; Lake Champlain Waterfowl Zone: Only during the regular hunting season"), and on [FALC], so they can be tagged VERIFIED.
7. **New York City small game.** [SMALL] p. 46: "In WMU 2A, hunting is permitted by falconry only." (GIS 2A `pheasantnotes` "Hunting by falconry only."). This is not an hours rule but bears on whether a season is open in NYC.
8. **Local night-discharge laws.** [FUR] p. 60: "Hunters should consult with local government officials for any laws that may prohibit the discharge of firearms at night." Worth a line in the furbearer note.
9. **Guide conflict on Suffolk bowhunting.** [BIG] p. 27 prints "Suffolk County (1C) Regular - bowhunting only Oct. 1 - Jan. 31", but the p. 37 formula table prints Suffolk "Regular (bowhunting only) Oct. 1 through Dec. 31." The sheet uses the p. 27 dates without noting the conflict. It concerns season dates, not hours.
10. **Ruffed grouse closures.** Section 5 omits that grouse is closed in 3 WMUs (GIS `grousehunt` "Closed": 1A, 1C, 2A; [SMALL] p. 49 map legend "Closed").
11. **Montezuma September and snow goose hunting** (see 3) and the **Iroquois day closures** (see 2) also belong in engine-fit item 1 (`weekday-site-closure`).

### Edition check per main source

| Source | Live check 2026-12-06 | In force? |
|---|---|---|
| Guide PDFs (10 sections, `2024-07/htg*.pdf`) | Landing page reads "2026-27 Official Guide"; each live PDF byte-identical to the saved copy; titles say 2026-2027 | Yes |
| [TABLEWEB], [DECMIG], [FALC], [SETTING], [PLACES], [TURKWEB], [SEASONS] | Live text identical | Yes |
| WMA pages (Perch River, Wilson Hill, Upper and Lower Lakes, Oak Orchard/Tonawanda, Northern Montezuma) | Live text identical | Yes (web pages, not regulation text) |
| [SGFAQ], [ENB-SG], [PR-SG], [FWREV], [WMAET], [WMARIS] | Byte- or text-identical | Yes (current proposals; nothing adopted yet) |
| [P51] | Byte-identical after 301 to extapps.dec.ny.gov | Yes (adopted Part 51, effective 1/1/2022) |
| [CH1], [REGIDX] | Live text identical | Yes |
| 49 CFR part 71 | Identical to eCFR as of 2026-12-03 | Yes |
| 50 CFR 32.51 | Identical to eCFR as of 2026-12-03; latest version 2026-09-01 | Yes |
| ECL §§ 11-0909, 11-0103, 11-0901; GCN § 52 | 403 live; archive or earlier saved copies only | Not confirmable |
| 6 NYCRR 1.40, 2.1, 2.20, 2.25, 2.30 (and Part 54) | 403 live; archive copies "Current through October 15, 2021" | **No**: known stale (1.40(c)(2) spring 1C closure already superseded) |

## 12. Live check from hand downloads (2026-12-07)

The owner saved the live pages for 6 NYCRR 1.40, 2.1, 2.20, 2.25 and 2.30, ECL 11-0103, 11-0901 and 11-0909, General Construction Law 52, and the contents page of 6 NYCRR Part 54 on 2026-12-07 (`shooting-hours-sources/NY/hand/`).

- **The free Westlaw NYCRR text is itself out of date.** Every section page says "Current through February 28, 2022", only four months newer than the archive copies (October 15, 2021). Open question 12 stands: the regulation text cannot be brought up to date from this site.
- **Every hours sentence matches the sheet.** 1.40(e): fall "from sunrise until sunset", spring "from one-half hour before sunrise until noon". 2.1: "from 30 minutes before sunrise to 30 minutes after sunset". 2.20: "except from sunrise to sunset", with the night exception for bobcat, raccoon, skunk, fox, opossum and coyote. 2.25: "from sunrise to sunset". 2.30: one-half hour before sunrise to sunset; "woodcock and crows may be taken from sunrise to sunset only"; snow and Ross' geese to one-half hour after sunset during the Special Snow Goose Harvest Program; Canada geese to one-half hour after sunset during the September season.
- **ECL 11-0909** (live): "shall be taken only between the hours of sunrise and sunset, unless otherwise provided in regulations of the department". As quoted.
- **Part 54:** only the contents page was saved (sections 54.1 Applicability, 54.2 Permits, 54.3 Hunting, 54.4 Trapping and following). The text of 54.3 is still unread.

## 13. Live check from hand downloads: 6 NYCRR 54.3 (2026-12-07)

The owner saved 6 NYCRR 54.3, "Hunting", from the Westlaw site on 2026-12-07 (`shooting-hours-sources/NY/hand/`; "Current through February 28, 2022", the site's usual currency line).

- **Part 54 sets no clock times.** 54.3(d): "Hunting hours and when a permittee may enter and must leave an area will be designated prior to the opening of hunting seasons by the regional office via news releases and by posted notice at the waterfowl check station located on the wildlife management area." 54.3(d)(2): "Possession of a loaded gun other than during designated hunting hours is prohibited."
- So the Perch River and Wilson Hill noon closes and the Upper and Lower Lakes 9-to-4 opener are **designated hours under 54.3(d)**, published by the regional office, not regulation text. The sheet's quotes for them come from the agency's pages, which is where the rule says they are published.
- The section does fix the permit days: Wilson Hill permits "on Tuesdays, Thursdays, Saturdays and Sundays between the opening and final closing days of the duck hunting season"; Perch River "each day of the duck hunting season".
- Effect on the repeal question (9.9): the hours already rest on notice by the regional office, so repealing Part 54 removes the hook (54.3(d)) but not the way the hours are announced. Keeping them as site rules with a watch stands.

## Top-up 2026-12-08

Gap-closing pass (zones, refuges, each drawn area's own page). Every line below was read from a file on disk in `shooting-hours-sources/NY/` or from DEC's own GIS through the land file.

**Zone layers proved against the 2026-27 text** (`ducktyping/scripts/shooting-hours-land/NY.py`, asserts run on every build):
- VERIFIED [MIG] p. 57: "Long Island Zone – That area consisting of Nassau and Suffolk counties and their tidal waters, and that area of Westchester County and its tidal waters southeast of Interstate Route 95." Layer `WFL_zones`: over 99% of the layer-covered part of Nassau and Suffolk (Census 2023 county file) is Long Island; every sample point 700 m inside Queens is New York City and inside Nassau is Long Island.
- VERIFIED [MIG] p. 55 note 3: New York City "includes all of WMU 2A (Bronx, Kings, Queens, New York, and Richmond counties)". Layer: over 99% of each borough's covered part is "New York City - Closed"; points 700 m inside the Bronx are New York City, inside Westchester Southeast or Long Island.
- VERIFIED [MIG] p. 57, Western Zone: "west of a continuous line extending from Lake Ontario east along the north shore of the Salmon River to Interstate Route 81 and then south along Interstate Route 81 to the New York-Pennsylvania boundary". Layer: the Western Zone's eastern line passes within 0.1-1.3 km of the Census place points of Pulaski, Central Square, Tully, Homer, Cortland, Marathon and Whitney Point; 7 points 2 km north of the PA line (-79.7 to -76.3) are all Western.
- VERIFIED [MIG] p. 57, Lake Champlain Zone: "south to Route 9B ... south along Route 9 to Route 22 south of Keeseville ... the west shore of South Bay". Layer: the line passes 0.0 km from Keeseville's and 0.8 km from Whitehall's place points.
- VERIFIED [MIG] p. 58: "The Lake Champlain Goose Hunting Area is the same as the Lake Champlain Waterfowl Hunting Zone"; "The Northeast Goose Hunting Area is the same as the Northeastern Waterfowl Hunting Zone". The two DEC layers draw those southern lines within 184 m and 314 m of each other (the waterfowl layer also carries Lake Champlain's water).
- VERIFIED [MIG] p. 58, goose areas by WMU: all 68 WMUs listed whole for West Central, East Central, Hudson Valley and South lie at least 97% in their area (WMU polygons from DEC `Small_Game_Seasons/FeatureServer/0`, 92 units). "that part of WMU 3G lying in Dutchess County" (Hudson Valley) and "in Putnam County" (South): 31 sample points either side of the Dutchess-Putnam line fall on the right side. WMUs the roads and river split (6K by the Salmon River and I-81, 7F and 7J by I-81 and Route 31, 5S by Routes 29, 22 and 153) are split the same way by both layers (agreement within 0.05% of the WMU).
- VERIFIED: both layers' season attributes are the 2026-27 dates of [MIG] pp. 56 and 58 (no disagreement), so both were edited for this season.
- Derived from the layers: Perch River, Wilson Hill and Upper and Lower Lakes WMAs lie in the Northeastern Zone and Northeast goose area; Iroquois and Montezuma refuges and Oak Orchard and Tonawanda WMAs in the Western Zone and West Central goose area; Tillman Road WMA in the Western Zone and South goose area. Iroquois, Oak Orchard and Tonawanda lie in WMU 8G; Montezuma in 8J, 8F and 7F.

**Special days by species**
- VERIFIED [MIG] p. 56 note *: "Young hunters, 12–15 years of age, possessing a junior hunting license may hunt ducks, coots, mergansers, Canada geese, and brant on 2 special days in each zone." So Canada geese and brant are open to youth on Sept. 26-27 upstate and Nov. 7-8 on Long Island, where the goose area's own season is closed (South, West Central, East Central, Hudson Valley, Lake Champlain, Northeast on Sept. 26-27; Central and Eastern Long Island on Nov. 7-8).
- VERIFIED [MIG] p. 54: "Military veterans or active duty hunters possessing the necessary licenses, HIP registration, and duck stamp, may hunt migratory game birds during two (2) special days in each zone."
- VERIFIED [MIG] p. 56 note **: "Federal regulations require Lake Champlain zones to have the same dates in both Vermont and New York; Vermont does not offer special military days, thus no dates can be selected."
- Snow geese on the youth and military days: not in the youth list; "migratory game birds" for the military days does not name them. Not opened (stricter).

**Drawn areas, each own page read once**
- VERIFIED [PERCH]: "This WMA is divided into three zones: refuge, restricted use, and public use. With the exception of an annual open house, during which the entire WMA is open to the public for two weeks in late August, there is no public access allowed in the refuge areas." Big game and other small game: "Statewide regulations apply. Access is by foot only."
- VERIFIED [WILSON]: "There is no public access allowed in the refuge area"; prohibited: "trespassing within the Wetlands Restricted Area without a permit or within the Wildlife Refuge (except during the Wetlands Open House from 16 to 31 August)"; "Rifle and muzzleloader hunting are NOT permitted in the WETLANDS RESTRICTED AREA"; "Junior and Military Active Duty and Veterans are allowed to hunt pheasants and migratory game birds during the scheduled special seasons."
- VERIFIED [ULL]: "There is no public access allowed in the refuge area"; "The restricted use area is closed to the public June 1st through August 15th with access on foot only April 15th through May 31st." (No season is open June 1-Aug. 15.)
- VERIFIED [OAK]: "Waterfowl hunting on Oak Orchard and Tonawanda on opening weekend of duck season requires a permit, which is issued by lottery"; "There will only be two permit days-the first Saturday (Opening Day) and the first Sunday"; "Waterfowl refuge areas are posted with a yellow and green sign indicating 'Waterfowl Refuge-No Waterfowl Hunting'. These areas, however, are open to all other uses allowed on the WMA." Derived (B14, calculated): the Western Zone duck opener is Sat. Oct. 10, 2026, so the lottery days are Oct. 10-11, 2026.
- VERIFIED [NMONT]: the Tuesday and Friday pheasant closure (already shown). VERIFIED DEC `Waterfowl_Places_to_Hunt` layer (`gis-WFL-places-attrs.json`), Northern Montezuma WMA `Notes_1`: "Hunting is prohibited near Montezuma Audubon Center. See WMA webpage and posted signs for boundaries."
- VERIFIED [WMAET] Part 102 (Tillman Road WMA), 102.2: "No person shall: (a) hunt or trap on the area, except by written permission of the Department".
- VERIFIED [CFR32] 32.51(e)(1)(ii)(G), Montezuma: "You may hunt gallinule and Canada goose on refuge areas designated for the regular waterfowl season only during the regular waterfowl season." (e)(1)(ii)(B): "during the established refuge season set within the State western zone season".
- VERIFIED [CFR32] 32.51(d)(2) (Iroquois upland list) and (e)(2) (Montezuma: "rabbit and squirrel") name no weasel. VERIFIED [FUR] p. 59: "Weasel may only be hunted from sunrise to sunset."
- VERIFIED DEC `Small_Game_Seasons` attributes: bobcat ("cathunt") and varying hare ("harehunt") are "Closed" in WMUs 8F, 8G and 8J, the refuges' units, so those species are shut there by the state season anyway.
- VERIFIED [CFR32] 32.51(j) (Wallkill River): migratory birds, and upland game including weasel and crow; nothing the app shows is closed there.

**Not on disk (named for a later pass)**
- Iroquois NWR hunting brochure or hunt program (USFWS); it would settle whether "regular waterfowl season" there includes the Canada goose season (NY4).
- Montezuma NWR waterfowl hunt program (USFWS): the refuge's own season inside the Western Zone's, and the snow goose "portions" (NY7).
- Lake Shore Marshes WMA page: https://dec.ny.gov/places/lake-shore-marshes-wildlife-management-area (URL from DEC's waterfowl places layer).
- The WMA maps that draw the refuge, restricted and Waterfowl Refuge units (Perch River, Wilson Hill, Upper and Lower Lakes, Oak Orchard, Tonawanda) and the Audubon Center no-hunting line: no GIS layer was found (sheet 6a).

## Documents read 2026-12-09

Gap-closing pass from the facts file `shooting-hours-sources/NY/facts/docs-20261208.jsonl` (121 quotes, machine-checked against the documents in `NY/dl-20261208/`); each fact that changed the app was confirmed on its PDF page (pdftotext) or in the saved page. Editions: the five Montezuma NWR sheets are "2026" / "2026-2027", dated August 2026; the three Iroquois NWR sheets are older ("Last Updated February 2025", "Last Updated August 2025"); the Lake Shore Marshes WMA page is DEC's live page.

- VERIFIED Montezuma waterfowl sheet (Aug. 2026) p. 2: "Youth Hunt Day: 09/26/26", "1st Split: 10/10/26 – 11/01/26", "2nd Split: 12/05/26 – 01/10/27", "Veterans & Active Military: 11/07/26 & 11/08/26".
- VERIFIED same, p. 2: "Hunting occurs on Tuesdays, Thursdays, and Saturdays during the State’s western zone season, the Saturday of New York State’s youth waterfowl hunt, and on both days of the State’s Veterans and Active Military Days." (So not Sunday Sept. 27: stricter than 50 CFR 32.51(e)(1)(ii)(B) "special hunts, which can occur any day of the week".)
- VERIFIED same, p. 2: "You must complete your hunt by noon and be out of the hunting area by 1:00 pm each hunt day." (Noon end of hunting; stricter than the 1 p.m. exit shown under ruling NY6.) Check-in "no earlier than 5:00 am"; "Daily refuge permits and reservations are required".
- VERIFIED 50 CFR 32.51(e)(1)(ii)(G): "You may hunt gallinule and Canada goose on refuge areas designated for the regular waterfowl season only during the regular waterfowl season." Read with the sheet: Canada geese and gallinule not on the youth or veterans days (stricter).
- VERIFIED Montezuma September Canada goose sheet (Aug. 2026) p. 2: "September 1 – 25, 2026"; "permitted seven days per week within the New York State September Canada Goose Season (September 1 – 25). All New York State Canada Goose Hunting regulations apply on the refuge, including hunting hours."; "One group will be permitted to hunt the Waugh Unit and one group will be permitted to hunt the Furman South Unit."
- VERIFIED Montezuma snow goose sheet (2026-2027, Aug. 2026) p. 2: "Snow Goose hunting is permitted seven days per week during the New York State Snow Goose Hunting Season (11/24/26 – 03/10/27). All New York State Snow Goose Hunting regulations apply on the Refuge, including hunting hours."; Furman South Unit only, "YOU MAY ONLY HARVEST SNOW GEESE WHILE HUNTING IN THIS AREA UNDER THIS PERMIT." (Closes NY7: the refuge's snow goose days are the whole state season.)
- VERIFIED Montezuma small game sheet (2026-2027, Aug. 2026) p. 2: "cottontail rabbit and gray squirrel"; "Hunt Dates 10/1/26 – 02/28/27 (NOTE: No squirrel hunting on refuge before October 1)"; "Small game hunting on Clarks Ridge and Avery (East Road) will be permitted for limited dates, 10/1/26 – 12/13/26".
- VERIFIED Montezuma deer sheet (2026-2027, Aug. 2026) p. 2: "open on the refuge during the New York State White-tailed deer seasons for the Southern Zone"; "Early Antlerless (Sept): 9/12/26 – 9/20/26", "Youth Hunt: 10/10/26 – 10/12/26", "Early Bowhunting: 10/1/26 – 11/20/26", "Regular: 11/21/26 – 12/13/26", "Late Bowhunting & Muzzleloading: 12/14/26 – 12/22/26 & 12/26/26 – 1/1/27"; access "two hours before legal sunrise until two hours after legal shooting time, seven days per week".
- VERIFIED same: "The Esker Brook and South Spring Pool areas are closed to hunting until November 1; the Wildlife Drive area is closed to hunting ... until December 1, when it will be open north of the Seneca Trail. The headquarters and Seneca Trail areas are open to hunting during the State late bowhunting/muzzleloading seasons only". No layer draws these areas (words).
- VERIFIED Montezuma turkey sheet (2026-2027, Aug. 2026) p. 2: "Fall 10/17/26 – 10/30/26", "Youth 4/24/27 & 4/25/27", "Spring 5/1/27 – 5/31/27"; "The Wildlife Drive, Seneca Trail, and Esker Brook/South Spring Pool Trail areas are not open for turkey hunting." (Words.)
- VERIFIED Iroquois waterfowl sheet (Aug. 2025): "The Refuge allows waterfowl hunting on Tuesdays, Thursdays and Saturdays. Hunt times are half hour before legal sunrise until noon. Check out ... no later than 1:00 pm."; "The Refuge will be open for the second split of waterfowl season by permit only"; "pre-season lottery ... for the first two Saturdays of the first split"; "We allow waterfowl hunting from designated stand markers in Cayuga, Mohawk, and Oneida Pools. ... All other Refuge areas are closed."; youth hunt "on the Saturday of the New York State Department of Environmental Conservation’s Youth Hunt Weekend". The "splits" language fits the duck-season reading of NY4; it does not name the Canada goose season either way.
- VERIFIED Iroquois small game sheet (Feb. 2025): allowed "ring-neck pheasant, ruffed grouse, cottontail rabbit, squirrel, coyote, raccoon, skunk, opossum, and fox" and "woodcock, snipe, rail, and gallinule"; season "concludes at the end of the State season or on the last day of February, whichever comes first"; "Hunting hours are in accordance with State regulations"; prohibited: "Night hunting", and "Hunting from within 500 feet of any residence or refuge building". All already shown, except the 500 feet (now words).
- VERIFIED Iroquois small game and turkey sheets (Feb. 2025): "No Hunting Zones include but are not limited to: the immediate area around the refuge office; around refuge residences; the vicinity of the Iroquois Job Corps Center; HQ Trail, Swallow Hollow, Kanyoo and Onondaga Nature Trails, and safety zones around private residences adjacent to the refuge." No layer draws them (words).
- VERIFIED Iroquois turkey sheet (Feb. 2025): "We require a refuge permit for spring turkey hunting. There is no permit required for fall turkey hunting."; "Session 1 runs May 1-15 ... Session 2 runs from May 16-31" (75 permits; a 2025 edition, so no dates shown from it); "Areas adjacent to bald eagle nests will be closed during the spring turkey season."; access "until 1 pm during the spring season" (the state's noon close already ends hunting earlier).
- VERIFIED DEC Lake Shore Marshes WMA page (and the Northern Montezuma page): "Starting with the 2025 pheasant season (October 18-December 31), Lake Shore Marshes WMA and Northern Montezuma WMA will be closed to pheasant hunting and dog training on pheasants on Tuesdays and Fridays." The dates are 2025's, so none is shown; the closure is read as standing and shown every Tuesday and Friday (stricter). VERIFIED DEC Oak Orchard and Tonawanda page: "Pheasant hunting is prohibited on Tuesdays and Fridays and dog training on pheasants (during the pheasant season) is prohibited on Tuesdays and Fridays."
- VERIFIED [SMALL] guide p. 49: "Bobwhite Quail Hunting / Hunting Hours: Sunrise to sunset"; season by area on the map: "Oct. 1 - Feb. 28", "Nov. 1 - Dec. 31", "Closed".
- Derived (app, 2026-12-09): bear split from deer (no NWR here opens bear, 50 CFR 32.51(d)(3), (e)(3)); pheasant split from grouse and quail (the four WMAs shut pheasant only). Same hours; every land rule on the old pick speaks to both parts. A day-by-day comparison of the old and new rulebook at every drawn site found no day that showed closed before and shows open now.

## Owner decisions applied 2026-12-09

Applied under S1, B12 and X41 (no owner question). Each line confirmed on its source before the data changed. No "FOR A PERSON TO DECIDE" text in this sheet was settled by these items.

- Quail split from grouse (X41). VERIFIED 50 CFR 32.51(d)(2) (Iroquois): "We allow hunting of ruffed grouse, gray squirrel, cottontail rabbit, pheasant, coyote, fox, raccoon, skunk, and opossum": no quail. VERIFIED guide p. 49 (`htgsmallgamehunting.pdf`): "Bobwhite Quail Hunting" is its own season box. The app now has rule `quail` ("Bobwhite quail", kind small, sunrise to sunset, no season claimed) and `grouse` is "Ruffed grouse". Every land rule that named `grouse` now names `quail` too, except the Iroquois small game rule (hours): quail is on the Iroquois closed line (`ny-iroquois-closed`, shown closed every day) and stays on the Montezuma closed line, because 32.51(e)(2) opens only rabbit and squirrel. No day shows quail open that showed grouse/quail closed before.
- Small game words. VERIFIED Montezuma small game sheet (Aug. 2026) p. 2: "cottontail rabbit and gray squirrel"; 32.51(e)(2) "rabbit and squirrel"; 32.51(d)(2) as above. The site words for the small rule, the Montezuma small game line and both refuges' closed lines now say only cottontail rabbit and gray squirrel are open, not varying hare or fox squirrel. No split (grouping rule). Note: 32.51(e)(2) says only "rabbit and squirrel"; the sheet's two species are what the words follow.
- Montezuma deer words. VERIFIED refuge deer sheet (Aug. 2026) p. 2 dates; VERIFIED `htgbiggame.pdf` early antlerless season: "Eligible Tags: DMP and DMAP", open areas include WMUs 8F, 8G, 8J. The line now says Sept. 12-20 is antlerless deer only, by DMP or DMAP tag, and that Oct. 1-Nov. 20 and Dec. 14-22 / Dec. 26-Jan. 1 are bow or muzzleloader only (the youth hunt Oct. 10-12 is the exception). The sheet itself names Oct. 1-Nov. 20 "Early Bowhunting" and Dec. 14-Jan. 1 "Late Bowhunting & Muzzleloading": it prints no muzzleloader line for the early season; the owner's wording was used.
- Checks: 6471/6471 pass (`node scripts/check-shooting-hours-states.mjs --state NY`). Land unchanged; land script and pack builder not run.

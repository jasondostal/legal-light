# Arkansas: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the official source in this session; URL, page/section and a short quote given) or **UNVERIFIED**. My own arithmetic is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

Source keys used below. Every cited document is saved under `~/working/shooting-hours-sources/AR/` (filename -> URL):

- **[HG]** `hunting-guidebook-2026-27.pdf` -> https://drive.google.com/file/d/15MDHWlEq61pzNfzglCO9AvbdB9Gce5-B/view (linked from https://www.agfc.com/regulations/guidebooks/). AGFC, *2026-27 Arkansas Hunting Guidebook*, cover "Includes 2027 turkey hunting regulations". 128 pp; PDF created/modified 2026-07-21. **Printed page = PDF page − 2**; cited as "p. 46 (PDF 48)".
- **[WG]** `waterfowl-guidebook-2026-27.pdf` -> https://drive.google.com/file/d/1BW6kXzCO-WuIWELhvSeGRmFPSLGhueRK/view . AGFC, *2026-27 Arkansas Waterfowl Guidebook*. 64 pp, 79.7 MB; PDF created 2026-10-09. Printed page = PDF page − 2.
- **[SDS]** `season-dates-summary-2026-27.pdf` -> https://drive.google.com/file/d/190Pc5hKVIVQttdh-P7z7Y0dja33xnk3r/view (2 pp; created 2026-07-07).
- **[MSD]** `migratory-season-dates-2026-27.pdf` -> https://drive.google.com/file/d/1GpGSZ-PYYoidoDyYENMjwT6YCqbFY7HX/view (1 p; created 2026-08-04).
- **[NEW]** `new-this-year-hunting-regs-2026-27.pdf` -> https://drive.google.com/file/d/1VlorjzrGIaLByxCUmheXGMIH3RjcFHqb/view (2 pp; created 2026-07-10; same text as [HG] pp. 6-7).
- **[PKT]** `march-2026-commission-reg-proposals-packet.pdf` -> https://drive.google.com/file/d/1oWNCz0ckekiRYQ_mK19S7Ew1sZ14Tsgf/view (774 pp; linked from https://www.agfc.com/regulations/ as "March 2026 Commission Meeting Regulation Proposals Packet"). It reprints the **then-current Code text** of each section a proposal touches, with the edits marked. Text extraction drops strike-through, so struck and inserted words run together (e.g. "secondthird"). **It is not the Code in force**; I use it only for text no proposal changed.
- **[WDS]** `wildlife-division-reg-proposals-summary-2026.pdf` -> https://drive.google.com/file/d/102wcQJK1EFGNlQ-cic2QasDbUuO2gcr0/view (proposal summary; searched, nothing on hours).
- **[WEB]** AGFC web pages, fetched 2026-12-06 (all HTTP 200):
  - `agfc-waterfowl-dates-rules-regulations.html` -> https://www.agfc.com/hunting/waterfowl/waterfowl-dates-rules-regulations/
  - `agfc-turkey-dates-rules-regulations.html` -> https://www.agfc.com/hunting/turkey/turkey-dates-rules-regulations/
  - `agfc-dove.html` -> https://www.agfc.com/hunting/more-game/dove/
  - `agfc-crow.html` -> https://www.agfc.com/hunting/more-game/crow/
  - `agfc-light-goose-conservation-order.html` -> https://www.agfc.com/hunting/more-game/light-goose-conservation-order/
  - `agfc-early-migratory-birds.html` -> https://www.agfc.com/hunting/more-game/early-migratory-birds/
  - `agfc-furbearers.html` -> https://www.agfc.com/hunting/more-game/furbearers/
  - `agfc-alligator.html` -> https://www.agfc.com/hunting/more-game/alligator/
  - `agfc-flood-prone-zones.html` -> https://www.agfc.com/hunting/deer/flood-prone-zones/
  - `agfc-general-hunting-regulations.html` -> https://www.agfc.com/regulations/general-hunting-regulations/
  - `agfc-guidebooks.html` -> https://www.agfc.com/regulations/guidebooks/
  - `agfc-regulations.html` -> https://www.agfc.com/regulations/
  - `agfc-code-of-regulations-landing.html` -> https://www.agfc.com/resources/code-of-regulations/ (the landing page only; the Code itself did not load, section 9)
- **[CFR49]** `ecfr-49-71-2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71
- **[CFR50-32]** `ecfr-50-32.23-2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.23 (Arkansas refuges; last amended 91 FR 56312, Sept. 1, 2026)
- **[CFR50-20]** `ecfr-50-20-2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=20
- **[GIS]** AGFC ArcGIS server, saved as `agfc-gis-wma-boundary-layer.json` -> https://gisec2.agfc.com/arcgis/rest/services/GIS/wma_boundaries_app/MapServer/0?f=pjson ; `agfc-gis-wma-boundary-attributes.json` -> the same layer's `/query?where=1=1&outFields=fname,flabel,wma,wma_zone,county,owner,official,last_edited_date&returnGeometry=false&f=json` ; `agfc-gis-app-agfc-mapserver.json` -> https://gisec2.agfc.com/arcgis/rest/services/APP_AGFC/MapServer?f=pjson

How I know these editions are in force: the guidebooks page lists only the 2026-27 hunting and waterfowl guidebooks, and both covers say 2026-27. [HG] disclaimer, p. 111 (PDF 113): "The regulations in this publication are those passed by the Commission as of June 2026." [WG] back page (PDF 61): "passed by the Commission as of August 2026." The eCFR files are point-in-time 2026-12-03 (the API's latest date for both titles).

Legal hierarchy. **VERIFIED:** both guidebooks say they are summaries. [HG] p. 111 (PDF 113): "This publication is an interpretive summary of the Arkansas Game and Fish Commission's hunting regulations ... It is not a legal document." The General Hunting Regulations page [WEB]: "the official regulations of the Commission take precedence over this summary. The official Arkansas Game and Fish Commission Code of Regulations is available at www.agfc.com/code". **The AGFC Code of Regulations is the legal text, and I could not open it** (an AWS WAF block, section 9). Every hours claim below therefore rests on the guidebooks, the web pages and [PKT]. That is the main weakness of this sheet.

---

## 1. How Arkansas turns the sun into legal time

- **VERIFIED: the rules are plain offsets from "sunrise" and "sunset".** [HG] p. 46 (PDF 48), general regulations, "It is illegal to: ... hunt 30 minutes after sunset to 30 minutes before sunrise, unless legally hunting furbearers. Trappers may use a .22 caliber or smaller rimfire firearm while checking sets at night. Refer to the 2026-27 Arkansas Waterfowl Guidebook for shooting hours for migratory game birds and waterfowl."
- **VERIFIED: the Code defines "night" the same way.** [PKT] Code 01.00-C definitions (a section only the proposals listed at its head touched): "NIGHT – The time period 30 minutes after sunset to 30 minutes before sunrise." No "local" qualifier appears in that definition. Code status in force: UNVERIFIED (see the [PKT] caveat).
- **VERIFIED: the waterfowl guidebook prints a Little Rock sunrise/sunset table with a distance correction.** [WG] p. 5 (PDF 7), "Sunrise/Sunset Table for Little Rock": "Shooting hours for ducks and geese are 30 minutes before sunrise until sunset. See Page 41 for shooting hours on wildlife management areas. Add 1 minute for each 9 miles west or subtract 1 minute for each 9 miles east of Little Rock (straight-line distance)." One row per day, October through April. The table is in daylight time through Oct. 31 (rise 7:28), standard time from Nov. 1 (rise 6:29), and daylight time again from Mar. 14, 2027 (Mar. 13 rise 6:22, Mar. 14 rise 7:21).
- **VERIFIED (absence):** [HG] has no sunrise/sunset table. I searched its text for "sunrise", "Little Rock" and "table". [WG]'s table is the only one in the 2026-27 documents.
- **Derived: the table is accurate for Little Rock.** I computed sunrise and sunset for Little Rock (34.7465 N, 92.2896 W) with the NOAA solar-position algorithm (scratchpad script, not in the sources folder). On nine dates from Oct. 1 to Apr. 30 the printed times match within 1 minute (e.g. Dec. 1, printed 6:58/4:58, computed 6:58/4:58; Jan. 1, printed 7:16/5:09, computed 7:17/5:09).
- **Derived: the printed correction drifts from true local sun across the state.** The guide corrects only east-west and says "straight-line distance". That ignores latitude, and taking the full straight-line distance counts north-south distance as if it were east-west. Table plus correction minus local sun, Sept. 1 to Apr. 30:
  - **Read literally (straight-line distance):** about +6 to +14 min at the NW corner (Bentonville, Siloam Springs) and +8 to +15 min near Mountain Home. Mountain Home is due north of Little Rock, but the literal reading still applies a "west" correction. The figure is about −7 to −15 min in the NE corner (Blytheville, Corning) and +8 to +15 min at the SW corner (Texarkana). **DISPUTED: see 11.3**
  - **East-west distance only:** errors drop to about ±10 min at worst (NE and NW corners, December and June-side months). Errors at Stuttgart, West Memphis, Fort Smith and Mena stay within ±7 min.
  - **Direction of the error:** a positive error means the table time is *later* than local sun. A later opening is stricter, but a later sunset close is more lenient by up to about 15 min.
- **UNVERIFIED (inference): legal sunrise/sunset is at the hunter's location**, and the Little Rock table is a convenience aid. No 2026-27 document says the table is binding: [WG] calls it a chart to "see", and [HG] has none. The Code wording is unopened, and a search snippet (not citable) mentioned "local time" wording in Code 13.06. **Recommendation: `method: 'local'`.** If the owner rules the table binding, that needs a new method (section 10).

## 2. Time zones

- **VERIFIED: all of Arkansas is Central time.** [CFR49] §71.6(a): "The third zone, the central standard time zone, includes that part of the United States that is west of the boundary line between the eastern and central standard time zones described in § 71.5 and east of the boundary line between the central and mountain standard time zones described in § 71.7." The word "Arkansas" appears nowhere in part 71 (I searched the whole saved part), so neither boundary line touches the state.
- **VERIFIED: daylight time dates.** [CFR49] §71.2(a): "beginning at 2 a.m. on the second Sunday in March of each year and ending at 2 a.m. on the first Sunday in November". For this regulation year that is Nov. 1, 2026 (end) and Mar. 14, 2027 (start). [WG] p. 5's table switches on exactly those dates.
- **UNVERIFIED:** I did not open the state statute adopting DST. The table being on daylight time is the only Arkansas evidence that DST is observed.
- **VERIFIED: the fixed clock times are local clock times in one zone.** Examples are the WMA "until noon" close and the 1 p.m. / 6:30 p.m. off-water times (section 6). The state has one zone, so they carry no zone ambiguity.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Source |
|---|---|---|---|
| Ducks, geese, coots, mergansers (regular seasons, youth and veteran days) | SR −30 | SS | [WG] p. 5; [MSD] |
| Early teal (Sept. 19-27) | SR | SS | [MSD]; [WEB] early-migratory |
| Light geese, conservation order | SR −30 | SS +30 | [WEB] LGCO |
| Dove | SR −30 | SS | [WEB] dove |
| Crow (Thu–Mon only) | SR −30 | SS | [WEB] crow |
| Rail, sora, gallinule, snipe, woodcock | SR −30 | SS | UNVERIFIED (see below) |
| Turkey (spring 2027) | SR −30 | SS +30 | [WEB] turkey |
| Deer, bear, elk, quail, rabbit, squirrel, hogs | SR −30 | SS +30 | [HG] p. 46 general rule |
| Alligator | SS +30 | SR −30 (night only) | [HG] p. 26; [PKT] 12.03 F |
| Furbearers | varies, see below | | [HG] pp. 34-35; [SDS] |

- **VERIFIED — waterfowl.** [MSD]: "Shooting hours are one-half hour before sunrise until sunset, except during early teal season, which begins at sunrise." [WG] p. 5 (quoted in section 1).
- **VERIFIED — teal.** [WEB] early-migratory-birds: "Sept. 19-27: Shooting hours begin at sunrise." [WEB] waterfowl dates page: "*Shooting hours begin at sunrise".
- **VERIFIED — youth and veteran days.** [WEB] waterfowl page: "Shooting hours and bag limits are the same as the regular duck and goose seasons."
- **VERIFIED — light goose conservation order.** [WEB] LGCO page: "Shooting hours are from 30 minutes before sunrise until 30 minutes after sunset."
- **VERIFIED — dove.** [WEB] dove page: "Legal shooting hours are from 30 minutes before sunrise to sunset."
- **VERIFIED — crow.** [WEB] crow page: "Legal shooting hours for crows are from 30 minutes before sunrise to sunset." Also: "The 2026-27 Arkansas Crow Season statewide is Sept. 3, 2026-Feb. 21, 2027, Thursdays through Mondays only."
- **UNVERIFIED — rail, sora, gallinule, snipe, woodcock.** I found no species line. [MSD]'s general sentence covers "shooting hours" on a migratory sheet that lists these birds. The federal frameworks use 30 min before sunrise to sunset; I did not open 50 CFR part 20 subpart K for this. Assume SR −30 → SS.
- **VERIFIED — turkey.** [WEB] turkey page: "Turkeys may not be taken from 30 minutes after sunset until 30 minutes before sunrise." That is a 30/30 window, not a sunset close.
- **VERIFIED (absence) — deer, bear, elk, small game.** I searched [HG] and the [WEB] deer, bear, elk, quail, rabbit, squirrel and feral-hog pages for "sunrise", "sunset", "hours" and "night". None has a species-specific hours line, so the general [HG] p. 46 rule (30/30) governs.
- **VERIFIED — alligator (night only).** [HG] p. 26 (PDF 28): "Hunting begins 30 minutes after sunset and ends 30 minutes before sunrise". [PKT] Code 12.03 F: "Hunting hours during the alligator season will be from 30 minutes after sunset until 30 minutes before sunrise." (12.03 was amended for bowfishing; clause F was not marked changed.)
- **VERIFIED — furbearers.** [HG] pp. 34-35 (PDF 36-37) and [SDS] p. 1:
  - Beaver and nutria: "Sunrise Sept. 1-sunset March 31 (day hunting only)".
  - Gray fox, red fox, mink, muskrat: "Sunrise Sept. 1-sunset Feb. 28", day only.
  - River otter: "Sunrise Nov. 14-sunset Feb. 28 (day hunting only)".
  - Bobcat: [SDS] "Sunrise Sept. 1-sunset Feb. 28 and during turkey season (day hunting only)".
  - Coyote, opossum, raccoon, striped skunk: "Year-round (sunrise to sunset for coyote only)". [HG] p. 35 (PDF 37): "Coyotes may be hunted at night only by holders of a free predator control permit."
  - Badger, spotted skunk, weasel: closed.
- **VERIFIED — the bobcat conflict is resolved by the Code text.** [HG] and [SDS] say "day hunting only" for bobcat. [PKT] Code A1.05 C (reprinted for the trapping-date proposal): "Sunrise on the first day of September to sunset on the last day of February (dogs allowed to hunt bobcat during the day; dogs required to hunt bobcat at night) and during turkey season (day hunting only; no dogs allowed)". So "day hunting only" belongs to the turkey-season leg only. A1.05 B: raccoon, opossum, striped skunk "(day or night hunting; dogs are required to hunt at night)". A1.05 D: "Coyote may not be hunted at night."
- **UNVERIFIED — what "day hunting only" and "sunrise to sunset" mean for furbearers.** Literally they mean sunrise to sunset. But [HG] p. 46's general rule and the Code's "NIGHT" definition leave 30 min before sunrise to 30 min after sunset as "not night". Ruling needed (section 9). The stricter reading is literal sunrise to sunset.
- **VERIFIED — hawking (federal floor).** [CFR50-20] §20.109(b)(4): "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations." §20.109(a): "General hunting regulations, including seasons and shooting hours, apply to falconry." **VERIFIED (absence):** neither guidebook gives Arkansas falconry hours; I searched both for "falcon".

## 4. Date-dependent exceptions (statewide)

- **VERIFIED — teal days open at sunrise**, Sept. 19-27 (section 3). Canada goose season is also open then (Sept. 1–Oct. 15). **UNVERIFIED:** whether a goose hunter on those days may start at SR −30. [MSD]'s exception is worded for "early teal season" only. Recommend SR −30 for geese and SR for teal.
- **VERIFIED — crow closed Tuesdays and Wednesdays**, Sept. 3, 2026 – Feb. 21, 2027 ([WEB] crow, quoted in section 3).
- **VERIFIED — the light goose conservation order runs to SS +30** on its own dates, Feb. 1-5 and Feb. 8 – Apr. 25, 2027 ([WEB] LGCO; dates [MSD]).
- **VERIFIED — bobcat and coyote lose dogs during turkey season.** Bobcat is day only in turkey season ([PKT] A1.05 C, above).
- **VERIFIED — dog-chase windows (not taking, text only).** [HG] p. 50 (PDF 52): dogs may not chase wildlife Apr. 1 – May 15 except from 60 min after sunset to 60 min before sunrise. Deer chase is allowed Oct. 1 – Dec. 31, 30 min before sunrise to 30 min after sunset. These are training rules, not hours of take; note text only.
- **VERIFIED — flood-prone deer zones close day to day.** [WEB] flood-prone-zones: "The closure is effective at midnight and begin at the beginning of legal shooting hours for the next day's hunt. However, it will reopen immediately upon the designated gauge reading reaching the target opening level." These closures are live and gauge-driven, not calendar rules. [GIS] APP_AGFC MapServer has a layer 10 "WMA Boundaries" and a layer 15 "Flood Prone Zone" (layer list in `agfc-gis-app-agfc-mapserver.json`).
- **VERIFIED — DST.** The clock shifts on Nov. 1, 2026 and Mar. 14, 2027 (section 2). Hours are sun-relative, so only the displayed clock changes.

## 5. 2026-27 season dates

All **VERIFIED** from [MSD] (migratory) and [SDS] (everything else), opened this session, unless marked.

- **Waterfowl.**
  - Duck, coot, merganser: Nov. 21-29, Dec. 10-23, Dec. 26 – Jan. 31.
  - Canada goose: Sept. 1 – Oct. 15, then the duck dates.
  - White-fronted and light geese: Oct. 31 – Nov. 8, then the duck dates.
  - Special youth hunt and active-duty military/veteran hunts: Feb. 6-7, 2027.
  - Light goose conservation order: Feb. 1-5 and Feb. 8 – Apr. 25, 2027.
  - Early teal: Sept. 19-27.
- **Other migratory birds.**
  - Dove: Sept. 5 – Oct. 25 and Dec. 8 – Jan. 15.
  - Rail and sora: Sept. 12 – Nov. 20. Gallinule: Sept. 1 – Nov. 9.
  - Snipe: Nov. 1 – Feb. 15. Woodcock: Nov. 7 – Dec. 21.
  - Crow: Sept. 3 – Feb. 21, Thursday through Monday only.
- **Deer.**
  - Early buck archery Aug. 29-31; archery Sept. 26 – Feb. 28.
  - Alternative firearms Oct. 17-25 in all zones, plus Dec. 12-14 (zones 1, 2, 3, 6, 7, 8, 10, 11) and Dec. 19-21 (zones 4A, 5A, 14, 15). **DISPUTED: see 11.4**
  - Modern gun opens Nov. 14 and ends by zone group on Nov. 22, Dec. 6, Dec. 13, Dec. 20 or Dec. 25. Hours are identical across zones, so the zone-to-end-date mapping is not repeated here.
  - Youth Nov. 7-8 and Jan. 2-3; Christmas holiday hunt Dec. 26-28 ("statewide except WMAs closed during modern gun deer season").
- **Bear.**
  - Archery, zones 1-2: Sept. 9 – Nov. 30.
  - Alternative firearms: Oct. 17-25.
  - Modern gun: zones 1-2 Nov. 14-30; zones 3, 4, 5, 5A Dec. 19-25.
  - Youth: Nov. 7-8.
- **Elk.** Oct. 5-9 and Oct. 26-30; youth Oct. 3-4 and Oct. 24-25.
- **Turkey 2027.** Already published in [HG] (cover "Includes 2027 turkey hunting regulations"; zone map p. 29).
  - Zone 1 Apr. 19 – May 9; 1A Apr. 19-27; 2 Apr. 12 – May 2; 2A Apr. 12-20; 3 Apr. 5-25.
  - Youth Apr. 10-11 in zones 1, 1A, 2, 2A. No youth hunt in zone 3.
- **Small game.** Squirrel May 15, 2026 – Feb. 28, 2027; quail Nov. 1 – Feb. 7; rabbit Sept. 1 – Feb. 28.
- **Alligator.** Sept. 18-21 and Sept. 25-28 (ends "30 minutes before sunrise Sept. 28", [HG] p. 26).
- **Furbearers.**
  - Hunting dates are in section 3.
  - Trapping: coyote Aug. 1 – Mar. 31; beaver and nutria Nov. 21 – Mar. 31; others Nov. 21 – Feb. 28.
  - **VERIFIED cross-check:** the Nov. 21 trapping start is the "third Saturday in November" that [PKT] A1.05 H proposed. That shows the April 2026 package was adopted, at least for A1.05.
- **UNVERIFIED — the 2027-28 squirrel opener (May 15, 2027)** falls inside `REGS_2026` (through July 31, 2027) but is not in the 2026-27 documents. The date is inferred from this year's pattern. **DISPUTED: see 11.5**

## 6. Land with its own hours or closures

### 6a. WMA waterfowl noon close (the main "drawn land" set)

- **VERIFIED — the rule.** [WG] p. 41 (PDF 43), "HUNTING ENDS AT NOON": "Except where noted on pages 44-55, waterfowl hunters on WMAs may only shoot from 30 minutes before sunrise until noon from Nov. 21-Jan. 30 (see Page 5 for sunrise-sunset chart). Waterfowl hunting is allowed 30 minutes before sunrise until sunset Jan. 31 as well as Feb. 6-7 (Youth Hunt and Veterans/Active-Duty Military Hunts) on WMAs." [WEB] waterfowl page repeats it: "Shooting is allowed from 30 minutes before sunrise and ends at noon during regular duck season except where noted in WMA-specific details." [MSD]: "During regular duck season, WMAs close to waterfowl hunting at noon."
- **VERIFIED — off-water times (access, not shooting).** [MSD]: "Waterfowl hunters must leave waterfowl hunting areas by 1 p.m. except on George H. Dunklin Jr. Bayou Meto and Dave Donaldson Black River WMAs where hunters must leave by noon." [WEB]: off the water by 6:30 p.m. on the last day of regular duck season and on youth and veteran days.
- **Window (derived from the quoted text):** noon close Nov. 21 – Jan. 30 = the regular duck season minus its last day. That covers the goose dates inside the duck splits. It does **not** clearly cover goose-only dates: Sept. 1 – Oct. 15 Canada geese, Oct. 31 – Nov. 8 white-fronted and light geese, and Dec. 24-25 is a duck-season gap. It also does not clearly cover the LGCO (section 9).
- **VERIFIED — WMAs where waterfowl hunting runs to sunset** ([WG] WMA-specific pages 44-55, standard line "Waterfowl hunting is allowed 30 minutes before sunrise until sunset during the waterfowl season"):
  - Blue Mountain (p. 45)
  - Dardanelle (p. 46), except the McKennon Bottoms and Potter's Pothole units, where hunting ends at noon
  - DeGray Lake (p. 47)
  - Fort Chaffee (p. 48)
  - J. Perry Mikles Lick Creek
  - Kirk Dupps Beaver Lake (p. 50)
  - Ozark Lake (p. 51), except "At Dyer Lake and associated moist-soil units", where hunting ends at noon
  - Nimrod Lloyd Millwood (p. 51), except the green-tree reservoir special regulation area (noon)
  - Pat Fitts Oakwood, which says only "Hunting ends at sunset on Jan. 31 and Feb. 6-7"; that reads as a noon WMA otherwise **DISPUTED: see 11.2**
- **VERIFIED — WMAs with explicit noon lines:** Harris Brake ("30 minutes before sunrise until noon"), Prairie Bayou (p. 52, "Hunting ends at noon"), Lake Conway (p. 51) and the permit-draw hunts. Harris Brake also says "During duck season, other hunters may hunt only during the same hours and days as duck hunters". The exceptions are deer archery, squirrel, rabbit, trapping and night furbearer hunting.
- **VERIFIED — WMAs open to waterfowl only on Tuesdays, Thursdays, Saturdays and Sundays** ([WG] pp. 44-55, standard line "Waterfowl hunting allowed only on Tuesdays, Thursdays, Saturdays and Sundays"): **DISPUTED: see 11.1**
  - Bell Slough
  - Camp Robinson
  - Ed Gordon Point Remove
  - Galla Creek
  - Harris Brake
  - Frog Bayou ("and the last day of the regular waterfowl season")
  - Pat Fitts Oakwood (by online permit draw)
  - Petit Jean River east of Hwy 7
  - Steve N. Wilson Raft Creek Bottoms
  - Cypress Bayou Red Cut Slough
  - Dardanelle's McKennon Bottoms/Potter's Pothole units and Ozark Lake's Dyer Lake units (Tue/Thu/Sat/Sun)
- **VERIFIED — WMAs closed to waterfowl hunting:** Cedar Creek (p. 46), Electric Island (p. 48), Maumelle River (p. 51), Rick Evans Grandview Prairie, and Brewer Lake (p. 45).
- **VERIFIED — Common Restriction A (Code C1.12, as cited in [WG] pp. 44 and 52):** no boats Nov. 14-20, Nov. 30 – Dec. 9, Dec. 24-25 and Feb. 1-5, and no access 2-4 a.m. on listed WMAs. These are access rules, not shooting hours; note text only.
- **VERIFIED — waterfowl rest areas** are "closed to all access Nov. 1-Feb. 15" ([MSD]).
- **VERIFIED — permit-draw hunts end at noon.** [PKT] Code 24.10 (proposed text): "Hunting ends at noon." The proposal also moved Choctaw Island West and Dagmar (Conway George Tract) to a 4-day schedule ending at noon on weekends. **UNVERIFIED:** whether that part was adopted. Extraction lost the strike-through on exception C ("may hunt from one-half hour before sunrise until sunset" on weekend permit hunts there).
- **VERIFIED — inholdings follow the WMA.** [PKT] Code 01.00-C/WMA definition (also [HG] p. 58): private land "completely surrounded by WMA lands (except National Wildlife Refuges) shall be considered as inholdings. Such inholdings shall be subject to the same regulations pertaining to hunting season dates, hunting hours, and bag limits". NWR inholdings follow the surrounding state zone. **DISPUTED: see 11.7**

### 6b. National Wildlife Refuges (50 CFR 32.23, eCFR 2026-12-03)

- **VERIFIED — noon waterfowl closes** ([CFR50-32]):
  - Bald Knob: "We allow waterfowl hunting until 12 p.m. (noon), with the exception that applicable goose species may be hunted until legal sunset during the State Conservation Order". Its Core Waterfowl Area closes at 1 p.m. daily Nov. 15 – Feb. 28.
  - Cache River: noon, with the same LGCO exception.
  - Dale Bumpers White River: "We allow waterfowl hunting from legal shooting hours until 12 p.m. (noon)".
  - Felsenthal: noon.
  - Overflow: "Hunting of duck, goose, and coot ends at 12 p.m. (noon) each day."
  - Pond Creek: "Hunting ends at 12 p.m. (noon) each day."
- **VERIFIED — no migratory bird hunting:** Big Lake, Holla Bend and Wapanocca. Their migratory paragraphs are "[Reserved]".
- **VERIFIED — night raccoon/opossum on refuges:** "30 minutes after legal sunset until 30 minutes before legal sunrise" on Bald Knob, Big Lake, Cache River and Wapanocca. **DISPUTED: see 11.6** Holla Bend allows raccoon/opossum at night only. Overflow allows night raccoon/opossum.
- **VERIFIED — the USFWS layer has these refuges.** https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (`ORGNAME`) returns Bald Knob, Cache River, Dale Bumpers White River, Felsenthal, Overflow and Pond Creek by exact name (queried 2026-12-06).

### 6c. GIS layers

- **VERIFIED — AGFC WMA boundary layer.** https://gisec2.agfc.com/arcgis/rest/services/GIS/wma_boundaries_app/MapServer/0 "AGFC_WMA_Boundary", polygon. Description: "WMA boundary lines were compiled from land deeds heads up digitizing and employee provided." Fields include `fname` (WMA name), `wma_zone` (the zone number the guidebooks print, e.g. Dardanelle "160"), `county`, `owner`, `official`, `last_edited_date`.
  - 196 polygons, several per WMA (one per owner tract). All the WMAs named in 6a are present by `fname`.
  - Edits run to 2026-11-30, so the layer is live.
  - Contacts appear in `official`/`steward`; don't surface them.
- **VERIFIED — alternates.**
  - APP_AGFC MapServer layer 10 "WMA Boundaries" (fields `fname`, `flabel`, `wma`).
  - State GIS https://gis.arkansas.gov/arcgis/rest/services/FEATURESERVICES/Boundaries/FeatureServer/37 "ST_WILDLIFE_MNGMNT_AGFC" (fields `fname`, `flabel`, `wma`).
- **VERIFIED — sub-unit polygons were not found.** APP_AGFC layer 9 "WMA Management Features" exists, but `/query` returns "Requested operation is not supported by this service." (HTTP 400) for name searches. So I could not find polygons for:
  - McKennon Bottoms and Potter's Pothole (Dardanelle)
  - Dyer Lake (Ozark Lake)
  - the Lloyd Millwood green-tree reservoir
  - rest areas
  - Petit Jean River east of Hwy 7
- **VERIFIED — no AGFC layer for NWRs is needed**; use the USFWS layer (6b).

## 7. Validity and publication timing

- **VERIFIED — license year ends June 30.** [HG] license pages: "Valid through June 30." The WMA/Lake Conservation Permit is "effective July 1, 2026".
- **VERIFIED — editions and dates:**
  - [HG] passed "as of June 2026", PDF 2026-07-21.
  - [WG] passed "as of August 2026", PDF 2026-10-09.
  - [SDS] 2026-07-07; [MSD] 2026-08-04.
  - [HG] already carries the 2027 spring turkey seasons, so one guidebook covers Aug. 2026 – May 2027.
  - [CFR50-32] last amended Sept. 1, 2026.
- **VERIFIED — rules adopted in spring.** [WEB] regulations page lists "March 2026 Commission Meeting Regulation Proposals Packet" and "April 16-17, 2026 Commission Meeting Legal Notice". Changes are proposed in March, adopted in April and printed in the summer guidebooks.
- **VERIFIED — mid-season changes are possible.** [HG] disclaimer: "The Commission reserves the right to close seasons ... If any variation occurs at a Commission meeting after this guidebook is published, it will be widely publicized."
- **UNVERIFIED — cadence.** Inferred from the 2026 files: the 2027-28 hunting guidebook should appear around July 2027 and the waterfowl guidebook in September–October 2027, after federal frameworks. `REGS_2026` (Aug. 1, 2026 – July 31, 2027) fits. The one gap is the squirrel season that opens May 15, 2027 (section 5). **DISPUTED: see 11.5**

## 8. Official source list (pollable)

1. AGFC guidebooks index (Google Drive links change each edition): https://www.agfc.com/regulations/guidebooks/
2. Hunting guidebook 2026-27: https://drive.google.com/file/d/15MDHWlEq61pzNfzglCO9AvbdB9Gce5-B/view (direct: `https://drive.google.com/uc?export=download&id=15MDHWlEq61pzNfzglCO9AvbdB9Gce5-B`)
3. Waterfowl guidebook 2026-27 (79.7 MB): https://drive.google.com/file/d/1BW6kXzCO-WuIWELhvSeGRmFPSLGhueRK/view
4. Season dates summary: https://drive.google.com/file/d/190Pc5hKVIVQttdh-P7z7Y0dja33xnk3r/view ; migratory season dates: https://drive.google.com/file/d/1GpGSZ-PYYoidoDyYENMjwT6YCqbFY7HX/view
5. Web hours pages: https://www.agfc.com/hunting/waterfowl/waterfowl-dates-rules-regulations/ , https://www.agfc.com/hunting/turkey/turkey-dates-rules-regulations/ , https://www.agfc.com/hunting/more-game/{dove,crow,early-migratory-birds,light-goose-conservation-order,furbearers,alligator}/
6. Flood-prone zone status (live, daily by 3 p.m.): https://www.agfc.com/hunting/deer/flood-prone-zones/
7. Regulations hub (proposal packets, legal notices): https://www.agfc.com/regulations/ ; general hunting regulations: https://www.agfc.com/regulations/general-hunting-regulations/
8. AGFC Code of Regulations (blocked to scripts, section 9): https://www.agfc.com/resources/code-of-regulations/browse/collections/e097609a-4ef1-459f-98e2-5532730099f6
9. Secretary of State rule filings (blocked to scripts): https://sos-rules-reg.ark.org/rules/search/new
10. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71 ; 50 CFR 32.23: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.23 ; 50 CFR 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20
11. GIS: https://gisec2.agfc.com/arcgis/rest/services/GIS/wma_boundaries_app/MapServer/0 ; https://gisec2.agfc.com/arcgis/rest/services/APP_AGFC/MapServer (layers 10, 12 inholdings, 15 flood-prone zones) ; USFWS https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0

## 9. Open questions / not verified

**Needs hand download** (official sites that refused automated fetch; I did not try to get around them):
- https://www.agfc.com/resources/code-of-regulations/browse/collections/e097609a-4ef1-459f-98e2-5532730099f6 . The AGFC Code of Regulations sits in an Esper widget whose API is behind AWS WAF; scripts get no content. Wanted: the sections on hunting hours and night (the general prohibition; the "13.06" a search snippet named), migratory hours, Code 24.xx WMA waterfowl rules, Addendum C1.12 and Addendum A1.05/C1.09 as adopted.
- https://sos-rules-reg.ark.org/rules/search/new and rule PDFs such as https://sos-rules-reg.ark.org/rules/pdf/002.01.26-010F-26130.pdf . The site returns HTTP 202 with an AWS WAF challenge. The Internet Archive has no copies of the PDFs I wanted.

Rulings and gaps, most important first:
1. **Table or local sun?** [WG] prints a Little Rock table with a "9 miles per minute, straight-line" correction. Read literally, it drifts up to about ±15 min from local sun at the state's corners, and in the NW and SW it closes *later* than local sunset (section 1, derived). Recommend local sun (`method: 'local'`) and a note pointing to the table. The stricter alternative is to take the earlier close and later open of the two readings.
2. **Code unopened.** All hours rest on the guidebooks, web pages and the [PKT] reprints. A hand-downloaded Code would turn many claims into law-backed ones and might settle 1.
3. **Furbearer "day hunting only" / "sunrise to sunset for coyote".** Is the window sunrise–sunset literally, or "not night" (SR −30 → SS +30, per the Code's NIGHT definition)? Recommend the literal, stricter sunrise–sunset.
4. **WMA noon rule scope.** [WG] says "Nov. 21-Jan. 30". Does it reach Canada goose days (Sept. 1 – Oct. 15), the white-fronted/light goose days Oct. 31 – Nov. 8, and the LGCO (Feb. 1-5, Feb. 8 – Apr. 25)? NWRs explicitly allow LGCO to sunset; WMAs say nothing. Recommend applying noon only Nov. 21 – Jan. 30 as printed, and showing a "check WMA rules" note for the others.
5. **WMAs not listed in [WG] pp. 44-55.** The noon rule says "Except where noted"; WMAs with no waterfowl entry presumably take the noon default. Recommend applying it to every polygon in the AGFC layer except the sunset list in 6a.
6. **Sub-unit polygons missing** (Dardanelle units, Dyer Lake, Lloyd Millwood GTR, Petit Jean east of Hwy 7, rest areas). Recommend whole-WMA polygons with sub-unit text until a layer is found.
7. **Teal days for goose hunters**: SR −30 (goose) or SR (teal)? Recommend per-species.
8. **Rail/gallinule/snipe/woodcock hours** have no explicit Arkansas line; SR −30 → SS assumed.
9. **Permit-draw changes in [PKT] 24.10** (Choctaw Island West, Dagmar Conway George to noon) are not confirmed as adopted for 2026-27.
10. **DST statute** not opened; DST assumed from the table and federal law.
11. **Not done:** turkey and deer WMA-specific hours (e.g. WMA deer hunts with permit hours) beyond waterfowl; military installations (Fort Chaffee and Camp Robinson as such, Pine Bluff Arsenal); state parks; Corps of Engineers non-WMA land; per-WMA verbatim checks of every 6a line against the two-column PDF layout (lists were read from layout text and should be spot-checked).
12. **Tribal land:** none in Arkansas found; not researched further.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: header comment and helpers (`D`, `REGS_2026`, `SR`, `SS`, `CLOCK`, `CLOCK_IN`, `TZ_SHIFT`, `zoneOf`, `looseZones`), the KY entry (`choices`, `siteRules` with `windows`/`own: true`, `adjust` with `when`/`closed`/`on`) and the PA entry (`method: 'meridian'`, `adjust.days`).

**Fits existing shapes**
- `method: 'local'`, `tz: 'CT'`, no `tzCounties`, no `tzSplit`, `regs: REGS_2026`.
- `waterfowl` `SR(-30)`→`SS(0)` (ducks, geese, coots, youth/veteran days; rail/gallinule/snipe/woodcock pending 9.8).
- `teal` `SR(0)`→`SS(0)`, `season: [D(2026,9,19), D(2026,9,27)]`.
- `lightgoose` `SR(-30)`→`SS(30)`, `season: [[D(2027,2,1), D(2027,2,5)], [D(2027,2,8), D(2027,4,25)]]`.
- `dove` `SR(-30)`→`SS(0)`.
- `crow` `SR(-30)`→`SS(0)` with `adjust: [{ days: [2,3], closed: true, why: 'Crow season is Thursday through Monday only' }]`.
- `turkey` `SR(-30)`→`SS(30)` with the 2027 zone seasons. The note should stress the 30-min-after-sunset close.
- `deer`/big game/small game: one `SR(-30)`→`SS(30)` rule.
- Furbearers: `SR(0)`→`SS(0)` (pending 9.3). Raccoon/opossum/striped skunk get `none: true` with night text. Alligator gets `none: true` with text (night only).
- WMA noon close: `siteRules` `{ rules: ['waterfowl'], windows: [[D(2026,11,21), D(2027,1,30)]], own: true }`, `close: CLOCK(12)`, keyed to the AGFC WMA layer `fname`. The sunset WMAs in 6a are excluded.
- NWR noon closes: `siteRules` `own: true` on the USFWS layer, the LGCO exception as text.
- Sources/watch map onto section 8.

**Needs something new**
1. **weekday-site-closure** — ten WMAs open to waterfowl only Tue/Thu/Sat/Sun (6a). `adjust.days` exists statewide (PA, crow above), but not inside a site rule.
2. **sub-site-polygon** — noon or weekday rules for units inside a sunset WMA (Dardanelle units, Dyer Lake, Lloyd Millwood GTR, Petit Jean east of Hwy 7) with no polygon found.
3. **night-only-window** — alligator (SS +30 → SR −30), coyote with a predator control permit, raccoon/opossum at night (state and NWR). Per standing ruling, text only.
4. **littlerock-table** (new label; only if 9.1 rules the table binding) — a reference-city daily table plus a continuous "1 min per 9 miles" east-west distance correction. That is close to `mitable` but the correction is computed from distance, not looked up by zone.
5. **gauge-closure** — flood-prone deer zones close day to day on river gauges ([GIS] layer 15). Not a calendar rule; it can only be a note with a link.

## 11. Verification pass (independent, 2026-12-06)

### What I opened and how

- **Saved copies, page level.** I ran pdftotext (layout and raw) on [HG], [WG], [SDS], [MSD], [NEW] and [PKT] in the sources folder, split the output by page, and read each cited page. The scripts are in my scratchpad, and Python ran with `-I`. Printed page = PDF page − 2 holds for both guidebooks.
- **Live editions.** I fetched https://www.agfc.com/regulations/guidebooks/ and https://www.agfc.com/regulations/ and followed their Drive links with `uc?export=download` (curl `--limit-rate 1M`). Results per source are under "Edition check" below. No live file differed, so no `-live` copies were saved.
- **Web pages.** I re-fetched all 12 saved [WEB] pages plus https://www.agfc.com/hunting/more-game/feral-hogs/ (all HTTP 200), converted them to text and diffed against the saved copies: the text is identical. The quotes were checked against the live text.
- **eCFR.** I read the saved point-in-time XML for 49 CFR 71, 50 CFR 20 and 50 CFR 32.23. I checked the eCFR versioner API (`/titles.json`, `/versions/...`): both titles are "up to date as of 2026-12-03". The last changes are: part 71 sections 2016-10-17; §32.23 2026-09-01; §20.109 2026-08-25. So the saved 2026-12-03 files are the current text.
- **GIS.** I re-queried the AGFC WMA layer (count = 196; max `last_edited_date` = 2026-11-30; name, type and fields as stated), APP_AGFC layers 9/10/12/15 (layer 9 `/query` still returns HTTP 400 "Requested operation is not supported"), the state layer 37 (`fname`, `flabel`, `wma`), and the USFWS layer (all six refuge names return).
- **Sun arithmetic.** I wrote my own NOAA solar-position script (zenith 90.833°, US Central with DST from Nov. 1, 2026 and Mar. 14, 2027). It checks 12 printed rows of the [WG] p. 5 table from Oct. 1 to Apr. 30, including both DST edges. The largest difference is 1.0 min, which confirms 1 "Derived: the table is accurate". It also computes the table-plus-correction drift for 12 towns, daily from Sept. 1, 2026 to Apr. 30, 2027 (results in 11.3).
- **Day/date arithmetic.** Sept. 3, 2026 = Thu; Nov. 1, 2026 = Sun (first Sunday, DST ends); Mar. 14, 2027 = Sun (second Sunday, DST starts); Nov. 14, 2026 = second Saturday (otter opener, A1.05 E); Nov. 21, 2026 = third Saturday (trapping, A1.05 H/I). Crow, Thu-Mon only: 86 days in calendar 2026 + 38 in 2027, within the federal 124-days-per-calendar-year cap (50 CFR 20.133(b)(2)).

**Scope.** I checked every VERIFIED claim in sections 1-4. In sections 5-6 I checked every hours and clock claim and every date bullet, plus all of 6a/6b/6c except the "no AGFC NWR layer is needed" judgement. That is 65 claims: 58 confirmed, 7 disputed.

Confirmations worth recording: [HG] p. 46 general 30/30 rule; the [PKT] p. 17 NIGHT definition; the [WG] p. 5 table header, correction text and DST switch dates; 49 CFR 71.2(a) and 71.6(a) (no "Arkansas" in part 71); every [WEB] hours quote (LGCO, dove, crow, teal, youth/veteran, turkey, flood-prone, General Hunting Regulations); [HG] p. 26 and [PKT] 12.03 F (alligator); [PKT] A1.05 A-J (packet PDF 423-424); 50 CFR 20.109(a) and (b)(4); [WG] p. 41 noon rule and access times; [MSD] text; every 6a sunset-WMA line, closed-WMA line and noon line; the Harris Brake hours-sharing line; the six NWR noon closes and Bald Knob's 1 p.m. core-area close.

### Disputed claims

1. **6a weekday list is incomplete (Prairie Bayou missing).** The sheet lists the WMAs "open to waterfowl only on Tuesdays, Thursdays, Saturdays and Sundays" and section 10 counts "ten". [WG] p. 52 (PDF 54), Prairie Bayou WMA (Zone 535): "Waterfowl hunting allowed only on Tuesdays, Thursdays, Saturdays and Sundays. Hunting ends at noon." Prairie Bayou is in the sheet's noon list but not in the weekday list. The Freddie Black Choctaw Island **West Unit** ([WG] p. 48: "Closed to waterfowl hunting except for permit holders", with draws "On Saturdays, Sundays, Tuesdays, Thursdays and the last day of the regular waterfowl season") also works as a four-day area and is not listed.
2. **6a: Pat Fitts Oakwood is filed under "WMAs where waterfowl hunting runs to sunset".** The source supports sunset only on three days. [WG] p. 52 (PDF 54): "Hunting ends at sunset on Jan. 31 and Feb. 6-7". [WG] p. 51 (PDF 53): "Waterfowl hunting is allowed only on Tuesdays, Thursdays, Saturdays and Sundays by online permit draw." Under the p. 41 default it is a **noon** WMA Nov. 21-Jan. 30. Section 10 says "The sunset WMAs in 6a are excluded" from the noon rule. If the engine is built from that list, Oakwood gets a sunset close on days that close at noon.
3. **1, derived drift, Texarkana.** The sheet says the literal (straight-line) reading gives "+8 to +15 min at the SW corner (Texarkana)". Recomputed (Texarkana 33.4418 N, 94.0377 W; 135 mi from Little Rock, so +15.0 min correction; daily Sept. 1-Apr. 30): sunrise error +5.9 to +11.3 min and sunset error +4.6 to +10.1 min. The largest is about 11 min, not 15. The other corners roughly match the sheet: Bentonville +5.3 to +14.0; Siloam Springs +5.0 to +12.8; Mountain Home +7.6 to +16.1; Blytheville −11.1 to −4.8; Corning −14.2 to −5.3. The east-west-only figures match: worst +9.0 (Siloam Springs) and −8.6 (Blytheville); Stuttgart, West Memphis, Fort Smith and Mena all within ±6.6. The statewide "up to about ±15 min" still holds because of Mountain Home and Corning.
4. **5, deer: "Alternative firearms Oct. 17-25 in all zones".** [HG] p. 13 (PDF 15), Deer Zone 4: "Alternative Firearms Closed". [HG] p. 14 (PDF 16), Deer Zone 5: "Alternative Firearms Closed". [SDS] lists the Oct. 17-25 alternative firearms season only for zones 1, 2, 3, 6, 7, 8, 10, 11 / 4A, 5A, 14, 15 / 9, 12, 13, 16, 16A, 17, and leaves out zones 4 and 5. Hours are the same either way, but the season window is wrong for zones 4 and 5.
5. **5 (and 7): "the 2027-28 squirrel opener (May 15, 2027) ... is not in the 2026-27 documents. The date is inferred".** It is printed. [HG] p. 34 (PDF 36), Squirrel: "Statewide May 15, 2026-Feb. 28, 2027, and May 15, 2027-Feb. 28, 2028. Dogs allowed." So the "gap" in section 7's cadence note is covered by [HG].
6. **6b: Wapanocca grouped under "'30 minutes after legal sunset until 30 minutes before legal sunrise'".** That wording is in the Bald Knob, Big Lake and Cache River paragraphs only. 50 CFR 32.23(i)(2)(ii), Wapanocca: "Hunters may enter the refuge at 4 a.m. and must leave the refuge no later than 1 hour after legal sunset, except that we allow hunting of raccoon and opossum at night on the refuge." It gives no 30-minute window, so the window would come from the state NIGHT definition, not the refuge rule.
7. **6a inholdings: cited as "[PKT] Code 01.00-C/WMA definition".** The quoted text is in Code **02.02 B** ("Wildlife Management Areas Established As Zones", [PKT] PDF 41; proposal "Eliminate Inholder Permits", Code(s) affected: 02.02), not in 01.00-C. The substance and the NWR exception (02.02 Exception A) are right. 02.02 Exception C, which the sheet omits, sends private land surrounded by Arkansas Natural Heritage Commission land to "the surrounding or nearest adjacent state management zone" ([HG] p. 58 says the same).

### Could not re-open

- **AGFC Code of Regulations** (https://www.agfc.com/resources/code-of-regulations/browse/collections/e097609a-4ef1-459f-98e2-5532730099f6). A single fetch returns the 200 KB page shell with no rule text: the content loads from the blocked widget, and I did not try to get around it. The Wayback availability API lists a 2026-12-04 snapshot of the same URL, but the Archive's CDX and replay were "Temporarily Offline" when I checked, and a snapshot of the shell would not include the widget content anyway. So the Code-in-force status of every [PKT] reprint (01.00-C NIGHT, 12.03 F, A1.05, 24.10, C1.09, C1.12, 02.02) is still unconfirmed, as is the "local time" Code 13.06 snippet.
- **Secretary of State rule filings** (sos-rules-reg.ark.org). I did not retry: the sheet reports a WAF block, and the Wayback CDX was offline.
- The UNVERIFIED claims in 2 (DST statute) and 3/9.8 (rail, snipe and woodcock hours) were not re-opened. Note: 50 CFR part 20 was restructured on Aug. 31, 2026 (91 FR 55810). §20.23 now points to the "subpart K" authorization conditions; the only codified hours there are for ducks, §20.117(f): "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." Rail, snipe and woodcock hours are not codified in part 20. [MSD]'s general sentence is still the only Arkansas source.

### Omissions (hours rules in the sources that the sheet does not carry)

1. **WMA furbearer hours** ([HG] p. 62, PDF 64; [PKT] Addendum C1.09, PDF 557-558). Raccoon on WMAs: "July 1- Aug. 31 Night hunting only", "Sept. 1- Feb. 28 Day or night hunting", "March 1-31 Night hunting only". Coyote on WMAs: "Sunrise July 1-sunset Feb. 28. Coyote may not be hunted at night." Muskrat, nutria and beaver on WMAs: "Sunrise Sept. 1-sunset Feb. 28" (statewide beaver/nutria runs to Mar. 31). Bobcat on WMAs: "Dogs required for night hunting. During turkey season: Day hunting only". Section 9.11 lists turkey and deer WMA hours as not done, but not furbearers.
2. **Hope Upland and Rick Evans Grandview Prairie WMAs** ([HG] pp. 83 and 98, PDF 85 and 100; C1.09 C.3 and D.3). Bobcat and coyote: "Open Tuesdays, Thursdays and Saturdays during daylight hours only." Dove there: "Tue., Thu. and Sat. hunting only".
3. **Predator Control Permit (private land).** [HG] p. 35: "A valid hunting license and a Predator Control Permit allow for the year-round take of bobcat, coyote, gray fox, opossum, raccoon, red fox and striped skunk on private land." [WEB] furbearers: the PCP "allows the permit holder to conduct year-round shooting during the day and night". The sheet mentions the permit only for coyote.
4. **Nuisance wildlife.** [HG] p. 51 (PDF 53): nuisance animals "may be taken during daylight hours or trapped the entire year". [PKT] Code 05.10 D: "using firearms during daylight hours".
5. **Feral hogs, private land.** [HG] p. 38: "feral hogs may be killed or trapped year-round with any method". [WEB] feral-hogs: "killed or trapped year-round". The sheet puts hogs under the 30/30 general rule without noting this wording; whether night shooting of hogs on private land is legal needs a ruling.
6. **Cane Creek Lake noon close.** [PKT] Addendum C1.12 item 7 (PDF 566): "Cane Creek Lake (Lincoln County): Waterfowl hunting ends at noon." [WG] p. 46 lists Cane Creek Lake (AGFC / Parks and Tourism) with no text: the rule is carried only by the page's icons, which text extraction cannot read. Cane Creek Lake is **not a WMA polygon** in the AGFC layer (no `fname` match), so the noon `siteRules` plan in section 10 would miss it. Any other icon-only noon marks on pp. 44-55 are invisible to text extraction; the icons should be checked by eye.
7. **Dale Bumpers White River NWR night furbearers.** 50 CFR 32.23(d)(2)(vi): "We allow the use of dogs for hunting furbearers from legal sunset to legal sunrise." Not in 6b. Also §32.23(g)(1)(vii), Overflow: beaver, nutria and coyote only "during any daytime refuge hunt".
8. **WRICE fields** ([WG] p. 41): "may hunt the field they are drawn for from 30 minutes before sunrise until sunset each day of the weekend drawn". This matches the statewide rule; text only.
9. **Not an omission, a resolution of 9.9.** [WG] p. 4 ("New This Year") and p. 48 show that the [PKT] 24.10 schedule change is in force. Choctaw Island West Unit draws are on Sat/Sun/Tue/Thu and the last day, and "Hunting ends at noon" for all-ages and youth units. [WG] p. 53, Sheffield Nelson Dagmar Conway George Tract youth units: "Hunting ends at noon."
10. Searched and found nothing: "Sunday" has no hunting-day restriction in [HG] (0 hits), [SDS] or [MSD]; [WG] hits are only WMA day lists. "legal hours" has 0 hits in [HG], [WG] and [PKT]. [NEW] has no hours text.

Side note on [WEB] waterfowl page: its second "Access times" block still says "from Nov. 22-Jan. 30" and "6:30 p.m. Jan. 31 and Feb. 7-8". [WG] p. 41 and the same page's first block say Nov. 21-Jan. 30 and Feb. 6-7. [WG] governs; don't scrape that block.

### Edition check per main source

- **[HG]**: in force. The guidebooks page links Drive id 15MDHWlEq61pzNfzglCO9AvbdB9Gce5-B as "2026-27 Hunting Guidebook". The live download is SHA-256 identical to the saved file (PDF modified 2026-07-21).
- **[WG]**: in force. The guidebooks page links Drive id 1BW6kXzCO-WuIWELhvSeGRmFPSLGhueRK as "2026-27 Waterfowl Guidebook". The live file is 79,703,341 bytes, the same size as the saved file, with identical first 2 KB and XMP ModifyDate 2026-10-09T10:19:47-05:00. I did not re-download all 80 MB. The page also links a separate "New This Year" sheet (1ZWg0Gw9-mN2xv9sx66Mp2BJ3zVwL0lKn, 2026-10-09) that the researcher did not save. It is the same content as [WG] p. 4.
- **[SDS], [MSD], [NEW]**: in force. The live downloads are SHA-256 identical to the saved files.
- **[WEB]** (12 pages): the live text is identical to the saved copies on 2026-12-06.
- **[CFR49], [CFR50-20], [CFR50-32]**: current. The eCFR is up to date as of 2026-12-03, and no change to these sections came after the saved point in time.
- **[PKT]**: still linked on the regulations page. It is a proposal packet and is never "in force", as the sheet says. Its reprints stand in for the unopened Code.
- **AGFC Code of Regulations**: could not be opened, so its edition is unverified.

## 12. Live check from hand downloads (2026-12-07)

The owner saved five sections of the AGFC Code of Regulations from the agency's Code browser on 2026-12-07 (`shooting-hours-sources/AR/hand/`). Until now the Code was unopened and these texts were known only from the March 2026 proposals packet [PKT].

**Result: the adopted Code text matches every [PKT] quote used in this sheet.**

| Section | Result |
|---|---|
| 01.00-C Definition of Terms | "NIGHT – The time period 30 minutes after sunset to 30 minutes before sunrise." As quoted. The definitions contain no separate definition of sunrise, sunset, daylight or shooting hours (searched). |
| 12.03 Methods of Taking Alligator | F: "Hunting hours during the alligator season will be from 30 minutes after sunset until 30 minutes before sunrise." As in the sheet. |
| 24.10 Waterfowl Hunting Permit Requirements on Certain WMAs | "Hunting ends at noon." As quoted. Ed Gordon Point Remove WMA is marked "(Effective November 1, 2027)". |
| A1.05 Furbearer Season and Limits | C (bobcat): "Sunrise on the first day of September to sunset on the last day of February (dogs allowed to hunt bobcat during the day; dogs required to hunt bobcat at night) and during turkey season (day hunting only; no dogs allowed)". As quoted. D: "Coyote may not be hunted at night." B: raccoon, opossum and striped skunk "day or night hunting; dogs are required to hunt at night". |
| C1.09 Furbearer Season and Limits on WMAs | Read. Hope Upland and Rick Evans Grandview Prairie WMAs: bobcat and coyote "except on Tuesdays, Thursdays, and Saturdays during daylight hours only". |

Still unread in the Code: 13.06 (the shooting-hours wording, open question 1), C1.12 and 02.02. A sixth file, a print of the Code landing page, holds no rule text.

Note 2026-12-07: the owner reports that chapter 13 of the Code is bear hunting, so "13.06" (taken from a search snippet) is not the shooting-hours section. The section that states the general hours, if there is one, is still unidentified.

## 13. Live check from hand downloads, second batch (2026-12-07)

The owner exported two more sections from the agency's Code of Regulations on 2026-12-07 (`shooting-hours-sources/AR/hand/`): **05.02** and **10.05**. These are the hours sections the sheet could not open; "13.06" was never one of them. The exports carry no date or version stamp.

- **Code 10.05, "Migratory Game Bird Shooting Hours Restricted"** (whole section): "It is unlawful to hunt any migratory game bird other than from 30 minutes before sunrise until sunset (at hunting location). EXCEPTIONS: A. Shooting hours for teal during the special September teal season are from sunrise to sunset (at hunting location). B. Shooting hours during the Snow, Blue and Ross' Goose Conservation Order are from 30 minutes before sunrise until 30 minutes after sunset (at hunting location). C. Certain wildlife management areas are subject to specific shooting hour restrictions (Code 24.01). PENALTY: Class 1".
  - **"(at hunting location)" settles open question 1.** The Code itself puts sunrise and sunset at the hunter's spot. The section 1 bullet moves from UNVERIFIED (inference) to VERIFIED, and the Little Rock table is a convenience aid.
  - Exception A is worded for teal only, which supports the reading that geese on teal days keep the 30-minutes-before opening.
  - Code 24.01 (the WMA shooting-hours section that Exception C points to) was not read; the WMA closes still rest on the waterfowl guide.
- **Code 05.02, "Night Hunting Prohibited"**: "It is unlawful to hunt any wildlife at night. EXCEPTIONS: A. The taking of bobcat, raccoon and opossum when treed by dogs at night during an open season for that species (Addenda A1.05, C1.09). ... D. The taking of alligators by legal methods during an open season in compliance with Addendum A1.10 and Code 12.03. E. The checking of legally set traps or snares ... F. In compliance with Codes 05.10 and 05.28." With the definition in 01.00-C ("NIGHT – The time period 30 minutes after sunset to 30 minutes before sunrise"), this is the legal source of the general window, 30 minutes before sunrise to 30 minutes after sunset. Codes 05.10 and 05.28 were not read.
- A second print of the Code landing page (48 MB) holds no rule text.
- Still unread and not needed for hours: C1.12 (boat and access rules) and 02.02 (WMA zones and inholdings), both already quoted from the rule packet.

## 14. Secretary of State filing read (2026-12-07)

**Result:** the April 2026 regulation package was filed as final, effective July 1, 2026. That settles the "was it adopted" doubt behind section 6a and open question 9.9 from the state's own record. One closure the sheet did not list.

File: `AR/live/AR03-002.01.26-010F-26130.pdf` (24 pp., created 2026-04-22): the Arkansas Register transmittal sheet for a FINAL filing, intended effective date "07-01-2026", with the agency's summary of the package. It is a summary, not the rule text.

- **Code 24.10:** permit hunts created at Bayou Meto (Buckingham Flats), Prairie Bayou and Rex Hancock Black Swamp (Wyville Tract), with Ed Gordon Point Remove "Effective November 1, 2027"; Choctaw Island West Unit and Dagmar (Conway George Tract) moved to "a 4-day per week hunt schedule … and end hunting at noon on weekends." Matches section 6a, the verifier's item 9 and the Code 24.10 print in section 12.
- **Addendum C1.12:** "Switch to a Tues, Thurs, Sat, Sun waterfowl hunt schedule on Potter's and McKennon moist soil units at Dardanelle WMA, Prairie Bayou WMA and the Wyville Tract". Matches the weekday list (with Prairie Bayou, as the verifier added).
- **Season dates 2026-27:** early Arctic goose Oct. 31 – Nov. 8; waterfowl Nov. 21–29, Dec. 10–23, Dec. 26 – Jan. 31; youth, military and veteran Feb. 6–7. Matches section 5. The filing also sets 2027-28: Oct. 30 – Nov. 7; Nov. 20–28, Dec. 10–23, Dec. 26 – Jan. 31; Feb. 5–6.
- **New to the sheet:** Code 24.01 now closes Hot Springs State Forest WMA to waterfowl hunting. That is a closure, not an hours rule.
- A1.05 and C1.09: trapping on WMAs starts one week later. Matches the Nov. 21 start in section 5.

## Top-up 2026-12-08

Facts read on disk for the 2026-12-08 top-up. Each one is now in the rulebook, drawn or in words.

- Code C1.09 (hand/C1_09): on WMAs coyote "Sunrise on the first day of July through sunset on the last day of February ... and during turkey season (day hunting only; no dogs allowed)"; bobcat Sept. 1-Feb. 28 "and during turkey season (day hunting only; no dogs allowed)"; gray fox, mink, red fox Sept. 1-Feb. 28 (day only); opossum and striped skunk Sept. 1-Feb. 28; river otter from the second Saturday in November to Feb. 28; raccoon "Sunset first day of July through the last day of August (night hunting only ...); first day of September through the last day of February (day or night ...); first day of March through the last day of March (night hunting only ...)"; muskrat, nutria, beaver Sept. 1-Feb. 28.
- Code C1.09 exception A: "Big Creek, Cattail Marsh, Cedar Creek, Electric Island, Smoke Hole Natural Area and Wittsburg Natural Area WMAs are closed to all furbearer hunting and trapping." Exception D: Hot Springs State Forest WMA "Furbearer hunting only in compliance with Code 20.02(M)" (20.02 not on disk).
- [HG] WMA pages 66-108: every turkey season printed for a WMA falls in Apr. 5-May 9 (most common: "Turkey: April 19-May 9", "Turkey: April 12-May 2", zone 3 "April 5-25"); the zone seasons are Apr. 5 (zone 3) to May 9 (zone 1).
- [HG] p. 71 (PDF 73, page image read): Cedar Creek WMA "CLOSED: deer firearms, bear firearms, alligator, furbearer hunting and furbearer trapping." (The text layer puts the block under the wrong heading; read from the image.)
- [HG] p. 72 (PDF 74, image): Crossett Experimental Forest WMA "CLOSED: deer modern gun, bear firearms, alligator, fox hunting, coyote hunting and bobcat hunting."
- [HG] p. 77 (PDF 79): Electric Island WMA "CLOSED: all hunting, trapping, camping, dogs and fires of any kind."
- [HG] p. 89 (PDF 91, image): Little Bayou WMA "CLOSED: bear firearms, alligator, fox hunting, bobcat hunting and coyote hunting."
- [WG] p. 45: Big Lake WMA "Mallard Lake is closed to hunting except the early teal season."; Brewer Lake/Cypress Creek WMA "The lake is closed to hunting."
- [WG] p. 47: Dave Donaldson Black River WMA "Nonresident waterfowl hunters are prohibited on the WMA during the first segment (Nov. 21-29) of regular duck season."; "Lake Ashbaugh is closed to all hunting except early teal season."; "Hubble Lake is closed to all hunting except early teal season."
- [WG] p. 47: Earl Buss Bayou DeView WMA "Lake Hogue is closed to all hunting except early teal season."
- [WG] p. 50: Harris Brake WMA "Harris Brake Lake is closed to hunting, except for Canada goose hunting Sept. 1-Oct. 15."
- No lake or sanctuary outline exists in AGFC's WMA layer (fields: `fname` only requested); these are warnings on the whole area (B6).
- [CFR50-32] 32.23(b)(1), (f)(1), (i)(1): Big Lake, Holla Bend and Wapanocca migratory bird hunting "[Reserved]". (b)(2): Big Lake opens squirrel, rabbit, quail, raccoon, nutria, coyote, beaver, muskrat, river otter, mink, bobcat, fox, striped skunk, opossum; (b)(3) deer, turkey, feral hog incidental. (f)(2)-(3): Holla Bend opens the same upland list, raccoon and opossum "nighttime hunting only", deer, black bear (incidental to deer hunts), turkey. (i)(2)-(3): Wapanocca the same upland list, deer, turkey, feral hog incidental.
- USFWS FWSInterest_Simplified_Authoritative FeatureServer 0 returns all three by `ORGNAME` (queried 2026-12-08).
- [CFR50-32] sanctuaries: Big Lake (b)(2)(ix) "From November 1 to February 28, we close all waterfowl sanctuaries to all hunting and public entry."; Cache River (c)(1)(xii) "From November 15 to February 28 ..."; Felsenthal (e) "We close waterfowl sanctuaries to all public entry and public use from November 15 to February 15."; Wapanocca (i)(2)(ix) "From December 1 to February 28, we close all waterfowl sanctuaries (including Wapanocca Lake) to all hunting and public entry."
- [CFR50-32] quota hunts: Bald Knob (a) and Cache River (c)(1)(ix) "During the quota gun deer hunt, we close the refuge to all other hunts and public entry, unless the refuge is closed to deer hunting at that time due to implementation of State flood closure zone regulations."; Big Lake (b)(2)(ii) and Wapanocca (i)(2)(iii) close the refuge to all other hunts during quota gun hunts; Dale Bumpers White River (d) "During refuge-wide quota muzzleloader and quota gun deer hunts, we close the refuge to all non-quota hunting."; Felsenthal (e) waterfowl "except during scheduled refuge quota gun deer hunts", woodcock "except during scheduled refuge quota hunts", "We close upland game hunting during refuge quota gun deer hunts", archery deer "except during refuge deer quota hunts"; Holla Bend (f)(2)(vi) "During modern gun and alternative firearms deer and turkey hunts, we close the refuge to all other hunting and public entry."; Pond Creek (h) "We close migratory game bird hunting during scheduled quota refuge gun deer hunts", "We close upland game hunting during refuge quota deer hunts", "We close archery deer hunting during the quota gun deer hunts", "(xv) We prohibit all public use, except fishing and access for fishing, during quota hunts." The hunt dates are only in each refuge's annual public use brochure (not on disk; [WG] p. 56 gives QR codes only).
- [CFR50-32] (g)(3)(ii), Overflow: "We allow muzzleloader deer hunting during the first State muzzleloader season for this zone." No other Overflow deer dates are printed; Arkansas's 2026-27 guides name no "muzzleloader" season (alternative firearms instead), so the dates stay words.

Second pass, 2026-12-08: each WMA's "CLOSED:" line in [HG] pp. 66-107, read from the page images (the text layer files some blocks under the wrong WMA). WMA (name as in AGFC's layer), printed page, the line as printed:

- Alum Fork Natural Area WMA, p. 66: "CLOSED: deer alternative firearms, deer modern gun, bear modern gun, bear alternative firearms and alligator."
- Bearcat Hollow WMA, p. 66: "CLOSED: alligator."
- Bayou Des Arc WMA, p. 66: "CLOSED: bear and alligator."
- Bell Slough WMA, p. 67: "CLOSED: deer modern gun (youth hunt available), bear modern gun (youth hunt available) and alligator."
- Benson Creek Natural Area WMA, p. 67: "CLOSED: bear and alligator."
- Beryl Anthony Lower Ouachita WMA, p. 67: "CLOSED: bear firearms and alligator."
- Big Lake WMA, p. 68: "CLOSED: deer alternative firearms, bear, alligator, turkey (youth hunt available)."
- Blevins WMA, p. 68: "CLOSED: bear and alligator."
- Big Timber WMA, p. 69: "CLOSED: alligator."
- Blue Mountain WMA, p. 69: "CLOSED: alligator."
- Brewer Lake/Cypress Creek WMA, p. 69: "CLOSED: deer, bear, turkey and alligator."
- Brushy Creek WMA, p. 69: "CLOSED: deer alternative firearms, bear, turkey and alligator."
- Buck Island WMA, p. 69: "CLOSED: bear, furbearer trapping and alligator."
- Buffalo National River WMA, p. 69: "CLOSED: furbearer trapping and alligator."
- Camp Robinson WMA, p. 70: "CLOSED: alligator and all trapping."
- Caney Creek WMA, p. 70: "CLOSED: alligator."
- Casey Jones WMA, p. 71: "CLOSED: bear firearms and alligator."
- Cedar Creek WMA, p. 71: "CLOSED: deer firearms, bear firearms, alligator, furbearer hunting and furbearer trapping."
- Cedar Mountain WMA, p. 71: "CLOSED: alligator."
- Cherokee WMA, p. 72: "CLOSED: alligator."
- Cherokee Prairie Natural Area WMA, p. 72: "CLOSED: deer firearms, bear firearms, alligator, turkey."
- Cove Creek Natural Area WMA, p. 72: "CLOSED: deer firearms, bear firearms and alligator."
- Crossett Experimental Forest WMA, p. 72: "CLOSED: deer modern gun, bear firearms, alligator, fox hunting, coyote hunting and bobcat hunting."
- Cut-Off Creek WMA, p. 73: "CLOSED: bear firearms and alligator."
- Cypress Bayou WMA, p. 73: "CLOSED: bear and alligator."
- Dardanelle WMA, p. 73: "CLOSED: alligator."
- Dave Donaldson Black River WMA, p. 74: "CLOSED: deer alternative firearms, bear and alligator."
- DeGray Lake WMA, p. 74: "CLOSED: alligator."
- Departee Creek WMA, p. 74: "CLOSED: bear and alligator."
- DeQueen Lake WMA, p. 75: "CLOSED: alligator."
- Devils Eyebrow Natural Area WMA, p. 75: "CLOSED: alligator."
- Devil's Knob Natural Area WMA, p. 75: "CLOSED: alligator."
- Dr Lester Sitzes, III Bois D'Arc WMA, p. 76: "CLOSED: bear."
- Earl Buss Bayou DeView WMA, p. 76: "CLOSED: deer firearms (youth hunt available), bear, alligator and turkey."
- Ed Gordon Point Remove WMA, p. 76: "CLOSED: alligator."
- Electric Island WMA, p. 77: "CLOSED: all hunting, trapping, camping, dogs and fires of any kind."
- Ethel WMA, p. 77: "CLOSED: deer firearms, bear and alligator."
- Falcon Bottoms Natural Area WMA, p. 77: "CLOSED: bear firearms and alligator."
- Fort Chaffee WMA, p. 77: "CLOSED: alligator."
- Foushee Cave Natural Area WMA, p. 78: "CLOSED: alligator."
- Freddie Black Choctaw Island WMA/Deer Research Area East Unit, p. 78: "CLOSED: alligator (both units); bear firearms (East Unit)."
- Freddie Black Choctaw Island WMA/Deer Research Area West Unit, p. 78: "CLOSED: alligator (both units); deer archery and firearms, bear and turkey (West Unit)."
- Frierson WMA, p. 79: "CLOSED: deer alternative firearms, bear and alligator."
- Frog Bayou WMA, p. 79: "CLOSED: deer firearms, bear, turkey and alligator."
- Galla Creek WMA, p. 79: "CLOSED: alligator."
- Garrett Hollow Natural Area WMA, p. 79: "CLOSED: deer firearms, bear firearms, turkey firearms and alligator."
- Gene Rush WMA, p. 80: "CLOSED: quail and alligator."
- Goats Beard Bluff Natural Area WMA, p. 80: "CLOSED: deer firearms, bear firearms and alligator."
- George H. Dunklin Jr. Bayou Meto WMA, p. 80: "CLOSED: bear and alligator."
- Greers Ferry Lake WMA, p. 80: "CLOSED: deer firearms (youth hunt available), bear firearms and alligator."
- Gum Flats WMA, p. 81: "CLOSED: bear and alligator."
- H. E. Flanagan Prairie Natural Area WMA, p. 81: "CLOSED: deer firearms, bear firearms, turkey and alligator."
- Hall Creek Barrens Natural Area WMA, p. 81: "CLOSED: deer firearms, bear firearms and alligator."
- Harold E. Alexander Spring River WMA, p. 81: "CLOSED: alligator."
- Harris Brake WMA, p. 82: "CLOSED: deer firearms (youth hunt available), bear firearms and alligator."
- Hell Creek Natural Area WMA, p. 82: "CLOSED: deer firearms, bear firearms, turkey firearms and alligator."
- Henry Gray Hurricane Lake WMA, p. 82: "CLOSED: bear, turkey firearms (turkey youth hunt available) and alligator."
- Hobbs State Park Conservation Area WMA, p. 83: "CLOSED: turkey and alligator."
- Holland Bottoms WMA, p. 83: "CLOSED: bear and alligator."
- Hope Upland WMA, p. 83: "CLOSED: deer firearms (youth hunt available), bear firearms, turkey firearms (youth hunt available), quail and alligator."
- Hot Springs State Forest WMA, p. 84: "CLOSED: deer firearms (permit youth hunt available), bear firearms (permit youth hunt available) and alligator."
- Howard County WMA, p. 84: "CLOSED: alligator."
- Howard Hensley - Searcy Co. WMA, p. 84: "CLOSED: alligator."
- Iron Mountain Natural Area WMA, p. 85: "CLOSED: deer firearms, bear firearms and alligator."
- J. Perry Mikles Lick Creek WMA, p. 85: "CLOSED: bear alternative firearms, quail and alligator."
- Jack Mountain WMA, p. 85: "CLOSED: alligator."
- Jamestown Independence County WMA, p. 86: "CLOSED: alligator."
- Jim Kress WMA, p. 86: "CLOSED: alligator."
- Jones Point WMA, p. 86: "CLOSED: deer firearms, bear firearms and alligator."
- Kingsland Prairie Natural Area WMA, p. 86: "CLOSED: deer firearms, bear firearms and alligator."
- Kirk Dupps Beaver Lake WMA, p. 87: "CLOSED: alligator and turkey."
- Lafayette County WMA, p. 87: "CLOSED: alligator."
- Lake Conway WMA, p. 87: "CLOSED: quail and alligator."
- Lake Greeson WMA, p. 88: "CLOSED: alligator."
- Lake Overcup WMA, p. 88: "CLOSED: deer firearms, bear firearms and alligator."
- Lee County WMA, p. 88: "CLOSED: bear and alligator."
- Lee Creek WMA, p. 89: "CLOSED: alligator."
- Little Bayou WMA, p. 89: "CLOSED: bear firearms, alligator, fox hunting, bobcat hunting and coyote hunting."
- Little River WMA, p. 89: "CLOSED: bear and alligator."
- Loafer's Glory WMA, p. 90: "CLOSED: alligator."
- Maumelle River WMA, p. 90: "CLOSED: deer firearms, bear firearms, furbearer trapping and alligator."
- Longview Saline Natural Area WMA, p. 90: "CLOSED: bear firearms and alligator."
- McIlroy Madison County WMA, p. 90: "CLOSED: quail and alligator."
- Mike Freeze Wattensaw WMA, p. 91: "CLOSED: bear, quail and alligator."
- Moro Big Pine Natural Area WMA, p. 91: "CLOSED: bear firearms and alligator."
- Mount Magazine WMA, p. 92: "CLOSED: alligator."
- Muddy Creek WMA, p. 92: "CLOSED: alligator."
- Nacatoch Ravines Natural Area WMA, p. 92: "CLOSED: deer firearms, bear firearms and alligator."
- Nimrod Lloyd Millwood WMA, p. 92: "CLOSED: alligator."
- Norfork Lake WMA, p. 93: "CLOSED: alligator."
- Pat Fitts Oakwood WMA, p. 93: "CLOSED: bear firearms, turkey and alligator."
- Ozan WMA, p. 94: "CLOSED: bear firearms and alligator."
- Ozark Lake WMA, p. 94: "CLOSED: alligator."
- Palmetto Flats Natural Area WMA, p. 94: "CLOSED: bear firearms, turkey and alligator."
- Petit Jean River WMA, p. 94: "CLOSED: alligator."
- Pine City Natural Area WMA, p. 95: "CLOSED: deer firearms, bear and alligator."
- Piney Creeks WMA, p. 95: "CLOSED: alligator."
- Poison Springs WMA, p. 95: "CLOSED: bear firearms and alligator."
- Prairie Bayou WMA, p. 96: "CLOSED: deer firearms (youth modern gun allowed), bear, quail and alligator."
- Provo WMA, p. 96: "CLOSED: bear firearms and alligator."
- Queen Wilhelmina State Park WMA, p. 96: "CLOSED: alligator."
- Railroad Prairie Natural Area WMA, p. 96: "CLOSED: deer firearms, bear, alligator and turkey."
- Rainey WMA, p. 97: "CLOSED: alligator."
- Rex Hancock Black Swamp WMA, p. 97: "CLOSED: bear and alligator."
- Rick Evans Grandview Prairie WMA, p. 97: "CLOSED: deer firearms, bear, quail, alligator and turkey (deer youth hunts and turkey youth hunts available)."
- Ring Slough WMA, p. 98: "CLOSED: deer firearms (youth hunt available), bear and alligator."
- River Bend WMA, p. 98: "CLOSED: alligator."
- Robert L. Hankins Mud Creek WMA, p. 98: "CLOSED: deer firearms (youth hunt available), bear, quail and alligator."
- Roth Prairie Natural Area WMA, p. 98: "CLOSED: deer firearms, bear, turkey and alligator."
- St. Francis National Forest WMA, p. 99: "CLOSED: bear and alligator."
- St. Francis Sunken Lands WMA, p. 99: "CLOSED: deer alternative firearms, bear and alligator."
- Sandhills Natural Area WMA, p. 99: "CLOSED: deer firearms, bear firearms and alligator."
- Scott Henderson Gulf Mountain WMA, p. 99: "CLOSED: alligator."
- Seven Devils WMA, p. 100: "CLOSED: bear firearms and alligator."
- Sheffield Nelson Dagmar WMA, p. 100: "CLOSED: bear, alligator and turkey."
- Shirey Bay Rainey Brake WMA, p. 100: "CLOSED: bear, quail and alligator."
- Slippery Hollow Natural Area WMA, p. 101: "CLOSED: alligator."
- Spring Bank WMA, p. 101: "CLOSED: bear firearms and alligator."
- Stateline Sand Ponds Natural Area WMA, p. 101: "CLOSED: deer firearms, bear, and alligator."
- Steve N. Wilson Raft Creek Bottoms WMA, p. 102: "CLOSED: bear, alligator and turkey."
- Stone Prairie WMA, p. 102: "CLOSED: deer modern gun (youth hunt available), bear modern gun (youth hunt available) and alligator."
- Sugarloaf Mountains Midland Peak Natural Area WMA, p. 102: "CLOSED: alligator."
- Sulphur River WMA, p. 102: "CLOSED: bear firearms."
- Sweden Creek Natural Area WMA, p. 103: "CLOSED: deer firearms, bear firearms, turkey and alligator."
- Sylamore WMA, p. 103: "CLOSED: alligator."
- Terre Noire Natural Area WMA, p. 103: "CLOSED: deer firearms, bear firearms, turkey and alligator."
- Trusten Holder WMA, p. 104: "CLOSED: bear firearms."
- Trusten Holder WMA - Wargo Landing, p. 104: "CLOSED: bear firearms."
- Two Bayou Creek WMA, p. 104: "CLOSED: deer firearms (youth hunt available), bear firearms and alligator."
- U of A Pine Tree Experimental Station WDA, p. 104: "CLOSED: bear and alligator."
- Village Creek WMA, p. 105: "CLOSED: deer alternative firearms, bear and alligator."
- W. E. Brewer Scatter Creek WMA, p. 105: "CLOSED: deer alternative firearms, bear and alligator."
- Warren Prairie Natural Area WMA, p. 105: "CLOSED: bear firearms and alligator."
- Wedington WMA, p. 105: "CLOSED: deer alternative firearms, alligator, quail and turkey."
- White Cliffs Natural Area WMA, p. 106: "CLOSED: deer firearms, bear firearms and alligator."
- White Rock WMA, p. 106: "CLOSED: alligator."
- Whitehall WMA, p. 106: "CLOSED: deer firearms (youth hunt available), bear and alligator."
- Winona WMA, p. 107: "CLOSED: alligator."
- Big Creek, Cattail Marsh, Smoke Hole Natural Area and Wittsburg Natural Area WMAs have no entry on pp. 66-107.
- Big Lake WMA, p. 68: "Turkey Youth Hunt (permit required): April 10-11."
- Choctaw Island West Unit, p. 78: "Deer Archery: Closed. Deer Alternative Firearms: Closed. Deer Modern Gun (Disabled Veteran permit required): Oct. 24-25. Deer Modern Gun Youth Hunts (permit required): Nov. 21-22, Dec. 5-6 and Dec. 12-13." P. 79: turkey hunting only in the East Unit.
- Rick Evans Grandview Prairie, p. 98 (the entry runs over from p. 97): "Turkey Youth Hunt (permit required): April 10-11."
- [HG] p. 38: "It is illegal to trap or hunt feral hogs, including pursuit with dogs, on WMAs"; elk seasons appear only on pp. 67, 70 and 80 of the WMA pages.

## Top-up 2026-12-08 (third pass: owner decision AR1, rulings B13 and B16)

- [WG] p. 49, Harris Brake WMA: "Hunting is allowed 30 minutes before sunrise until noon, except the Youth Hunt and Veterans/Active-Duty Military Hunts and the last day of the last segment of waterfowl season, when waterfowl hunting is allowed 30 minutes before sunrise until sunset." No dates on the noon close: shown at noon on every waterfowl day (owner decision AR1), Jan. 31 and Feb. 6-7 to sunset as the entry says.
- [WG] p. 52, Prairie Bayou WMA: "Waterfowl hunting allowed only on Tuesdays, Thursdays, Saturdays and Sundays. Hunting ends at noon." No dates and no exception: shown at noon on every waterfowl day, Jan. 31 and Feb. 6-7 included (stricter than the p. 41 general line, which runs WMAs to sunset on those days).
- [WG] p. 50, Lake Conway WMA: "On Craig D. Campbell Lake Conway Reservoir, including the nursery pond, waterfowl hunting is closed except on Caney Creek, Dix Creek, Palarm Creek and Pierce Creek bays outside posted buffer zones. Waterfowl hunting ends at noon." Shown at noon on every waterfowl day.
- [HG] pp. 80-105 CLOSED lines naming quail (listed in the second pass above): Gene Rush p. 80, Hope Upland p. 83, J. Perry Mikles Lick Creek p. 85, Lake Conway p. 87, McIlroy Madison County p. 90, Mike Freeze Wattensaw p. 91, Prairie Bayou p. 96, Rick Evans Grandview Prairie p. 97, Robert L. Hankins Mud Creek p. 98, Shirey Bay Rainey Brake p. 100, Wedington p. 105. Quail now has its own rule (ruling B13) and shows closed there.
- [CFR50-32] 32.23(d)(2), Dale Bumpers White River: "We allow hunting of squirrel, rabbit, and all furbearers ..." (no quail); 32.23(h)(2), Pond Creek: "We allow hunting of squirrel, rabbit, and furbearers ..." (no quail): quail shown closed (B12). (e)(2)(ii) Felsenthal and (g)(2)(ii) Overflow allow quail through Jan. 31.
- [WG] p. 49 (Harris Brake): "During duck season, other hunters may hunt only during the same hours and days as duck hunters, except for those deer archery hunting, squirrel hunting, rabbit hunting and trapping and hunting furbearers at night." Quail is not exempt: it keeps the duck hours there.
- [HG] p. 29 (PDF 31, page image read), turkey zone map: zone 1A = Benton and Washington in the northwest and Clay, Greene, Craighead, Mississippi, Poinsett, Jackson, Cross, Crittenden, Woodruff, St. Francis, Lee, Phillips, Monroe, Prairie and Lonoke; zone 2A = Little River and Miller; zone 2 = Clark, Grant, Jefferson, Arkansas, Desha, Chicot, Lincoln, Drew, Ashley, Dallas, Cleveland, Calhoun, Bradley, Union, Ouachita, Nevada, Columbia, Hempstead, Lafayette; zone 3 = the band inside the Mississippi River levee; zone 1 the rest. "Zone 1 April 19-May 9 ... Zone 1A April 19-27 ... Zone 2 April 12-May 2 ... Zone 2A April 12-20 ... Zone 3 April 5-25"; "Youth Turkey Hunt Zones 1, 1A, 2 and 2A only April 10-11 ... Only hunters 6 to 15 years old may hunt turkeys during the youth turkey hunt."
- [WEB] turkey page: "Zones follow county lines with the exception of the inside of the Mississippi river levee in Crittenden, Lee, Mississippi, Phillips and St. Francis county."
- [HG] p. 69, Buck Island WMA (Phillips County): "Turkey: April 5-25 ... There is no youth turkey hunt in Turkey Zone 3." [HG] p. 79, Freddie Black Choctaw Island (Desha County): "Turkey hunting is only allowed in the East Unit. There is no youth turkey hunt as the WMA falls in Zone 3." [HG] p. 81, Gum Flats WMA (Little River County): "Turkey: April 12-20" (zone 2A).
- AGFC QueryZones MapServer layer 2 (https://gisec2.agfc.com/arcgis/rest/services/GIS/QueryZones/MapServer/2, field fname; 5 polygons, queried 2026-12-08) checked against the above: 68 of 75 counties fall wholly in one zone and match the p. 29 map county for county; the 7 split counties are Crittenden, Lee, Mississippi, Phillips (1A and 3) and Arkansas, Desha, Chicot (2 and 3), the levee band. Points 1.2 km each side of the Benton/Carroll, Washington/Madison, Lonoke/Pulaski, White/Woodruff, Hot Spring/Clark, Sevier/Little River, Miller/Hempstead, Grant/Saline and Randolph/Clay lines fall in the map's zones. Buck Island and Choctaw Island East WMAs fall in the layer's zone 3, Gum Flats in 2A. The layer's zone 3 also takes the levee land in Arkansas, Desha and Chicot counties, which the web sentence's five-county list leaves out but the p. 29 map shades and the p. 79 Choctaw Island entry confirms (zone 3); St. Francis County, on the web list, has no levee land in the layer and is wholly 1A, as on the map.
- Code C1.09 "during turkey season" on WMAs: dated by the regular season of the turkey zone the WMA's own representative point falls in; the youth turkey days (open to youth only) are not counted (stricter reading, S1).

## Refuge brochures 2026-12-08

Facts from the nine USFWS 2026-27 refuge public use brochures (shooting-hours-sources/AR/dl-20261208/<file>, extracted to AR/facts/refuges-20261208.jsonl), read with 50 CFR 32.23. One line per fact: brochure, printed page, unit and game, the quote, and what the app does with it. "in the app" = a record or its words; "already right" = the app already showed it; "n/a" = not a shooting-hours matter, with the reason; "still open" = cannot be shown, with the reason. Map pages were not extracted. Big Lake and Wapanocca print "Feb. 29" (2027 has none): read as the end of February. Holla Bend's sample sign says "November 15 - March 1" against Feb. 28 in its text and map: Mar. 1 shown (stricter). Felsenthal's brochure says an updated one may replace it in October or November 2026: not on disk.

- [Bald Knob brochure bald-knob-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Bald Knob brochure bald-knob-hunt] p. 1, refuge, all: "September 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Bald Knob brochure bald-knob-hunt] p. 1, entire refuge including Mingo Creek Unit, all (quota gun deer permit holders only): "NOTE: The entire refuge, including the Mingo Creek Unit, is CLOSED to all other entry and public use during the Quota Gun Deer Hunt Nov. 14 -15." (in the app: ar-nwr-quota-bk, ar-nwr-quotadeer-bk)
- [Bald Knob brochure bald-knob-hunt] p. 1, Flood Prone Region B, all: "Exception: If Flood Prone Region B is closed to deer hunting due to fooding during the refuge’s Quota Gun Deer Hunt, then the refuge will be open to other public entry and use." (in the app: words on ar-nwr-quota-bk)
- [Bald Knob brochure bald-knob-hunt] p. 1, Mingo Creek, Bison, and Waterfowl Sanctuary Units, all (Youth Turkey Hunt permit holders only): "The Mingo Creek, Bison, and Waterfowl Sanctuary Units will be closed to all other entry and public use during the Youth Quota Turkey Hunt (see AGFC regulations for Youth Turkey Dates)." (in the app: words on ar-nwr-turkey-youth (Bald Knob))
- [Bald Knob brochure bald-knob-hunt] p. 1, waterfowl sanctuaries (see refuge map), all: "Waterfowl sanctuaries, indicated on the refuge map, are closed to ALL entry and public use, including hunting and fshing, from Nov. 15 through Feb. 28 annually." (in the app: ar-nwr-sanct-bk)
- [Bald Knob brochure bald-knob-hunt] p. 1, refuge, all: "The refuge is open for public entry and use, including hunting and fshing, from 5 am to one hour after legal sunset, except for those engaged in raccoon/opossum hunting at night and possessing the appropriate equipment and required hunting license." (n/a: entry, gate or equipment hours, not shooting hours)
- [Bald Knob brochure bald-knob-hunt] p. 2, Core Waterfowl Area and waterfowl draw units, all: "The Core Waterfowl Area and waterfowl draw units will be closed from Nov. 15 -Feb. 28 annually to ALL public entry and use after 1 pm to reduce waterfowl disturbance and improve hunt quality (see map)." (in the app: words on ar-nwr-baldknob-core)
- [Bald Knob brochure bald-knob-hunt] p. 2, Core Waterfowl Area and waterfowl draw units, geese (State Conservation Order): "NOTE: This closure will NOT apply to all-day hunting for geese during the State Conservation Order." (in the app: words on ar-nwr-baldknob-core)
- [Bald Knob brochure bald-knob-hunt] p. 3, Mingo Creek, Bison, and Waterfowl Sanctuary Units, all (Youth Turkey Hunt permit holders only): "NOTE: Portions of the Mingo Creek, Bison, and Waterfowl Sanctuary Units will be closed to all other entry and public use during the Quota Youth Turkey Hunt (see AGFC regulations for Youth Turkey dates)." (in the app: words on ar-nwr-turkey-youth (Bald Knob))
- [Bald Knob brochure bald-knob-hunt] p. 3, entire refuge including Mingo Creek Unit, all (quota gun deer permit holders only): "*NOTE: The entire refuge, including the Mingo Creek Unit, is CLOSED to all other entry and public use during the Quota Gun Deer Hunt Nov. 14-15." (in the app: ar-nwr-quota-bk, ar-nwr-quotadeer-bk)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, waterfowl (duck, coot, merganser, geese): "State Seasons. State bag limit(s) apply. Dogs permitted." (already right: ar-nwr-lgco, noon; light geese to sunset)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, waterfowl (duck, coot, merganser, geese): "Morning until 12 noon hunting only, throughout the entire season, including the State Youth Hunts, and Special Active Duty Military and Veterans hunts. (Exception: all day hunting permitted for geese during the State Conservation Order)" (already right: ar-nwr-lgco, noon; light geese to sunset)
- [Bald Knob brochure bald-knob-hunt] p. 3, waterfowl draw hunt areas, waterfowl: "Specifc areas have been designated as “waterfowl draw hunt areas” These areas are closed to all other entry during Fridays, Saturdays and Sundays and all opening days during the regular waterfowl season." (in the app: words on ar-nwr-baldknob-core)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, waterfowl: "Waterfowl hunters may enter the refuge no earlier than 5 am, except to park in the Huntsman/Granary West parking area accessed from Safely Road prior to 5 am." (n/a: entry, gate or equipment hours, not shooting hours)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, waterfowl: "Waterfowl hunters may not assemble, stage or line up for entry into the refuge prior to 12 am during any part of the early or regular waterfowl seasons." (n/a: entry, gate or equipment hours, not shooting hours)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, waterfowl: "Decoys, blinds, boats, and all other equipment must be removed daily by 1 pm." (in the app: words on the refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, dove: "Dove: State seasons* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, snipe: "Snipe: State seasons* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, woodcock: "Woodcock: State season.* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, crow: "Crow: State Season.* Dogs permitted" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, rail (sora and Virginia): "Rail (Sora and Virginia): State seasons.* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, gallinule (purple and common): "Gallinule (Purple and Common): State seasons.* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 3, refuge, all (general rule): "Hunting from mowed or maintained roads or levees, except for waterfowl hunting." (n/a: an unnamed or sign-posted area with no layer)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, squirrel: "Squirrel: Sep. 1 - Feb. 28.* Dogs permitted." (in the app: ar-nwr-small-sep-feb)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, rabbit: "Rabbit: State season.* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, quail: "Quail: State season.* Dogs permitted." (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, mink: "Beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, and mink may be taken incidental to any refuge hunt by the use of the device" (in the app: words: furbearers only during another refuge hunt)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, feral hogs: "feral hogs may be taken on the refuge only during the quota gun, youth gun, and muzzleloader deer hunts and by archery deer hunters." (in the app: words on ar-nwr-deer-state)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, raccoon: "Raccoon: Sep. 1 - Mar. 31.* Dogs are required for night hunting of raccoons." (in the app: ar-nwr-night-sep-mar (opossum to Feb. 28 in words))
- [Bald Knob brochure bald-knob-hunt] p. 4, waterfowl sanctuary, raccoon: "Waterfowl sanctuary is closed to all hunting from Nov. 15 - Feb. 28." (in the app: ar-nwr-sanct-bk)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, opossum: "Opossum: Sep. 1 – Feb. 28.* Dogs are required for night hunting of opossum." (in the app: ar-nwr-night-sep-mar (opossum to Feb. 28 in words))
- [Bald Knob brochure bald-knob-hunt] p. 4, waterfowl sanctuary, opossum: "Opossum: Sep. 1 – Feb. 28.* Dogs are required for night hunting of opossum. Waterfowl sanctuary is closed to all hunting from Nov. 15 - Feb. 28." (in the app: ar-nwr-sanct-bk)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, deer (early buck archery): "Early Buck Archery Aug. 29-31, 2026" (in the app: ar-nwr-deer-state)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, deer (archery/crossbow): "Deer (Archery/Crossbow) State season.* Either sex." (in the app: ar-nwr-deer-state)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge, deer (muzzleloading): "Deer (Muzzleloading) Oct 17-25." (already right: inside the deer window; state youth tell)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge-wide, deer (youth gun): "Deer (Youth Gun) Nov. 7-8 Refuge-wide." (already right: inside the deer window; state youth tell)
- [Bald Knob brochure bald-knob-hunt] p. 4, refuge-wide (waterfowl sanctuary remains open to permit holders), deer (quota gun): "Deer (Quota Gun) Nov 14-15. (Waterfowl sanctuary will remain open to permit holders) Refuge-wide." (in the app: ar-nwr-quotadeer-bk)
- [Bald Knob brochure bald-knob-hunt] p. 4, Flood Prone Region B (whole refuge), deer: "The refuge will close to all deer hunting when the White River gauge at Augusta reaches 31 feet, as reported at http://www.weather.gov/lmrfc/." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Bald Knob brochure bald-knob-hunt] p. 4, Flood Prone Region B (whole refuge), deer: "This restriction is lifted when the gauge at Augusta falls below 30 feet and the White River gauge at Georgetown falls to, or below, 19 feet." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Bald Knob brochure bald-knob-hunt] p. 4, Mingo Creek, Bison, and Sanctuary Units only, turkey (youth quota gun): "Turkey (Youth Quota Gun) Quota hunt permit required. Mingo Creek, Bison, and Sanctuary Units Only. State Youth Turkey Season." (in the app: ar-nwr-turkey-youth, Apr. 10-11 (HG p. 29 youth dates))
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, waterfowl: "Waterfowl: State Seasons* - until 12 noon" (already right: ar-nwr-lgco, noon; light geese to sunset)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, waterfowl (youth): "Waterfowl–Youth: State Seasons* - until 12 noon" (already right: ar-nwr-lgco, noon; light geese to sunset)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, squirrel: "Squirrel: Sep. 1 - Feb. 28 *" (in the app: ar-nwr-small-sep-feb)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, raccoon: "Raccoon: Sep. 1 - Mar. 31 *" (in the app: ar-nwr-night-sep-mar (opossum to Feb. 28 in words))
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, opossum: "Opossum: Sep. 1 - Feb. 28 *" (in the app: ar-nwr-night-sep-mar (opossum to Feb. 28 in words))
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, rabbit: "Rabbit: State Season *" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, quail: "Quail: State Season*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, dove and snipe: "Dove and Snipe: State Seasons*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, woodcock: "Woodcock: State Season*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, crow: "Crow: State Season*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, rail: "Rail: State Season*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, refuge, gallinule: "Gallinule: State Season*" (already right: state season, no refuge record)
- [Bald Knob brochure bald-knob-hunt] p. 5, Mingo Creek, Bison, and Sanctuary Units only, turkey (youth quota gun): "Turkey: Youth Quota Gun Permit Only*. State Youth Turkey Season (see AGFC regulations for specifc dates)." (in the app: ar-nwr-turkey-youth, Apr. 10-11 (HG p. 29 youth dates))
- [Big Lake brochure big-lake-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Big Lake brochure big-lake-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Big Lake brochure big-lake-hunt] p. 1, refuge, all: "NOTE: The refuge is open for public entry and use only from 4 a.m. to one hour after legal sunset, except for those engaged in fishing, frogging, or raccoon/opossum hunting at night and possessing the appropriate equipment and required licenses." (n/a: entry, gate or equipment hours, not shooting hours)
- [Big Lake brochure big-lake-hunt] p. 1, refuge, all: "Access into the refuge is through an automatically time-controlled gate that opens at 4 am and closes at 8 pm." (n/a: entry, gate or equipment hours, not shooting hours)
- [Big Lake brochure big-lake-hunt] p. 1, entire refuge, all (Youth Quota Gun Deer permit holders only): "* The Refuge is closed to ALL other entry and public use Nov 7- 8, Nov. 14- 16, and Jan. 2- 3 during the Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 1, entire refuge, all (Quota Gun Deer permit holders only): "* The Refuge is closed to ALL other entry and public use Nov 7- 8, Nov. 14- 16, and Jan. 2- 3 during the Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 1, entire refuge, all (Youth Quota Gun Deer permit holders only): "* The Refuge is closed to ALL other entry and public use Nov 7- 8, Nov. 14- 16, and Jan. 2- 3 during the Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 1, Wildlife Auto Drive, turkey (youth quota gun): "Only Quota Gun Youth Turkey Hunt permit holders are allowed to enter or use Wildlife Auto Drive during this hunt on April 10-11." (in the app: ar-nwr-turkey-youth (Big Lake))
- [Big Lake brochure big-lake-hunt] p. 1, the entire lake, Baker’s Field Island, Sand-Slough Moist Soil Unit (waterfowl sanctuaries), all: "The entire lake, Baker’s Field Island, and the Sand-Slough Moist Soil Unit are waterfowl sanctuaries and are closed to ALL entry and public use, including hunting and fishing, from Nov. 1 - Feb. 29 annually." (in the app: ar-nwr-sanct-biglake; "Feb. 29" read as Feb. 28)
- [Big Lake brochure big-lake-hunt] p. 3, Big Lake NWR and Ditch 28, waterfowl and all migratory birds: "Big Lake National Wildlife Refuge and Ditch 28 are CLOSED to ALL waterfowl and migratory bird hunting." (already right: ar-nwr-shut-mig)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, trapping: "Prohibited hunting activities include: • Trapping." (in the app: words on the Big Lake closed record (no outline))
- [Big Lake brochure big-lake-hunt] p. 3, Sand Slough Moist Soil Unit, Baker’s Island Field, refuge headquarters area, all hunting: "Hunting in Sand Slough Moist Soil Unit, Baker’s Island Field, and refuge headquarters area (see map)." (in the app: words on the Big Lake closed record (no outline))
- [Big Lake brochure big-lake-hunt] p. 3, FmHA Tracts (Lawrence & Craighead Counties), all: "FmHA Tracts: (Lawrence & Craighead Counties) Closed to ALL entry and public use." (in the app: words on the Big Lake closed record (no outline))
- [Big Lake brochure big-lake-hunt] p. 3, refuge, all (general rule): "Hunting from mowed or gravel roads." (n/a: an unnamed or sign-posted area with no layer)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, squirrel: "Squirrel: Sep. 1 - Feb. 29*. Dogs allowed North of Timm’s Point." (in the app: ar-nwr-small-sep-feb; "Feb. 29" read as Feb. 28)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, rabbit: "Rabbit: State season*. Dogs allowed North of Timm’s Point." (already right: state season inside the small window)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, raccoon: "Raccoon: Sep. 1 – Mar. 31*. Dogs are required for hunting raccoons at night." (in the app: ar-nwr-night-sep-mar ("Feb. 29" in words))
- [Big Lake brochure big-lake-hunt] p. 3, refuge, opossum: "Opossum: Sep. 1 – Feb. 29*. Dogs are required for hunting opossums at night." (in the app: ar-nwr-night-sep-mar ("Feb. 29" in words))
- [Big Lake brochure big-lake-hunt] p. 3, refuge, beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, mink: "Furbearer: Beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, and mink may be taken incidental to any refuge hunt by the use of the device appropriate for that hunt and according to any applicable state seasons and regulations." (in the app: words on the closed record)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, feral hogs: "feral hogs may only be taken on the refuge during the Quota Gun Deer and Quota Gun Youth Deer hunts and by archery deer hunters." (in the app: words on ar-nwr-deer-state)
- [Big Lake brochure big-lake-hunt] p. 3, refuge, deer: "The Refuge may be closed and deer hunting suspended at the discretion of the Refuge Manager during periods of severe flooding." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, deer (archery/crossbow): "Deer (Archery/Crossbow): State Season.*Either sex. Three deer limit." (in the app: ar-nwr-deer-state)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, deer (early buck archery): "Deer (Early Buck Archery): State regulations apply, August 29-31." (in the app: ar-nwr-deer-state)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, deer (youth quota gun): "Deer (Youth Quota Gun): Nov. Nov 7-8 and NEW* Jan 2- 3" (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, deer (youth quota gun): "Deer (Youth Quota Gun): Nov. Nov 7-8 and NEW* Jan 2- 3" (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, deer (quota gun): "Deer (Quota Gun): NEW* Nov. 14- 16.." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, entire refuge, all (Youth Quota Gun Deer permit holders only): "* NOTE: The refuge is CLOSED to all other entry and public use during Youth Quota Gun Deer and Quota Gun Deer Hunts on Nov 7- 8, Nov. 14- 16, and Jan. 2- 3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, entire refuge, all (Quota Gun Deer permit holders only): "* NOTE: The refuge is CLOSED to all other entry and public use during Youth Quota Gun Deer and Quota Gun Deer Hunts on Nov 7- 8, Nov. 14- 16, and Jan. 2- 3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, entire refuge, all (Youth Quota Gun Deer permit holders only): "* NOTE: The refuge is CLOSED to all other entry and public use during Youth Quota Gun Deer and Quota Gun Deer Hunts on Nov 7- 8, Nov. 14- 16, and Jan. 2- 3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Big Lake brochure big-lake-hunt] p. 4, refuge, turkey (youth quota gun): "Turkey (Youth Quota Gun): Apr. 10-11." (in the app: ar-nwr-turkey-youth (Big Lake))
- [Big Lake brochure big-lake-hunt] p. 4, Wildlife Auto Drive Road, all: "NOTE: The Wildlife Auto Drive Road is CLOSED to all other entry and public use during Youth Quota Gun Turkey Hunt" (in the app: ar-nwr-turkey-youth (Big Lake))
- [Big Lake brochure big-lake-hunt] p. 5, map label (area shown on refuge map), hunting: "Closed to hunting" (still open: a map label with no locator in the text; map pages not extracted)
- [Cache River brochure cache-river-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Cache River brochure cache-river-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Cache River brochure cache-river-hunt] p. 1, refuge, all: "The refuge is open for public entry and use from 4 a.m. to one hour after legal sunset, except for those engaged in fishing, frogging, or raccoon/opossum hunting at night and possessing the appropriate equipment and required licenses." (n/a: entry, gate or equipment hours, not shooting hours)
- [Cache River brochure cache-river-hunt] p. 1, entire refuge, all: "The refuge is CLOSED to all other public use during the Quota Gun Deer Hunt." (in the app: ar-nwr-quota-cache, Nov. 14-22, waterfowl included)
- [Cache River brochure cache-river-hunt] p. 1, Flood Prone Region closed to deer hunting, all: "Exception: if a Flood Prone Region is closed to deer hunting due to flooding during the refuge’s Quota Deer Hunt, then the refuge, in that Flood Prone Region only, will be open to other public entry and use." (in the app: words on ar-nwr-quota-cache)
- [Cache River brochure cache-river-hunt] p. 2, refuge, all (boats, regular waterfowl season): "All boats are prohibited on the Refuge from 12 am - 4 am during regular waterfowl season." (n/a: entry, gate or equipment hours, not shooting hours)
- [Cache River brochure cache-river-hunt] p. 2, waterfowl sanctuaries (see refuge map), all: "Waterfowl sanctuaries, indicated on the refuge map, are closed to ALL public entry from Nov. 15 through Feb. 28 annually." (already right: ar-nwr-sanct-cache)
- [Cache River brochure cache-river-hunt] p. 2, refuge, all (general rule): "Hunting from mowed or maintained roads (except for waterfowl hunting while roads are flooded)." (n/a: an unnamed or sign-posted area with no layer)
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl (duck, coot, merganser, geese): "Waterfowl (Duck, Coot, Merganser, and Geese): State Seasons (except closed Nov. 14-22 during the Quota Gun Deer Hunt). State bag limit(s) apply. Dogs are permitted." (in the app: ar-nwr-quota-cache, Nov. 14-22, waterfowl included)
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl (duck, coot, merganser, geese): "State Seasons (except closed Nov. 14-22 during the Quota Gun Deer Hunt)." (in the app: ar-nwr-quota-cache, Nov. 14-22, waterfowl included)
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl (duck, coot, merganser, geese): "Morning until 12 noon hunting only, throughout the entire season, including the State Youth Hunts, and Special Active Duty Military and Veterans hunts. (Exception: all day hunting permitted for geese during the State Conservation Order Afternoon scouting." (already right: ar-nwr-lgco)
- [Cache River brochure cache-river-hunt] p. 3, waterfowl draw hunt areas, waterfowl: "Specific areas have been designated as “waterfowl draw hunt areas” These areas are closed to all other entry during Fridays, Saturdays and Sundays and all opening days during the regular waterfowl season." (in the app: words on the refuge record (no unit outline))
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl: "Decoys, blinds, boats, and all other equipment must be removed daily by 1 pm." (n/a: entry, gate or equipment hours, not shooting hours)
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl: "Afternoon scouting for waterfowl is prohibited." (n/a: entry, gate or equipment hours, not shooting hours)
- [Cache River brochure cache-river-hunt] p. 3, refuge, waterfowl: "Users may enter the Refuge no earlier than 4 A.M." (n/a: entry, gate or equipment hours, not shooting hours)
- [Cache River brochure cache-river-hunt] p. 3, Bayou DeView and Roundpond Youth Waterfowl Units, waterfowl (special youth quota permit hunt): "Waterfowl (Special Youth Quota Permit Hunt): Bayou DeView and Roundpond Youth Waterfowl Units. Available only to youth age 15 and under." (in the app: words on the refuge record (no unit outline))
- [Cache River brochure cache-river-hunt] p. 3, refuge, dove: "Dove: State seasons* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, snipe: "Snipe: State seasons* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, woodcock: "Woodcock: State season.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, crow: "Crow: State season.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, rail (Virginia and Sora): "Rail (Virginia and Sora): State seasons.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, gallinule (common and purple): "Gallinule (Common and Purple): State seasons.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, squirrel: "Squirrel: Sep. 1 - Feb. 28.* Dogs are permitted. Note: No road hunting allowed." (in the app: ar-nwr-small-sep-feb)
- [Cache River brochure cache-river-hunt] p. 3, refuge, rabbit: "Rabbit: State season.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, quail: "Quail: State season.* Dogs are permitted." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 3, refuge, beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, mink: "Furbearer: Beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, and mink may be taken incidental to any refuge hunt by the use of the device appropriate for that hunt and according to any applicable state seasons and regulations." (in the app: words: furbearers only during another refuge hunt)
- [Cache River brochure cache-river-hunt] p. 3, refuge, trapping: "Trapping: Dec.1 - Jan. 31. REFUGE SPECIAL USE PERMIT REQUIRED. Trapping permitted according to State regulations." (in the app: words on ar-nwr-night-sep-mar (Cache River))
- [Cache River brochure cache-river-hunt] p. 3, refuge, feral hogs: "feral hogs may only be taken on the refuge during the quota gun, youth gun, and muzzleloader deer hunts and by archery deer hunters." (in the app: words on ar-nwr-deer-state)
- [Cache River brochure cache-river-hunt] p. 3, refuge, raccoon: "Raccoon: Sep.1 - Mar. 31.* Dogs are required for hunting raccoons at night." (in the app: ar-nwr-night-sep-mar)
- [Cache River brochure cache-river-hunt] p. 3, refuge, opossum: "Opossum: Sep.1 - Mar 31.* Dogs are required for hunting opossum at night." (in the app: ar-nwr-night-sep-mar)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (early buck archery): "Deer (Early Buck Archery Hunt): State seasons*. One antlered deer only." (in the app: ar-nwr-deer-state)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (archery/crossbow): "Deer (Archery/Crossbow): State season.* Either sex. Refuge limit applies." (in the app: ar-nwr-deer-state)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (muzzleloading alternative firearm): "Deer (Muzzleloading) Alternative Firearm Season: Oct. 17-25 and Dec. 26-28." (already right: inside the deer window; state youth tell)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (muzzleloading alternative firearm): "Deer (Muzzleloading) Alternative Firearm Season: Oct. 17-25 and Dec. 26-28." (already right: inside the deer window; state youth tell)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (youth gun): "Deer (Youth Gun): Nov. 7-8." (already right: inside the deer window; state youth tell)
- [Cache River brochure cache-river-hunt] p. 4, refuge, deer (quota gun): "Deer (Quota Gun): Quota hunt permit required. Nov.14-22.*" (in the app: ar-nwr-quotadeer-cache)
- [Cache River brochure cache-river-hunt] p. 4, Flood Prone Region B, deer: "Refuge lands located in Flood Prone Region B will close to all deer hunting when the White River gauge at Augusta reaches 31 feet, as reported at http://www.weather.gov/lmrfc/. This restriction is lifted when the gauge at Augusta falls below 30 feet and the White River gauge at Georgetown falls to or below 19 feet." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Cache River brochure cache-river-hunt] p. 4, Flood Prone Region C, deer: "Refuge lands located in Flood Prone Region C will close to all deer hunting when the Cache River gauge at Patterson exceeds 10 feet, as reported at http://www.weather.gov/lmrfc/ and will reopen when the same gauge reading falls below 8.5 feet." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Cache River brochure cache-river-hunt] p. 4, Flood Prone Region D, deer and turkey: "Refuge lands located in Flood Prone Region D will close to all deer and turkey hunting when the White River gauge at Clarendon reaches 28 feet as reported at http://www.weather.gov/lmrfc/ and will reopen when the same gauge reading falls to or below 27 feet." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Cache River brochure cache-river-hunt] p. 4, refuge lands south of Interstate 40, turkey (spring gun): "Turkey-Spring Gun: State seasons on all refuge lands located south of Interstate 40." (already right: state season, no refuge record)
- [Cache River brochure cache-river-hunt] p. 4, refuge lands north of Interstate 40 (except combined Black Swamp WMA/Cache River NWR hunts), turkey (spring gun): "Remainder of the refuge is closed with the exception of those refuge lands included in the combined Black Swamp WMA/Cache River NWR hunts administered by the Arkansas Game and Fish Commission." (still open: no layer splits the refuge at Interstate 40; words on the turkey rule)
- [Cache River brochure cache-river-hunt] p. 5, Waterfowl Sanctuary (map legend), all: "Waterfowl Sanctuary (Closed Nov. 15 - Feb. 28)" (already right: ar-nwr-sanct-cache)
- [Cache River brochure cache-river-hunt] p. 5, Youth Waterfowl Hunt Area (map legend), waterfowl (youth): "Youth Waterfowl Hunt Area (Special Regulations in effect Nov. 15 - Feb. 28)" (in the app: words on the refuge record (no unit outline))
- [Cache River brochure cache-river-hunt] p. 5, Darby's Warrior Support Hunting Area (map legend), waterfowl: "Darby's Warrior Support Hunting Area (Special Regulations in effect Dec. 1 - Jan. 31)" (in the app: words on the refuge record (no unit outline))
- [Cache River brochure cache-river-hunt] p. 5, Waterfowl Draw Hunt Area (WDA) (map legend), waterfowl: "Waterfowl Draw Hunt Area (WDA) (Special Regulations in effect Nov. 15 - Jan. 31)" (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 1, out-lying tracts (outtracts), all hunting (waterfowl ends at noon): "These outtracts are open for hunting in accordance with state seasons and bag limits of surrounding zone (except waterfowl hunting ends at noon)." (in the app: words on the refuge record (outtracts not drawn apart))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, Jacks Bay Hunt Area and Levee Hunt Area (South Unit), waterfowl: "Boating or waterfowl scouting from November 1 through February in the Jacks Bay Hunt Area and Levee Hunt Area, except from 4 am to 1 pm on days when waterfowl hunting is open." (n/a: entry, gate or equipment hours, not shooting hours)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, entire refuge, all: "The Refuge is CLOSED to all entry and public use during Quota Deer Hunt. Only Quota Deer Hunt permit holders are allowed to enter or use the refuge during this hunt." (in the app: ar-nwr-quota-dbwr, ar-nwr-quotadeer-dbwr)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, refuge, beaver, nutria, coyote: "Beaver, nutria, and coyote may be taken without the use of dogs during any daytime refuge hunt with weapons legal for that hunt until the daily limit of game is taken." (in the app: words on ar-nwr-dbwr-fur)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, refuge, feral hogs: "Feral Hogs may be taken incidental during the modern gun, muzzleloader, and archery deer hunts." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, Cooks Lake Unit, all hunting: "This property is closed to hunting except for special hunts administered by NWR and AGFC." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, Cooks Lake Unit, deer (special youth hunt): "Special Youth Deer Hunt at Cooks Lake December 5-6. Youth Quota Permit required." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, Cooks Lake Unit, deer (mobility impaired modern gun hunt): "Mobility Impaired Modern Gun Hunt at Cooks Lake December 10-12. Mobility Impaired Quota Permit required." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 2, North Unit, deer and turkey: "The North Unit closes to deer and turkey hunting when the White River gauge at St. Charles reaches 26 feet, as reported by the U.S. Army Corps of Engineers at http://rivergages.mvr.usace.army.mil/ watercontrol/new/layout.cfm. This restriction is lifted when the gauge falls to or below 23.5 feet." (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, South Unit, deer and turkey: "The South Unit closes to deer and turkey hunting when the White River gauge at Graham Burke Outlet reaches 150 feet MSL (30 ft.) and the gauge at Arkansas Post Canal at Lock 1 (Norrell) on the Arkansas River reaches 145 feet MSL simultaneously" (n/a: a river-gauge or manager closure that cannot be dated in advance)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit, deer (archery): "North Unit: October 1 –January 31." (already right: ar-nwr-dbwr-deer, Oct. 1-Jan. 31)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, South Unit, deer (archery): "South Unit: October 1–December 31." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North & South Unit quota hunt, deer (muzzleloader): "North & South Unit Quota Hunt: October 17-19. Limit one deer (either sex)." (in the app: ar-nwr-quota-dbwr, ar-nwr-quotadeer-dbwr)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit only, deer (muzzleloader): "North Unit Only: October 20-23. Limit one buck." (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit, deer (modern gun youth hunt): "North Unit: November 7-8 and January 2-3. Limit one deer (either sex)" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit, deer (modern gun youth hunt): "North Unit: November 7-8 and January 2-3. Limit one deer (either sex)" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, South Unit, deer (modern gun youth hunt): "South Unit: November 7-8. Limit one deer (either sex)" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North and South Unit quota hunt, deer (modern gun): "North and South Unit Quota Hunt: November 14-16. Limit one deer (either sex)" (in the app: ar-nwr-quota-dbwr, ar-nwr-quotadeer-dbwr)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit only, deer (modern gun): "North Unit Only: November 17-18. Limit one buck" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, all Refuge lands including outtracts, waterfowl (duck, coot, merganser, goose): "Waterfowl (Duck, Coot, Merganser, Goose) hunting is permitted until 12 noon on all Refuge lands (including outtracts)." (in the app: ar-nwr-noon-duck; teal closed (ar-nwr-shut-dbwr))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, refuge, waterfowl: "Waterfowl hunters may not enter refuge designated hunt areas, or leave state waters, until 4am." (n/a: entry, gate or equipment hours, not shooting hours)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, refuge, waterfowl: "Blinds, blind material, and decoys must be removed from the refuge by 1 pm each day." (in the app: words: equipment out by 1 p.m.)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, refuge, waterfowl: "Afternoon scouting (boat, foot or ATV) for waterfowl is prohibited." (n/a: entry, gate or equipment hours, not shooting hours)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, White River from Holly Lake downstream to Benzal Bridge, waterfowl: "Waterfowl hunting is closed on the White River from Holly Lake downstream to Benzal Bridge." (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, North Unit, waterfowl: "North Unit: Open statewide duck season, and special youth, veteran and active-duty military hunt day(s)." (in the app: ar-nwr-noon-duck; teal closed (ar-nwr-shut-dbwr))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, Kansas Lake Area, waterfowl: "Waterfowl hunting on Kansas Lake Area is prohibited." (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, South Unit south of Arkansas Highway 1 (except Jacks Bay Hunt Area), waterfowl: "South Unit: SOUTH OF ARKANSAS HIGHWAY 1 CLOSED, EXCEPTION: JACKS BAY HUNT AREA" (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, Jacks Bay Hunt Area (South Unit), waterfowl: "JACKS BAY HUNT AREA open every Tuesday, Thursday, Saturday, Sunday and special youth, veteran and active-duty military hunt day(s) of the statewide duck season." (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 3, Levee Hunt Area (South Unit), waterfowl: "LEVEE HUNT AREA: Open every Monday, Wednesday, and Friday and special youth, veteran and active-duty military hunt day(s) of the statewide duck season." (in the app: words on the refuge record (no unit outline))
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, Demonstration Area, Dry Lake Area, Turner Tract Area, Kansas Lake Area, Surround Fields Area, dove: "Dove hunting is permitted from 12 noon until sunset on Wednesdays and Saturdays during the statewide season in September and October." (in the app: ar-nwr-dbwr-dove: Wed. and Sat. from noon)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, Demonstration Area, Dry Lake Area, Turner Tract Area, Kansas Lake Area, Surround Fields Area, dove: "Dove hunting is permitted from 12 noon until sunset on Wednesdays and Saturdays during the statewide season in September and October." (in the app: ar-nwr-dbwr-dove: Wed. and Sat. from noon)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, refuge, dove: "Areas in which dove hunting is permitted: Demonstration Area, Dry Lake Area, Turner Tract Area, Kansas Lake Area, and Surround Fields Area." (in the app: ar-nwr-dbwr-dove: Wed. and Sat. from noon)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, North Unit, woodcock: "Woodcock hunting is permitted on the North Unit from December 1 until the end of the state woodcock season." (already right: ar-nwr-dbwr-woodcock)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, North Unit, furbearer: "North Unit: November 19 (12 noon) - January 31. Dogs may be utilized from sunset to sunrise only." (in the app: ar-nwr-dbwr-fur, Nov. 19 from noon)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, South Unit, furbearer: "South Unit: December 1 (12 noon) - December 15. Dogs may be utilized from sunset to sunrise only." (in the app: words on ar-nwr-dbwr-fur)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, North and South Units, furbearer (trapping): "Furbearer (trapping): North and South Units: February 1 - March 31 within state seasons set by AGFC." (n/a: trapping, not a hunting-hours rule)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, North Unit, rabbit and squirrel: "North Unit: September 1 – January 31." (already right: ar-nwr-dbwr-small)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, South Unit, rabbit and squirrel: "South Unit: September 1 – November 30." (in the app: words on ar-nwr-dbwr-small)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, refuge, turkey (fall gun and archery): "Fall gun and Archery: Closed" (n/a: fall turkey has no rule in the app)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, North Unit, turkey (spring): "North Unit: same as state season for Zone containing Monroe County" (in the app: ar-nwr-dbwr-turkey)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, South Unit, turkey (spring): "South Unit: same as state season for Zone containing Arkansas County" (in the app: ar-nwr-dbwr-turkey)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 4, all refuge lands including cooperatively managed tracts, bear: "Bear season closed on all refuge lands including cooperatively managed tracts." (already right: no bear, in words)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 6, map legend (South Unit), all: "Area Closed to All Entry November 1–February 28" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 6, Kansas Lake Area (map legend), all: "Closed to All Entry December 1-February 28" (in the app: words on ar-nwr-dbwr-deer)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 6, map legend (South Unit), all hunting: "Area Closed to All Hunting" (still open: map-only areas; map pages not extracted)
- [Dale Bumpers White River brochure dale-bumpers-hunt] p. 6, map legend (South Unit), hunting, fishing, trapping: "Refuge Lands Not Open to the General Public" (still open: map-only areas; map pages not extracted)
- [Felsenthal brochure felsenthal-hunt] p. 1, refuge, all: "Public Use Regulations 2026–2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Felsenthal brochure felsenthal-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Felsenthal brochure felsenthal-hunt] p. 1, refuge, all: "This refuge is proposing hunt regulation changes that could affect hunting/fishing during the current season. Please check online, at the refuge office, or at the brochure boxes in October/November 2026 for an updated brochure or permit at that time. If new regulations are enacted; this publication will no longer be valid." (in the app: words on the refuge record)
- [Felsenthal brochure felsenthal-hunt] p. 3, waterfowl sanctuary, all: "The waterfowl sanctuary is closed to all public entry (including fishing and frogging) from November 15 through February 15 except during the deer modern gun quota hunt." (in the app: ar-nwr-sanct-fels words)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, all: "Areas posted with “No Hunting Zone” signs are closed to all hunting." (n/a: an unnamed or sign-posted area with no layer)
- [Felsenthal brochure felsenthal-hunt] p. 4, within 150 feet of roads, trails and pipelines open to motor vehicle use, all: "Hunting within 150 feet of roads, trails and pipelines open to motor vehicle use (including ATV/UTV trails) is prohibited." (n/a: an unnamed or sign-posted area with no layer)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, duck, goose, coot: "Hunters may not enter the hunting area before 4 am. Hunters must remain at their vehicle until 4 am if accessing hunting area by foot or ATV/UTV." (n/a: entry, gate or equipment hours, not shooting hours)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, duck, goose, coot: "Hunting ends at noon each day." (already right: ar-nwr-noon-duck, noon)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, duck, goose, coot: "All duck hunting equipment (blinds, guns, decoys, etc.) must be removed by 1:00 pm each day, either to a designated camping area, vehicle or off the Refuge." (n/a: entry, gate or equipment hours, not shooting hours)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, duck (September teal season): "September teal season shooting hours are from sunrise until noon." (in the app: ar-nwr-noon-teal)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, duck, goose, coot: "State Duck and Teal Season (including the State Youth Hunts, Special Active Duty Military and Veteran Hunts)." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, geese and coots: "Geese and Coots can be taken during state duck season when state seasons for these species are open." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, squirrel and rabbit: "Legal method Sept. 1 - Jan. 31 State bag limit" (in the app: ar-nwr-small-sep-jan)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, squirrel and rabbit: "Closed during Quota Deer Hunts." (in the app: ar-nwr-quota-fels, ar-nwr-quotadeer-fels)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, quail: "Quail Legal method Nov. 1 Jan. 31 State bag limit Closed during Quota Deer Hunts." (in the app: ar-nwr-quail-nov-jan)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, woodcock: "Woodcock Legal method State Season State bag limit Closed during Quota Deer Hunts." (already right: ar-nwr-woodcock-only; quota closure on ar-nwr-quota-fels)
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, raccoon and opossum: "Sunset Nov. 17 - Jan. 31" (in the app: ar-nwr-fels-night, Nov. 18 (stricter))
- [Felsenthal brochure felsenthal-hunt] p. 4, refuge, raccoon and opossum: "Closed during Quota Deer Hunt." (in the app: ar-nwr-quota-fels, ar-nwr-quotadeer-fels)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, deer (archery/crossbow): "Archery/ Crossbow Sept. 26 - Jan. 31" (in the app: ar-nwr-deer-sep26)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, deer (archery/crossbow): "Closed during Quota Deer Hunts." (in the app: ar-nwr-quota-fels, ar-nwr-quotadeer-fels)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, deer (alternative firearm, straight-walled cartridges prohibited; quota permit required): "Oct. 17 - 21" (in the app: ar-nwr-quota-fels, ar-nwr-quotadeer-fels)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, deer (modern gun; quota permit required): "Modern Gun Nov. 14-17" (in the app: ar-nwr-quota-fels, ar-nwr-quotadeer-fels)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, deer (youth modern gun): "State Designated Weekends" (already right: state season or state youth days)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, turkey (archery/crossbow): "Spring State Season" (already right: state season or state youth days)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, turkey (archery/crossbow): "Closed during Quota Gun Turkey Hunt." (in the app: ar-nwr-fels-turkey, Apr. 12-14, CALCULATED (B14))
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, turkey (youth modern gun): "First two days of State youth season" (already right: state season or state youth days)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, turkey (modern gun; quota permit required): "First three days of State season" (in the app: ar-nwr-fels-turkey, Apr. 12-14, CALCULATED (B14))
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, beaver, nutria, coyote: "May be taken incidental to any daytime Refuge hunt (without the use of dogs) with legal hunting equipment and ammunition allowed for that hunt." (in the app: words)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, feral hogs: "Alternative Firearm and Modern Gun Deer Hunts, Archery Season" (in the app: words)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, furbearer (trapping): "Sunrise Nov. 18 -Jan. 31" (n/a: trapping, not a hunting-hours rule)
- [Felsenthal brochure felsenthal-hunt] p. 5, refuge, furbearer (trapping): "Closed during Quota Deer Hunts." (n/a: trapping, not a hunting-hours rule)
- [Holla Bend brochure holla-bend-regs] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Holla Bend brochure holla-bend-regs] p. 1, refuge, all: "September 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Holla Bend brochure holla-bend-regs] p. 1, designated areas, all: "Designated areas may be closed to hunting, fshing, and all other public access for resource protection, special management, or safety reasons." (n/a: an unnamed or sign-posted area with no layer)
- [Holla Bend brochure holla-bend-regs] p. 1, Waterfowl Sanctuary, all: "The Waterfowl Sanctuary is closed to all entry and hunting from Nov 15- Feb 28." (in the app: ar-nwr-sanct-holla)
- [Holla Bend brochure holla-bend-regs] p. 1, refuge, all: "All refuge access is prohibited after dark unless specifcally authorized." (n/a: entry, gate or equipment hours, not shooting hours)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, deer (early buck archery/crossbow): "Deer (Early Buck Archery/Crossbow)" (in the app: ar-nwr-holla-deer)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, deer (early buck archery/crossbow): "Aug 29-31. Limit is 1 antlered deer." (in the app: ar-nwr-holla-deer)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, deer (archery/crossbow): "Sep. 26 - Jan. 31. The limit is three deer," (in the app: ar-nwr-holla-deer)
- [Holla Bend brochure holla-bend-regs] p. 2, entire refuge, all (youth gun deer hunt): "The refuge will be closed to all entry during the youth gun deer hunt Nov. 7-8 and Jan. 2-3." (in the app: ar-nwr-quota-holla, ar-nwr-quotadeer-holla)
- [Holla Bend brochure holla-bend-regs] p. 2, entire refuge, all (youth gun deer hunt): "The refuge will be closed to all entry during the youth gun deer hunt Nov. 7-8 and Jan. 2-3." (in the app: ar-nwr-quota-holla, ar-nwr-quotadeer-holla)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, deer (gun youth, quota hunt only): "Quota hunt only, Nov. 7-8 and Jan. 2-3." (in the app: ar-nwr-quota-holla, ar-nwr-quotadeer-holla)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, deer (gun youth, quota hunt only): "Quota hunt only, Nov. 7-8 and Jan. 2-3." (in the app: ar-nwr-quota-holla, ar-nwr-quotadeer-holla)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, black bear: "Black Bear may be taken incidental to archery/crossbow deer and youth gun deer hunting according to state season and regulations." (in the app: words on ar-nwr-holla-deer)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, squirrel and rabbit (archery/crossbow): "Squirrel and Rabbit (Archery/Crossbow) Sept. 26- Jan. 31." (in the app: ar-nwr-holla-small)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, squirrel and rabbit: "Squirrel and Rabbit Feb 1-28." (in the app: ar-nwr-holla-small)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, raccoon and opossum: "Every night during the month of February." (in the app: ar-nwr-holla-night)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, mink: "Beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, and mink may be taken incidental to any refuge hunt with use of the device appropriate for that hunt and according to any applicable state seasons and regulations." (in the app: words on the closed record)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, turkey (spring archery/crossbow): "Turkey (Spring Archery/Crossbow)* State season and bag limits apply." (already right: state season)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, turkey (gun youth, quota hunt only): "Turkey (Gun Youth) ** Quota hunt only." (still open: youth quota turkey dates not printed ("Contact refuge"); words)
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, all: "Only those species listed in this brochure or on refuge hunt permits may be taken." (in the app: ar-nwr-shut-quail (no quail listed))
- [Holla Bend brochure holla-bend-regs] p. 2, refuge, big game: "During big game seasons the automatic front gate will open one hour before daylight and close one hour after sunset." (n/a: entry, gate or equipment hours, not shooting hours)
- [Holla Bend brochure holla-bend-regs] p. 2, Migratory Bird Closure Zone (refuge and parts of surrounding area), waterfowl and other migratory birds: "Waterfowl and other migratory bird hunting are prohibited on Holla Bend National Wildlife Refuge and parts of the surrounding area that fall within the Migratory Bird Closure Zone." (already right: ar-nwr-shut-mig)
- [Holla Bend brochure holla-bend-regs] p. 2, entire refuge, all hunting related activities (youth turkey hunts); all entry (youth gun deer hunt): "NOTE: The refuge will be closed to all hunting related activities during the youth turkey hunts and the refuge will be closed to all entry during the youth gun deer hunt." (in the app: deer part dated (ar-nwr-quota-holla); youth turkey part undated, still open)
- [Holla Bend brochure holla-bend-regs] p. 3, within 150 feet of roads and trails open to motor vehicle use, all: "Hunting within 150 feet of roads and trails open to motor vehicle use." (n/a: an unnamed or sign-posted area with no layer)
- [Holla Bend brochure holla-bend-regs] p. 3, sample closure sign (Signs section), all: "All public entry prohibited November 15 - March 1" (in the app: ar-nwr-sanct-holla to Mar. 1 (stricter))
- [Holla Bend brochure holla-bend-regs] p. 4, Waterfowl Sanctuary (map legend), all: "Waterfowl Sanctuary (Closed Nov. 15- Feb. 28)" (in the app: ar-nwr-sanct-holla)
- [Overflow brochure overflow-hunt] p. 1, refuge, all: "Public Use Regulations 2026–2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Overflow brochure overflow-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Overflow brochure overflow-hunt] p. 1, Youth Only Waterfowl Unit, waterfowl: "Waterfowl hunting will be allowed on the Youth Only Waterfowl Unit by a draw hunt only. The Unit will be closed to all entry with the exception of the drawn permit holder and their guests on drawn hunt days ONLY." (in the app: words on the refuge record (no unit outline))
- [Overflow brochure overflow-hunt] p. 1, Youth Only Waterfowl Unit, waterfowl: "The Youth Only Waterfowl Unit will be open on Saturdays and Sundays of the statewide waterfowl season for the drawn permit holders." (in the app: words on the refuge record (no unit outline))
- [Overflow brochure overflow-hunt] p. 2, Youth Only Waterfowl Unit, all: "The Youth Only Waterfowl Unit (marked with white “Waterfowl Youth Area signs) is closed to all entry from November 1 through February 15, with the exception of drawn permit holders." (in the app: words on the refuge record (no unit outline))
- [Overflow brochure overflow-hunt] p. 2, Youth Only Waterfowl Unit, waterfowl: "Only permitted youth hunters 15 years old and/or younger are allowed to hunt in the Youth Only Waterfowl Unit." (in the app: words on the refuge record (no unit outline))
- [Overflow brochure overflow-hunt] p. 3, refuge, all: "Areas posted with “No Hunting Zone” signs are closed to all hunting." (n/a: an unnamed or sign-posted area with no layer)
- [Overflow brochure overflow-hunt] p. 3, within 150 feet of roads, trails and pipelines open to motor vehicle use, all: "Hunting within 150 feet of roads, trails and pipelines open to motor vehicle use (including ATV/UTV trails) is prohibited." (n/a: an unnamed or sign-posted area with no layer)
- [Overflow brochure overflow-hunt] p. 3, refuge, all (boats, waterfowl season): "All boats are prohibited on the refuge between the hours of 1:30 pm and 4 am during the waterfowl season to minimize disturbance." (n/a: entry, gate or equipment hours, not shooting hours)
- [Overflow brochure overflow-hunt] p. 3, refuge, duck, goose, coot: "State Duck Season (including the State Youth Hunts and Special Active Duty Military and Veteran Hunts)." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Overflow brochure overflow-hunt] p. 3, refuge, duck (September teal season): "September Teal Season Closed" (in the app: ar-nwr-shut-overflow, teal closed)
- [Overflow brochure overflow-hunt] p. 3, refuge, geese and coots: "Geese and Coots may be taken during state duck season when state seasons for these species are open." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Overflow brochure overflow-hunt] p. 3, refuge, duck, goose, coot: "Hunters may not enter the refuge until 4 am; with the exception of designated parking areas. Hunting ends at noon each day." (already right: ar-nwr-noon-duck, noon)
- [Overflow brochure overflow-hunt] p. 3, refuge, duck, goose, coot: "All duck hunting equipment (blinds, guns, decoys, ammunition, etc.) must be removed by 1 pm each day, either to a vehicle or off the refuge." (n/a: entry, gate or equipment hours, not shooting hours)
- [Overflow brochure overflow-hunt] p. 3, refuge, squirrel and rabbit: "Squirrel Legal method Sep. 1 - Jan. 31 State bag limit Dogs allowed December 1 through January 31." (in the app: ar-nwr-small-sep-jan)
- [Overflow brochure overflow-hunt] p. 3, refuge, woodcock: "Woodcock Legal method State Season State bag limit" (already right: state season)
- [Overflow brochure overflow-hunt] p. 3, refuge, quail: "Quail Legal method Nov. 1 - Jan. 31. State bag limit" (in the app: ar-nwr-quail-nov-jan)
- [Overflow brochure overflow-hunt] p. 3, refuge, raccoon and opossum: "Sunset Nov. 17- Jan. 31" (in the app: ar-nwr-night-nov17, from sunset Nov. 17)
- [Overflow brochure overflow-hunt] p. 3, refuge, deer (archery/crossbow): "Archery/ Sept 26 - Jan. 31" (in the app: ar-nwr-deer-sep26)
- [Overflow brochure overflow-hunt] p. 3, refuge, deer (alternative firearm, straight-walled cartridges prohibited): "State Season for Zone 12" (already right: inside the deer window; zone 12 dates not printed, words)
- [Overflow brochure overflow-hunt] p. 3, refuge, turkey (spring archery/crossbow): "Spring State Season" (already right: state season)
- [Overflow brochure overflow-hunt] p. 3, refuge, turkey (spring gun, special youth): "State Youth Hunt Weekend" (already right: state season)
- [Overflow brochure overflow-hunt] p. 3, refuge, beaver, nutria, coyote: "May be taken incidental to any daytime Refuge Hunt (without the use of dogs) with legal hunting equipment and ammunition allowed for that Hunt." (in the app: words)
- [Overflow brochure overflow-hunt] p. 3, refuge, feral hogs: "Deer Muzzleloader and Deer Archery Season" (in the app: words)
- [Overflow brochure overflow-hunt] p. 3, refuge, furbearer (trapping): "Sunrise Nov. 18 - Jan. 31" (n/a: trapping, not a hunting-hours rule)
- [Pond Creek brochure pond-creek-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Pond Creek brochure pond-creek-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Pond Creek brochure pond-creek-hunt] p. 2, areas posted No Hunting Zone and/or blue paint, all: "Areas posted with “No Hunting Zone” signs and/or blue paint are closed to all hunting." (n/a: an unnamed or sign-posted area with no layer)
- [Pond Creek brochure pond-creek-hunt] p. 2, areas posted Specialized Hunt Area, all: "Areas posted with “Specialized Hunt Area” signs are only open for mobility impaired hunts." (in the app: words on ar-nwr-deer-sep26 (Pond Creek))
- [Pond Creek brochure pond-creek-hunt] p. 2, within 150 feet of roads, trails and pipelines open to motor vehicle use, all: "Hunting within 150 feet of roads, trails and pipelines open to motor vehicle use (including ATV/UTV trails) is prohibited." (n/a: an unnamed or sign-posted area with no layer)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, duck, goose, coot: "State Duck and Teal Season (including the State Youth Hunts, Special Active Duty Military and Veteran Hunts)." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, duck, goose, coot: "Hunters may not enter the hunting area before 4 am. Hunters must remain at their vehicle until 4 am if accessing hunting area by foot or ATV/UTV. Hunting ends at noon each day." (already right: ar-nwr-noon-duck, noon)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, duck, goose, coot: "All duck hunting equipment (blinds, guns, decoys, etc.) must be removed by 1:00 pm each day, either to a designated camping area, vehicle or off the Refuge." (n/a: entry, gate or equipment hours, not shooting hours)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, duck (September teal season): "September teal season shooting hours are from sunrise until noon." (in the app: ar-nwr-noon-teal)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, geese and coots: "Geese and Coots can be taken during state duck season when state seasons for these species are open." (in the app: ar-nwr-noon-duck: geese only in the duck season)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, squirrel and rabbit: "Squirrel Legal method Sep. 1 - Jan. 31 State bag limit Dogs allowed November 8 through January 31. Closed during the Modern Gun Deer Hunt." (in the app: ar-nwr-pond-small, closed Nov. 14-15)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, squirrel and rabbit: "Closed during the Modern Gun Deer Hunt." (in the app: ar-nwr-pond-small, closed Nov. 14-15)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, raccoon and opossum: "Raccoon Legal method Sunset Nov. 17 - Jan. 31 State bag limit Use of dogs required during hours of darkness. Closed during the Modern Gun Deer Hunt." (in the app: ar-nwr-night-nov17, from sunset Nov. 17)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, raccoon and opossum: "Closed during the Modern Gun Deer Hunt." (already right: Nov. 14-15 fall before the Nov. 17 opening)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, deer (archery/crossbow): "Archery/Crossbow Sep. 26 - Jan. 31" (in the app: ar-nwr-deer-sep26)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, deer (youth modern gun): "Youth Modern Gun State Designated Season" (already right: state season (no quota, nothing closes))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, deer (special mobility impaired): "Special Mobility Nov. 14-15" (in the app: words on ar-nwr-deer-sep26 (Pond Creek))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, deer (alternative firearms, straight-walled cartridges prohibited): "Oct. 17-21" (in the app: words on ar-nwr-deer-sep26 (Pond Creek))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, deer (modern gun): "Modern Gun Nov. 14-15" (in the app: words on ar-nwr-deer-sep26 (Pond Creek))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, turkey (archery/crossbow): "Archery/Crossbow Spring State Season" (already right: state season (no quota, nothing closes))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, turkey (youth modern gun): "Youth Modern Gun Same as State Youth Season" (already right: state season (no quota, nothing closes))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, turkey (modern gun): "Modern Gun First two days of state season" (already right: state season (no quota, nothing closes))
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, beaver, nutria, coyote: "May be taken incidental to any daytime Refuge Hunt (without the use of dogs) with legal hunting equipment and ammunition allowed for that Hunt." (in the app: words on ar-nwr-feb-pond)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, feral hogs: "Muzzleloader and Modern Gun Deer Hunts, Archery Season." (already right: hogs within the deer seasons shown)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, furbearer (trapping): "Trapping Sunrise Nov. 18 - Jan. 31" (n/a: trapping, not a hunting-hours rule)
- [Pond Creek brochure pond-creek-hunt] p. 3, refuge, furbearer (trapping): "Closed during the Modern Gun Deer Hunt." (n/a: trapping, not a hunting-hours rule)
- [Wapanocca brochure wapanocca-hunt] p. 1, refuge, all: "Public Use Regulations 2026-2027" (n/a: edition line, checked: the 2026-27 brochure)
- [Wapanocca brochure wapanocca-hunt] p. 1, refuge, all: "June 2026" (n/a: edition line, checked: the 2026-27 brochure)
- [Wapanocca brochure wapanocca-hunt] p. 1, refuge, all: "Wapanocca National Wildlife Refuge visitors may enter the refuge no earlier than 4 am and must leave by one hour after sunset except for those engaged in raccoon/opossum hunting at night and possessing the appropriate equipment and required hunting license." (n/a: entry, gate or equipment hours, not shooting hours)
- [Wapanocca brochure wapanocca-hunt] p. 1, refuge, all: "Access into the refuge is through an automatically time-controlled gate that opens at 4 am and closes at 8 pm." (n/a: entry, gate or equipment hours, not shooting hours)
- [Wapanocca brochure wapanocca-hunt] p. 1, entire refuge, all (Quota Youth Gun Deer permit holders only): "The refuge is closed to ALL other entry and public use Nov. 7-8, Nov. 14-16, and Jan 2-3 during the Quota Youth Gun and Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 1, entire refuge, all (Quota Gun Deer permit holders only): "The refuge is closed to ALL other entry and public use Nov. 7-8, Nov. 14-16, and Jan 2-3 during the Quota Youth Gun and Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 1, entire refuge, all (Quota Youth Gun Deer permit holders only): "The refuge is closed to ALL other entry and public use Nov. 7-8, Nov. 14-16, and Jan 2-3 during the Quota Youth Gun and Quota Gun Deer Hunts." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 1, portions of the refuge closed as waterfowl sanctuary (see map), all: "Portions of the refuge are closed as waterfowl sanctuary (see map) and are closed to ALL entry and public use, including hunting and fishing, from Dec. 1 through Feb. 29 annually." (in the app: ar-nwr-sanct-wap; "Feb. 29" read as Feb. 28)
- [Wapanocca brochure wapanocca-hunt] p. 2, refuge, all (nighttime use): "Nighttime use of the refuge is limited to raccoon/opossum hunting and the appropriate gear and require hunting license must be possessed." (n/a: entry, gate or equipment hours, not shooting hours)
- [Wapanocca brochure wapanocca-hunt] p. 3, Round Pond and Pigmon Units (St. Francis County), migratory birds: "Round Pond and Pigmon Units (St. Francis County): CLOSED TO ALL MIGRATORY BIRD HUNTING." (in the app: words on the closed record)
- [Wapanocca brochure wapanocca-hunt] p. 3, Round Pond and Pigmon Units (St. Francis County), small game and deer: "Both Units are open to small game and deer hunting according to Wapanocca NWR hunting seasons, general hunting regulations, and other regulations governing public use activities." (already right: same rules on the whole outline)
- [Wapanocca brochure wapanocca-hunt] p. 3, entire refuge, trapping: "Prohibited Hunting Activities Include: • Trapping." (in the app: words on the closed record)
- [Wapanocca brochure wapanocca-hunt] p. 3, refuge, all (general rule): "Hunting from mowed or graveled roads." (n/a: an unnamed or sign-posted area with no layer)
- [Wapanocca brochure wapanocca-hunt] p. 3, entire refuge, migratory birds: "Migratory Birds: Wapanocca National Wildlife Refuge is CLOSED to all migratory bird hunting." (already right: ar-nwr-shut-mig)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, squirrel: "Squirrel: Sep. 1 - Feb. 28.* (Note: Includes Round Pond and Pigmon Units.) Dogs are permitted." (in the app: ar-nwr-small-sep-feb)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, rabbit: "Rabbit: State season.* (Note: Includes Round Pond and Pigmon Units.) Dogs are permitted." (already right: same rules on the whole outline)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, raccoon: "Raccoon: Sep. 1 - Mar. 31. * (Note: Includes Round Pond and Pigmon Units.) Dogs are required for hunting of raccoons at night." (in the app: ar-nwr-night-sep-mar)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, opossum: "Opossum: Sep. 1 - Feb. 28. * (Note: Includes Round Pond and Pigmon Units.) Dogs are required for hunting of opossums at night." (in the app: ar-nwr-night-sep-mar)
- [Wapanocca brochure wapanocca-hunt] p. 3, refuge, beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, mink: "Furbearer: Beaver, muskrat, nutria, coyote, striped skunk, fox, bobcat, river otter, and mink may be taken incidental to any refuge hunt by the use of the device appropriate for that hunt and according to any applicable state seasons and regulations." (in the app: words)
- [Wapanocca brochure wapanocca-hunt] p. 3, refuge, feral hogs: "feral hogs may only be taken on the refuge during the Quota Gun Deer and Quota Youth Gun Deer Hunts and by archery deer hunters." (in the app: words)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, deer (archery/crossbow): "(Note: Includes Round Pond and Pigmon Units.) State season.* Either sex.Three deer limit." (in the app: ar-nwr-deer-state)
- [Wapanocca brochure wapanocca-hunt] p. 3, refuge, deer (early buck archery): "Early Buck (Archery) State regulations apply, August 29-31." (in the app: ar-nwr-deer-state)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, deer (youth quota gun): "(Note: Includes Round Pond and Pigmon Units.) Nov. 7- 8 and Jan. 2 -3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 3, includes Round Pond and Pigmon Units, deer (youth quota gun): "(Note: Includes Round Pond and Pigmon Units.) Nov. 7- 8 and Jan. 2 -3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 4, includes Round Pond and Pigmon Units, deer (quota gun): "(Note: Includes Round Pond and Pigmon Units.) Nov. 14-16.* NEW." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 4, entire refuge including Round Pond and Pigmon Units, all (Youth Quota Gun Deer permit holders only): "* NOTE: The refuge (including Round Pond and Pigmon Units) is CLOSED to all other entry and public use during Youth Quota Gun Deer Hunt and Quota Gun Deer Hunts Nov. 7- 8, Nov. 14- 16, and Jan. 2 -3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 4, entire refuge including Round Pond and Pigmon Units, all (Quota Gun Deer permit holders only): "* NOTE: The refuge (including Round Pond and Pigmon Units) is CLOSED to all other entry and public use during Youth Quota Gun Deer Hunt and Quota Gun Deer Hunts Nov. 7- 8, Nov. 14- 16, and Jan. 2 -3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 4, entire refuge including Round Pond and Pigmon Units, all (Youth Quota Gun Deer permit holders only): "* NOTE: The refuge (including Round Pond and Pigmon Units) is CLOSED to all other entry and public use during Youth Quota Gun Deer Hunt and Quota Gun Deer Hunts Nov. 7- 8, Nov. 14- 16, and Jan. 2 -3." (in the app: ar-nwr-quota-blwap, ar-nwr-quotadeer-blwap)
- [Wapanocca brochure wapanocca-hunt] p. 5, Sanctuary (map legend), all: "Closed to Public Dec 1 - Feb 29" (in the app: ar-nwr-sanct-wap; "Feb. 29" read as Feb. 28)

- [AGFC] SoS filing AR/live/AR03-002.01.26-010F-26130.pdf: "Close Hot Springs State Forest WMA to waterfowl hunting due to limited hunting opportunities" (in the app: ar-wma-shut-wf)
- [AGFC] same filing: "All hunting will be closed on Big Creek WMA, Cattail Marsh WMA, Smoke Hole Natural Area WMA and Wittsburg Natural Area WMA due to lack of legal public access." (in the app: ar-wma-shut-all on each)
- [WG] p. 46 Cedar Creek, p. 51 Maumelle River, p. 53 Rick Evans Grandview Prairie: "Closed to waterfowl hunting." [Code] 24.01 exc. E: "All migratory waterfowl hunting is closed on Maumelle River WMA." (in the app: ar-wma-shut-wf, waterfowl, teal and light goose order)
- [CFR] 50 CFR 32.23(d)(1)(v), Dale Bumpers White River: "We prohibit goose hunting outside the State duck season." (in the app: ar-nwr-noon-duck windows, ar-nwr-shut-dbwr light goose order)
- [HG] p. 38: "It is illegal to trap or hunt feral hogs, including pursuit with dogs, on WMAs" (in the app: words on the deer rule)
- [HG] p. 29 turkey zones: Felsenthal lies in zone 2 (Apr. 12-May 2), so "First three days of State season" = Apr. 12-14, CALCULATED, not published (ruling B14); shown as a tell labelled calculated

## Checker fixes 2026-12-08

An independent checker read the refuge-brochure pass (ducktyping 7aec934) and found the lines below. Each was confirmed on its page before the data changed (brochures in shooting-hours-sources/AR/dl-20261208, 50 CFR 32.23 as saved 2026-12-03).

- **Turkey weapon limits.** The lines marked "already right" for Overflow p. 3 (turkey spring archery/crossbow "Spring State Season"; spring gun special youth "State Youth Hunt Weekend", special permit), Pond Creek p. 3 (archery/crossbow "Spring State Season"; youth modern gun "Same as State Youth Season"; modern gun "First two days of state season", no quota permit) and Holla Bend p. 2 ("Turkey (Spring Archery/Crossbow)* State season"; "Turkey (Gun Youth)** Quota hunt only") were not right: the refuges open archery all season and the gun only in those hunts. Now words on each refuge's line (ar-nwr-turkey-weapons) and in the turkey rule's site text. Pond Creek lies in turkey zone 1 (AGFC layer, Sevier County), regular season Apr. 19-May 9, so "first two days" is Apr. 19-20: CALCULATED from the brochure's wording (ruling B14), labelled. Holla Bend's youth quota dates are not printed.
- **Rails, gallinules and snipe split from woodcock (B13).** 50 CFR 32.23(d)(1), (e)(1) and (g)(1) open woodcock only at Dale Bumpers White River (North Unit, from Dec. 1; brochure p. 4), Felsenthal (brochure p. 4) and Overflow (brochure p. 3). The rule `woodcock` now carries woodcock only (Nov. 7-Dec. 21); the new rule `railsnipe` (same kind and hours) carries rails, sora, gallinules and snipe (Sept. 1-Feb. 15 between them). The three refuges show `railsnipe` closed (ar-nwr-shut-railsnipe). Every other site rule that named woodcock names both. The "already right" lines for woodcock at those three refuges stay right for woodcock; Bald Knob and Cache River open rails, gallinules and snipe in the state seasons (their p. 3 lines, still right).
- **Bear under deer, Dale Bumpers White River (brochure p. 4: "Bear season closed on all refuge lands including cooperatively managed tracts").** Not split from the deer rule: a bear rule would also need the roughly one hundred WMA "CLOSED:" lines that name bear (many by weapon). The refuge line says it in bold. The line marked "already right: no bear, in words" stands.
- **Opossum in March, alligator.** Bald Knob p. 4, Big Lake p. 3 and Wapanocca p. 3 end opossum Feb. 28 (Big Lake prints "Feb. 29", read as Feb. 28) while raccoon runs to Mar. 31; Cache River (p. 3) runs both to Mar. 31. The no-hours rule cannot close one member of its group, so the refuge lines say it in bold. The four brochures list no alligator; the state's alligator days (Sept. 18-21, 25-28) fall inside the Sept. 1-Mar. 31 record, and the lines say in bold that alligator is closed there.
- **Felsenthal furbearers.** Brochure p. 5 and 32.23(e)(1)(xi), (e)(2)(ii): only beaver, nutria and coyote, incidental to another daytime refuge hunt, without dogs. Now shown open Sept. 1-Jan. 31 (the refuge's squirrel and rabbit season, with deer, quail and ducks inside it) and closed Feb. 1-Aug. 31 and in April (the spring turkey hunt also counts as a refuge hunt; not shown, the stricter reading, S1). The words name the three species and say no fox, mink, muskrat, otter, bobcat or skunk.
- **Kansas Lake Area.** 32.23(d)(3)(xi): "We close the Kansas Lake Area to all entry on December 1 and reopen it on March 1" (the brochure map: "Closed to All Entry December 1-February 28"). The words said "Dec. 1-Mar. 1"; now Dec. 1-Feb. 28, reopens Mar. 1, and the small game, furbearer and woodcock records say it too.
- AR.py's header no longer names ar-nwr-noon-wt (replaced by ar-nwr-noon-duck and ar-nwr-noon-teal) or says the quota dates are not on disk (the refuge brochures dated them).

## Owner decisions applied 2026-12-09

**AR21: bear and elk split out of the deer pick (B13).** New rule ids `bear` and `elk`, kind `deer`, listed after `deer`; hours 30 minutes before sunrise to 30 minutes after sunset (HG p. 46: no hours line for either). The deer rule is now "Deer / feral hogs". This settles the 2026-12-08 line "Bear under deer, Dale Bumpers White River ... Not split": it is split.

- **Bear season: none claimed.** The bear zones (HG pp. 27-28; Code E1.03) follow roads, there is no AGFC layer for them (the AGFC map service has only turkey and flood-prone zone layers), so the page cannot place a hunter in a zone. The dates are in the rule's note: archery Sept. 9-Nov. 30 and alternative firearms Oct. 17-25 (zones 1, 2); modern gun Nov. 14-30 (zones 1, 2) and Dec. 19-25 (zones 3, 4, 5, 5A); youth modern gun Nov. 7-8 (zones 1, 2); zones 6 and 7 closed; each zone closes the day its quota is reached. The Nov. 7-8 youth bear day is told (the sentence names zones 1 and 2).
- **Elk: season by county.** The Core Elk Management Zone is five whole counties (Boone, Carroll, Madison, Newton, Searcy; HG p. 23): permit hunts Oct. 5-9 and Oct. 26-30, youth Oct. 3-4 and Oct. 24-25 (told, permit required). Season shown Oct. 3-9 and Oct. 24-30 in those counties only. Elk found outside the core zone may be taken without a permit during deer season; no season is claimed outside the five counties (the deer dates are by weapon and zone). The Special Dates Summary prints the private-land youth hunt as "Oct. 3-4 and Oct. 26-30", the Hunting Guidebook as Oct. 3-4 and Oct. 24-25; the guidebook is shown (Oct. 26-30 is an adult day either way).
- **Site rules that named `deer`, read one by one.** Whole closures now speak to bear and elk too: Electric Island, Big Creek, Cattail Marsh, Smoke Hole, Wittsburg (`ar-wma-shut-all`); the five lakes (`ar-wma-lake`); Brewer Lake/Cypress Creek ("deer, bear, turkey and alligator", p. 69; elk follows deer there); the six refuge sanctuary records; the six refuge quota-hunt closures; the Bald Knob core area. Deer-only records stay deer-only (the refuge deer windows, the quota deer tells, Choctaw West's deer permit hunts), so an open deer window never opens bear.
- **Refuges.** No refuge opens elk (50 CFR 32.23 and the nine brochures name none). Bear: only Holla Bend's paragraph names it ("We allow the take of black bear and feral hog incidental to refuge deer hunts subject to applicable State seasons", 32.23(f)(3)(iv); brochure p. 2). Closed all year on their own records, bear and elk: Dale Bumpers White River ("Bear season closed on all refuge lands including cooperatively managed tracts", brochure p. 4), Felsenthal (stricter reading kept, owner AR23), Overflow, Pond Creek, Big Lake, Wapanocca. Holla Bend rides the same record (`ar-nwr-shut-mig`), so its incidental bear is shown closed (S1; its own line names the incidental bear). Bald Knob and Cache River open no bear either, but no all-year record covers only them (see below); they carry the words.
- **Harris Brake.** The duck-season exemption names "deer archery", not bear archery (HG p. 82; bear archery Sept. 9-Nov. 30 is printed there), so bear keeps the duck hunters' days and hours Nov. 21-Jan. 31 (`ar-harris-other`). The stricter reading.
- **Bold "bear closed" words removed** from the Dale Bumpers deer line and the Felsenthal, Overflow and Pond Creek deer line ("No bear or elk"), where the new records carry the closure; kept on Bald Knob and Cache River (deer-state line), where the data does not yet.

**WMA "CLOSED:" lines, how bear was decided (135 lines in CLOSED_LINES, HG pp. 66-107).** The land file has one site record per line (`ar-wma-words`, 137 areas) and no per-area bear record, so every line is carried as words on bear (`ar-wma-words` now speaks to bear, not elk): the area's own line is quoted when the hunter stands on it. No area is shown closed to bear from its line yet. The decision per group, for the land record that is still to be written:
- Bear closed whole (all weapons), 40 lines: Bayou Des Arc, Benson Creek, Big Lake, Blevins, Brewer Lake/Cypress Creek (already shut), Brushy Creek, Buck Island, Cypress Bayou, Dave Donaldson Black River, Departee Creek, Earl Buss Bayou DeView, Ethel, Frierson, Frog Bayou, George H. Dunklin Jr. Bayou Meto, Gum Flats, Henry Gray Hurricane Lake, Holland Bottoms, Lee County, Little River, Mike Freeze Wattensaw, Pine City, Prairie Bayou, Railroad Prairie, Rex Hancock Black Swamp, Rick Evans Grandview Prairie, Ring Slough, Robert L. Hankins Mud Creek, Roth Prairie, St. Francis National Forest, St. Francis Sunken Lands, Sheffield Nelson Dagmar, Shirey Bay Rainey Brake, Stateline Sand Ponds, Steve N. Wilson Raft Creek Bottoms, U of A Pine Tree, Village Creek, W. E. Brewer Scatter Creek, Whitehall, and Choctaw Island West Unit.
- "Bear firearms" (modern gun and alternative firearms closed, bear archery open on the area's own dates), 43 lines: Beryl Anthony Lower Ouachita, Casey Jones, Cedar Creek, Cherokee Prairie, Cove Creek, Crossett Experimental Forest, Cut-Off Creek, Falcon Bottoms, Garrett Hollow, Goats Beard Bluff, Greers Ferry Lake, H. E. Flanagan Prairie, Hall Creek Barrens, Harris Brake, Hell Creek, Hope Upland, Hot Springs State Forest (permit youth hunt available), Iron Mountain, Jones Point, Kingsland Prairie, Lake Overcup, Little Bayou, Longview Saline, Maumelle River, Moro Big Pine, Nacatoch Ravines, Ozan, Palmetto Flats, Pat Fitts Oakwood, Poison Springs, Provo, Sandhills, Seven Devils, Spring Bank, Sulphur River, Sweden Creek, Terre Noire, Trusten Holder (both entries), Two Bayou Creek, Warren Prairie, White Cliffs, and Choctaw Island East Unit.
- By weapon: Bell Slough and Stone Prairie (bear modern gun, youth hunt available), Alum Fork (bear modern gun and alternative firearms), J. Perry Mikles Lick Creek (bear alternative firearms).
- Line silent on bear, 48 lines (alligator only, or alligator with quail, turkey or trapping; "furbearer" on Buffalo National River is not bear): bear is left to the WMA's own bear listing (its printed "Bear Archery / Alternative Firearms / Modern Gun" dates). Left open on the page; the words show the line.

**NOT DONE, needs the land file (the contract of this pass leaves land alone).** (1) A bear-and-elk closed record per area from the table above: new site rule ids in `AR.py` (for example `ar-wma-shut-bear` for the 40 whole-closed lines, and a separate weapon-limited record, shown as words, for the "bear firearms" lines), each with `rules: ['bear']`, `huntDays: []`. (2) An all-year bear and elk closed record for Bald Knob and Cache River only (`ar-nwr-shut-bear`); today they get words, and Bald Knob's core area. (3) Choctaw Island West Unit: the whole unit is closed to bear; its deer record opens days for the permit hunts, so a bear record of its own is needed.

**FOR A PERSON TO DECIDE.** (a) Holla Bend bear: shown closed all year (S1) though the refuge opens it incidental to deer hunts under the state season; the bear zone of the refuge decides the dates. (b) Bear zones from the Code's road description (E1.03, "As of July 1, 2025") by B7, so a bear season can be placed by zone; and whether the Code's wording still holds for 2026-27. (c) Elk outside the core zone, taken during deer season: no season is claimed; say if the deer archery span Sept. 26-Feb. 28 should be claimed for elk statewide.

### Owner decisions applied 2026-12-09 (second pass: the bear and elk land records)

Decided by S1 (stricter reading) and B12 (refuges closed to what they do not open); no owner question. The first pass split bear and elk from deer and stopped because land was out of scope. This pass writes the land records and settles the "NOT DONE" and "FOR A PERSON TO DECIDE" lines above.

- **Looser-than-before check.** Before the split bear rode the deer pick, so it showed shut wherever deer did. Compared record by record (the HEAD entry against the split entry) and then by engine over every day of the regulation year on 16 areas (4558 area-days where deer is shut): the only places where bear would have shown open on a day it showed shut before were Bald Knob and Cache River refuges (their deer record shut them outside the deer windows, bear spoke to nothing) and the Choctaw Island West Unit (shut outside its permit days). Every other refuge and WMA was already shut by a record that now names bear (Dale Bumpers, Felsenthal, Overflow, Pond Creek, Big Lake, Holla Bend, Wapanocca, Electric Island, Big Creek, Cattail Marsh, Smoke Hole, Wittsburg, Brewer Lake). A standing check now fails on any such day, for bear and for elk.
- **Bald Knob and Cache River (`ar-nwr-shut-bear`, bear and elk).** Shut all year on each refuge's own outline. 50 CFR 32.23(a) and (c) open deer, turkey and small game and name no bear or elk (only Holla Bend, (f)(3)(iv), names black bear, incidental to deer hunts). The deer lines keep their "No bear or elk" words.
- **WMAs whose own line lists bear with no weapon named (`ar-wma-shut-bear`, 39 areas).** Shut all year on each WMA's existing outline. The 2026-12-08 list of 40 held Brewer Lake/Cypress Creek (already shut whole by its own record) and the Choctaw Island West Unit (its own record, below), and left out Dr. Lester Sitzes III Bois D'Arc WMA, whose line on printed p. 76 reads "CLOSED: bear" (read on the page image). That is 41 whole-bear lines, 39 on this record.
- **Choctaw Island West Unit (`ar-choctaw-west-bear`).** Bear shut all year, the deer permit days included (the line on p. 78 lists "bear" with no permit hunt). Elk keeps the deer record's permit days (`ar-choctaw-west-deer` now names elk), as it did before the split: elk outside the core zone is taken only during deer season.
- **Weapon-limited lines ("bear firearms", "bear modern gun", "bear alternative firearms"): no new record.** The words-only record `ar-wma-words` already carries them on bear, quoting the area's line, and the grammar has nothing better: the page does not know the weapon or the bear zone, and archery or the other weapons stay open on the area's own dates. Lines silent on bear (alligator only) stay open, left to the area's own listing.
- **Holla Bend per-site text** (in the land file) said bear was open "only during refuge deer hunts" beside a closed line. It now says feral hogs only during refuge deer hunts, and that black bear is shown closed all year (incidental to deer hunts under the state bear season, bear zone unknown: the stricter reading).
- **Bear rule words** no longer say the page "cannot yet shut each one": the whole-bear lines and Bald Knob and Cache River are shut in data; the weapon lines are words.

**Still FOR A PERSON TO DECIDE.** (a) Holla Bend bear: shown closed all year (S1) though the refuge allows it incidental to deer hunts under the state season; opening it needs the bear zone. (b) Bear zones from the Code's road description (E1.03, B7), so a bear season could be placed by zone. (c) Elk outside the core zone: no season claimed.

# Tennessee: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page/section and a short quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, county lookups) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

All files are saved under `~/working/shooting-hours-sources/TN/` (filename -> URL). PDFs were read with `pdftotext` (raw and `-layout`).

- **[GUIDE]** `TWRA-TN-Hunting-Guide-2026-27.pdf` -> https://www.tn.gov/content/dam/tn/twra/documents/guide/TWRA-TN-Hunting-Guide.pdf . TWRA, *2026-2027 Tennessee Fishing, Hunting & Trapping Guide*. 124 pp, 51.1 MB; PDF Title "Tennessee Hunting Guide, Tennessee Wildlife Resources Agency (TWRA)"; created 2026-06-25, modified 2026-11-12 (server Last-Modified 2026-11-12). Cover: "2026 2027 ... What's New for Hunting Effective August 1, 2026 to July 31, 2027". Hosted on tn.gov itself and linked from https://www.tn.gov/twra/rules-and-regulations.html as "2026-2027 Tennessee Fishing, Hunting and Trapping Guide". **Printed page = PDF page − 2**; cited "p. 52 (PDF 54)". PDF p. 3: "This publication is not a legal document. It is a summary of Tennessee's fishing, hunting, and trapping regulations."
- **Tennessee Fish and Wildlife Commission (TFWC) proclamations** (the legal text for seasons and hours; see Legal hierarchy below), Secretary of State, all `https://publications.tnsosfiles.com/pub/proclamations/…`:
  - **[P26-06]** `procl-26-06-manner-means.pdf` -> …/04-17-26.pdf. Proclamation 26-06, *Manner and Means of Hunting, Taking, and Trapping Statewide and on WMAs and State Refuges*; adopted April 17, 2026, "to be effective the 30th day of May, 2026"; repeals 24-11. 10 pp.
  - **[P26-07]** `procl-26-07-federal-areas.pdf` -> …/04-18-26.pdf. *Hunting Seasons and Bag Limits on Select National Wildlife Refuges and Other Federal Areas*; effective 5/30/2026 (SOS index); repeals 25-11. 8 pp.
  - **[P26-08]** `procl-26-08-migratory.pdf` -> …/04-19-26.pdf. *Migratory Gamebird Hunting Seasons and Regulations*, "effective June 1, 2026"; repeals 25-04. 7 pp.
  - **[P26-09]** `procl-26-09-furbearer.pdf` -> …/04-20-26.pdf. *Statewide Furbearer Hunting and Trapping Seasons and Bag Limits*; effective May 30, 2026; repeals 24-17. 3 pp.
  - **[P26-10]** `procl-26-10-wma.pdf` -> …/04-21-26.pdf. *Wildlife Management Areas, Public Hunting Areas, and Refuges Hunting Seasons, Limits and Miscellaneous Regulations*; effective 5/30/2026 (SOS index; the signed blank on p. 68 is not filled in); repeals 25-09. 68 pp.
  - **[P26-11]** `procl-26-11-big-game.pdf` -> …/05-01-26.pdf. *Statewide Big Game Hunting Seasons and Bag Limit*; "to be effective the 31st day of May, 2026"; repeals 25-10. 15 pp.
  - **[P22-06]** `procl-22-06-small-game.pdf` -> …/06-21-22.pdf. *Statewide Small Game Hunting Seasons and Bag Limits*, "effective August 1, 2022". Still current: no later small-game proclamation appears in the SOS index (pages 1-2 read, 2026 back to 2020). **DISPUTED: see 11.7**
  - **[P23-07]** `procl-23-07-nonprotected.pdf` -> …/05-18-23.pdf. *Statewide Nonprotected Wildlife and Species Deemed Destructive* (wild hogs).
- **[SOSIDX]** `sos-wildlife-proclamations-index.html`, `…-p2.html` -> https://tnsos.org/rules/WildlifeProclamations.php (and `?sort=EffectiveDate&direction=&page=2`). Lists ID, title, effective date per proclamation.
- **[R14]** `rule-1660-01-14.20261019.pdf` -> https://publications.tnsosfiles.com/rules/1660/1660-01/1660-01-14.20261019.pdf . TWRA rule chapter 1660-01-14 (refuges, WMAs), version dated 2026-10-19 in the SOS index https://publications.tnsosfiles.com/rules/1660/1660.htm .
- **[WEB]** TWRA pages: `twra-rules-and-regulations.html` -> https://www.tn.gov/twra/rules-and-regulations.html ; `twra-hunting-guide-page.html` -> https://www.tn.gov/twra/hunting/hunting-guide.html ; `twra-general-hunting-regulations-page.html` -> https://www.tn.gov/twra/guide/hunting-regulations.html ; `twra-migratory-birds-page.html` -> https://www.tn.gov/twra/hunting/migratory-birds.html ; `twra-seasons-summary-page.html` -> https://www.tn.gov/twra/hunting/tennessee-hunting-seasons-summary.html ; `twra-news-2026-04-17-seasons-set.html` -> https://www.tn.gov/twra/news/2026/4/17/fish-and-wildlife-commission-set-2026-27-hunting-and-trapping-seasons-at-april-meeting.html (all opened 2026-12-06).
- **[CFR49]** `ecfr-49-71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 (point-in-time 2026-12-03).
- **[CFR50]** `ecfr-50-32.61.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.61 (Tennessee refuges; history line "[84 FR 47675, Sept. 10, 2019, as amended at 85 FR 54139, Aug. 31, 2020]").
- **[GIS]** `gis-twra-hunting-allowed-layer.json`, `gis-twra-hunting-allowed-query.json` -> https://services3.arcgis.com/PWXNAH2YKmZY7lBq/arcgis/rest/services/Hunting_Allowed/FeatureServer/0 ; `gis-tnmap-twra-lands-layer.json`, `gis-tnmap-twra-lands-query.json` -> https://tnmap.tn.gov/arcgis/rest/services/ENVIRONMENTAL/TWRA/MapServer/3 ; `gis-fws-interest-tn-refuges-query.json` -> https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 .

**Legal hierarchy.** **VERIFIED:** seasons and hours are set by Commission proclamation, not by the codified rules. [SOSIDX]: "Wildlife Proclamations contain seasons, creel, size and bag limits, and areas open to hunting and/or fishing. They also establish wildlife and/or public hunting areas and declare the manner and means of taking. Since Wildlife Proclamations are published in their entirety in the T.A.R., they are not published in the official compilation". Each proclamation cites "Tennessee Code Annotated, Sections 70-4-107 and 70-5-108". The [GUIDE] is a summary ("not a legal document", PDF 3) and points back: "TO REVIEW THE FULL PROCLAMATION, VISIT WWW.TN.GOV/TWRA/RULES-AND-REGULATIONS.HTML" (p. 48, PDF 50). Where they differ, the proclamation is the legal text.

**Not opened:** the Tennessee Code (TCA Title 70). The official free TCA is LexisNexis's JavaScript viewer (http://www.lexisnexis.com/hottopics/tncode/ redirects to advance.lexis.com, which serves a 3.7 kB script shell to curl). Not a refusal, but not readable by fetch; see section 9.

---

## 1. How Tennessee turns the sun into legal time

**Short answer: plain offsets from "official sunrise" / "official sunset" (proclamations) or "legal sunrise" (guide). No table, no reference city, no zones, no correction, no definition of sunrise. Model: local sun at the hunter's spot. Confidence: high for the shape (nothing else is offered anywhere); the exact definition of "official sunrise" is undefined (open question 1).**

- **VERIFIED: the governing sentence.** [P26-06] Section IV.1 (Page 6 of 10): "For big game and small game species (except bullfrogs, raccoons, opossums, migratory birds, the chasing of foxes and rabbits, and coyote and bobcat during the night-time season) legal hunting hours are daylight hours only (30 minutes before official sunrise and until 30 minutes after official sunset). However, legal hunting hours for turkey ends at official sunset."
- **VERIFIED: migratory birds are carved out and follow the federal framework unless a proclamation restricts them.** [P26-06] IV.3: "Hunting of migratory birds is to comply with federal regulations for migratory birds, unless restricted by proclamation." [P26-08] Section V (Page 6 of 7): "For all migratory gamebird species hunting hours are the same as allowed in federal frameworks, which is 30 minutes before sunrise until sunset daily, except as follows".
- **VERIFIED: the guide words it differently.** [GUIDE] p. 52 (PDF 54) and p. 54 (PDF 56), "Legal Hunting Hours": "All big game and small game species (except bullfrogs, raccoons, opossums, the chasing of foxes and rabbits, and coyote and bobcat during the night-time season) are daylight hours only (30 minutes before legal sunrise to 30 minutes after legal sunset) except turkey and migratory birds which ends at official sunset. Exceptions for migratory birds include sandhill cranes, which begin at sunrise and end at 3 p.m., as well as the opening day of dove season, which opens at noon." The guide's blanket "migratory birds … ends at official sunset" conflicts with the proclamation for crow and the light goose order (section 3).
- **VERIFIED (absence): no table, reference city or definition.** Searched all 124 pp of [GUIDE] for "table", "naval", "usno", "sunrise" and "sunset": the only sun references are the offsets above and fishing-hour clauses ("30 minutes before official sunrise", e.g. p. 32 (PDF 34)). Searched [P26-06], [P26-08], [P26-09], [P26-10], [P26-11], [P22-06] and [R14] for "official sun" and "defin": "official sunrise" appears (4×, 2×, 1× in 26-06/26-08/26-10) but is never defined; the only definitions are of devices, traps, furbearers and veterans. **DISPUTED: see 11.1**
- **UNVERIFIED (inference): "official sunrise" = standard sunrise at the hunter's location** (USNO/NOAA convention). Nothing names a place, so local sun is the only workable reading; same situation as KY/IN/SD.

## 2. Time zones

- **VERIFIED: legal boundary.** [CFR49] §71.5(d) "Tennessee": "From the junction of the west line of McCreary County, Ky., with the Kentucky-Tennessee boundary westerly along that boundary to the west line of Scott County, Tenn.; thence southerly along the west line of Scott County, the north and west lines of Morgan County, and the north line of Roane County to the north line of Rhea County; thence northwesterly along the north line of Rhea County; and thence southwesterly along the west lines of Rhea and Hamilton Counties to the Tennessee-Georgia boundary." §71.5(h): "All municipalities located upon the zone boundary line described in this section are in the central standard time zone."
- **Derived, UNVERIFIED (from the §71.5(d) text; the CFR names lines, not a list) — the 30 Eastern counties:** Anderson, Blount, Bradley, Campbell, Carter, Claiborne, Cocke, Grainger, Greene, Hamblen, Hamilton, Hancock, Hawkins, Jefferson, Johnson, Knox, Loudon, McMinn, Meigs, Monroe, Morgan, Polk, Rhea, Roane, Scott, Sevier, Sullivan, Unicoi, Union, Washington. The other 65 are Central (majority zone), including the line-side counties Pickett, Fentress, Cumberland, Bledsoe, Sequatchie and Marion.
- **VERIFIED: no county is divided** — the §71.5(d) line runs only along county lines and the state line.
- **VERIFIED: rules that name their clock.** [P26-08] V: dove opener "begins at 12:00 noon local time"; sandhill crane "Sunrise until 3:00 p.m. local time". Many West Tennessee WMA waterfowl closes say "3:00 p.m. (CST)" ([P26-10], e.g. Reelfoot p. 54), all on Central land. [P26-10] Oak Ridge (p. 46): "All listed times are Eastern Daylight Savings Time or Eastern Standard Time." [P26-07] Hatchie/Chickasaw/Lower Hatchie NWRs: "until 12:00 P.M. (noon) CST". Bridgestone-Firestone WMA: non-hunting use closed "during spring turkey season until 12 p.m. CDT" ([P26-10] p. 10). No property was found that is legally pinned to a zone other than its geographic one (searched [P26-10] for "CST", "CDT", "Eastern", "Central", "time zone").
- **VERIFIED (implied by official text): Tennessee observes DST** — Oak Ridge's "Eastern Daylight Savings Time or Eastern Standard Time" and Bridgestone's "12 p.m. CDT". The state DST statute was not opened (UNVERIFIED citation).
- **Derived: the "(CST)" labels never collide with DST in their stated windows** — the late duck season (Nov. 28, 2026 – Jan. 31, 2027) and goose season to Feb. 14, 2027 lie between DST end (Nov. 1, 2026) and DST start (Mar. 14, 2027). Exception risk: Reelfoot's 3 p.m. (CST) clause is not limited to the late season (section 9, Q5).
- **Note:** the guide's p. 2 (PDF 4) office hours read "local time"; WMA quota drawings "6 p.m. local time" (p. 85, PDF 87) — local clock is the default reading.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, coots, mergansers, geese, brant (all segments, incl. September Canada goose) | 30 min before sunrise | sunset | **VERIFIED** [P26-08] V "30 minutes before sunrise until sunset daily"; [GUIDE] p. 52 |
| Wood duck & teal, Sept. 12-16, 2026 | **30 min before sunrise** | sunset | **VERIFIED** [P26-08] V lists no teal exception (only dove, crow, crane). No sunrise-only teal rule. |
| Youth waterfowl (Feb. 6, 13, 2027) and veterans/active-military days (Feb. 7, 14) | 30 min before sunrise | sunset | **VERIFIED** [P26-08] II (dates) + V; WMAs: [P26-10] §1.A.11 (p. 1) "legal hunting hours during the Youth Waterfowl Season comply with federal regulations for migratory birds (30) minutes before official sunrise to sunset), unless an exception is noted". |
| Light goose conservation season, Feb. 15 – Mar. 31, 2027 | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [P26-06] V.5 (p. 6) "Hunting is allowed from 30 minutes before official sunrise to 30 minutes after official sunset"; [P26-08] II (p. 4) "shooting 30 min before official sunrise, shooting until 30 min after official sunset"; [GUIDE] p. 56 (PDF 58) same. Guide's general text says migratory birds end at sunset, but its own goose page prints the 30-min extension: no real conflict. **DISPUTED: see 11.2** |
| Mourning / Eurasian collared dove | 30 min before sunrise; **Sept. 1, 2026 (opening day of phase 1): 12:00 noon local time** | sunset | **VERIFIED** [P26-08] V: "On the opening day of the first phase of the dove season begins at 12:00 noon local time." [GUIDE] p. 60 (PDF 62) "(Opens at noon on Sept. 1)". Phases 2 and 3 open at the normal time (no clause). |
| Woodcock, snipe, Virginia/sora rail, gallinule, moorhen | 30 min before sunrise | sunset | **VERIFIED** [P26-08] V (no exception) |
| Sandhill crane (quota permit) | **sunrise** | **3:00 p.m. local time** | **VERIFIED** [P26-08] V "Sunrise until 3:00 p.m. local time"; [GUIDE] p. 55 (PDF 57) "from sunrise until 3:00 p.m. local time". |
| Crow | 30 min before sunrise | **conflict: 30 min after sunset (proclamation) vs sunset (guide)** | **VERIFIED both.** [P26-08] V: "Crow 30 minutes before sunrise until 30 minutes after sunset." [GUIDE] p. 52 (PDF 54): "migratory birds which ends at official sunset" (crow is in the migratory table, p. 60). Proclamation is the legal text; owner ruling says recommend the stricter (sunset). Q3. |
| Falconry (migratory and small game) | no falconry-specific hours | | **VERIFIED absence**: [P26-08] III (raptor seasons) and [P22-06] III state seasons/bags only, no hours; [P26-06] IV.1 covers all big/small game regardless of method. So falconry follows the quarry's hours (interpretation). |
| Deer (all seasons, weapons), elk, bear | 30 min before sunrise | 30 min after sunset | **VERIFIED** [P26-06] IV.1 (big game). No deer/elk/bear-specific hours in [P26-11] (searched "sunrise", "sunset", "hours": only bear dog training "during daylight hours only", p. 9). |
| Turkey, spring and fall (all weapons) | 30 min before sunrise | **sunset** | **VERIFIED** [P26-06] IV.1 "legal hunting hours for turkey ends at official sunset"; [P26-11] IV.A.3 (p. 13) "Legal shooting hours for turkey are thirty (30) minutes before sunrise to sunset."; [GUIDE] p. 74 (PDF 76) "Thirty minutes before legal sunrise to legal sunset." No statewide noon close. |
| Squirrel, rabbit, quail, ruffed grouse, armadillo, groundhog | 30 min before sunrise | 30 min after sunset | **VERIFIED** [P26-06] IV.1 (small game; furbearers incl. groundhog are listed as small game in the device table, Section I). |
| Fox, mink, muskrat, otter, weasel, beaver, striped skunk, bobcat (daytime seasons) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [P26-06] IV.1 (only coyote/bobcat *during the night-time season* are excepted). "Chasing" foxes with hounds is any hour; shooting a fox at night is not allowed: IV.2 "No foxes or rabbits may be shot while chasing/training at night." |
| Coyote, outside the night season | 30 min before sunrise | 30 min after sunset | **VERIFIED** [P26-06] IV.1 (year-round season, [P26-09] I). |
| Coyote and bobcat **night-time season, private land only** (Jan. 16 – Mar. 14, 2027; June 5 – Aug. 8, 2027) | **30 min after sunset** | **30 min before sunrise** | **VERIFIED** [P26-09] I (p. 1): "Night-time hunting hours are 30 minutes after sunset to 30 minutes before sunrise." [GUIDE] p. 63 (PDF 65): "Legal Hours: 30 minutes after sunset to 30 minutes before sunrise. • Private land only … • Shotgun only, no single projectile." With the daytime rule this makes coyote legal around the clock on private land in those windows. |
| Raccoon, opossum | **no hours** (day or night) | | **VERIFIED** [P26-06] IV.2: "Hunting of bullfrogs, raccoons, opossums, the chasing of foxes and rabbits, and the trapping of furbearers is permitted day or night unless restricted by Proclamation." Private land year-round; public land "Sunset 3rd Friday in September" to "Sunrise March 15" ([P26-09] I). |
| Bullfrog | no hours | | **VERIFIED** [P26-06] IV.2 (out of scope for a gun-hours app). |
| Wild hog (landowner control) | 30 min before sunrise (daylight) | 30 min after sunset | **VERIFIED** [P23-07] III.A.1 "Any weapon and ammunition legal for taking big game and small game during daylight hours only"; night shooting only by Hog Control Exemption (III.C.2). "Daylight hours" read as IV.1's definition (interpretation). |

**Night methods, VERIFIED** ([P26-06] footnote 5 to Section I, and II.g): "Rifles or handguns with centerfire ammunition between 30 minutes after sunset and 30 minutes before sunrise" are prohibited, "except for shotguns during the night-time coyote and bobcat-only season". Night-vision/thermal "between sunset and sunrise" prohibited except shotguns in that season (II.d). **DISPUTED: see 11.3**

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: dove opener Sept. 1, 2026 starts at 12:00 noon local time** ([P26-08] V). Only the first day of phase 1.
- **VERIFIED: light goose conservation season (Feb. 15 – Mar. 31, 2027) closes 30 min after sunset** ([P26-06] V.5; [P26-08] II).
- **VERIFIED: crow phases 1 and 3 are Friday/Saturday/Sunday only.** [P26-08] III.2: "Crow may be hunted only on Fridays, Saturdays, and Sundays only during Phase 1 and Phase 3. There is no day of week restrictions during Phase 2 and Phase 4." [GUIDE] p. 60 footnote 3 "Hunting allowed on Friday, Saturday, and Sunday only" (Sept. 11 – Dec. 20, 2026 and June 11 – July 11, 2027).
- **VERIFIED: sandhill crane closed in the Southeast Crane Zone Jan. 15-17, 2027** ([P26-08] II "closed in the Southeast Crane Zone for the 3 days prior to the third Monday in January"; [GUIDE] p. 55 "from Jan. 15–17, 2027"). Zone = "That area of Tennessee south of Interstate 40 and east of State Highway 56" ([P26-08] I) — a highway-bounded polygon, not counties.
- **VERIFIED: coyote/bobcat night window** only Jan. 16 – Mar. 14 and June 5 – Aug. 8, 2027, private land. [WEB] seasons summary prints the edges as "Sunset Jan 16, 2027" … "Sunrise March 14, 2027" (i.e. the last night is Mar. 13-14; Q7).
- **VERIFIED (absence): no statewide Sunday/weekday closures, no noon or late opener for waterfowl/deer/turkey, no youth-day hour changes, no county-scoped hour changes.** Searched [P26-06], [P26-08], [P26-09], [P26-11], [P22-06] for "Sunday", "weekday", "holiday", "noon", "p.m.": only the crow weekend rule, the dove noon opener and the crane 3 p.m. close. Deer/turkey/bear zones and units change dates and bags, never hours.
- **VERIFIED: archery deer is closed during the October Young Sportsman hunt** ([P26-11] I.B.5 "Archery season is closed during the October Young Sportsman season") — a closed day, not an hours change.

## 5. 2026-27 season dates

All **VERIFIED** against [GUIDE] (page cited). "✓" = I checked the date against the proclamation formula and it matches (derived; the formula itself is VERIFIED in the cited proclamation). Thanksgiving 2026 = Nov. 26.

| Season | Dates | Source |
|---|---|---|
| Wood duck & teal | Sept. 12-16, 2026 ✓ (2nd Sat. of Sept., 5 days) | [GUIDE] p. 55; [P26-08] II |
| Ducks, coots, mergansers (statewide, one zone) | Nov. 28-29, 2026 and Dec. 5, 2026 – Jan. 31, 2027 ✓ | [GUIDE] p. 55; [P26-08] II |
| Canada goose, brant, light geese | Sept. 1-20; Oct. 10-22; Nov. 28-29; Dec. 5, 2026 – Feb. 14, 2027 ✓ | [GUIDE] p. 56 (PDF 58) |
| White-fronted goose | Nov. 28-29; Dec. 5, 2026 – Feb. 14, 2027 ✓ | same |
| Youth waterfowl / veterans days | Feb. 6, 13 / Feb. 7, 14, 2027 ✓ | [GUIDE] p. 55 |
| Light goose conservation season | Feb. 15 – Mar. 31, 2027 ✓ (45 days from day after Feb. 14) | [GUIDE] p. 56 |
| Dove | Sept. 1-28; Oct. 10 – Nov. 1; Dec. 8, 2026 – Jan. 15, 2027 ✓ | [GUIDE] p. 60 (PDF 62) |
| Woodcock | Nov. 14 – Dec. 6, 2026; Jan. 10-31, 2027 ✓ | same |
| Snipe | Nov. 14, 2026 – Feb. 28, 2027 ✓ | same |
| Rails, gallinule, moorhen | Sept. 1 – Nov. 9, 2026 ✓ | same |
| Crow | Sept. 1-7; Sept. 11 – Dec. 20, 2026 (F/Sa/Su); Jan. 1 – Feb. 28, 2027; June 11 – July 11, 2027 (F/Sa/Su) ✓ | same |
| Sandhill crane (quota) | Dec. 3, 2026 – Jan. 31, 2027 (SE zone closed Jan. 15-17) ✓ | [GUIDE] p. 55 |
| Deer, private-land archery (Aug.) | Aug. 28-30, 2026 ✓ | [GUIDE] p. 67 (PDF 69) |
| Deer archery | Sept. 26 – Oct. 30; Nov. 2-6, 2026 ✓ | same |
| Deer Young Sportsman (G/M/A) | Oct. 31 – Nov. 1, 2026; Jan. 9-10, 2027 ✓ | same |
| Deer muzzleloader/archery | Nov. 7-20, 2026 ✓ (straight-wall rifle, private land, Nov. 14-20) | same |
| Deer gun/muzzleloader/archery | Nov. 21, 2026 – Jan. 3, 2027 ✓ | same |
| Elk (quota, North Cumberland WMA + 5 counties) | Sept. 26 – Oct. 16, 2026 (over) | [GUIDE] p. 70 (PDF 72) |
| Bear | by zone, Sept. 26, 2026 – Jan. 3, 2027 (archery Sept. 26 – Oct. 23 all zones; dog/still hunts per table) | [GUIDE] p. 72 (PDF 74); not checked against [P26-11] formulas (UNVERIFIED match) |
| Fall turkey (shotgun/archery) | Oct. 17-30, 2026 ✓ (14 days before Oct. Young Sportsman); archery also with deer archery; closed in 11 counties | [GUIDE] p. 74; [P26-11] IV.D |
| **Spring turkey 2027** | **Young Sportsman Mar. 27-28; statewide Apr. 3 – May 16, 2027** ✓ ("Saturday prior to April 10 … closes 43 days thereafter (a Sunday)", [P26-11] IV.C.1) | [GUIDE] p. 74; [WEB] news release Apr. 17, 2026: "The season will start one week earlier in 2027 on April 3". **Published**, unlike most states. |
| Squirrel | Aug. 22, 2026 – Mar. 15, 2027; spring May 8 – June 13, 2027 ✓ | [GUIDE] p. 62 (PDF 64); [P22-06] I |
| Rabbit / quail / grouse | Nov. 7, 2026 – Feb. 28, 2027 / same / Oct. 10, 2026 – Feb. 28, 2027 ✓ (grouse closed west of I-65; quail on WMAs to Jan. 15) | same |
| Fox, mink, muskrat, otter, weasel; bobcat daytime | Nov. 20, 2026 – Feb. 28, 2027 ✓; bobcat private land also Sept. 26 – Nov. 19 | [GUIDE] p. 62; [P26-09] I |
| Coyote, groundhog, striped skunk, beaver, armadillo | year-round | same |
| Raccoon/opossum, public land | sunset Sept. 18, 2026 – sunrise Mar. 15, 2027 ✓; private land year-round | same |
| Coyote/bobcat night season | Jan. 16 – Mar. 14, 2027; June 5 – Aug. 8, 2027 ✓ | [GUIDE] p. 63; [P26-09] I |

**Federal frameworks caveat, VERIFIED wording:** [P26-08] p. 1: "Season dates and limits are not considered final until the final federal frameworks are published annually." The 2026-27 federal final frameworks were not opened (UNVERIFIED that nothing changed after the proclamation); [GUIDE] (modified 2026-11-12) agrees with every migratory formula.

## 6. Land with its own hours or closures

Legal text: [P26-10] (area entries cited by page "p. N of 68"). General WMA rules **VERIFIED**: [P26-10] §1.A.16 (p. 2) "The late duck season includes those hunting days that occur during the months of November, December, January, and February, and includes the Youth Waterfowl Hunting Season and the Veterans and Active Military Personnel Waterfowl Hunting Days"; §1.A.11 (p. 1) youth days keep federal hours "unless an exception is noted". [GUIDE] p. 55 (PDF 57): "WMAs with special closing times are open all day, each day of the Youth Waterfowl Season." Counties are from the [GIS] layers' `CONAME`/guide headers; clocks are derived from section 2.

### 6a. WMAs with a 3 p.m. waterfowl close (all Central, West/Middle TN unless noted)

Typical wording (Tigrett, p. 60): "Waterfowl hunting closes at 3:00 p.m. (CST) each day of the regular statewide waterfowl seasons, except the last day of duck seasons and remaining goose seasons when hunting closes at sunset." Each row **VERIFIED** from [P26-10] at the page given (quote fragments in the cell).

| Area | p. | Rule (short quote) | County | Clock |
|---|---|---|---|---|
| Beech River | 7 | late duck season "ceases at 3:00 p.m. (CST) each day except the last day of the season" | Henderson/Decatur | CT |
| Bogota | 9 | "All hunting shall cease at 3:00 p.m. (CST) each day, except the last day of each season and the remaining goose seasons"; late duck only Tue/Fri/Sat/Sun + first/last day | Dyer | CT |
| C. M. Gooch (Units A, E) | 12 | "closes at 3:00 p.m. on Units A and E" (last day of each segment and remaining goose: sunset) | Obion | CT |
| Camden Unit I | 12-13 | "shall close at 3:00 p.m. (CST) each day of the regular statewide waterfowl seasons" | Benton | CT |
| Camden Unit II | 13 | same, except sunset on "(a) Tuesdays and Thursdays, … (d) wheelchair-bound blind sites" | Benton | CT |
| Chickamauga (Candies Creek, Rogers Creek, Yellow Creek, Johnson Bottoms units) | 21 | waterfowl only Thu-Sun + opening/closing day; "Waterfowl hunting ends at 3:00 p.m. on Thursday and Friday." | Bradley/Hamilton/McMinn/Meigs/Rhea | **ET** |
| Horns Bluff Refuge (north unit) | 34 | Sat/Sun only; "All hunting shall cease at 3pm except the last day of the season" | Crockett/Gibson | CT |
| John Tully (and Fullen tracts) | 35 | "Hunting ends at 3:00 p.m. except the last day of the late waterfowl season(s) and youth/Veteran's season(s)" | Lauderdale | CT |
| Obion River, Maness Swamp Hunting Unit | 47 | "Waterfowl hunting closes at 3:00 p.m. except the last day … and youth/Veteran's seasons(s)" | Weakley/Gibson (guide header) | CT |
| Old Hickory Unit I | 48 | "shall cease at 3:00 p.m. (CST) during the late duck season"; also "Small game hunting is closed after 3:00 p.m. (CST) during the late duck season" | Sumner/Trousdale/Wilson | CT |
| Reelfoot | 54 | "Waterfowl hunting closed at 3:00 p.m. (CST), except for last day of each segment of the late duck and the remaining goose seasons" (not limited to the late season: Q5) | Lake/Obion | CT |
| South Fork Refuge | 56 | Sat/Sun only; "All hunting ceases at 3:00 p.m. (CST) each day, except the last day of the season" | Madison | CT |
| Thorny Cypress | 59 | "All waterfowl hunting shall cease at 3 p.m. (CST) each day, except the last day of each season and the remaining goose seasons" | Dyer (derived: [GIS] polygon centroid → Census county) | CT |
| Three Rivers, East Unit | 60 | "closes at 3:00 pm except the last day … and youth/veteran's seasons(s)" | Obion | CT |
| Tigrett | 60 | quoted above | Dyer | CT |
| West Sandy | 61 | same wording as Tigrett | Henry | CT |
| White Oak | 62 | "closes at 3:00 p.m. (CST) during the late duck season(s)" | Hardin | CT |
| Wolf River WMA Unit I / Unit II | 64 **DISPUTED: see 11.4** | Unit I: "closes at 3:00 p.m. (CST) each day during the late duck season(s), except the last day of each segment"; Unit II: "closes at 3:00 p.m. (CST) each day during the late duck season" (no last-day exception) | Fayette | CT |

Applied to 2026-27 (derived): 3 p.m. close on Nov. 28 and Dec. 5, 2026 – Jan. 30, 2027 (sunset on Nov. 29 and Jan. 31, the last days of the duck segments), sunset Feb. 1-14 ("remaining goose seasons") on the areas that say so; youth days Feb. 6, 13 to sunset (§1.A.11 and the guide). Veterans days Feb. 7, 14: Q4.

### 6b. Noon closes and other own-hours land

- **VERIFIED, state areas (all Eastern):**
  - Fort Loudoun WMA (p. 28; guide header Knox County, Fort Loudoun Reservoir TRM 638.5-649.5): waterfowl "open only on Monday, Wednesday, and Friday, one-half hour before sunrise until noon".
  - Lick Creek Bottoms WMA (p. 37; Greene): late waterfowl South Mohawk, Skinner, Foxgate units "open on Tuesday, Saturday and last day of the season only. Hunting closes at noon except for the last day that ends at sunset." Small game "closes at 4 p.m." (p. 37).
  - North Chickamauga Creek WMA (p. 42; Hamilton): waterfowl "Hunting ends at noon each day"; Varner wheelchair unit waterfowl and turkey Mon/Wed/Fri, "Turkey hunting ends at noon each day". (Guide p. 109 (PDF 111): "Waterfowl hunting ends at noon each day, including the youth waterfowl season.")
  - Oak Ridge WMA (p. 45-46; Anderson/Roane): September Canada goose (Labor Day + Sat/Sun) and wood duck/teal (Sat/Sun) "One-half hour before sunrise to noon"; quota turkey Apr. 3-4 and 10-11, 2027 "Hunting ends at noon daily". **DISPUTED: see 11.5**
  - Quota spring turkey "Hunting ends at noon": Chuck Swan (p. 22-23; Campbell/Union) and Yuchi Refuge (p. 66; Rhea).
  - Small game (except raccoon/opossum) "closes at 4 p.m.": Henderson Island Refuge (p. 31; Jefferson), Kyles Ford (p. 36; Hancock/Hawkins), Kyker Bottoms Refuge rabbit/quail Nov. 1-14 (p. 35; Blount), Lick Creek Bottoms (p. 37).
- **VERIFIED, federal (all Central):** [CFR50] §32.61(a)(1)(ii) Chickasaw NWR, (c)(1)(ii) Hatchie NWR, (e)(1)(ii) Lower Hatchie NWR: "We allow hunting for duck, goose, coot, and merganser from 1/2 hour before legal sunrise to 12 p.m. (noon)", boats/blinds out "by 1 p.m. each day". [P26-07] I-II: Hatchie waterfowl only on the Porter Tract, "hunting is only allowed until 12:00 pm (noon) CST"; Chickasaw/Lower Hatchie "Waterfowl hunting closes at 12:00 pm (noon) CST daily". Reelfoot/Lake Isom NWR raccoon: "Hunting hours are 7:00 P.M. until 12 A.M. (midnight) only" ([P26-07] V). Counties (derived from FWS polygons → Census): Chickasaw Lauderdale; Hatchie Haywood; Lower Hatchie Lauderdale/Tipton. [P26-07] Section I still prints 2025 hunt dates with 2026 dates in parentheses (stale drafting).
- **Summary of plain closures and access rules (not modelled):** WMA entry no earlier than 2 h before sunrise and out 1 h after sunset or "legal closing time" ([R14] 1660-01-14-.13(1)(a)); refuges closed Nov. 15 – end of Feb. unless noted ([P26-10] §1.A.14); many waterfowl areas hunt only on listed weekdays (AEDC/Woods Reservoir Wed/Thu/Sat/Sun, Big Sandy Wed/Thu/Sat/Sun/Mon, Cheatham Lake Wed/Thu/Sat/Sun, Bogota and Thorny Cypress Tue/Fri/Sat/Sun); small game closes the evening before big-game hunts on eight WMAs (§1.A.4); WMA dove fields open at noon Sept. 1 like the statewide rule, with extra noon-to-sunset days in September 2026 already past (Hiwassee Refuge Sept. 1, 12 youth, 17; youth hunts Sept. 5 at Big Sandy, Bogota, John Tully).

### 6c. GIS

- **VERIFIED, current:** TWRA `Hunting_Allowed` FeatureServer layer 0 (polygons, 224 features; owner `TWRA_GIS` per ArcGIS Online search; `dataLastEditDate` 2026-12-02). Fields `NAME`, `Name2` (unit), `Label`, `MANAGEMENT`, `REGION`, `Category`, `WMALink`, `ERegLink`. Present: every 6a area by name, and every 6b state area except Oak Ridge WMA; Camden, Gooch, Three Rivers, Obion River and Chickamauga are single or unit polygons but **Camden Unit I/II, Gooch Units A/E, Three Rivers East/West, Maness Swamp Hunting Unit, Old Hickory Unit I and the four Chickamauga waterfowl units are not all separable** (Chickamauga units are: `Name2` = "Johnson Bottom", "Rogers Creek", "Yellow Creek", "Candies Creek - Wetland Zone"). No attribute carries hours.
- **VERIFIED, older:** tnmap.tn.gov `ENVIRONMENTAL/TWRA/MapServer/3` "Lands" (228 polygons; fields `NAME`, `CONAME` (county), `REGION`, `Proc_Num`, `UPDATE_` mostly null or 2008-2010; description "Frequency of updates: Irregular"). Has Oak Ridge WMA (Anderson/Roane) and county names; lacks Thorny Cypress.
- **VERIFIED:** USFWS `FWSInterest_Simplified_Authoritative` layer 0 has Chickasaw (2), Hatchie (1), Lower Hatchie (3) and Reelfoot (2) polygons by `ORGNAME`; Hatchie's Porter Tract is not a separate feature.
- **Not found:** any polygon for the Southeast Crane Zone, the Lick Creek Bottoms / North Chickamauga sub-units, or "designated pools". A `WMA_Dove_Fields_Map_View` service exists on the same ArcGIS org but under a personal owner (UNVERIFIED as official). **DISPUTED: see 11.6**

## 7. Validity and publication timing

- **VERIFIED: the guide's own window is Aug. 1, 2026 – July 31, 2027** ([GUIDE] cover, PDF 1: "Effective August 1, 2026 to July 31, 2027"). This matches the app's REGS_2026 exactly.
- **VERIFIED: licences are not on a fixed year.** [GUIDE] p. 6 (PDF 8): "All annual licenses are valid for one (1) year from date of purchase, unless noted on the license." Migratory Bird Permit "Expires on June 30 of each year" (p. 10, PDF 12).
- **VERIFIED: proclamations are standing rules with formula dates, replaced each spring.** The 2026 set was adopted at the April 2026 meeting (news release Apr. 17, 2026: "The Tennessee Fish and Wildlife Commission set the state's 2026-27 hunting and trapping seasons at its two-day April meeting"; recommendations "previewed … at the TFWC's March meeting"), recorded April 30 / May 1, effective May 30 – June 1, 2026 ([SOSIDX]). Each repeals its predecessor. Spring 2027 turkey and summer 2027 coyote/crow dates therefore come from the 2026 proclamations and are already published.
- **VERIFIED: the guide is published once a year** ("The TN Fishing, Hunting, and Trapping Guide is published once a year", PDF 3); 2026-27 PDF created 2026-06-25 and revised 2026-11-12. **UNVERIFIED cadence** for 2027-28: by analogy, proclamations ~April-June 2027, guide ~late June 2027.
- **VERIFIED: rules can change mid-year** — 1660-01-14 is dated 2026-10-19 and 1660-01-33 2026-11-10 in the SOS rules index; neither touches hours as far as read (1660-01-33 not opened).

## 8. Official source list (pollable)

1. TFWC proclamations index (watch for new IDs each spring): https://tnsos.org/rules/WildlifeProclamations.php (PDF names change: `/pub/proclamations/MM-NN-YY.pdf`)
2. TWRA guides/rules landing page: https://www.tn.gov/twra/rules-and-regulations.html
3. Guide PDF (stable filename, replaced in place): https://www.tn.gov/content/dam/tn/twra/documents/guide/TWRA-TN-Hunting-Guide.pdf
4. Guide web version, general regulations: https://www.tn.gov/twra/guide/hunting-regulations.html ; guide landing page https://www.tn.gov/twra/hunting/hunting-guide.html
5. Season summary: https://www.tn.gov/twra/hunting/tennessee-hunting-seasons-summary.html ; migratory: https://www.tn.gov/twra/hunting/migratory-birds.html
6. TWRA rules (chapter 1660): https://publications.tnsosfiles.com/rules/1660/1660.htm
7. TWRA news (commission meetings): https://www.tn.gov/twra/news.html (not opened; individual releases live under /twra/news/YYYY/M/D/)
8. 49 CFR 71.5: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.5
9. 50 CFR 32.61 (Tennessee NWRs): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.61
10. GIS: https://services3.arcgis.com/PWXNAH2YKmZY7lBq/arcgis/rest/services/Hunting_Allowed/FeatureServer/0 ; https://tnmap.tn.gov/arcgis/rest/services/ENVIRONMENTAL/TWRA/MapServer/3 ; USFWS FWSInterest_Simplified_Authoritative/FeatureServer/0

## 9. Open questions / not verified

1. **"Official sunrise" is undefined** (no table, place or definition anywhere read). Recommend: local standard sunrise/sunset (−0.833°) at the hunter's position, as for KY/IN.
2. **TCA Title 70 not read** (LexisNexis viewer not fetchable). The statute may define "daylight hours" or hunting hours; the proclamations cite only their authority sections. Recommend a hand check of TCA 70-1-101 and 70-4-1xx before shipping; until then treat the proclamations as complete.
3. **Crow close: proclamation 30 min after sunset vs guide sunset.** Per standing ruling, show **sunset** and note the proclamation's later time.
4. **3 p.m. WMAs on veterans days (Feb. 7, 14).** §1.A.16 puts veterans days inside the "late duck season"; §1.A.11 exempts only youth days; John Tully, Maness Swamp and Three Rivers East exempt both. Those days also fall in the "remaining goose season" (Feb. 1-14) that several areas close at sunset. Recommend: 3 p.m. on veterans days where the area text does not exempt them (stricter), with a note.
5. **Reelfoot's 3 p.m. (CST)** is written for all waterfowl seasons, so it would reach teal (Sept. 12-16) and September geese, when "3:00 p.m. (CST)" = 4 p.m. CDT. Recommend: apply 3 p.m. on the local clock (stricter than reading CST literally) and only to the late season unless TWRA says otherwise; ask TWRA Region I.
6. **Wolf River Unit II** has no last-day sunset exception, unlike Unit I. Recommend taking it literally (3 p.m. every late-season day).
7. **Night season edges**: proclamation "3rd Saturday in January" to "2nd Sunday in March" vs web summary "Sunset Jan 16" / "Sunrise March 14". Recommend the web reading (last night Mar. 13-14), text only (night windows are not modelled).
8. **Guide vs proclamation for WMAs** was cross-checked only for the 6a/6b areas; a full reconciliation of ~150 WMA entries was not done.
9. **Federal 2026-27 frameworks** not opened; proclamation dates are "not considered final until the final federal frameworks are published".
10. **Bear dates** read from the guide only; not checked against [P26-11] formulas.
11. **DST statute** not opened (observance inferred from official CDT/EDT references).
12. **Southeast Crane Zone polygon** (south of I-40, east of Hwy 56) has no official layer found; it affects only the Jan. 15-17 closure.
13. **Hatchie NWR**: CFR says the whole refuge's waterfowl ends at noon; the state proclamation opens waterfowl only on the Porter Tract. No sub-polygon for Porter Tract.

No source refused automated fetch; nothing needs hand download.

## 10. Engine fit

Read `ducktyping/public/shooting-hours-states.js` lines 1-91 (header and helpers) and the KY and PA entries (lines 664-814), read-only.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz` omitted (CT, 65 counties), `tzCounties: { ET: [30 counties of section 2] }`; no `tzSplit` (no divided county). `regs: REGS_2026` matches the guide's Aug. 1 – July 31 window exactly.
- Waterfowl/teal/geese/dove/woodcock/snipe/rails: `SR(-30)`→`SS(0)`; dove `adjust: [{ on: D(2026,9,1), open: CLOCK(12), why }]` (noon local = hunter's own clock, the default reading of `CLOCK`).
- Light goose: `SR(-30)`→`SS(30)`, `season: [D(2027,2,15), D(2027,3,31)]`.
- Crane: `SR(0)`→`CLOCK(15)`, `season: [D(2026,12,3), D(2027,1,31)]` (3 p.m. local).
- Crow: `SR(-30)`→`SS(0)` (stricter, Q3) with season list and `adjust` `{ from, to, days: [1,2,3,4], closed: true }` for Sept. 11 – Dec. 20, 2026 and June 11 – July 11, 2027 (Fri-Sun only), as PA's crow.
- Deer/elk/bear and small game/furbearers/coyote (daytime): one `SR(-30)`→`SS(30)` rule each.
- Turkey: `SR(-30)`→`SS(0)`, seasons Oct. 17-30, 2026 and Mar. 27-28 + Apr. 3 – May 16, 2027 (published).
- Raccoon/opossum: `none: true` with note.
- WMA 3 p.m. and noon waterfowl closes, NWR noon closes, 4 p.m. small-game closes: `siteRules` with `own: true` text and windows (KY `ky-waterfowl` / `ky-refuge` pattern), polygons from `Hunting_Allowed` and the FWS layer; all 6a areas sit wholly in one zone, so `CLOCK(15)` on the site's local clock works. Windows for 2026-27: Nov. 28 and Dec. 5 – Jan. 30 (last-day sunset handled by leaving Nov. 29 and Jan. 31 out).
- Sources/watch map directly onto section 8.

**Needs something new**
1. **night-only-window** — coyote/bobcat 30 min after sunset to 30 min before sunrise, private land, Jan. 16 – Mar. 14 and June 5 – Aug. 8, 2027 (text only, per standing ruling); raccoon/opossum public-land season starts and ends at sunset/sunrise.
2. **weekday-site-closure** — Fort Loudoun (Mon/Wed/Fri), Lick Creek Bottoms (Tue/Sat), Bogota/Thorny Cypress (Tue/Fri/Sat/Sun), Horns Bluff/South Fork (Sat/Sun), Chickamauga (3 p.m. only on Thu/Fri), Camden Unit II (sunset on Tue/Thu), North Chickamauga (Tue/Thu/Sat; wheelchair unit Mon/Wed/Fri). Site rules need `days`, and a weekday-dependent site close.
3. **zone-scoped-override** — Southeast Crane Zone (I-40 / Hwy 56) closure Jan. 15-17; dates only, but no county list can express it.
4. **Sub-unit polygons** — Camden I/II, Gooch A/E, Three Rivers East, Maness Swamp unit, Old Hickory Unit I, Lick Creek Bottoms' three units, Hatchie Porter Tract are not separable in the official layers; whole-area polygons with `own: true` text are the honest fallback.
5. **Site-scoped season-day exceptions** — "last day of each segment" and "remaining goose seasons" sunset, plus the unresolved veterans-day reading (Q4); expressible as windows once ruled, but each area words it differently.
6. **site-tz-override** — not needed: every listed area is wholly inside one zone and its stated zone matches geography.

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** curl from Bash with no special headers, pdftotext (`-layout` and `-raw`, single pages for the guide), Python run with `-I` from a scratch folder.
- Live and compared against the saved copies: the TWRA rules page (same apart from a search token; it still links "2026-2027 Tennessee Fishing, Hunting and Trapping Guide"). The guide PDF headers (HEAD: Last-Modified 12 Nov 2026 14:06:16 GMT, Content-Length 51,148,961, both equal to the saved file). The SOS proclamation index pages 1 and 2 (identical). The TWRA migratory-birds, general-regulations and seasons-summary pages (identical text). The TWRA news release of 17 Apr 2026. eCFR versioner 49 CFR part 71 and 50 CFR 32.61 at 2026-12-03 (byte-identical; eCFR titles API says both titles are up to date as of 2026-12-03; §71.5 last changed 2016-10-17, §32.61 last changed 2020-08-31). TWRA `Hunting_Allowed` FeatureServer (live count 224; live query for `Name2='Varner'`).
- Not live (see "could not re-open"): every PDF on publications.tnsosfiles.com. These are the proclamations, rule 1660-01-14 and the 1660 rules index. I read the researcher's saved copies and, where one existed, an Internet Archive copy.
- Read in full or at every hit: P26-06, P26-07, P26-08, P26-09, P22-06, P23-07, the hours/dates parts of P26-11, every time-word hit in P26-10 (68 pp), R14, the 50 CFR 32.61 text, §71.5(d) and (h), guide PDF pp. 1, 3, 4, 32, 34, 50, 52-58, 62, 64, 65, 69, 72, 74, 76, 80, 83, 87, 111, plus a keyword scan of all 124 guide pages. Printed page = PDF − 2 confirmed (PDF 54 carries "52").
- Recomputed every 2026-27 date in section 5 from the proclamation formulas (calendar arithmetic). All match: Thanksgiving Nov. 26; teal Sept. 12-16; ducks Nov. 28-29 and Dec. 5 – Jan. 31 (58 d); geese Sept. 1-20, Oct. 10-22, Nov. 28-29, Dec. 5 – Feb. 14 (72 d); light-goose CS Feb. 15 – Mar. 31 (45 d); youth Feb. 6, 13 and veterans Feb. 7, 14; dove Sept. 1-28, Oct. 10 – Nov. 1, Dec. 8 – Jan. 15 (39 d); woodcock Nov. 14 – Dec. 6, Jan. 10-31; snipe to Feb. 28 (107 d); rails to Nov. 9 (70 d); crow Sept. 1-7, Sept. 11 – Dec. 20 (15 weekends), Jan. 1 – Feb. 28 (59 d), June 11 – July 11, 2027 (5 weekends); crane Dec. 3 – Jan. 31 (60 d), SE-zone closure Jan. 15-17 (3rd Monday = Jan. 18); deer Aug. 28-30, Sept. 26 – Oct. 30 + Nov. 2-6, YS Oct. 31 – Nov. 1 and Jan. 9-10, ML Nov. 7-20, SWC Nov. 14-20, gun Nov. 21 – Jan. 3; fall turkey Oct. 17-30; spring turkey Apr. 3 (Sat. before Apr. 10, 2027, itself a Saturday) to May 16 (Sunday), YS Mar. 27-28; squirrel Aug. 22 – Mar. 15 and May 8 – June 13; grouse Oct. 10; rabbit/quail Nov. 7; furbearers Nov. 20 – Feb. 28; bobcat private Sept. 26 – Nov. 19; raccoon public Sept. 18; night season Jan. 16 – Mar. 14 and June 5 – Aug. 8; bear archery Sept. 26 – Oct. 23. Hiwassee dove "Thursday before the third Saturday" = Sept. 17. DST 2026 ends Nov. 1 and 2027 starts Mar. 14.
- Clock zones: §71.5(d) and (h) re-read in the eCFR text. The 30-county Eastern list and 65 Central follow from the line (west lines of Scott, Morgan, Roane, Rhea, Hamilton; Pickett, Fentress, Cumberland, Bledsoe, Sequatchie, Marion are on the Central side). The boundary runs only along county and state lines. Every "CST/CDT" clause in P26-10/P26-07 is on Central land, and the only "Eastern" clause (Oak Ridge) is on Eastern land.
- No sun arithmetic appears in the sheet beyond plain offsets; "3:00 p.m. (CST)" = 4:00 p.m. CDT is correct.

**Result: about 100 claims checked (all VERIFIED claims in sections 1-4, all of section 5, every hours/clock claim and most other claims in section 6, plus the legal-hierarchy and source-currency claims); 93 confirmed, 7 disputed.** None of the disputes changes a statewide open or close time.

**Disputed claims**

1. **Section 1, absence bullet.** The sheet says "official sunrise" appears "4×, 2×, 1× in 26-06/26-08/26-10", the guide's "only sun references are the offsets above and fishing-hour clauses", and the only definitions are "of devices, traps, furbearers and veterans". Source: "official sunrise" appears 2× in P26-06 (IV.1, V.5), 1× in P26-08 (II) and 1× in P26-10 (§1.A.11). The 4/2/1 counts match no search I ran ("official sun" gives 5/2/1). The guide has other sun references: night coyote "Legal Hours: 30 minutes after sunset to 30 minutes before sunrise" (p. 63), centerfire "from 30 minutes after sunset to 30 minutes before sunrise" (p. 50), drone "30 minutes after sunset to 3 a.m." (p. 51), WMA entry "two (2) hours before sunrise … one (1) hour after sunset" (p. 78) and raccoon "Sept. 18 Sunset – March 15" (p. 62). The proclamations also define night (P26-09 I: "night is defined as one, 24-hour period commencing at sunset"), antlered/antlerless deer, cub, adult gobbler and fanning. The conclusion still stands: nothing defines "official sunrise" or names a table or place.
2. **Section 3, light-goose row: "[P26-06] V.5 (p. 6)".** Source: V.5 ("Hunting is allowed from 30 minutes before official sunrise to 30 minutes after official sunset") is on "Page 7 of 10". Wrong page; the quote and the rule are right.
3. **Section 3, night-methods note: "[P26-06] … II.g" and "(II.d)".** Source: these are Section II item 8, sub-items g and d ("8. Use or possession of the following equipment is prohibited: … g. Rifles or handguns with centerfire ammunition between 30 minutes after sunset and 30 minutes before sunrise except for shotguns during the night-time coyote and bobcat only season"). Wrong section numbers; the quotes are right.
4. **Section 6a, Wolf River row, "p. 64" for Unit I / Unit II.** Source: Unit I's clause ("closes at 3:00 p.m. (CST) each day during the late duck season(s), except the last day of each segment") is on p. 64. Unit II's clause ("Waterfowl hunting closes at 3:00 p.m. (CST) each day during the late duck season.") is on Page 65 of 68.
5. **Section 6b, Oak Ridge: "September Canada goose (Labor Day + Sat/Sun) … 'One-half hour before sunrise to noon'".** Source, [P26-10] p. 45: "Season opens on Labor Day and on every Saturday and Sunday during the statewide September **and October** goose seasons, except season is closed during Oak Ridge big game hunts. One-half hour before sunrise to noon." The noon close also covered the October segment weekends (Oct. 10-11 and 17-18, 2026). Those days are past, but the rule as worded is too narrow.
6. **Section 6c, "Not found: any polygon for … the Lick Creek Bottoms / North Chickamauga sub-units".** Source: the saved `gis-twra-hunting-allowed-query.json` and a live query on 2026-12-06 both return a feature `NAME` "North Chickamauga Creek WMA", `Name2` "Varner" ("North Chickamauga Creek WMA - Varner"). That is the wheelchair unit whose turkey and waterfowl hunting "ends at noon each day" ([P26-10] p. 43). The same layer also has "Thrasher Bottoms" and "Poe Branch Unit". The Lick Creek Bottoms units (South Mohawk, Skinner, Foxgate) are indeed absent.
7. **Sources, [P22-06]: "SOS index (pages 1-2 read, 2026 back to 2020)".** Source: live index pages 1-2 end at effective date 6/4/2023 (last row "23-01 … 6/4/2023"). They do not reach back to 2020. The conclusion still holds: the Internet Archive copy of index page 2 (2025-05-27, covering 3/1/2022 – 3/1/2024) lists 22-06 (8/1/2022) and no later small-game proclamation, and live pages 1-2 show none since.

**Could not re-open (not disputes)**
- publications.tnsosfiles.com answered every request today with CloudFront "403 ERROR … Request blocked", including one later retry. I did not try to get around it. P26-06 was compared with an Internet Archive copy (2026-11-21): byte-identical to the saved file. P22-06 and P23-07 Internet Archive copies (2023-08-03) are byte-identical too. P26-07, P26-08, P26-09, P26-10, P26-11 and R14 (1660-01-14.20261019) have no archive copy, so they were checked only against the researcher's saved files. Their currency rests on the live SOS index, which lists them under the same IDs and URLs with no later amendment. The newest entry is 26-12, a no-wake zone proclamation, effective 9/20/2026.
- tnsos.org (proclamation index): pages 1-2 were fetched live once. A third request (sorted by ID) then got the same 403, so I stopped. Page-3-range coverage comes from Internet Archive copies.
- 1660.htm rules index (same blocked host): the Internet Archive copy of 2026-10-22 lists 1660-01-14.20261019.pdf as current. It shows 1660-01-33 as `.20190310`, so the sheet's "1660-01-33 2026-11-10" (section 7) could not be confirmed.
- TWRA hunting-guide landing page (https://www.tn.gov/twra/hunting/hunting-guide.html): the connection was reset on two tries; saved copy used. Other tn.gov pages loaded normally, so this looks like a transient fault, not a refusal.
- TCA Title 70: not opened (same reason as section 9 Q2).

**Omissions (hours rules in the official sources that the sheet does not mention)**
1. **Bridgestone-Firestone Centennial Wilderness WMA quota quail hunts** ([P26-10] p. 10): "Hunting hours sunrise to 3:00 p.m." (sunrise open, not 30 min before; Central, White/Van Buren/Cumberland).
2. **Sunset closures that cut the 30-min-after-sunset close.** Percy Priest Unit I: "Unit I is closed to all activity from sunset to one-half hour before sunrise, except as noted" ([P26-10] p. 51). North Chickamauga Creek: "Units closed after sunset, except to opossum and raccoon hunters" (p. 43). Big Bottom Unit: "Unauthorized entry is prohibited between sunset and sunrise" (p. 10). R14 1660-01-14-.03 (Catoosa, Cheatham, Chuck Swan, Forks of the River, Laurel Hill, Pea Ridge, Percy Priest Unit I, Prentice Cooper): "Unauthorized entry or presence … is prohibited … (a) Between sunset and sunrise."
3. **North Chickamauga Creek turkey noon close for the whole WMA, per the guide.** Guide p. 109 (PDF 111): "Turkey - hunting ends at noon each day. Fall turkey season is archery only." The proclamation entry (p. 42) has lost its labels: "Hunting only allowed on Tuesday, Thursday, and Saturday. … Waterfowl hunting also open on the first and last day of the statewide season. Hunting ends at noon each day." The sheet gives the noon turkey close only for the Varner unit. The same guide page says waterfowl ends at noon "including the youth waterfowl season". That conflicts with the guide's p. 55 statement that WMAs with special closing times are open all day in the youth season, and the sheet does not flag it.
4. **Yuchi Refuge Young Sportsman turkey hunt** ([P26-10] p. 66): "One male bearded turkey Hunting ends at noon." The sheet lists only the quota hunt.
5. **Joachim Bible Waterfowl Refuge Unit (Lick Creek Bottoms)** ([P26-10] p. 38): "All small game hunting and dog training, excluding raccoon/opossum, closes at 4 pm." Missing from the 4 p.m. list.
6. **Raccoon/opossum hours on federal refuges.** Hatchie NWR, [P26-07] I footnote 1: "Opossum and raccoon - hunting hours from sunset to one hour before sunrise." Tennessee NWR, [P26-07] IV: "Hunting begins at sunset on the first day of each hunt and ends at sunrise the last day of each hunt." Only Reelfoot/Lake Isom's 7 p.m. – midnight is in the sheet.
7. **NWR fall turkey quota close**, [P26-07] VIII.6: "All National Wildlife Refuges which are open to fall turkey quota hunts based on county designation, close for the season ½ hour after sunset on Nov. 10". Past for 2026-27, and it is worded differently from the turkey sunset close.
8. **Q5 scope.** "Each day of the regular statewide waterfowl seasons" (not only the late season) is also the wording at Camden Unit I and Unit II (p. 13), Tigrett (p. 60) and West Sandy (p. 61), not just Reelfoot. The September teal and goose days fall under CDT, so the CST question applies to them too. Separately, Beech River, Horns Bluff and South Fork exempt only "the last day of the season". The sheet's derived sunset on Nov. 29 for every area is a reading, not text.
9. **Polygon caveat.** tnmap `Lands` puts part of North Chickamauga Creek WMA (Patton Tract) in Sequatchie County (Central), so a whole-WMA polygon is not wholly Eastern. The noon rules apply to the Chickamauga Lake units in Hamilton.

**Edition check per main source**
- [GUIDE]: current. Live Last-Modified and Content-Length equal the saved file, and the live rules page links it as the 2026-2027 guide ("Effective August 1, 2026 to July 31, 2027").
- [P26-06]–[P26-11]: current per the live SOS index (same IDs, effective 5/30-6/1/2026, nothing later amends them). PDFs could not be re-fetched live; 26-06 confirmed identical via the Internet Archive. P26-10 and P26-08 still carry "pending … Federal Frameworks" notes (section 9 Q9 stands).
- [P22-06], [P23-07]: current (no later small-game or nonprotected-wildlife proclamation in live pages 1-2 plus the archived 2022-2024 range). Internet Archive copies are identical.
- [R14]: 2026-10-19 version listed as current in the Internet Archive copy (2026-10-22) of the rules index; live index blocked.
- [CFR49], [CFR50]: current. Live 2026-12-03 point-in-time texts are byte-identical; the titles are up to date as of 2026-12-03.
- [WEB] pages: migratory birds, general regulations, seasons summary, rules page and news release are current (identical live). The guide landing page could not be re-opened.
- [GIS] Hunting_Allowed: live, 224 features, matches the saved copy.

## 12. Live check from hand downloads (2026-12-07)

The owner saved rule 1660-01-14 (the 2026-10-19 file), the chapter 1660 index and proclamations 26-07, 26-08, 26-09, 26-10 and 26-11 from the Secretary of State's site on 2026-12-07 (`shooting-hours-sources/TN/hand/`). **All six documents are byte-identical to the copies this sheet was built from.** Nothing changes.

## Top-up 2026-12-08

Read from Proclamation 26-10 (`procl-26-10-wma.pdf`), Proclamation 26-07 (`hand/04-18-26.pdf`), rule 1660-01-14 (`rule-1660-01-14.20261019.pdf`, revised October 2026) and the 2026-27 guide (`TWRA-TN-Hunting-Guide-2026-27.pdf`). VERIFIED as quoted.

- AEDC and Woods Reservoir Refuge, waterfowl: "Same as statewide season, except open on Wednesday, Thursday, Saturday, and Sunday of the late duck season and the first and last day of each segment. Hunting from registered blind sites only on Woods Reservoir." [P26-10] p. 3.
- AEDC, small game: "Hunting closed during deer shotgun-muzzleloader hunts and youth deer shotgun-muzzleloader hunts. Raccoon and opossum hunting closed the night before a quota hunt." "Unit 1 – Closed to small game hunting and trapping." Deer/turkey archery: "closed one day prior to and during scheduled quota deer hunts." [P26-10] p. 3. Quota hunt dates as the guide prints them: "Deer (Shotgun - Muzzleloader) - Nov. 13–15" and "Nov. 27–29" [GUIDE] AEDC page. Guide: "Only archery equipment can be used during muzzleloader and gun segments."
- Woods Reservoir Waterfowl Refuge: "December 1 – January 31. All forms of trespass are prohibited." [P26-10] p. 3; TWRA Lands layer feature "Woods Reservoir Refuge".
- Big Sandy and Gin Creek, waterfowl: "hunting of waterfowl during the late duck and goose seasons permitted only on Wednesday, Thursday, Saturday, Sunday, Monday, and the first and last day of each segment of the late duck and goose seasons. During the first two days of each segment of the late waterfowl season hunting allowed only from Tier 1, Tier 2, and Tier 4 sites." Sub-impoundments closed to all activity five days before each opener and when waterfowl hunting is closed in the late duck season. [P26-10] p. 6-7.
- Cheatham Lake: "Hunting on the remainder of Cheatham Lake WMA same as statewide season, except during the late duck season when hunting is open only on Wednesday, Thursday, Saturday, Sunday, and the first and the last day of each segment of the late statewide duck season. All activities prohibited in waterfowl impoundments on Monday, Tuesday, and Friday." The excepted parts: Sycamore Creek upstream from the railroad trestle, the Harpeth River upstream from Highway 49, Johnson Creek upstream from Johnson Creek Bridge (no layer feature of their own). [P26-10] p. 17.
- Rule 1660-01-14-.03(1): "Unauthorized entry or presence on Catoosa, Cheatham, Chuck Swan, Forks of the River, Laurel Hill, Pea Ridge, Percy Priest Unit I, and Prentice Cooper Wildlife Management Areas is prohibited during the following times and conditions: (a) Between sunset and sunrise."
- Hatchie NWR ([P26-07] sec. I): dove, opossum, quail, rabbit, raccoon, snipe, squirrel and woodcock: "season closed during youth deer gun hunt and deer quota gun hunt." Deer (Gun): "Two quota hunts … (Nov. 6-8 and Nov. 13-15, 2026)". Hunts for Warriors "(Nov. 20-21, 2026)". Young Sportsman: "Same as Statewide Young Sportsman hunts". Archery: "season closed during youth deer gun hunt and deer quota gun hunt." Spring turkey: "Statewide season". No fall turkey row. Footnote 1: raccoon and opossum "hunting hours from sunset to one hour before sunrise. Closed the night before and during any, young sportsman hunts and quota deer gun hunts."
- Chickasaw and Lower Hatchie NWRs ([P26-07] sec. II): "Squirrel, Rabbit, Quail, Dove, Snipe, Woodcock, Raccoon, and Opossum … except closed during all young sportsman, muzzleloader hunts, and the first four weeks of deer gun season." "Raccoon and opossum hunting closed on Friday and Saturday nights during young sportsman, muzzleloader, and gun deer hunts." Deer seasons same as statewide. Spring turkey (Young Sportsman): "One hunt. … (April 3-4, 2027)"; Spring turkey: "Three hunts. … (April 15-18, 22-25, April 29-May 2, 2027)". No fall turkey row.
- Worked out (ruling B14): the first four weeks of the statewide gun season (opens Nov. 21, 2026, sheet section 5) end Dec. 18, 2026.
- Not on disk: the refuges' own 2026-27 hunt brochures (USFWS, "Chickasaw National Wildlife Refuge Public Use Regulations / hunt brochure", "Lower Hatchie …", "Hatchie …"; the "Annual Public Use Regulations" that [P26-07] item 5 makes binding). Proclamation 26-07 carries the dates used above.

### Follow-up 2026-12-08: standing-rule table and the woodcock/snipe split

Source: each drawn area's own entry in Proclamation 26-10 (on disk), read once. General rules used: sec. 1.A.2 ("Small Game: All species identified in the current Small Game; Furbearer; Duck, Goose, and Crane; and Dove, Woodcock, Snipe, Crow, and September Waterfowl hunting seasons proclamations"), sec. 1.A.4 (small game closed at sunset the day before and during scheduled big game hunts on Catoosa, Cheatham, Chuck Swan, Hiwassee Refuge, Laurel Hill, Prentice Cooper, Williamsport and Yuchi Refuge), and the guide's WMA pages: "If there is no icon listed in the WMA, the season is closed." The guide prints the non-quota spring turkey hunt as "April 3–April 25". Per-area deer dates by weapon are out of scope and not drawn.

| Area | What its entry prints | What now shows |
|---|---|---|
| Reelfoot | waterfowl 3 p.m.; turkey: Young Sportsman only; raccoon/opossum sunset last Friday in August to last day of February | 3 p.m. (already); turkey Mar. 27-28 only; raccoon closed Aug. 1-27 and from Mar. 1 |
| Tigrett | waterfowl 3 p.m.; all small game except waterfowl closed during Young Sportsman hunts; spring turkey hunt + YS, no fall | 3 p.m. (already); small game, dove, crow, crane, woodcock/snipe, raccoon closed Oct. 31-Nov. 1, Jan. 9-10, Mar. 27-28; turkey Mar. 27-28 and Apr. 3-25 only |
| West Sandy | waterfowl 3 p.m.; sub-impoundments closed 5 days before openers and to other game (no boundary); spring turkey hunt, no fall, no YS line | 3 p.m. (already); turkey Apr. 3-25 only |
| Thorny Cypress | waterfowl days and 3 p.m.; 150 yards of draw pools closed (no boundary); spring turkey + YS, no fall | days/3 p.m. (already); turkey Mar. 27-28, Apr. 3-25 |
| South Fork Refuge | closed Nov. 15-Feb. 15 but waterfowl Sat/Sun; 3 p.m., 5 p.m. exit; spring turkey + YS, no fall | closure (already); turkey Mar. 27-28, Apr. 3-25 |
| John Tully | waterfowl 3 p.m.; youth dove day (words); spring turkey + YS, no fall | 3 p.m. (already); turkey Mar. 27-28, Apr. 3-25 |
| Beech River | late-season 3 p.m., 5 p.m. exit; spring turkey + YS, no fall | (already); turkey Mar. 27-28, Apr. 3-25 |
| White Oak | late-season 3 p.m., 5 p.m. exit; quail Dec. 1-31 (words); spring turkey, no fall, no YS line; all small game closed during YS deer hunts | (already); turkey Apr. 3-25; small game incl. waterfowl closed Oct. 31-Nov. 1, Jan. 9-10 |
| Wolf River Unit I | late-season 3 p.m.; rabbit to Jan. 31 (words); quota spring turkey Tue-Wed and Fri-Sun, no fall; small game closed during YS deer hunts | (already); turkey Mar. 27-28, Apr. 3-May 16, closed Mon and Thu, no fall; small game incl. waterfowl closed Oct. 31-Nov. 1, Jan. 9-10 |
| Wolf River Unit II | late-season 3 p.m.; quota spring turkey, no fall | (already); turkey as Unit I |
| Chickamauga units | waterfowl only, Thu-Sun, 3 p.m. Thu/Fri; closed to quail | (already); woodcock/snipe closed with the other game |
| Fort Loudoun | waterfowl Mon/Wed/Fri to noon; nothing else listed | (already); every other pick closed, light goose included |
| North Chickamauga Creek | Tue/Thu/Sat; waterfowl and turkey to noon; closed after sunset; nothing after Jan. 31 | (already); woodcock/snipe on the Tue/Thu/Sat sunset rule |
| Chuck Swan | dove, rabbit, squirrel, waterfowl statewide; raccoon 7 nights from the Sunday after the last deer hunt; quota turkey; sec. 1.A.4 | turkey (already); small game incl. waterfowl and dove closed in the quota hunts, sunset the day before; raccoon Dec. 13-19 only; crow, crane, woodcock/snipe closed |
| Yuchi Refuge | dove Sept. 1 to end of first segment; raccoon Nov. 18-Feb. 28 Tue/Wed nights; Wetland Zone closed Nov. 15-Feb.; quota turkey; sec. 1.A.4 | turkey, wetland closure (already); dove closed from Oct. 10; raccoon Tue/Wed Nov. 18-Feb. 28 only; small game incl. waterfowl closed in the big game hunts, sunset the day before |
| Oak Ridge | quota deer and turkey; Canada goose and wood duck/teal days; nothing else | turkey, goose (already); dove, crow, crane, woodcock/snipe, light goose, small game, raccoon closed |
| Lick Creek Bottoms | all small game (excl. raccoon/opossum) closes 4 p.m.; units' late waterfowl Tue/Sat to noon (no boundary) | 4 p.m. now also for waterfowl, woodcock/snipe, light goose, dove, crow |
| Joachim Bible | small game 4 p.m.; waterfowl closed; dove from the first Saturday after Sept. 1; refuge closure | waterfowl, woodcock/snipe, light goose closed; dove closed Sept. 1-4; 4 p.m. for dove and crow |
| Henderson Island | small game 4 p.m.; rabbit Nov. 1-14 (words); refuge closure | 4 p.m. now for dove, crow, waterfowl, woodcock/snipe |
| Kyles Ford | small game 4 p.m. | 4 p.m. now for waterfowl, woodcock/snipe, light goose, dove, crow |
| Kyker Bottoms | rabbit/quail 4 p.m.; turkey Fri-Sun; raccoon first and second Fri and Sat of September; refuge closure | (already); raccoon Sept. 4-5 and 11-12 only |
| Percy Priest Unit I | Mon-Thu; closed sunset; dove weekends; lists no waterfowl, crow, crane, raccoon | (already); waterfowl, woodcock/snipe, light goose, crane, crow, raccoon closed |
| Camden Units I, II | 3 p.m. waterfowl; other game closed in the late duck season (Unit I); spring turkey, no fall, no YS line | (already); turkey Apr. 3-25 |
| C. M. Gooch | Units A and E 3 p.m., waterfowl only, closed 5 days before openers; spring turkey + YS, no fall | (already); turkey Mar. 27-28, Apr. 3-25 |
| Three Rivers | East Unit draw, 3 p.m., waterfowl only; spring turkey + YS, no fall | (already); turkey Mar. 27-28, Apr. 3-25 |
| Obion River | Maness Swamp draw, 3 p.m., waterfowl only; spring turkey + YS, no fall | (already); turkey Mar. 27-28, Apr. 3-25 |
| Old Hickory Unit I | late-season 3 p.m.; small game closed after 3 p.m.; Barton's Creek dove Wed/Fri/Sat/Sun (no boundary) | (already) |
| Bogota | pools Tue/Fri/Sat/Sun, 3 p.m. (no boundary); spring turkey + YS, no fall line | (already); turkey Mar. 27-28, Apr. 3-25 |
| Horns Bluff Refuge | closed Nov. 15-Feb. 15, north unit Sat/Sun; spring turkey + YS, no fall | (already); turkey Mar. 27-28, Apr. 3-25 |
| Bridgestone/Firestone | closed Mar. 1 through 4th Friday in August except turkey and spring squirrel; deer closes 2nd Saturday in December; rabbit and woodcock Wed/Sat/Sun; quota quail sunrise-3 p.m. | quail (already); closed Aug. 1-28, 2026 and from Mar. 1, 2027 (squirrel May 8-June 13 open); deer closed from Dec. 12; woodcock/snipe Wed/Sat/Sun |
| Big Sandy, Cheatham Lake, AEDC | as drawn in the top-up | unchanged |

Worked out (ruling B14, labelled in the app): Aug. 28, 2026 (the 4th Friday in August; also Reelfoot's "last Friday in August"); Dec. 12, 2026 (the second Saturday in December); Yuchi hunts Sept. 26-27 (4th Saturday in September), Oct. 3-4 (1st Saturday in October), Oct. 16-18 (3rd Friday of October), Nov. 6-8 (1st Friday in November), Dec. 4-6 (1st Friday in December), each with the day before; Chuck Swan hunts Oct. 2-3 (Friday and Saturday after the Sept. 26 archery opener), Oct. 24-25 (Saturday and Sunday before the Oct. 31 Young Sportsman hunt), Nov. 13-14 (Friday after the Nov. 7 muzzleloader opener), Dec. 4-5 and 11-12 (1st and 2nd Fridays in December), each with the day before, and raccoon Dec. 13-19 (seven nights from the Sunday after Dec. 12).

Split (ruling B13): woodcock and snipe are a new pick, id `woodcock`, kind waterfowl, listed after waterfowl, the same hours, season Nov. 14, 2026-Feb. 28, 2027, with woodcock's gap (Dec. 7-Jan. 9 and February) in bold. The waterfowl pick is now ducks, geese and rails, season Sept. 1-Nov. 9, Nov. 28-29 and Dec. 5-Feb. 14. Woodcock goes with every waterfowl site rule except where the source says otherwise: South Fork and Horns Bluff (closed with the refuge), the Chickasaw and Lower Hatchie noon rule and the Hatchie Porter Tract (ducks, geese, coots and mergansers only), Fort Loudoun and Oak Ridge (not listed: closed), Chickamauga units (waterfowl only: closed), North Chickamauga Creek (the Tue/Thu/Sat sunset rule, not the noon waterfowl rule). The refuge deer-hunt closures name "snipe, woodcock" and now carry the id. Rails stay in the waterfowl pick.

Not drawn, listed: Forks of the River (September waterfowl closed; dove Sept. 1, the next Saturday, Labor Day and the rest; crow from the 2nd Saturday in September; closed Mar. 1-4th Friday in August), Catoosa, Prentice Cooper and Laurel Hill (the same spring-summer closure on the first two; sec. 1.A.4 hunt-day closures; raccoon and turkey limits), Cheatham (sec. 1.A.4; spring turkey only), Pea Ridge (deer closed Oct. 24-30, as the guide prints it). These seven were drawn only for the night-entry warning.

### Last pass 2026-12-08: AEDC waterfowl and the night-entry WMAs

AEDC (26-10 p. 4), Small Game: "Hunting closed during deer shotgun-muzzleloader hunts and youth deer shotgun-muzzleloader hunts ... During deer gun hunts walk-in waterfowl hunters can access Unit 4 registered waterfowl blind sites on Woods Reservoir"; Waterfowl: "Waterfowl hunting is allowed from drawn blind sites during deer gun hunts." With sec. 1.A.2, waterfowl is now closed in the Young Sportsman deer hunts (Oct. 31-Nov. 1, Jan. 9-10). In the quota hunts (Nov. 13-15, 27-29) it stays open with words: blind sites only (no boundary of their own, B6). Woodcock/snipe are closed in all four hunts.

| Area | What its entry prints | What now shows |
|---|---|---|
| Forks of the River | September waterfowl seasons closed; dove Sept. 1 from noon, the next Saturday, Labor Day and the rest; crow from the 2nd Saturday in September; all hunting closed Mar. 1 through the 4th Friday in August except spring squirrel and turkey | waterfowl closed Sept. 1-30; dove closed Sept. 2-4 and 6; crow closed Sept. 1-11; closed Aug. 1-28, 2026 and from Mar. 1 (squirrel May 8-June 13 open) |
| Catoosa | sec. 1.A.4; big game hunts; small game closed in the hog control hunts; raccoon Nov. 1-sunrise Dec. 31; spring turkey 4 weeks ending on a Sunday plus YS, no fall; closed Mar. 1-4th Friday in August | small game (birds included) closed Oct. 3-11, 24-25, 29-31, Nov. 12-14, 19-21, Dec. 3-5, 9-13, 16-20, sunset the day before; raccoon Nov. 1-Dec. 31; turkey Mar. 27-28, Apr. 3-25; summer closure |
| Prentice Cooper | sec. 1.A.4; hunts as the guide prints them; fox/raccoon/opossum Nov. 6-Feb. 28 Mon/Tue/Fri/Sat nights; six quota turkey hunts; closed to quail; closed Mar. 1-4th Friday in August | small game (birds included) closed Sept. 19-25, Oct. 8-10, 24-25, 29-31, Nov. 6-8, Nov. 28-Dec. 3, sunset the day before; raccoon limited; turkey only Apr. 6-8, 9-11, 14-16, 22-24, 27-29, Apr. 30-May 2; summer closure |
| Laurel Hill | small game closed the day before and during YS and quota hunts; sec. 1.A.4; raccoon Sept. 1-Feb. 28; spring turkey only; Laurel Hill Lake waterfowl last 2 weeks, VFW Lake closed (no boundaries) | small game (birds included) closed Sept. 19-Oct. 18, Oct. 21-25, Nov. 12-15, 26-29, Dec. 3-6, Apr. 3-May 16, sunset Sept. 18 and Apr. 2; raccoon closed outside Sept. 1-Feb. 28; turkey Apr. 3-May 16 |
| Cheatham | sec. 1.A.4 (guide: "closed one (1) day prior and during all big game quota hunts"); deer hunts to Jan. 3; spring turkey only | small game (birds included) closed Sept. 26-Oct. 25, Oct. 29-Nov. 1, Nov. 5-8, Nov. 12-Jan. 3, Apr. 3-May 16, sunset Sept. 25 and Apr. 2; turkey Apr. 3-May 16 |
| Pea Ridge | deer closed 7 days from the 2nd to last Saturday in October; quail closed except the YS quail hunt | deer closed Oct. 24-30 (the guide prints it) |
| Chuck Swan (night entry) | its own entry | drawn in the follow-up above |

Game not listed: Catoosa, Cheatham and Laurel Hill list no fall turkey, Cheatham and Laurel Hill no Young Sportsman turkey, Prentice Cooper only its quota turkey hunts: closed. Every other group sits under a "Small Game" or "Big Game" heading.

Worked out (ruling B14, labelled): Catoosa Oct. 3-11 (the Saturday after the 4th Saturday in September, 9 days), Oct. 24-25 (the Saturday before the last Saturday in October), Oct. 29-31 (the Thursday before the last Saturday in October), Nov. 12-14 and 19-21 (the 2nd and 1st Thursdays before Thanksgiving), Dec. 3-5 (the Thursday after Thanksgiving), hog hunts Dec. 9-13 and 16-20 (the 1st and 2nd Wednesdays after the last gun hunt), Apr. 25 (four weeks from Apr. 3 "ending on a Sunday", the earlier Sunday); Cheatham Sept. 26-Oct. 23 (last Saturday in September to the Friday before YS), Oct. 24-25 (2nd to last Saturday in October), Oct. 30-Nov. 1 (last Friday in October), Nov. 6-8 (1st Friday in November), Nov. 13-20 (2nd Friday in November), Nov. 21-28 (Saturday before Thanksgiving), Nov. 29-Jan. 3 (non-quota to the statewide end); Laurel Hill Sept. 19-Oct. 15 (3rd Saturday in September to the Thursday before its YS hunt), Oct. 17-18 (two weeks before the statewide YS hunt), Oct. 22-25 (2nd Thursday before the last Saturday in October), Nov. 13-15 (2nd Friday before Thanksgiving), Nov. 27-29 and Dec. 4-6 (1st and 2nd Fridays after Thanksgiving); Forks of the River Sept. 12 (2nd Saturday in September). Each with the day before where the rule says so.

## Top-up 2026-12-08 (owner rulings: Cheatham and Laurel Hill quota hunts)

- Owner ruling 2026-12-08: on Cheatham and Laurel Hill WMAs small game (waterfowl, dove, crow, crane, woodcock, snipe included) closes only the day before and during the big game QUOTA hunts, the agency guide's reading, not Proclamation 26-10 sec. 1.A.4's "at sunset on the day before and during scheduled big game hunts".
- Cheatham, [GUIDE] TWRA-TN-Hunting-Guide-2026-27.pdf printed p. 99 (PDF p. 101): "Small game hunting closed one (1) day prior and during all big game quota hunts." Quota hunts: "Deer (Muzzleloader) - Oct. 30-Nov. 1. Hunter quota 450", "Deer (Muzzleloader) - Nov. 6-8. Hunter quota 450", "Deer (Gun) - Nov. 13-20. Quota 450", "Deer (Gun) - Nov. 21-28. Quota 450". Not quota: "Deer (Archery) - Sept. 26-Oct. 23. No quota", "Deer (Young Sportsman, Non Quota) - Oct. 24-25", "Deer (Gun, Non-quota) - Nov. 29-Jan. 3", turkey "Same as statewide spring season". Shown closed Oct. 29-Nov. 1, Nov. 5-8, Nov. 12-28 (the whole day before, the guide's wording, stricter than 26-10's "at sunset").
- Laurel Hill, [26-10] p. 37: "Small Game, Trapping Same as statewide season except closed the day before and during the Young Sportsman's hunt and quota hunts." [GUIDE] printed p. 101 (PDF p. 103): "Small game hunting is closed at sunset the day before and during the young sportsman's hunt and quota hunts"; YS Oct. 17-18; "Deer (Muzzleloader) - Oct. 22-25. Hunter quota 500"; "Deer (Gun) - Nov. 13-15", "Nov. 27-29", "Dec. 4-6", each "Hunter quota 500"; archery Sept. 19-Oct. 15 (no quota). Shown closed Oct. 16-18, Oct. 21-25, Nov. 12-15, Nov. 26-29, Dec. 3-6 (the whole day before, the area's 26-10 entry, stricter than the guide's "at sunset").

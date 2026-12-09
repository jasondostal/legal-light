# Oklahoma: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote are given) or **UNVERIFIED**. Arithmetic I did myself (date checks, sun calculations) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

All files are saved in `shooting-hours-sources/OK/`. PDFs were read with `pdftotext` (raw, `-layout` and `-bbox-layout` for the four-column pages) and, where formatting mattered, rendered to PNG and looked at.

- **[GUIDE]** `ODWC_2026-27_Fishing_Hunting_Regulations.pdf` <- https://www.wildlifedepartment.com/Magazine/2026/2026-27%20Oklahoma%20Fishing%20and%20Hunting%20Regulations.pdf . ODWC's own combined guide, published and hosted by the agency (not a contracted publisher). 76 pp, 16.2 MB; PDF created 2026-07-29, server Last-Modified 2026-07-31; cover "OKLAHOMA FISHING & HUNTING 2026-2027 REGULATIONS". **Printed page = PDF page - 2** (checked on PDF 3, 6, 10, 37, 44-46, 51, 52, 55, 57); cited as "p. 35 (PDF 37)".
- **[LAND]** `ODWC_hunting-regs-landing_2026-12-06.html` <- https://www.wildlifedepartment.com/hunting/regs (links "Download 2026-27 Regulations (PDF)" to [GUIDE]).
- **[WEB-x]** ODWC regulation web pages, each saved as `ODWC_web_<slug>.html` <- `https://www.wildlifedepartment.com/hunting/regs/<slug>`: big-game-regulations, turkey-regulations, quail-bobwhite-scaled-regulations, pheasant-regulations, migratory-game-bird-regulations, september-teal-geese-sandhill-cranes, ducks-mergansers-coots, dove-mourning-white-winged-eurasian-collared, crow-woodcock-rail-snipe-gallinule, extended-falconry-seasons, small-game-regulations, furbearercoyote-regulations, general-hunting-regulations, department-managed-area-rules, olap-regulations-hunting, youth-veteran-active-military-waterfowl-hunting-opportunities, deer-big-game-season.
- **[SEASONS]** `ODWC_hunting-seasons_2026-12-06.html` <- https://www.wildlifedepartment.com/hunting/seasons (dated season list with years).
- **[SAR]** `ODWC_special-area-regs_web/page0.html` ... `page12.html` <- https://www.wildlifedepartment.com/hunting/regs/public-hunting-areas-special-regulations?page=0..12 (127 area entries, structured; same text as [GUIDE] pp. 55-71).
- **[PROP25] / [PROP30] / [AGENDA]** `ODWC_2027-proposals_Ch25.pdf`, `ODWC_2027-proposals_Ch30.pdf`, `ODWC_2027-proposals_agenda.pdf` (+ `ODWC_2027-proposals_Ch10.pdf`, fishing, not used) <- https://www.wildlifedepartment.com/sites/default/files/2026-09/Chapter%2025.pdf , .../Chapter%2030.pdf , .../Public%20Comment_Agenda%20-%202027%20Rule%20Change%20Proposals.pdf ; landing page `ODWC_public-meeting_2026-12-06.html` <- https://www.wildlifedepartment.com/public-meeting . These are ODWC's own reprints of the **current OAC Title 800 text** of the sections it proposes to amend for 2027, with "Proposed deletions ... in strikethrough text. Proposed additions ... in underlined text." Text extraction loses that formatting, so every OAC line I quote from them was also checked visually on the rendered page (PROP25 pp. 2, 3, 5; PROP30 p. 1) and carries no strike or underline. They show only the amended sections, not all of Title 800.
- **[OSCN]** Oklahoma Statutes from the Oklahoma State Courts Network: `OSCN_29OS_CiteID77669.html` (29 O.S. § 2-121.1), `OSCN_29OS_CiteID77780.html` (§ 5-203.1), `OSCN_29OS_CiteID436435.html` (§ 5-401), `OSCN_25OS_90.29_CiteID495505.html` (25 O.S. § 90.29) <- `https://www.oscn.net/applications/oscn/DeliverDocument.asp?CiteID=<id>`.
- **[CFR49]** `eCFR_49CFR71_2026-12-03.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71
- **[CFR32]** `eCFR_50CFR32.55_2026-12-03.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.55 (history line "[84 FR 47675, Sept. 10, 2019, as amended at 85 FR 54137, Aug. 31, 2020; 86 FR 48874, Aug. 31, 2021]").
- **[GIS]** ODWC ArcGIS Online org `jRf8jjFwxedITdFe` (`ODWC_GIS_Public_WMA_Boundaries_layer1_names.json`, `ODWC_GIS_Special_Use_Areas_layer0.json`) and the USFWS interest layer, queried live (section 6).

**Not obtainable:** the official Oklahoma Administrative Code at https://rules.ok.gov (Title 800) answered every request, including its API `https://rules.ok.gov/api/rules/title/800/download/pdf`, with a Cloudflare "Attention Required!" HTTP 403 page. I did not try to get around it. The Internet Archive holds no Title 800 capture (CDX search of `rules.ok.gov/api/*` returns only Title 1). Third-party OAC mirrors (Justia, Cornell LII) turned up in search; they are not official and are not cited. See section 9, "Needs hand download".

**Legal hierarchy.** [GUIDE] p. 1 (PDF 3): "This guide is not a legal document. This guide is an interpretive summary of Titles 29 and 800 of Oklahoma Statutes governing fish and wildlife laws". The same disclaimer is on every [WEB-x] page. **VERIFIED.** The binding texts are 29 O.S. (statute) and OAC Title 800 (rules).

---

## 1. How Oklahoma turns the sun into legal time

**Short answer: plain sun offsets from "official sunrise" / "official sunset" (guide) or bare "sunrise" / "sunset" (rule text), with no table, no reference city, no correction and no definition. Model: local sun at the hunter's spot (`method: 'local'`). Confidence: high that no table exists; medium on what "official" means (it is undefined, but nothing points anywhere except the sun at the hunter's location).**

- **VERIFIED: the guide says "official sunrise"/"official sunset" and never defines it.** e.g. [GUIDE] p. 35 (PDF 37) "SHOOTING HOURS One-half hour before official sunrise to one-half hour after official sunset."; p. 44 (PDF 46) "One-half hour before official sunrise to official sunset, unless otherwise provided." Searched the full 76-page text: "official sunrise" occurs 11 times, never with a definition, reference place or source.
- **VERIFIED (absence): no sunrise/sunset table, reference city, zone correction, USNO/Naval Observatory pointer or civil-twilight wording** anywhere in [GUIDE] (searched the whole text for "table", "Naval", "USNO", "Observatory", "twilight", "sunrise", "sunset"; the only "table" hit is "Refer to table on page 7", a license cross-reference; "twilight" has 0 hits) or on any [WEB-x] page listed above (searched each for "sunrise", "sunset", "naval", "usno", "table").
- **VERIFIED: the rule text uses bare "sunrise"/"sunset" for deer and bear.** OAC 800:25-7-50(2) ([PROP25] p. 2): "Hunting hours. The hunting hours shall be one-half hour before sunrise to one-half hour after sunset." OAC 800:25-7-67(4) ([PROP25] p. 5): same words for bear.
- **VERIFIED: other rule text says "official sunrise".** OAC 800:30-1-2(5) ([PROP30] p. 1): "Shooting hours for waterfowl are ½ hour before official sunrise until 1 p.m. daily." So the Commission uses both forms; neither is defined in what I could read.
- **VERIFIED: statute defines night by the sun, without an offset.** 29 O.S. § 2-121.1 ([OSCN] CiteID 77669): "'Night' or 'nighttime' means a period of time between sunset and sunrise." 29 O.S. § 5-203.1(B) (CiteID 77780): "It shall be illegal to hunt from a boat with a firearm from sunset until one-half (1/2) hour before sunrise."
- **UNVERIFIED: whether OAC Title 800 defines "sunrise", "official sunrise" or "daylight"** (definitions sections such as 800:25-1 / 800:25-7-1 could not be opened; section 9).
- **Recommended model (UNVERIFIED inference): local sunrise/sunset at the hunter's spot**, standard upper-limb-with-refraction sunrise (NOAA/USNO). Reasons: the law names only the sun; there is no table to bind; "official" most naturally means the published astronomical time for the place. Derived: on Dec. 21, 2026 sunrise runs from about 7:20 a.m. CST at Idabel to 7:59 a.m. CST at Boise City, a 39-minute spread on one clock, so any single reference point would be badly wrong at the edges; local sun is the only workable reading.

## 2. Time zones

- **VERIFIED: all of Oklahoma is Central by federal law.** [CFR49] § 71.7(e) "Oklahoma-Texas-New Mexico. From the junction of the Kansas-Colorado boundary with the northern boundary of the State of Oklahoma westerly along the Colorado-Oklahoma boundary to the northwest corner of the State of Oklahoma; thence southerly along the west boundary of the State of Oklahoma ..." — the Central/Mountain line runs along Oklahoma's western edge, so the whole state (Panhandle included) lies in § 71.6's central zone. No county is on a minority clock. Oklahoma is not named in § 71.5 (Eastern/Central line).
- **UNVERIFIED (lead only, no official source opened): Kenton, Cimarron County, is commonly said to keep Mountain time informally.** Nothing in [CFR49] supports it, and no ODWC text mentions it. It matters only for fixed-clock closes (section 6) and for what a phone there displays. Question 9.3.
- **VERIFIED: no ODWC hunting text names a clock.** Searched [GUIDE] for "time zone", "Central time", "Mountain time", "CST", "CDT", "daylight saving": no hits on any hunting page. Fixed closes ("1 p.m.", "4:30 p.m.", "7:00 p.m.", "noon") are bare clock times; read on the local (Central) clock.
- **VERIFIED: DST status in statute.** 25 O.S. § 90.29 ([OSCN] CiteID 495505): "If a federal law is passed that authorizes states to observe daylight saving time year-round, this state shall adopt daylight saving time as the year-round standard of time"; history: "shall take effect upon the enactment of a federal law that permits states to enter upon and permanently observe daylight saving time." So permanent DST is contingent and not in force. **UNVERIFIED: that Oklahoma observes ordinary DST** — no exemption statute found (searched the OSCN Title 25 section list for "time"/"daylight"; § 90.29 is the only hit), but the federal default was not separately sourced.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, coots; all geese (dark, white-fronted, light); youth/veteran/military days | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 44 (PDF 46) "One-half hour before official sunrise to official sunset, unless otherwise provided."; p. 47 (PDF 49) ducks page: "For license requirements, possession limits, public lands, shooting hours ... see pages 43-44." |
| September teal (Sept. 12-20, 2026) | **30 min before sunrise** | sunset | **VERIFIED** [GUIDE] p. 48 (PDF 50) teal page points to pp. 43-44 for shooting hours; **VERIFIED absence** of any sunrise-only teal rule on p. 48 and [WEB-september-teal-geese-sandhill-cranes]. |
| Special resident Canada goose (Sept. 12-21, 2026) | 30 min before sunrise | sunset | **VERIFIED** same page and cross-reference. |
| Conservation Order Light Goose Season (COLGS) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [GUIDE] p. 48: "shooting hours extended to one-half hour after sunset; no daily or possession limits." [WEB-september-teal...] "one-half hour after sunset shooting hours". Start date conflicts (section 5). |
| Sandhill crane (west of I-35) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 48 cross-reference to pp. 43-44. |
| Dove (mourning, white-winged, Eurasian collared), crow, woodcock, rail, Wilson's snipe, gallinule | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 45 (PDF 47): "For license requirements, possession limits, public lands, shooting hours ... see pages 43-44." **No noon dove opener** (**VERIFIED absence**: no "noon", "a.m." or "p.m." on statewide pp. 32-54 except the WDU 1 p.m. and camping quiet hours). |
| Falconry, special extended migratory seasons | 30 min before sunrise | sunset | **VERIFIED** [WEB-extended-falconry-seasons]: "Hawking Hours One-half hour before official sunrise to official sunset." |
| Falconry, other game | quarry's hours (by structure) | | **UNVERIFIED**: no falconry hours clause for non-migratory game found in [GUIDE]; OAC 800:25-7-28 (falconry) not opened. |
| Deer, all seasons and weapons | 30 min before sunrise | 30 min after sunset | **VERIFIED** OAC 800:25-7-50(2) (section 1); [GUIDE] p. 35 (PDF 37). |
| Elk, antelope | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GUIDE] p. 35 big-game hours; elk p. 38 (PDF 40) and antelope p. 40 (PDF 42): "For rules on hunter orange, legal hunting methods, public lands, shooting hours ... see Big Game Regulations, pages 35-36." |
| Black bear (archery, muzzleloader) | 30 min before sunrise | 30 min after sunset | **VERIFIED** OAC 800:25-7-67(4) ([PROP25] p. 5); [GUIDE] p. 41 (PDF 43) cross-reference. |
| Mountain lion | no season | | **VERIFIED** [GUIDE] p. 40: "There is no hunting season on mountain lions." |
| **Turkey, fall and spring** | 30 min before sunrise | **conflict: sunset (turkey page) vs 30 min after sunset (big-game page)** | **VERIFIED both**: [GUIDE] p. 42 (PDF 44) and [WEB-turkey-regulations] "SHOOTING HOURS One-half hour before official sunrise to official sunset." But [GUIDE] p. 35 (PDF 37) is headed "BIG GAME REGULATIONS (INCLUDES TURKEY)", says "The regulations on this page apply to all Big Game and Turkey Seasons (pages 36-42)" and gives "One-half hour before official sunrise to one-half hour after official sunset"; the turkey page itself says "For rules on ... shooting hours ... see Big Game Regulations, pages 35-36." OAC turkey section (800:25-7-19 or similar) not opened. **Recommend the stricter sunset close** (standing ruling). Question 9.1. |
| Quail (bobwhite, scaled), pheasant | **sunrise** | sunset | **VERIFIED** [GUIDE] p. 43 (PDF 45) both species: "SHOOTING HOURS Official sunrise to official sunset." Same on [WEB-quail...] and [WEB-pheasant...]. |
| Squirrel, rabbit (cottontail, swamp, jackrabbit) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 49 (PDF 51) "SHOOTING HOURS One-half hour before official sunrise to official sunset." |
| Prairie dog | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 49, same words; plus "unlawful to hunt ... prairie dogs from dark to daylight with the aid of any artificial light and/or any sight dog." |
| Furbearers (bobcat, badger, gray/red fox, mink, muskrat, opossum, otter, weasel; raccoon, beaver, nutria, striped skunk) | **no hours stated; firearm/archery "daylight only"; at night only .22 rimfire + light with hounds** | | **VERIFIED** [GUIDE] p. 50 (PDF 52): "Daylight only: Any legal firearm or archery equipment. • Nighttime only: Hunters may possess a .22 caliber rimfire rifle or .22 caliber rimfire pistol and a light carried on the person while in pursuit of furbearers with hounds during the legal, open furbearer season". "Daylight" is undefined. **UNVERIFIED** in OAC: the current 800:25-7-61(4) legal-means list ([PROP25] pp. 4-5) has no firearm clause; "(F) Any legal firearm or archery equipment" appears there only as a proposed (underlined) addition. |
| Coyote | **no hours** (year-round); night hunting allowed with limits | | **VERIFIED** OAC 800:25-7-60(4) ([PROP25] p. 3): "It shall be unlawful to hunt, take or attempt to take coyotes within the period of dark to daylight with the aid of any artificial light and/or any sight dog. Persons hunting at night must first obtain permission from the County Game Warden. Anyone hunting at night must use a shotgun, utilizing size 6 shot or smaller." [GUIDE] p. 50 prints only the light/sight-dog sentence (omits warden permission and shotgun rule). |
| Feral hog | not game; private land "during daylight hours" (night by landowner exemption); public land 30 min before sunrise to 30 min after sunset | | **VERIFIED** [GUIDE] p. 49: "Feral hogs may be taken year-round on private land during daylight hours"; "SHOOTING HOURS One-half hour before official sunrise to one-half hour after official sunset." Out of scope for game hours. **DISPUTED: see 11.2** |
| Night hunting, general | spotlighting/night optics banned except listed cases | | **VERIFIED** [GUIDE] p. 32 (PDF 34) headlighting rule; 29 O.S. § 5-203.1(A). Landowner nuisance coyote/hog control "day or night", except during deer gun seasons ([GUIDE] p. 32-33). Night-vision and thermal possession banned on WMAs ([GUIDE] p. 32 changes list). |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: COLGS extends the close to 30 minutes after sunset** (Feb. 15 or Feb. 13 to Mar. 30, 2027; section 5).
- **VERIFIED (absence): no statewide opening-day late start, noon opener, fixed-clock open or close, Sunday or weekday closure, or mid-season hours switch.** Searched [GUIDE] pp. 32-54 (PDF 34-56) for "noon", "a.m.", "p.m.", "Sunday", "weekday", "opening day": the only clock times are the WDU 1 p.m. close (p. 47, p. 52) and WMA camping quiet hours. The spring turkey page has no noon close (p. 42).
- **VERIFIED: youth, veteran and active-military waterfowl days use regular waterfowl hours** (no special hours on [GUIDE] p. 46 (PDF 48) or [WEB-youth-veteran...]).
- **VERIFIED: county/zone-scoped seasons (dates, not hours).** Duck seasons differ for the Panhandle counties "(CIMMARON, TEXAS, AND BEAVER COUNTIES)" vs "ZONES 1 & 2 (ALL COUNTIES EXCLUDING CIMMARON, TEXAS, AND BEAVER.)", whose dates are identical ([GUIDE] p. 47). Sandhill crane "west of I-35 only. East of I-35 closed." (p. 48). Jackrabbit closed east of I-35 (p. 49). Pheasant open only in listed counties and parts of five counties "north of State Highway 51" (p. 43). Fall turkey gun closed in 13 listed counties (p. 42). Bear only in listed counties and parts cut by I-40 and US-69 (p. 41). Hours are the same everywhere these seasons are open.
- **VERIFIED: hound hunting of furbearers is a night-only window on four WMAs during deer gun seasons**: Herron Family, Honobia Creek, Three Rivers ("Dogs not permitted on WMA from one hour before sunrise to one hour after sunset during deer gun, deer muzzleloader, antlerless holiday deer gun, and youth deer gun seasons") and Pine Creek (same, without holiday antlerless) — [SAR]. Described in text only (standing ruling).

## 5. 2026-27 season dates

All **VERIFIED** against [SEASONS] (which prints years) and [GUIDE] pages cited; weekdays are derived.

| Season | Dates | Source |
|---|---|---|
| Deer archery | Oct. 1, 2026 - Jan. 15, 2027 | [GUIDE] p. 36-37; [SEASONS] |
| Youth deer gun | Oct. 16-18, 2026 | same |
| Deer muzzleloader | Oct. 24 - Nov. 1, 2026 | same |
| Deer gun | Nov. 21 - Dec. 6, 2026 | same |
| Holiday antlerless deer gun | Dec. 18-31, 2026 | same |
| Elk (open zones, private land): archery / youth gun / muzzleloader / gun / holiday antlerless | Oct. 1, 2026 - Jan. 15, 2027 / Oct. 16-18 / Oct. 24 - Nov. 1 / Nov. 21 - Dec. 6 / Dec. 18-31, 2026; Special Southwest Zone archery Oct. 1-7 and Dec. 12-16, gun Oct. 8-14 and Dec. 17-20 | [GUIDE] p. 38 (PDF 40); [SEASONS] **DISPUTED: see 11.4** |
| Antelope archery; gun (draw/landowner) | Oct. 1-14, 2026; Sept. 3-6, Sept. 7-16, Nov. 28, 2026 - Jan. 15, 2027 | [SEASONS] |
| Bear archery / muzzleloader | Oct. 1-18 / Oct. 24 - Nov. 1, 2026 (rule: "October 1 through the third Sunday in October", OAC 800:25-7-67(1); Oct. 18, 2026 is the third Sunday, derived) | [GUIDE] p. 41; [PROP25] p. 5 |
| Fall turkey archery / gun | Oct. 1, 2026 - Jan. 15, 2027 / Oct. 31 - Nov. 20, 2026 | [GUIDE] p. 42; [SEASONS] |
| **Spring turkey 2027: youth / regular** | **Apr. 10-11, 2027 / Apr. 16 - May 16, 2027 (published)** | [SEASONS] "Youth Turkey Spring Apr 10, 2027 - Apr 11, 2027 Turkey Spring Apr 16, 2027 - May 16, 2027"; [GUIDE] p. 42 prints "April 10-11" and "April 16 - May 16" without a year |
| Quail | Nov. 14, 2026 - Feb. 15, 2027 | [GUIDE] p. 43; [SEASONS] |
| Pheasant | Dec. 1, 2026 - Jan. 31, 2027 | same |
| Dove | Sept. 1 - Oct. 31 and Dec. 1-29, 2026 | [GUIDE] p. 45; [SEASONS] |
| Crow | Oct. 10 - Nov. 16, 2026 and Dec. 9, 2026 - Mar. 4, 2027 | same |
| Woodcock / rail / gallinule / snipe | Nov. 7 - Dec. 21 / Sept. 1 - Nov. 9 / Sept. 1 - Nov. 9 / Sept. 26, 2026 - Jan. 10, 2027 | same |
| September teal / special resident Canada goose | Sept. 12-20 / Sept. 12-21, 2026 | [GUIDE] p. 48; [SEASONS] |
| Ducks, mergansers, coots: Panhandle | Oct. 10, 2026 - Jan. 13, 2027; youth/vet days Oct. 3, 2026 and Jan. 30, 2027 | [GUIDE] p. 47; [SEASONS] |
| Ducks, mergansers, coots: Zones 1 and 2 | Nov. 14 - Dec. 6, 2026 and Dec. 12, 2026 - Jan. 31, 2027; youth/vet days Nov. 7, 2026 and Feb. 6, 2027 | same |
| White-fronted geese | Nov. 7 - Dec. 6, 2026 and Dec. 12, 2026 - Feb. 7, 2027 | [GUIDE] p. 48; [SEASONS] |
| Dark geese; light geese | Nov. 7 - Dec. 6, 2026 and Dec. 12, 2026 - Feb. 14, 2027 | same |
| Sandhill crane (west of I-35) | Oct. 17, 2026 - Jan. 17, 2027 | same |
| **COLGS** | **conflict: [GUIDE] p. 48 "Feb. 13 - March 30, 2027"; [SEASONS] and [WEB-september-teal...] "Feb 15, 2027 - Mar 30, 2027"** | Both VERIFIED. Light goose season runs to Feb. 14, so a Feb. 13 start would overlap it; recommend Feb. 15 (stricter: the 30-minute extension starts later). Question 9.4. |
| Falconry extended (migratory) | ducks/mergansers/coots Zones 1-2 Feb. 1-22, 2027; crane (west of I-35) Jan. 18-31, 2027; gallinule and rail Feb. 1 - Mar. 9, 2027; woodcock Dec. 22, 2026 - Feb. 21, 2027; dove Feb. 18 - Mar. 5, 2027 | [WEB-extended-falconry-seasons] |
| Squirrel | May 15, 2026 - Feb. 28, 2027 | [GUIDE] p. 49; [SEASONS] |
| Rabbit | Oct. 1, 2026 - Mar. 15, 2027 | same |
| Bobcat, badger, foxes, mink, muskrat, opossum, otter, weasel | Dec. 1, 2026 - Feb. 28, 2027; raccoon, beaver, nutria, striped skunk, coyote year-round | [GUIDE] p. 50; [SEASONS] |

## 6. Land with its own hours or closures

All ODWC-managed land and every refuge below is in Oklahoma, so **every clock below is Central (CT)** (section 2). Legal cites are OAC 800:25-7-81 to -157 (one section per area) and 800:30-1-2; I could read only those reprinted in [PROP25]/[PROP30], so for most areas the evidence is ODWC's guide/web text ([SAR] = [GUIDE] pp. 55-71). Derived: every fixed close below is earlier than local sunset on every day it applies (spring sunset is 7:50-8:50 p.m. CDT across the state; Nov.-Feb. sunset is 5:03-6:29 p.m. CST), so these are real cuts, not no-ops. **DISPUTED: see 11.3**

### 6a. Wetland Development Units: waterfowl to 1 p.m. (statewide land class)
- **VERIFIED, legal text:** OAC 800:30-1-2(5) ([PROP30] p. 1): "Shooting hours for waterfowl are ½ hour before official sunrise until 1 p.m. daily." [GUIDE] p. 47 (PDF 49): "shooting hours for waterfowl close at 1 p.m. daily"; key: "Hunting on these areas is limited to half-day hunting: one-half hour before official sunrise to 1 p.m. daily."
- **VERIFIED, the areas** ([SAR], waterfowl entries; counties as printed). "WDU portion(s)" = the 1 p.m. close applies only on the WDU part: Copan WMA (Washington) — portions; Deep Fork WMA (Creek, Okfuskee) — portion, Harold Stuart Marsh refuge closed to waterfowl; Eufaula WMA (Latimer, McIntosh, Okmulgee, Pittsburg) — portions; Fort Cobb WMA (Caddo) — portion; Grassy Slough WMA (McCurtain) — portion; Hugo WMA (Choctaw, Pushmataha) — portions; Hulah WMA (Osage) — portion; Keystone WMA (Creek, Osage, Pawnee) — portions; Love Valley WMA (Love) — portion; McClellan-Kerr WMA (Haskell, Muskogee, Sequoyah, Wagoner) — portions; Mountain Park WMA (Kiowa) — portion; Okmulgee GMA and Okmulgee PHA (Okmulgee) — portion; Oologah WMA (Nowata, Rogers) — portions; Packsaddle WMA (Ellis) — portion; Red Slough WMA (McCurtain) — portion; Waurika WMA (Cotton, Jefferson, Stephens) — portions; Whitegrass Flats WMA (McCurtain) — portion; Wister WMA (Le Flore) — portions. **Whole area, no "portion" qualifier:** Drummond Flats WMA (Garfield); Hackberry Flat WMA (Tillman); Hackberry Flat WRP (Tillman, "Closed Oct. 15 - Jan. 31"); Tishomingo WMU (Johnston); Thunderbird State Park (Cleveland, "Open waterfowl seasons occurring between Sept. 8 and Feb. 15. Hunting hours close at 1 p.m. daily."). 24 entries; the [GUIDE] text has the same count of "close at 1 p.m." (24).
- [GUIDE] p. 47 names the WDUs inside those WMAs (e.g. Fort Cobb "Walnut Slough WDU", Keystone "Boston Pool, Buckeye Creek & Cottonwood Creek WDUs", Wister "Joe Johnson & Fourche Maline WDU"). **VERIFIED.**

### 6b. Upland and spring turkey clock closes on WMAs (VERIFIED, [SAR]; matches [GUIDE] counts: 27 "4:30 p.m.", 21 "7:00 p.m.")
- **Quail and/or pheasant close at 4:30 p.m.** ("Hunting hours close at 4:30 p.m. daily."): Beaver River WMA and its McFarland Unit (Beaver) Q+P; Canton (Blaine, Dewey) Q; Cimarron Bluff (Harper) Q+P; Cimarron Hills (Woods) Q+P; Cooper (Harper, Woodward) Q+P; Dewey County (Dewey) Q; Fort Supply (Woodward) Q+P; Major County (Major) Q; Optima WMA (Texas) Q+P; Rita Blanca (Cimarron) Q+P; Sandhills (Woods) Q+P; Sandy Sanders (Beckham, Greer, Harmon) Q; Schultz (Texas) Q+P; Shorb (Texas) Q+P; Waurika (Cotton, Jefferson, Stephens) Q. Rule text seen for one: OAC 800:25-7-142.1 Shorb ([PROP25]) "Hunting hours close at 4:30 p.m. daily." (pheasant).
- **Spring and youth spring turkey close at 7:00 p.m.**: Altus-Lugert (Greer, Kiowa); Beaver River and McFarland Unit (Beaver); Black Kettle (Roger Mills); Cimarron Bluff; Cimarron Hills; Cooper; Ellis County (Ellis); Fort Cobb (Caddo; OAC 800:25-7-98(5) in [PROP25]: "Turkey-Spring: Same as statewide season dates, 1 tom limit. Hunting hours close at 7:00 p.m. daily."); Fort Supply; Gist (Tillman); Mountain Park (Kiowa); Optima WMA; Packsaddle (Ellis); Rita Blanca; Sandhills; Sandy Sanders; Schultz; Shorb; Washita County (Washita); Waurika. Applies Apr. 10-11 and Apr. 16 - May 16, 2027.
- **OLAP walk-in private land** ([GUIDE] p. 30 (PDF 32); [WEB-olap-regulations-hunting]): "QUAIL, PHEASANT Hunting hours close at 4:30 p.m. daily." and "TURKEY SPRING, YOUTH TURKEY SPRING Hunting hours close at 7 p.m. daily." Access "from two hours before official sunrise to one hour after official sunset." **VERIFIED.**

### 6c. National Wildlife Refuges (VERIFIED, [CFR32] 50 CFR 32.55, plus [SAR])
- **Salt Plains NWR** (Alfalfa): 32.55(e)(1)(i) "We allow hunting from 1/2 hour before legal sunrise until 12 p.m. (noon)." for duck, goose, coot, crane and doves; (e)(2) applies it to quail and pheasant. [SAR]: under "Dove" and under "Quail / Pheasant / Duck, Merganser and Coot / Sandhill Cranes": "Hunting hours close at noon daily."
- **Deep Fork NWR** (Okmulgee/Creek area, county not verified): 32.55(a)(1)(ii) "We allow waterfowl hunting on Fridays, Saturdays, Sundays, and Mondays, from 1/2 hour before legal sunrise until 1 p.m."; (a)(2)(iii) "For raccoon hunting only, we allow hunting from legal sunset to legal sunrise only." (night-only window).
- **Little River NWR**: 32.55(b)(1)(ii) duck "from 1/2 hour before legal sunrise until 12 p.m. (noon) each day."
- **Tishomingo NWR**: 32.55(g)(1)(i) "waterfowl hunters must be off the unit by 1 p.m."
- **Wichita Mountains WR**: 32.55(j)(1)(iii) waterfowl "from 1/2 hour before legal sunrise until 1 p.m."
- **Sequoyah NWR**: 32.55(f)(1)(ii) "We open the refuge to hunting only on Saturdays, Sundays, Mondays, and Tuesdays." (migratory birds; entry from 5 a.m., out by 1 hour after legal sunset). **DISPUTED: see 11.1**
- **Washita NWR**: 32.55(i)(1)(ii) waterfowl and crane "only in designated fields on specified days at specified hours" — hours not in CFR (refuge brochure, not opened).
- Optima and Ozark Plateau NWRs: no hours provisions in 32.55(c), (d).

### 6d. Closures and access rules (summary)
Waterfowl refuge portions (WRPs) are "closed to all public use and access during the period of October 15 - January 31" (OAC 800:30-1-2(4), [PROP30] p. 1, VERIFIED). Many WMAs close small game, waterfowl, quail and hound/predator hunting "during the first nine days of deer gun season" (Nov. 21-29, 2026, derived) or from the archery opener through that point, and close entirely on controlled-hunt dates ([SAR], VERIFIED); these are day closures, not hours. National Forest recreation areas on Ouachita and Black Kettle WMAs are closed to hunting (800:30-1-2(7)(B)). Horses may not be used for hunting on WMAs "during daylight hours during the period of Oct. 1 - Jan. 1 and during spring turkey seasons" ([GUIDE] p. 53) — a method rule.

### 6e. GIS (all queried 2026-12-06)
- **WMA boundaries, VERIFIED:** https://services1.arcgis.com/jRf8jjFwxedITdFe/arcgis/rest/services/Public_WMA_Boundaries/FeatureServer/1 ("Snapshot of WMA Boundaries' Dataset from November 17, 2026"), 105 polygons; fields `WMANAME` (e.g. "Fort Cobb Wildlife Management Area"), `SHORTNAME`, `WMATYPE` (WMA/PHA/WMU/PFA/PFHA/Other), `OWNERSHIP`, `REGION`. All WMAs named in 6a/6b are present by full name (e.g. "Hal and Fern Cooper Wildlife Management Area" for Cooper). **Not present:** Beaver River's McFarland Unit as its own feature (only "Beaver River Wildlife Management Area"), Thunderbird State Park, Okmulgee GMA/PHA split (one "Okmulgee Wildlife Management Area"), the WRPs, any NWR.
- **Special Use Areas, VERIFIED:** https://services1.arcgis.com/jRf8jjFwxedITdFe/arcgis/rest/services/Special_Use_Areas/FeatureServer/0 , 107 polygons, `AREATYPE` = Non-Ambulatory Area (53), Safety Zone (31), Waterfowl Refuge (11), Walk-In turkey (6), Hunting Area (4); `NAME`, `WMANAME`. Last data edit 2019-08-29. **No WDU polygons.**
- **OLAP walk-in tracts, VERIFIED:** https://services1.arcgis.com/jRf8jjFwxedITdFe/arcgis/rest/services/OLAP_UpdatedLayers_062626_PublicView/FeatureServer/7 ("OLAP_Access_062626", 215 polygons; `OLAPID`, `AccessType`, `WIASeason`, `Species`). Last data edit Dec. 2026.
- **NWRs, VERIFIED:** https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 , `ORGNAME`; Deep Fork, Little River, Optima, Ozark Plateau, Salt Plains, Sequoyah, Tishomingo, Washita NWRs and Wichita Mountains WR all present.
- **Not found:** any WDU boundary layer (searched the ODWC ArcGIS org for "WDU", "Wetland Development", "waterfowl"; only a blinds layer exists). Without it the 1 p.m. close on the "WDU portion" WMAs cannot be drawn exactly.

## 7. Validity and publication timing

- **VERIFIED: the guide is the 2026-27 edition, effective July 1, 2026.** [GUIDE] p. 1 (PDF 3): "Effective date of this guide: July 1, 2026, unless otherwise noted." Cover "2026-2027"; PDF created 2026-07-29. [LAND] links it as "Download 2026-27 Regulations (PDF)", though its intro text still says "publishes the 2025-26 Oklahoma Fishing & Hunting regulations" (stale wording).
- **VERIFIED: licenses run on the calendar year unless noted.** [GUIDE] p. 8 (PDF 10): "UNLESS OTHERWISE NOTED BELOW, ALL LICENSES ARE VALID FROM JAN. 1- DEC. 31"; waterfowl license and crane permit "Valid July 1 through the following June 30" (p. 43). Seasons in the guide run from Sept. 2026 through May 16, 2027 (spring turkey), so a regulation window of **July 1, 2026 - June 30, 2027** fits everything; the app's `REGS_2026` (Aug. 1, 2026 - July 31, 2027) also covers every 2026-27 season.
- **VERIFIED: the rule-change pipeline.** [PUBMEET]: "2027 Rule Change Proposals ... Comments will be accepted through Nov. 6, 2026"; public hearing Nov. 5, 2026. [AGENDA] lists no change to any statewide hours rule; changes touch area seasons (e.g. 800:25-7-98 Fort Cobb, -139 Salt Plains, -142.1 Shorb) and the WDU/WMA chapter.
- **UNVERIFIED: when 2027 permanent rules take effect and when the 2027-28 guide appears.** Inferred from the 2026 file dates: guide created late July, effective July 1. Not stated as a schedule anywhere I read.

## 8. Official source list (pollable)

1. ODWC hunting regulations landing page (links the yearly PDF): https://www.wildlifedepartment.com/hunting/regs
2. Yearly guide PDF (filename changes yearly): https://www.wildlifedepartment.com/Magazine/2026/2026-27%20Oklahoma%20Fishing%20and%20Hunting%20Regulations.pdf
3. Dated season list: https://www.wildlifedepartment.com/hunting/seasons
4. Per-topic regulation pages: `https://www.wildlifedepartment.com/hunting/regs/<slug>` (slugs in Sources; key ones turkey-regulations, big-game-regulations, migratory-game-bird-regulations, september-teal-geese-sandhill-cranes, olap-regulations-hunting, department-managed-area-rules)
5. Area special regulations (structured, 13 pages): https://www.wildlifedepartment.com/hunting/regs/public-hunting-areas-special-regulations?page=0 ... ?page=12
6. Rule-change proposals / public comment: https://www.wildlifedepartment.com/public-meeting ; regulation-change summary: https://www.wildlifedepartment.com/hunting/regs/regulation-changes
7. Oklahoma Administrative Code, Title 800 (official; blocked to automated fetch): https://rules.ok.gov/code
8. Oklahoma Statutes Title 29 index: https://www.oscn.net/applications/oscn/index.asp?ftdb=STOKST29&level=1 ; 25 O.S. § 90.29: https://www.oscn.net/applications/oscn/DeliverDocument.asp?CiteID=495505
9. 50 CFR 32.55: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.55
10. 49 CFR 71.7: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.7
11. GIS: `https://services1.arcgis.com/jRf8jjFwxedITdFe/arcgis/rest/services/{Public_WMA_Boundaries/FeatureServer/1, Special_Use_Areas/FeatureServer/0, OLAP_UpdatedLayers_062626_PublicView/FeatureServer/7}` (the OLAP service name carries a date and will change); FWS layer above.

## 9. Open questions / not verified

1. **Turkey close: sunset or 30 minutes after sunset?** The guide's turkey page says sunset; its big-game page (which "INCLUDES TURKEY") says 30 minutes after; OAC unread. Recommend **sunset** (stricter, and it is the species-specific text) until the OAC turkey section is read.
2. **What is "official sunrise"?** Undefined in everything read. Recommend local astronomical sunrise/sunset (NOAA/USNO standard) at the hunter's spot.
3. **Kenton / Cimarron County clock.** Legally Central. If Kenton informally keeps Mountain time, a hunter there reading a 4:30 p.m. or 7:00 p.m. close on a Mountain-time phone would be an hour late. Recommend: show Central, and add a note for Cimarron County that all clock times are Central. Not verified that the informal practice exists.
4. **COLGS start: Feb. 13 (guide) or Feb. 15 (web, seasons page)?** Recommend Feb. 15.
5. **Coyote at night:** OAC requires County Game Warden permission and a shotgun with #6 or smaller shot; the guide omits both. Recommend showing the OAC conditions in the note (stricter).
6. **Furbearer "daylight only" for firearms/archery:** guide-only, and "daylight" is undefined. Recommend describing it in the note as daytime, without computing a window.
7. **WDU portions:** no public polygon for the WDU parts of the 19 "portion" entries (18 WMAs). Recommend: draw the whole WMA with the 1 p.m. close as a site note ("on the WDU portion"), not a headline change, unless ODWC supplies WDU polygons.
8. **Falconry hours for non-migratory game** (OAC 800:25-7-28) not read.
9. **Tribal land.** Large parts of Oklahoma are reservation land; tribal hunting codes and state-tribal compacts were not researched. Recommend a note that tribal rules may differ for tribal members and on tribal trust land.
10. **Washita NWR "specified hours"** and all NWR hunt brochures not opened.
11. **Ordinary DST observance** not directly sourced (only 25 O.S. § 90.29).
12. **2027 permanent-rule effective date** and next guide date not sourced.

**Needs hand download** (official sites that refused automated fetches):
- Oklahoma Administrative Code, Title 800, chapters 25 and 30, from https://rules.ok.gov/code (API https://rules.ok.gov/api/rules/title/800/download/pdf returned Cloudflare 403). Needed for: turkey hours (800:25-7, turkey part), migratory hours (800:25-5), small game, furbearer legal means, falconry (800:25-7-28), definitions, and the area sections 800:25-7-81 to -157 not reprinted in [PROP25]. No archive copy exists.

## 10. Engine fit

Read-only: `ducktyping/public/shooting-hours-states.js` header comment and helpers (lines 1-89), the KY entry (lines 664-740) and the PA entry (lines 742-814).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'CT'` (or omitted), no `tzCounties`, no `tzSplit` — whole state Central.
- `regs: REGS_2026` covers every 2026-27 season (or a July 1 - June 30 window to match the guide's effective date).
- Waterfowl / migratory: `SR(-30)`-`SS(0)`; teal and September goose use the same rule (no sunrise-only teal).
- `lightgoose`: `SR(-30)`-`SS(30)`, `season: [D(2027,2,15), D(2027,3,30)]` (per question 9.4).
- Deer / elk / antelope / bear: `SR(-30)`-`SS(30)`.
- Turkey: `SR(-30)`-`SS(0)` (per 9.1), seasons fall archery Oct. 1 - Jan. 15, fall gun Oct. 31 - Nov. 20, youth Apr. 10-11, 2027, spring Apr. 16 - May 16, 2027.
- Quail / pheasant: `SR(0)`-`SS(0)` with their seasons (like KY's crane rule).
- Squirrel / rabbit / prairie dog: `SR(-30)`-`SS(0)`.
- `none: true` for coyote, furbearers, raccoon, with note text (coyote night conditions; furbearer daylight-only firearms; hound .22 at night).
- `siteRules` with `own: true` and `CLOCK(13)` closes for WDU WMAs, Thunderbird SP, Tishomingo WMU and NWRs (Deep Fork, Tishomingo, Wichita Mountains); `CLOCK(12)` for Salt Plains (waterfowl, dove, quail, pheasant, crane) and Little River; `CLOCK(16,30)` for quail/pheasant and `CLOCK(19)` for spring turkey on the listed WMAs, keyed to `WMANAME` in Public_WMA_Boundaries layer 1 and `ORGNAME` in the FWS layer; OLAP tracts keyed to the OLAP layer. Spring turkey 7 p.m. windows `[[D(2027,4,10),D(2027,4,11)],[D(2027,4,16),D(2027,5,16)]]`.
- County-scoped duck dates (Panhandle vs rest) — hours identical, only season status differs.
- `sources` / `watch` map onto section 8.

**Needs something new**
1. **weekday-site-closure** — Deep Fork NWR waterfowl Fri-Mon only; Sequoyah NWR hunting Sat-Tue only.
2. **night-only-window** — Deep Fork NWR raccoon (legal sunset to legal sunrise only); furbearer hounds on four WMAs during deer gun seasons (no dogs 1 h before sunrise to 1 h after sunset); text only per standing ruling.
3. **zone-scoped-override** — the WDU 1 p.m. close applies to a non-county sub-area with no published polygon; also crane/jackrabbit seasons split by I-35, pheasant by SH 51, bear by I-40/US-69 (season scope only).
4. **site-polygon-gap** (new label) — WDUs, Okmulgee GMA vs PHA, Thunderbird State Park and the WRPs are not in ODWC's public WMA layer; site data would need hand-drawn or requested polygons.
5. **tribal-land** — reservation/trust land notes (question 9.9).
6. **site-tz-override** — only if a ruling on Kenton (9.3) wants a Mountain-time display note for Cimarron County; legally not needed.

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** Every claim tagged VERIFIED in sections 1-4 was re-opened. In sections 5-6 I checked every claim, hours or not (see the tally at the end). Method:
- [GUIDE]: `pdftotext` (raw and `-layout`), split into one file per page. I checked the printed page against the PDF page on PDF 3, 6, 10, 37, 46, 51 and 52, and "printed = PDF - 2" held on all of them. I read PDF 3, 10, 32, 34-37, 40, 42-52, 54-55 and 57-73 in full or for the cited passages. I counted "official sunrise" (11), "4:30 p.m." (27), "7:00 p.m." (21) and "close at 1 p.m." (24, PDF 57-73) myself.
- [PROP25]/[PROP30]: text extraction, plus rendered PNGs of Ch25 pp. 2, 3, 4, 5, 9, 14, 15 and Ch30 p. 1, to look for strike/underline marks. 800:25-7-50(2), -60(4), -67(4), -98(5), -142.1(2) and 800:30-1-2(4), (5), (7)(B) carry no markup. 800:25-7-61(4)(F) is underlined (proposed), as the sheet says.
- [SAR]: parsed all 13 saved pages (127 unique areas) and searched every entry for "close at", "noon", "a.m.", "p.m.", "sunrise", "sunset", "daylight" and the weekday names.
- [WEB-x] (17 pages), [SEASONS], [LAND], [PUBMEET]: converted to text and searched for the same words.
- [OSCN] four statutes; [CFR49] § 71.5-71.7 text; [CFR32] full § 32.55 text.
- GIS layers re-queried live: WMA count and fields, service description, Special Use counts by AREATYPE and last edit date, OLAP count, FWS ORGNAMEs. ArcGIS org search for "WDU", "Wetland Development" and "waterfowl".
- Federal Register API for 2025-26 rules amending 50 CFR 32. Neither the 2025-26 rule (FR Doc 2025-16440) nor the 2026-27 rule (FR Doc 2026-17895, eff. 2026-08-31) amends § 32.55.
- Sun arithmetic recomputed with the NOAA solar-position algorithm (zenith 90.833°, upper limb with refraction).

**Disputed claims**

1. **§6c Sequoyah NWR, "(migratory birds; entry from 5 a.m., out by 1 hour after legal sunset)".** The Saturday-Tuesday limit and the entry/exit window are not limited to migratory birds. 50 CFR 32.55(f)(2)(i), upland game (squirrel, rabbit): "The conditions set forth at paragraphs (f)(1)(i) through (vi) of this section apply." (f)(3)(i), big game (deer, turkey, feral hog): "The conditions set forth at paragraphs (f)(1)(i) through (iii) and (vi) of this section apply." [SAR] Sequoyah NWR: "Unless otherwise provided, hunting is permitted on Saturday, Sunday, Monday and Tuesday only and in designated areas only." OAC 800:25-7-142(b) ([PROP25] p. 14, no markup) says the same: "... in designated areas on Saturdays, Sundays, Mondays and Tuesdays only." The day closure applies to every species hunted on the refuge. Section 10 item 1 ("Sequoyah NWR hunting Sat-Tue only") is worded correctly.
2. **§3 feral hog row, "public land 30 min before sunrise to 30 min after sunset".** [GUIDE] p. 49 (PDF 51) prints the hog line "SHOOTING HOURS One-half hour before official sunrise to one-half hour after official sunset." with no public-land qualifier. Its PUBLIC LANDS paragraph adds: "during any open deer and/or turkey season, only appropriate methods, hunting hours and legal equipment for that deer and/or turkey season are authorized for taking or pursuing feral hogs." It also says: "Pursuit of hogs with dogs and the pursuit of hogs at night are prohibited during all deer and turkey seasons on department-managed lands. Pursuit of hogs at night during any other time of the year has the following restrictions: • Use of a firearm is prohibited". So on Department land during turkey season the hog close follows turkey hours (sunset, by the turkey page), not 30 minutes after sunset. Low impact, because the sheet treats hogs as out of scope.
3. **§6 intro, derived "spring sunset is 7:50-8:50 p.m. CDT across the state; Nov.-Feb. sunset is 5:03-6:29 p.m. CST".** Recomputed at the state's corners:
   - Apr. 10 - May 16, 2027: sunset runs from 7:45 p.m. CDT (SE corner, McCurtain Co., 33.64N 94.49W, Apr. 10) to 8:54 p.m. CDT (NW corner, Cimarron Co., 37.00N 103.00W, May 16).
   - Nov. 1, 2026 - Feb. 28, 2027: sunset runs from 5:01 p.m. CST (NE corner, 37.00N 94.62W, about Dec. 6) to 6:46 p.m. CST (Panhandle west line, Feb. 28). If the window ends at the Feb. 15 quail close, the latest sunset is 6:33 p.m.
   - The sheet's ranges are off by 2-17 minutes. The conclusion still holds: 7:00 p.m. is before 7:45 p.m., 4:30 p.m. is before 5:01 p.m., and the 1 p.m. and noon closes are always before sunset.
4. **§5 elk row, Special Southwest Zone dates.** The list is incomplete. [GUIDE] p. 38 (PDF 40), SPECIAL SOUTHWEST ZONE (Caddo, Comanche, Kiowa private land): "• Archery: Oct. 1-7 and Dec. 12-16. • Muzzleloader: Season closed. • Gun: Oct. 8-14 and Dec. 17-20, 2026. • Youth Elk Gun: Oct. 16-18. • Additional Antlerless Gun Season: Nov. 21 - Dec. 6, 2026 and Jan. 1-31, 2027; antlerless only."
   - The row leaves out the youth gun season, both antlerless gun windows and the closed muzzleloader season. The Jan. 1-31, 2027 window runs past the Jan. 15 end the sheet gives for elk.
   - These zone dates are not on [SEASONS]. The seasons poster linked from [SEASONS] says to "Consult the most current Oklahoma Fishing & Hunting Regulations Guidebook for the Special Southwest Zone dates". So the row's "[SEASONS]" cite does not cover them.
   - Hours are unaffected: big-game hours apply, 30 minutes before sunrise to 30 minutes after sunset.

Confirmed within rounding: §1 derived Dec. 21, 2026 sunrise is 7:20.6 a.m. CST at Idabel and 7:58.9 a.m. CST at Boise City, a 38-minute spread (sheet: "about ... 39-minute"). From the SE corner to Kenton the spread is about 41 minutes. Also confirmed: the Oct. 18, 2026 third Sunday, the Nov. 21-29 first nine days of deer gun, and Feb. 13, 2027 overlapping the Feb. 14 light-goose close.

**Could not re-open (not disputes)**
- OAC Title 800 at https://rules.ok.gov/code still answers with a Cloudflare "Attention Required!" HTTP 403 (checked once, 2026-12-06). The Internet Archive CDX API returned HTTP 503 "Temporarily Offline", so I could not re-check the sheet's statement that no archive copy exists. No VERIFIED claim in the sheet depends on rules.ok.gov, because every OAC quote came from ODWC's proposal reprints, which I re-opened.
- Kenton/Cimarron County informal Mountain time (UNVERIFIED in the sheet): no official source exists to open.
- Washita NWR "specified days at specified hours" brochure: not opened by the researcher; I did not open it either.

**Omissions found**
1. **Sooner Lake (Pawnee, Noble) waterfowl on four days a week only.** [SAR], and the same text in [GUIDE] pp. 55-71: "Closed to all seasons except waterfowl. ... Duck, Merganser and Coot: Hunting by permit only in designated areas; Tuesday, Thursday, Saturday, Sunday." This is a weekday closure on an ODWC-listed area. It is missing from §6 and from §10 "weekday-site-closure". Sooner Lake is also not a feature in the Public_WMA_Boundaries layer, so it is a site-polygon gap as well.
2. **Feral hogs on Department-managed land** ([GUIDE] p. 49). During deer and turkey seasons, hogs may be taken only within that season's hunting hours, and night pursuit is banned. Outside those seasons, night pursuit is allowed but without a firearm. See 11.2.
3. **Elk Special Southwest Zone windows**, including Jan. 1-31, 2027 antlerless gun. See 11.4.
4. **WMA shooting-range and archery-range hours** ([GUIDE] p. 53 (PDF 55); [WEB-department-managed-area-rules]): "Shooting hours are official sunrise to thirty minutes after official sunset, daily." This covers target shooting, not hunting. It is a sun-based hours rule the sheet does not mention.
5. **Big-game method rule tied to the sun** ([GUIDE] p. 35): light-enhancement devices (nightscopes) are illegal "from sunset to sunrise" in archery, gun and muzzleloader seasons. It is a method rule, but it uses bare sunset/sunrise.
6. **Camp Gruber (CGTC, Muskogee) access clock** ([SAR]; OAC 800:25-7-86.1 in [PROP25]): "Selected CGTC gates will open no later than 8 a.m. the day before the start of each designated hunting season"; gates close "starting at 10:00 p.m.", and the last gate "at midnight". These are access times, not shooting hours.
7. **Two minor NWR provisions.** 50 CFR 32.55(e)(1)(ii), Salt Plains: "We open public hunting areas to all access 2 hours prior to legal shooting time, and close those areas at 12 p.m. (noon)." 32.55(b)(2)(iii), Little River: beaver, raccoon and coyote only "as incidental take to any daytime established refuge hunt".

**Edition check per main source** (live fetch 2026-12-06, `curl --limit-rate 1M`)
- [GUIDE]: the live file has the same SHA-256 (bf13c1f5...9128), size (16,166,064 bytes) and Last-Modified (2026-07-31) as the saved copy. The live landing page links it as "Download 2026-27 Regulations (PDF)". It is the edition in force (effective July 1, 2026). No errata or corrections link appears on the landing or regulation-changes page. No -live copy was needed.
- [LAND], [SEASONS], [PUBMEET], all 17 [WEB-x] pages and all 13 [SAR] pages: the live pages are byte-identical to the saved copies.
- [PROP25], [PROP30], [AGENDA]: the live files linked from /public-meeting are byte-identical. They are 2027 proposals (comment period closed Nov. 6, 2026). The unmarked text they reprint is the rule now in force until the 2027 changes are adopted.
- [OSCN] 29 O.S. §§ 2-121.1, 5-203.1, 5-401 and 25 O.S. § 90.29: the live pages are byte-identical to the saved copies.
- [CFR49] and [CFR32]: the live eCFR XML for 2026-12-03 is byte-identical. eCFR reports Titles 49 and 50 up to date as of 2026-12-03. § 32.55 was last amended 2021-08-31, and the 2025-26 and 2026-27 station-specific FR rules do not touch it.
- OAC Title 800 (rules.ok.gov): could not be checked (403).

Tally: 84 claims checked (sections 1-6, plus the source-hierarchy disclaimer); 80 confirmed, 4 disputed.

## 12. Live check from hand downloads (2026-12-07)

The owner saved the whole of OAC Title 800 from rules.ok.gov on 2026-12-07 as one HTML file (`shooting-hours-sources/OK/hand/Title_800.html`, about 132,000 words). This is the first time the official rule text has been read.

**Currency caveat:** the newest "eff" date in any source note in the file is in 2023 (none for 2024, 2025 or 2026). Either the export omits recent amendments or the hours sections have not been amended since; the file cannot show which.

**Result: every hours rule in section 3 matches the rule text, and the turkey conflict is settled.**

| Section | Text | Effect on this sheet |
|---|---|---|
| 800:25-7-19(2) Wild turkey, general provisions | "The hunting hours shall be one-half hour before sunrise to sunset." | Settles open question 1: turkey closes at sunset, fall and spring. |
| 800:25-7-50 Deer; 800:25-7-67 Bear | "one-half hour before sunrise to one-half hour after sunset" | As quoted. |
| 800:25-7-20 Squirrel; 800:25-7-21 Rabbit; 800:25-7-45 Crow | "one-half hour before sunrise to sunset" | Confirms the guide. |
| 800:25-7-12 Pheasant; 800:25-7-22 Quail | "Official sunrise to official sunset." | Confirms the guide. |
| 800:25-5-2.2 Migratory game birds, general | "Unless otherwise provided, the hunting hours shall be one-half hour before official sunrise to official sunset." | Confirms. |
| 800:25-7-28 Falconry | "The hunting period shall be sunrise to sunset." | New: fills the UNVERIFIED falconry row for non-migratory game. |
| 800:30-1-2 Department lands | "Shooting hours for waterfowl are ½ hour before official sunrise until 1 p.m. daily." | As quoted. |
| 800:25-7-60 Coyote | "within the period of dark to daylight with the aid of any artificial light and/or any sight dog" | As quoted. |

- **No definition.** Title 800 nowhere defines "sunrise", "official sunrise", "sunset" or "daylight" (searched for defining sentences). The local-sun model stands.
- Area-specific hours seen and not yet compared with section 6: 800:25-1-4 (Lake Thunderbird State Park waterfowl, to 1:00 p.m.), 800:25-5-63 (to 11:30 a.m.), 800:25-5-87 (to noon, seven days a week), 800:25-5-94 (to sunset on Tuesdays, Thursdays, Saturdays and Sundays), 800:25-7-180 (walk-in access from two hours before official sunrise to 60 minutes after official sunset) and 800:30-1-16 (shooting ranges).

## 13. Area-specific hours rules compared with section 6 (2026-12-07, afternoon)

**Result:** five of the six area sections seen in section 12 match what section 6 already holds. One adds something: the state rule gives Washita refuge an 11:30 a.m. close, which the sheet did not have.

All from `OK/hand/Title_800.html`.

| Rule | Text | Against section 6 |
|---|---|---|
| 800:25-1-4(d), Lake Thunderbird State Park waterfowl | "Hunting hours are one-half hour before official sunrise to 1:00 p.m. daily." Open "during waterfowl seasons occurring between September 8 and February 15". | **Matches** the special-area page ("Hunting hours close at 1 p.m. daily"). |
| 800:25-5-87, Salt Plains refuge | "Hunting hours will be one-half hour before official sunrise to noon and will be open seven (7) days per week." | **Matches** the noon close from 50 CFR 32.55(e) and the special-area page. |
| 800:25-5-94(c), Sooner Lake | "Hunting hours are one-half hour before official sunrise to sunset on Tuesdays, Thursdays, Saturdays, and Sundays." (last amended eff. 9-11-21) | **Matches** 11's weekday finding. The daily hours are the statewide waterfowl hours; only the open days differ. |
| 800:25-7-180(c), OLAP walk-in areas | "Access is allowed from two hours before official sunrise to 60 minutes after official sunset unless stated otherwise in the OLAP map directory and/or on posted signs". | **Matches** section 6. Access hours, not shooting hours. |
| 800:30-1-16, shooting ranges | "Shooting hours are official sunrise to thirty minutes after official sunset, daily." | Target ranges, not hunting. Out of scope. |
| **800:25-5-63(c), Washita refuge** | "Hunting hours are one-half hour before sunrise to 11:30 a.m." Goose and sandhill crane, by permit, on a designated part of the refuge (800:25-5-62); dates "determined annually by the Refuge Manager". Last amended eff. 6-13-91. | **New.** Section 6 had only the federal "specified days at specified hours" and an unopened brochure. |

**Washita, how far to trust it.** The rule is 35 years old, and the agency's own 2026-27 special-area entry does not repeat the 11:30 close: it says "Waterfowl: Goose, Duck, Merganser. Contact the refuge for designated days and special restrictions." The entry lists duck, which the 1991 rule does not cover. So the 11:30 a.m. close is real rule text, but the refuge may run the hunt differently today. Recommended: a Washita refuge warning that waterfowl and crane hunting is by refuge permit on set days, with 11:30 a.m. as the close shown, because it is the only published time and it is the stricter reading. The refuge's current hunt sheet is still unread.

## Top-up 2026-12-08

Read from the saved sources only (special-area entries = `ODWC_special-area-regs_web/page0-12.html`, [SAR]; 50 CFR 32.55 = [CFR32]; OAC = `hand/Title_800.html`; ODWC GIS through the land file).

- Goose seasons, statewide: "Canada goose Sep 12, 2026 - Sep 21, 2026 Statewide"; "White-Fronted Geese Nov 7, 2026 - Dec 6, 2026 Dec 12, 2026 - Feb 7, 2027 Statewide"; "Dark Geese ... Nov 7, 2026 - Dec 6, 2026 Dec 12, 2026 - Feb 14, 2027 Statewide"; "Light Geese ... Nov 7, 2026 - Dec 6, 2026 Dec 12, 2026 - Feb 14, 2027 Statewide". [WEB-september-teal-geese-sandhill-cranes]
- Rails, snipe, woodcock dates: "Woodcock Nov 7, 2026 - Dec 21, 2026 Rail Sep 1, 2026 - Nov 9, 2026 Snipe Sep 26, 2026 - Jan 10, 2027 Gallinule Sep 1, 2026 - Nov 9, 2026". [SEASONS]
- Prairie dog: "Open year-round, except it is unlawful to hunt ... prairie dogs from dark to daylight with the aid of any artificial light and/or any sight dog." [WEB-small-game-regulations]
- [SAR] page header: "Areas are closed to all activities during controlled hunts and other listed closure dates." and "If species or season is not listed, refer to statewide seasons and regulations."
- The WMA deer-gun duck closures name "Duck, Merganser and Coot", not geese (Altus-Lugert, Beaver River and McFarland, Black Kettle, Cimarron Bluff, Cimarron Hills, Cooper, Ellis County, Fort Supply, Packsaddle, Rita Blanca, Sandhills, Sandy Sanders). Schultz alone says "Waterfowl; Sandhill Cranes ... Closed during deer gun season". [SAR]
- Controlled-hunt days closed to all activities on drawn WMAs: Beaver River and Canton and Sandhills Nov. 21-22; McFarland Unit Oct. 16-18 and Nov. 21-22; Okmulgee GMA Oct. 31-Nov. 1, Nov. 7-8, Nov. 14-15; Hugo Dec. 11-13, 2026. [SAR]
- All-season closures in drawn WMA entries not shown before: "Rail; Gallinule" closed on Major County, Optima, Rita Blanca, Schultz, Shorb; "Woodcock" closed on Gist; "Prairie dog hunting is closed" on Beaver River, Cooper, Sandy Sanders ("The Prairie Dog Refuge is closed to prairie dog hunting" on Canton); "Closed to all hog hunting" / "Feral Hog" on Hackberry Flat, Sandy Sanders, Waurika. Cimarron Bluff and Cimarron Hills: "Dove; Rail; Gallinule Closed during deer muzzleloader season." Okmulgee GMA and PHA close rails and gallinules from the archery opener through the first nine days of deer gun season. [SAR]
- Waterfowl Refuge Portions: OAC 800:30-1-2(4) "A designated Migratory Bird Refuge or Waterfowl Refuge Portion (WRP) is closed to all public use and access during the period of October 15 - January 31, except as specifically permitted by Commission action or special hunt permittee's on days of their hunt unless specifically noted otherwise." Entries: Canton WRP, Hackberry Flat WRP, Hugo WRP, McClellan-Kerr WRP, Red Slough WRP, Wister WRP, Fort Gibson WRP ("Closed Oct. 15 - Jan. 31"; all-season closed lists: Canton WRP quail, pheasant, snipe, woodcock; Hackberry Flat WRP sandhill cranes, every turkey season, feral hog; Hugo WRP and Wister WRP snipe, woodcock; Fort Gibson WRP every deer and turkey season). [SAR]
- Deep Fork WMA: "The Harold Stuart Marsh (Refuge Unit) is closed to all waterfowl hunting." McClellan-Kerr WMA: "Vann's Lake Refuge is closed to public access except for controlled hunt permittees on the days of their hunt." Keystone WMA: "That portion of the Arkansas Arm of the Keystone WMA that was previously the Waterfowl Refuge is open to restricted hunting." [SAR]
- GIS: ODWC Special_Use_Areas FeatureServer/0, AREATYPE 'Waterfowl Refuge': 11 features (Canton Waterfowl Refuge Portion, Fort Gibson Waterfowl Refuge, Hackberry Flat WRP, Harold Stuart Waterfowl Refuge, Keystone WRP, Lake Ellsworth Waterfowl Refuge, Lyndol Fry WRP, Red Slough WRP, Vann's Lake Waterfowl Refuge, Webbers Falls WRP, Wister WRP). Lyndol Fry lies wholly in Hugo WMA and Webbers Falls wholly in McClellan-Kerr WMA (each the only WRP feature there), read as the Hugo and McClellan-Kerr WRPs (derived from the geometry). The layer has no feature for Canton's Prairie Dog Refuge, McClellan-Kerr's lands west of new U.S. 69 or Black Kettle's recreation areas.
- 50 CFR 32.55(c) Optima NWR: mourning dove; "ring-necked pheasant, bobwhite and scaled quail, cottontail rabbit, and jackrabbit ... only shotguns"; "white-tailed deer, mule deer, and turkey ... archery and shotguns during spring turkey season ... only archery hunting during fall seasons." [SAR] Optima NWR: "All hunting is restricted to shotgun or archery only"; closes waterfowl, cranes, rails, snipe, woodcock, crow, squirrel, fall turkey; "Quail Closed to non-resident hunting February 1-15"; "Turkey Spring; Youth Turkey Spring Controlled hunts only."
- 50 CFR 32.55(d) Ozark Plateau NWR: "cottontail rabbit and gray and fox squirrel ... signed refuge hunt brochure ... We prohibit falconry"; "white-tailed deer and feral hogs ... only allow the use of archery equipment ... incidental take of feral hogs during the deer, rabbit, and squirrel hunting seasons." [SAR] Sally Bull Hollow Unit closes duck, dove, quail, rails, snipe, crow and every turkey and deer gun season.
- 50 CFR 32.55(b)(2)(i): "We open squirrel season from May 15 through the Friday before the State deer muzzleloader season. We reopen squirrel season on the Monday after the last refuge controlled deer hunt through January 31." [SAR] Little River NWR: "Closed the Friday before deer muzzleloader season through the Sunday after the last controlled deer hunt". With muzzleloader Oct. 24 and the last fall controlled hunt Nov. 6-8, 2026: closed Oct. 23-Nov. 8, 2026 (derived; not a published date).
- 50 CFR 32.55(f)(2)(iv) Sequoyah: "The east portion of the Sandtown Bottom Unit and the portion of Robert S. Kerr Reservoir, from Tuff boat ramp to the confluence of Vian Creek, are designated as a waterfowl sanctuary that we close to all entry ... from September 1 through March 31."
- OAC 800:25-5-95: "Species which may be hunted on Sooner Lake are all legal waterfowl (ducks and geese) and coots".
- Derived: "the first nine days of deer gun season" = Nov. 21-29, 2026 from the published Nov. 21-Dec. 6 deer gun season; no source on disk prints Nov. 21-29 as that span.


## Season audit fixes 2026-12-09

- fall gun turkey: guide p. 42 confirmed (13 counties closed to fall gun; archery Oct. 1-Jan. 15 statewide). Archery is open in those counties, so no day shown in season is closed; no season change. The 13 counties are now named in bold in the note.

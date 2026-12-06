# Kentucky: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-05. Every point is tagged **VERIFIED** (I opened the official source in this session; URL, page/section and a short quote given) or **UNVERIFIED**.

## Sources and how they were read

Source keys used below (full pollable list in section 8):

- **[FALL]** KDFWR, *Kentucky Hunting & Trapping Guide, Regulations Summary, August 2026 – March 2027*, https://fw.ky.gov/Hunt/Documents/huntingguideentire.pdf . 41 pp; cover banner "Updated December 2026"; PDF metadata created 2026-12-03. PDF page 2 is an unnumbered "Mid-season addendum ... New hunting regulations effective November 5, 2026". **Printed page = PDF page − 3**; cited as "p. 19 (PDF 22)".
- **[MIG]** KDFWR, *Kentucky Hunting Guide for Migratory Birds and Waterfowl, Regulations Summary, September 2026 – March 2027*, https://fw.ky.gov/Hunt/Documents/waterfowlguide.pdf (20 pp; metadata created 2026-10-15). The "Dove Guide" link (https://fw.ky.gov/Hunt/Documents/DoveGuide.pdf) serves the same 20-page guide (identical text, different file hash). **Printed page = PDF page − 2**.
- **[SPRING]** KDFWR, *Kentucky Spring Hunting Guide, Regulations Summary, March – June 2026*, https://fw.ky.gov/Hunt/Documents/springhuntingguideentire.pdf (17 pp; metadata 2026-04-20). This is **last** spring's guide; the March–June 2027 edition is not published. Printed page = PDF page − 2.
- **[PL]** KDFWR *Public Lands Hunting* section reprint, https://fw.ky.gov/Hunt/Documents/public-lands-print.pdf (11 pp; metadata 2026-12-02).
- **[KAR]** 301 KAR (Kentucky Administrative Regulations), current engrossed text downloaded from the Legislative Research Commission, https://apps.legislature.ky.gov/law/kar/titles/301/002/ (regulation pages link the PDF, e.g. 2:221 → https://apps.legislature.ky.gov/law/kar/downloads/docs/16176/document.engrossed.pdf). Last-effective dates read from each regulation's history line (listed where cited). Proposed ("REG") versions also read where they exist.
- **[KRS]** KRS 150.010 (definitions) https://apps.legislature.ky.gov/law/statutes/statute.aspx?id=55354 and KRS 150.360 https://apps.legislature.ky.gov/law/statutes/statute.aspx?id=56841 (effective April 10, 2026).
- **[CFR49]** 49 CFR 71.5, eCFR API, point-in-time 2026-12-01.
- **[CFR50]** 50 CFR 32.36 (Kentucky refuges), with cross-references 32.61(f) (Reelfoot) and 32.67(b) (Ohio River Islands), eCFR API, 2026-12-01.
- **[GIS]** Commonwealth GIS server, `https://kygisserver.ky.gov/arcgis/rest/services/WGS84WM_Services/...` (queried with `f=json`).
- **[APP]** KDFWR season-dates app https://app.fw.ky.gov/SeasonDates/Default.aspx (season records are embedded as JSON in the page).

Legal hierarchy: both guides say they are summaries only. [FALL] p. 1 (PDF 4): "It is not a reprint of any referenced Kentucky Revised Statute (KRS) or Kentucky Administrative Regulation (KAR) in its entirety and should not be used as such." **The KAR (and KRS) is the legal text** wherever the two differ.

---

## 1. How Kentucky turns the sun into legal time

- **VERIFIED: plain offsets from "sunrise" and "sunset"; no table, no reference city, no zone correction.** Every hours rule in [KAR] is written that way, e.g. 301 KAR 2:221 §6: "A person shall not hunt waterfowl except from one-half (1/2) hour before sunrise until: (1) Sunset, except as established in 301 KAR 2:222; or (2) One-half (1/2) hour after sunset if hunting light geese during the light geese conservation order season."
- **VERIFIED: most non-bird rules use the statutory term "daylight hours", defined in statute.** KRS 150.010(8): "'Daylight hours' means the period from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset". Deer (2:172 §3(1)(a) "Take a deer except during daylight hours"), elk (2:132 §8 "Take elk except during daylight hours"), bear (2:300 §6(1)(a)), small game (2:122 §4(4) "A person shall hunt small game during daylight hours only") and furbearers (2:251 §7(1)) all hang on that definition. None of the chapter 2 regulations re-defines it (searched all downloaded texts for `"Daylight`).
- **VERIFIED: the guide's catch-all.** [FALL] p. 8 (PDF 11), "SHOOTING HOURS": "Unless otherwise noted, shooting hours for most species in this guide are 30 minutes before sunrise until 30 minutes after sunset. Exceptions include waterfowl, migratory birds, raccoons, coyotes, turtles and frogs. Hunters may be in the field outside of shooting hours."
- **VERIFIED (absence):** no sunrise/sunset table in [FALL] (41 pp), [MIG] (20 pp), [SPRING] (17 pp) or [PL]; searched each for "sunrise", "sunset", "table".
- **UNVERIFIED (inference): sunrise/sunset at the hunter's location.** No Kentucky document says "at your location" or defines sunrise (upper limb, refraction). With no table, local sun is the only workable reading. Same situation as IN and SD.

## 2. Time zones

- **VERIFIED: legal boundary.** [CFR49] §71.5(c) "Kentucky": "From the junction of the east line of Perry County, Ind., with the Indiana-Kentucky boundary easterly along that boundary to the west line of Meade County, Ky.; thence southeasterly and southwesterly along the west lines of Meade and Hardin Counties to the southwest corner of Hardin County; thence along the south lines of Hardin and Larue Counties to the northwest corner of Taylor County; thence southeasterly along the west (southwest) lines of Taylor County and northeasterly along the east (southeast) line of Taylor County to the west line of Casey County; and thence southerly along the west and south lines of Casey and Pulaski Counties to the intersection with the western boundary of Wayne County; and then south along the western boundary of Wayne County to the Kentucky-Tennessee boundary." §71.5(h): "All municipalities located upon the zone boundary line described in this section are in the central standard time zone."
- **UNVERIFIED (derived from the §71.5(c) text; the CFR names lines, not a list) — Central-time counties (41):** Adair, Allen, Ballard, Barren, Breckinridge, Butler, Caldwell, Calloway, Carlisle, Christian, Clinton, Crittenden, Cumberland, Daviess, Edmonson, Fulton, Graves, Grayson, Green, Hancock, Hart, Henderson, Hickman, Hopkins, Livingston, Logan, Lyon, McCracken, McLean, Marshall, Metcalfe, Monroe, Muhlenberg, Ohio, Russell, Simpson, Todd, Trigg, Union, Warren, Webster. The other 79 are Eastern; the line-side counties Meade, Hardin, Larue, Taylor, Casey, Pulaski and Wayne are **Eastern**.
- **VERIFIED: no county is divided.** The §71.5(c) line runs entirely along county lines (and the state line). Unlike SD's Stanley County, there is no split county.
- **VERIFIED: but several public properties straddle the line** ([GIS] "Hunting Areas" layer, `Counties` field): Green River Lake WMA "Adair, Taylor"; Lake Cumberland WMA "Clinton, McCreary, Pulaski, Russell, Wayne"; Rough River Lake WMA "Breckinridge, Grayson, Hardin". Kentucky law pins some of these:
  - **VERIFIED:** 301 KAR 2:178 §6(14)(e) (deer on public properties, eff. 9-3-2026): "The Green River Lake and Dennis-Gray WMAs shall be considered to be located in the Eastern Time Zone." Dennis-Gray WMA is listed in [GIS] as entirely in **Adair** (a Central county), so this rule moves a wholly-Central property to Eastern for deer purposes.
  - **VERIFIED:** 301 KAR 2:049 §5(3) (pheasant quota hunts): "Hunt hours for each day shall be from 9:00 a.m. to 4:00 p.m.: (a) Eastern time for the Green River Wildlife Management Area and Clay Wildlife Management Area hunts; and (b) Central time for the Yellowbank Wildlife Management Area hunt."
  - **UNVERIFIED:** which zone applies to Green River Lake WMA's waterfowl 2 p.m. close (2:222 §3(15) gives no zone), and to Lake Cumberland / Rough River Lake WMAs generally.
- **VERIFIED: some rules state both zones explicitly**, e.g. dove quota hunts, 301 KAR 2:225 §9(4)(b): "Not begin hunting before 1 p.m. in the Eastern Time Zone and by 12 p.m. in the Central Time Zone" and (e) "Cease hunting and exit the field by 6 p.m. in the Eastern Time Zone and by 5 p.m. in the Central Time Zone" (same instant both sides). [MIG] p. 7 (PDF 9) prints only "No hunting before 1 p.m. (Eastern)" and "exited the field by 6 p.m. (Eastern)".
- **VERIFIED: some western WMA rules are written in "CST".** 2:222 §4(2)(d)1 "by 5 a.m. CST"; [MIG] p. 13 (PDF 15) Doug Travis "shooting hours are one-half hour before sunrise until 2 p.m. CST"; p. 14 (PDF 16) Sloughs "until 2 p.m. CST". The KAR shooting-hours text for those WMAs says just "2 p.m." (2:222 §3(13)(a), §3(25)(a)). See section 9 (DST question for the light goose order).
- **VERIFIED: a state GIS time-zone line exists**: [GIS] `Ky_TimeZoneLine_WGS84WM/MapServer/0` "Time Zone Boundary", service description "provides access to the Time Zone line that runs through the Commonwealth of Kentucky", copyright "Kentucky Division of Geographic Information". It is a line, not polygons.
- **VERIFIED: the hours rules are sun-relative, so the zone only changes the displayed clock**, except for the fixed clock closes (WMA 2 p.m., hatchery noon, NWR noon, dove 11 a.m. opener, quota-hunt windows), which are read on the property's local clock (2:049 §4(26)(c) "until 1:00 p.m. local time"; [MIG] p. 7 mentor dove "2-7 p.m., local time").
- **UNVERIFIED:** DST observed in both zones (not separately sourced; assumed as everywhere in the US outside AZ/HI).

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, coots, mergansers (regular season, youth and veteran days, falconry) | 30 min before sunrise | sunset | **VERIFIED** 2:221 §6 (quoted §1). [MIG] p. 8 (PDF 10) table "Regular: One-half hour before sunrise to sunset". Youth/veteran days follow 2:221 (§9(3), §10(2)). |
| Waterfowl on WMAs | 30 min before sunrise | sunset, **unless the WMA has its own close** (section 6) | **VERIFIED** [MIG] p. 8: "Wildlife Management Areas: One half-hour before sunrise to sunset, unless otherwise noted in the Public Hunting section of this guide." Legal text: 2:221 §6(1) "except as established in 301 KAR 2:222". |
| Teal and wood duck (Sept. 19-23, 2026) | 30 min before sunrise | sunset | **VERIFIED** 2:225 §5(3): "Other species listed in this administrative regulation shall be taken between one-half (1/2) hour before sunrise and sunset." **No sunrise-only teal rule** (contrast IA/IN/OH). |
| September Canada goose (West Sept. 1-15, East Sept. 16-30) | 30 min before sunrise | sunset | **VERIFIED** 2:225 §5(3) (Canada goose is a "migratory game bird" in §1(8)). |
| Light goose conservation order (Feb. 16 – Mar. 31, 2027) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** 2:221 §6(2) (quoted §1). [MIG] p. 8: "Snow Goose Conservation Order: One-half hour before sunrise to one-half hour after sunset". Free permit required (2:221 §8). |
| Mourning / white-winged dove, **private land** | **Sept. 1 only: 11 a.m.**; rest of season 30 min before sunrise | sunset | **VERIFIED** 2:225 §5(2): "(a) Between 11 a.m. and sunset on September 1; and (b) Between one-half (1/2) hour before sunrise and sunset during the remainder of the season". [MIG] p. 5 (PDF 7) same. |
| Dove, **WMA land or cooperative dove field** | **11 a.m. every day Sept. 1 – Oct. 26**; then 30 min before sunrise | sunset | **VERIFIED** 2:225 §5(1): "(a) Between 11 a.m. and sunset during the September and October portion of the season ... (b) Between one-half (1/2) hour before sunrise and sunset during the remainder of the season". [MIG] p. 5: "Sept. 1 - Oct. 26: 11 a.m. to sunset (when fields are open)." |
| Dove quota hunts (Big Rivers WMA; Roberts Tract, Kentucky River WMA; Sept. 1 and 5) | 1 p.m. ET / noon CT | 6 p.m. ET / 5 p.m. CT (fixed clock, not sunset) | **VERIFIED** 2:225 §9(4)(b),(e) (quoted section 2); [MIG] p. 7 (PDF 9). |
| Mentor/youth dove hunts (Sept. 5; Barren River WMA, Mullins WMA, Clarks River NWR, a Lincoln Co. cooperator field) | 2 p.m. | 7 p.m. (exit 7:30) | **VERIFIED** 2:225 §8(8): "(b) Not begin hunting before 2 p.m.; (c) Cease hunting by 7 p.m.; (d) Exit the area by 7:30 p.m." [MIG] p. 7: "Shooting hours limited to 2-7 p.m., local time." |
| Woodcock, snipe, Virginia & sora rail, common & purple gallinule | 30 min before sunrise | sunset | **VERIFIED** 2:225 §5(3); [MIG] p. 5 "All other species: One-half hour before sunrise to sunset". |
| Sandhill crane (permit; Dec. 7 – Jan. 31) | **sunrise** | sunset | **VERIFIED** 2:228 §3(5) (eff. 11-5-2026): "A person shall only hunt cranes from sunrise to sunset." [MIG] p. 5 "Sunrise to sunset (quota hunt only)". |
| Crow | 30 min before sunrise | sunset | **VERIFIED** 2:260 §2(2): "Shooting hours: one-half (1/2) hour before sunrise until sunset." [FALL] p. 27 (PDF 30) same. |
| Deer, all seasons and weapons (archery, crossbow, youth/senior crossbow, youth gun, muzzleloader, modern gun, CWD and January antlerless, free youth weekend) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:172 §3(1)(a) + KRS 150.010(8). [FALL] p. 11 (PDF 14): "SHOOTING HOURS: Thirty minutes before sunrise to 30 minutes after sunset." |
| Elk (quota and out-of-zone) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:132 §8 "Take elk except during daylight hours"; [FALL] p. 21 (PDF 24): "Shooting hours: Elk may be hunted ... 30 minutes before sunrise to 30 minutes after sunset." |
| Black bear (archery/crossbow, firearm, hunt with dogs); bear chase | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:300 §6(1)(a) "Harvest a bear except during daylight hours"; §3(2)(b) chase "except during daylight hours"; [FALL] p. 17 (PDF 20) chase "legal daylight hours only". Proposed 2:300REG (filed 2026-07-14) keeps both clauses. |
| Spring turkey (youth and statewide) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** 2:142 §4(3): "A person shall only hunt turkeys from one-half (1/2) hour before sunrise until one-half (1/2) hour after sunset." [SPRING] p. 8 (PDF 10): "Shooting hours are 30 minutes before sunrise to 30 minutes after sunset." Proposed replacement 2:140REG §8(1) (filed 2026-09-14) keeps it. **Unusual: most states close spring turkey at sunset or noon.** |
| Fall turkey (archery, crossbow, shotgun) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:144 §5(2): "A person may take a wild turkey from one-half (1/2) hour before sunrise until one-half (1/2) hour after sunset." |
| Small game: squirrel (fall and May-June seasons), rabbit, bobwhite, ruffed grouse | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:122 §4(4) + KRS 150.010(8); [SPRING] p. 11 (PDF 13) squirrel "30 minutes before sunrise to 30 minutes after sunset". |
| Groundhog (year-round) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [FALL] p. 27 (PDF 30): "Shooting hours are 30 minutes before sunrise to 30 minutes after sunset." KAR cite not located (**UNVERIFIED** legal source). |
| Pheasant (Green River Lake, Clay, Yellowbank WMAs only) | quota hunts **9 a.m.** (ET at Green River Lake and Clay, CT at Yellowbank) | **4 p.m.** | **VERIFIED** 2:049 §5(3) (quoted section 2). Hours for the open pheasant days after each quota hunt (through Dec. 31) are **UNVERIFIED**: pheasant is not "small game" in 2:122 §1(5), so the daylight rule does not obviously reach it; the guide's catch-all would make it 30/30. |
| Furbearers by hunting: fox, mink, muskrat, otter, weasel, striped skunk | 30 min before sunrise | 30 min after sunset | **VERIFIED** 2:251 §7(1): "Furbearers may be taken during daylight hours only, except for the following, which may also be taken after daylight hours: (a) Beaver; (b) Bobcat; (c) Coyote; (d) Opossum; or (e) Raccoon." (eff. 11-5-2026). **Unlike most states, fox has hours.** |
| Raccoon, opossum (Oct. 1 – Feb. 28) | any hour | any hour, **except night only during modern gun deer season** | **VERIFIED** 2:251 §7(1)(d)-(e) and §7(2): "A person shall not take a raccoon or opossum during daylight hours during the modern gun deer season". [FALL] p. 8 (PDF 11): "Raccoons and opossums may be taken day or night, except during modern gun deer season when raccoon and opossum hunting is permitted only at night." |
| Coyote (year-round) | any hour, **except daylight only in a county/area where a deer or elk firearm season is open** | | **VERIFIED** 2:251 §7(8)(a): "It shall not be allowed in a county or area where a deer or elk firearm season is open". Lights/night optics only Dec. 1 – Mar. 31 and May 16 – June 30 (§7(8)(b)); KRS 150.360(6). Several WMAs and federal lands: daylight only (section 6). |
| Bobcat (Nov. 21 – Feb. 28) | daylight; **night allowed Dec. 1 – Feb. 28** (1 of the season limit) | | **VERIFIED** 2:251 §3(1) and §7(10); [FALL] addendum (PDF 2): "Hunters may take a bobcat after daylight hours from Dec. 1, 2026, through Feb. 28, 2027". Not in counties with an open deer/elk firearm season; not on listed federal lands. |
| Beaver (Nov. 16 – Feb. 28) | daylight; **night on private land only, Dec. 1 – Feb. 28** | | **VERIFIED** 2:251 §7(9); 2:049 §3(8) "On all state and federal public lands, a person shall only hunt beavers during daylight hours." |
| Falconry | same hours as the quarry's rule | | **VERIFIED (by structure)**: 2:195 (falconry, eff. per history) sets no hours (searched); 2:221 §7 falconry waterfowl inherits §6; 2:122/2:251 daylight rules apply to all methods. Interpretation, not stated in one sentence. |
| Turtles, bullfrogs | turtles day or night; bullfrog season opens at noon May 16 | | **VERIFIED** [FALL] p. 27 (PDF 30) "Turtles: Year-round, day or night"; "Bullfrog: Noon May 16 - Midnight Oct. 31, 2026". Out of scope for a gun-hours app. |
| Wild pigs | hunting prohibited (since June 6, 2024); landowners may shoot damaging pigs "during daylight hours only" | | **VERIFIED** [FALL] p. 27. |

## 4. Date-dependent exceptions (2026-27)

- **VERIFIED: dove opening day, Sept. 1, 2026: 11 a.m. statewide** on private land (2:225 §5(2)(a)).
- **VERIFIED: dove on WMA land and cooperative dove fields: 11 a.m. open every day Sept. 1 – Oct. 26, 2026** (2:225 §5(1)(a)). Cooperative/leased fields are open Sept. 1 and Sept. 5 – Oct. 26 and closed Sept. 2-4 ([MIG] p. 5 footnote: "Dove fields leased by the department from private landowners are open to hunting on Sept. 1 and from Sept. 5 - Oct. 26. These fields are closed from Sept. 2-4 to rest them.").
- **VERIFIED: raccoon/opossum night-only Nov. 14-29, 2026** (modern gun deer season). [FALL] p. 24 (PDF 27): "This prohibition begins 30 minutes before sunrise on Saturday, Nov. 14."
- **VERIFIED: coyote night hunting closed where a deer or elk firearm season is open**: 2026-27 deer firearm seasons that are statewide: youth gun Oct. 10-18, early muzzleloader Oct. 17-18, CWD antlerless Sept. 25-28 (CWD Surveillance Zone counties only), modern gun Nov. 14-29, late muzzleloader Dec. 12-20, free youth Dec. 26-27, January antlerless Jan. 9-11, 2027 (Zone 1-3 counties only); elk firearm Sept. 26-30, Oct. 3-7, Nov. 28 – Dec. 2, Jan. 2-6 (elk zone). Same restriction for night bobcat/beaver (2:251 §7(9)(a), §7(10)(b)).
- **VERIFIED: woodcock, squirrel, rabbit, quail, grouse closed Nov. 14-15** (first two days of modern gun deer season) — dates, not hours (2:225 §3(2)(b); 2:122 §3).
- **VERIFIED: WMA waterfowl rules switch on at Oct. 15.** 2:222 §3(1): "The provisions of this section shall not apply to a waterfowl hunting season that opens prior to October 15, as established in 301 KAR 2:225." So the WMA 2 p.m. closes and the Ballard County weekday closures do **not** apply to September teal/wood duck/goose; they **do** apply (on a plain reading) to the youth day Nov. 21, veteran day Nov. 22, the regular season, the February youth/veteran days and the light goose order.
- **VERIFIED: weekday rules.** Ballard County WMAs (Ballard, Boatwright): 2:222 §3(2)(c)1 "Not hunt on Monday, Tuesday, Christmas Eve, Christmas Day, or New Year's Day". Sloughs WMA (Crenshaw/Duncan tracts, Jenny Hole Unit): §3(25)(d)1 "A person shall not hunt on a Monday or Tuesday". Upland on some WMAs runs only on named weekdays with clock closes (section 6).
- **VERIFIED: Miller Welch-Central Kentucky WMA waterfowl only from Jan. 15** (2:222 §3(9): "A person shall not hunt waterfowl from October 15 through January 14"); [MIG] p. 14 (PDF 16): ducks Jan. 15-31, geese Jan. 15 – Feb. 15.
- **VERIFIED: state parks: waterfowl only Dec. 7 – Jan. 31** on designated areas of Greenbo Lake, Nolin Lake, Paintsville Lake and Yatesville Lake (2:222 §5).
- **VERIFIED: West Kentucky WMA Tracts 1, 4, 5 and "A": rabbit/quail Jan. 1-10, 2027 only from 30 min before sunrise until 1 p.m. local time** (2:049 §4(26)(c)).
- **VERIFIED: night bobcat (Dec. 1 – Feb. 28) and night beaver on private land (Dec. 1 – Feb. 28)** are new effective Nov. 5, 2026 ([FALL] addendum; 2:251 eff. 11-5-2026).
- **VERIFIED (absence): no noon/late opener for waterfowl, deer or turkey;** no mid-season switch in spring turkey hours (contrast OH).

## 5. 2026-27 season dates

All **VERIFIED** against the 2026-27 guides (page cited) unless marked; ✓ = I also checked the date against the KAR formula and it matches.

**Zones quoted.**
- September goose zones, 2:225 §2: "(1) The Western goose zone shall include all counties west of and including Hardin, Nelson, Washington, Marion, Taylor, Adair, and Cumberland counties. (2) The Eastern goose zone shall include Bullitt County in its entirety and all other counties not included in the Western goose zone." **VERIFIED.**
- Ballard Zone (blind spacing rule, closed to September geese on public land), 2:221 §4(1): "the portion of Ballard County north and west of: (a) The Ballard-McCracken County line to State Road 358; (b) State Road 358 to US 60; (c) US 60 to the city limits of Wickliffe; and (d) The city limits of Wickliffe to the center of the Mississippi River." **VERIFIED.**
- Goose closures, 2:221 §3(5): "(a) The areas of Laurel River Lake as posted by sign; or (b) Cave Run Lake and the public land inside the boundary formed by Highways 801, 1274, 36, 211, US 60, and Highway 826." **VERIFIED.** ([MIG] mentions Cave Run but not Laurel River Lake.)
- Duck season is **statewide, one zone** ([MIG] p. 8 table, single row). **VERIFIED.**
- Deer zones 1-4 (bag limits only; hours identical): county lists in 2:172 §6(4)-(7). **VERIFIED.** Rabbit/quail Western Zone = "the first and second wildlife districts as established in 301 KAR 4:010" (2:122 §1(7)); Grouse Zone county list in 2:122 §1(2). **VERIFIED** (4:010 not opened).

**Migratory birds and waterfowl** ([MIG] p. 5 and p. 8; [FALL] p. 18-19):

| Season | Dates | Source |
|---|---|---|
| Teal & wood duck | Sept. 19-23, 2026 | ✓ 2:225 §3(2)(d)-(e) third Saturday of Sept., 5 days |
| September Canada goose, Western Zone | Sept. 1-15, 2026 | ✓ 2:225 §3(2)(g)2 |
| September Canada goose, Eastern Zone | Sept. 16-30, 2026 | ✓ 2:225 §3(2)(g)1 |
| Youth-only waterfowl | Nov. 21, 2026; Feb. 13, 2027 | ✓ 2:221 §9(1) |
| Veteran/active-military waterfowl | Nov. 22, 2026; Feb. 14, 2027 | ✓ 2:221 §10(1) |
| Duck, coot, merganser | Nov. 26-29 and Dec. 7, 2026 – Jan. 31, 2027 | ✓ 2:221 §3(1) |
| Dark and light geese, brant | Nov. 26, 2026 – Feb. 15, 2027 | ✓ 2:221 §3(2)-(3) |
| Falconry, ducks/coots/mergansers | Nov. 26, 2026 – Feb. 21, 2027 | ✓ 2:221 §7(1) (last Sunday in Feb.) |
| Falconry, geese | Nov. 26, 2026 – Feb. 15, 2027 | [MIG] p. 8 |
| Light goose conservation order | Feb. 16 – Mar. 31, 2027 | ✓ 2:221 §3(4). [MIG] p. 10 (PDF 12) text misprints the year: "Feb. 16-March 31, 2026" (table says 2027). |
| Dove | Sept. 1 – Oct. 26; Nov. 26 – Dec. 6; Dec. 19, 2026 – Jan. 10, 2027 | ✓ 2:225 §3(2)(a) |
| Virginia & sora rail; common & purple gallinule | Sept. 1 – Nov. 9, 2026 | ✓ 2:225 §3(2)(f) |
| Woodcock | Oct. 24 – Nov. 13 and Nov. 16 – Dec. 9, 2026 | ✓ 2:225 §3(2)(b) |
| Snipe | Sept. 16 – Oct. 25 and Nov. 26, 2026 – Jan. 31, 2027 | ✓ 2:225 §3(2)(c) |
| Sandhill crane (permit) | Dec. 7, 2026 – Jan. 31, 2027 | ✓ 2:228 §3(3) |
| Crow | Sept. 1 – Nov. 7, 2026 and Jan. 4 – Feb. 28, 2027 | ✓ 2:260 §2(1) |

**Deer** ([FALL] p. 10, PDF 13, table; ✓ all against 2:172 §5 and §14):
- Archery Sept. 5, 2026 – Jan. 18, 2027; youth/senior crossbow same dates; crossbow Sept. 19, 2026 – Jan. 18, 2027.
- CWD antlerless (CWD Surveillance Zone, Zone 1-3 counties) Sept. 25-28, 2026.
- Youth-only modern gun **Oct. 10-18, 2026** (nine days: 2:172 §5(6) "nine (9) consecutive days beginning on the second Saturday in October").
- Early muzzleloader Oct. 17-18; modern gun Nov. 14-29; late muzzleloader Dec. 12-20; free youth weekend Dec. 26-27, 2026.
- January antlerless-only (all Zone 1-3 counties) Jan. 9-11, 2027 (new, eff. Nov. 5, 2026 per [FALL] addendum).

**Elk** ([FALL] p. 20, PDF 23; ✓ 2:132 §9): archery/crossbow Sept. 12-25 and Dec. 5-11, 2026; bull firearm Sept. 26-30 or Oct. 3-7, 2026; cow firearm Nov. 28 – Dec. 2, 2026 or Jan. 2-6, 2027.

**Bear** ([FALL] p. 16, PDF 19, layout text): chase-only June 1 – Aug. 31 and Sept. 9-30, 2026; hunt with dogs Zone 1 Oct. 19-23, Zones 2-3 Oct. 19-23 and Oct. 29 – Nov. 6; archery/crossbow Zone 1 Oct. 24-26, Zone 2 Oct. 24-28, Zone 3 Sept. 19 – Oct. 2 and Oct. 24-28; firearm Zone 1 Dec. 12-14, Zones 2-3 Dec. 12-16, 2026. (Column-to-zone assignment read from the layout text; **UNVERIFIED** against 2:300's formulas, which I did not check.)

**Turkey**
- Fall ([FALL] p. 22, PDF 25; ✓ 2:144 §2): archery Sept. 5, 2026 – Jan. 18, 2027; crossbow Oct. 1-18 and Nov. 14 – Dec. 31, 2026; shotgun Oct. 24-30 and Dec. 5-11, 2026.
- **Spring 2027: not published.** [SPRING] covers "March – June 2026" (youth Apr. 4-5, 2026; general Apr. 18 – May 10, 2026). [APP] holds only the 2026 spring records ("start":"Apr 18 2026"). By rule (2:142 §2-3, and identical wording in proposed 2:140REG §3): youth = two days from the first Saturday in April → **Apr. 3-4, 2027**; statewide = 23 days from "the Saturday closest to April 15" → **Apr. 17 – May 9, 2027**. **UNVERIFIED (derived)**.

**Small game and furbearers** ([FALL] p. 25 (PDF 28) and p. 23 (PDF 26)):
- Squirrel Aug. 15 – Nov. 13 and Nov. 16, 2026 – Feb. 28, 2027 (spring 2027 squirrel by rule: third Saturday in May to third Sunday in June → May 15 – June 20, 2027, **UNVERIFIED (derived)**).
- Rabbit and quail: Eastern Zone Nov. 1-13 and Nov. 16, 2026 – Jan. 31, 2027; Western Zone Nov. 16, 2026 – Feb. 10, 2027. Ruffed grouse (Grouse Zone) Nov. 1-13 and Nov. 16, 2026 – Feb. 28, 2027. Falconry Sept. 1, 2026 – Mar. 30, 2027.
- Raccoon/opossum Oct. 1, 2026 – Feb. 28, 2027; coyote year-round; bobcat Nov. 21, 2026 – Feb. 28, 2027 (night from Dec. 1); beaver Nov. 16, 2026 – Feb. 28, 2027 (night on private land from Dec. 1); other furbearers Nov. 16, 2026 – Feb. 28, 2027 (daylight only). Free youth hunting & trapping week Dec. 26, 2026 – Jan. 1, 2027. ✓ 2:251 §3.

## 6. Land with its own hours or closures

### 6a. WMAs with a 2 p.m. waterfowl close (the main "drawn land" set)

Legal text: 301 KAR 2:222 §3 (eff. **11-5-2026**). Each listed WMA reads: "(a) Shooting hours shall be one-half (1/2) hour before sunrise until 2 p.m. (b) A person shall not enter a hunting area prior to 4 a.m. daily." Applies only to waterfowl seasons opening on/after Oct. 15 (§3(1)). **VERIFIED** for each row below from 2:222; the guide text ([MIG] pp. 11-15, PDF 13-17) agrees except where noted. Counties and zones from [GIS] `Counties` + section 2 derivation.

| WMA | KAR cite | Counties ([GIS]) | Clock | Extra |
|---|---|---|---|---|
| Ballard WMA | §3(2)(c)6, §3(3) | Ballard | CT | Closed to public Oct. 15 – Mar. 15 except department hunts; quota only; "Stop hunting and exit the hunting area by 2 p.m. during the regular waterfowl season"; no hunting Mon, Tue, Dec. 24, Dec. 25, Jan. 1. [MIG] p. 11: quota hunts Wed-Sun of the second segment; closed Thanksgiving segment and LGCO. Ohio River 50 yd off Ballard closed to waterfowl Oct. 15 – Mar. 15. |
| Boatwright WMA (Peal, Olmsted, 400 Acre, Swan Lake units) | §3(2), §3(4) | Ballard | CT | Same Ballard County rules (2 p.m. stop + exit, Mon/Tue/holiday closures, quota assignment); Swan Lake Unit closed Oct. 15 – Mar. 15; boats Dec. 1 – Jan. 31 only for drawn hunters; open for LGCO without blind rules. [MIG] p. 12: "all hunters and equipment must be off the area by 2 p.m. Central time." |
| Big Rivers WMA (and State Forest) | §3(6) | Crittenden, Union | CT | |
| Blackford Oaks WMA | §3(7) | Crittenden, Webster | CT | |
| Cedar Creek (Lake) WMA | §3(8) | Lincoln | **ET** | |
| Clear Creek WMA | §3(10) | Hopkins | CT | |
| Dix River WMA | §3(12) | Lincoln | **ET** | |
| Doug Travis WMA | §3(13) | Carlisle, Hickman | CT | Also stop and exit by 2 p.m. in the regular season; designated sites on listed lakes; signed areas closed Nov. 1 – Mar. 15. Guide: "until 2 p.m. CST". |
| Green River Lake WMA | §3(15) | Adair (CT), **Taylor (ET)** | **straddles; zone not stated for waterfowl** | No sandhill cranes within 100 yd of 675-ft pool in named embayments ([MIG] p. 13). |
| Harris-Dickerson WMA | §3(16) | Hopkins, Muhlenberg | CT | |
| Kaler Bottoms WMA | §3(17) | Graves | CT | |
| Kentucky River WMA | §3(18) | Henry, Owen | **ET** | |
| Obion Creek WMA | §3(20) | Carlisle, Fulton, Hickman | CT | |
| Ohio River Islands WMA | §3(21) | Livingston | CT | Ohio River Smithland L&D to RM 911.5 closed Oct. 15 – Mar. 15; Stewart Island closed to access Oct. 15 – Mar. 15. |
| Peabody WMA | §3(22) | Hopkins, Muhlenberg, Ohio | CT | Sinclair (Goose Lake) and Ken (Island/South lakes) areas closed Oct. 15 – Mar. 15; $15 user permit. |
| Sloughs WMA | §3(25) | Henderson, Union | CT | Stop and exit by 2 p.m. in regular season; Crenshaw/Duncan and Jenny Hole: no hunting Mon/Tue, quota assignment; rest of Sauerheber Unit closed Nov. 1 – Mar. 15; open for LGCO. Guide: "until 2 p.m. CST". |
| Taylorsville Lake WMA | §3(27) | Anderson, Nelson, Spencer | **ET** | |
| Yellowbank WMA | §3(29) | Breckinridge | CT | Signed area closed Oct. 15 – Mar. 15; no waterfowl in pheasant units 4 days from first Friday in Dec. ([MIG] p. 15). |
| J.C. (John C.) Williams WMA | §3(30) | Hardin, Nelson | **ET** | |

So the "2 p.m." is **not** one instant statewide (contrast Indiana's noon CT = 1 p.m. ET): five of the WMAs are on Eastern time.

### 6b. Other waterfowl closures and own-hours land (state)

- **VERIFIED** — Lake Barkley WMA (Trigg, Lyon[, Livingston per guide]): refuge west of channel RM 51 – 55.5 closed Nov. 1 – Feb. 15; Honker Bay/Fulton Bay closed Nov. 1 – Mar. 15; no hunting on/within 200 yd of Duck Island Oct. 15 – Mar. 15 (2:222 §3(5)).
- **VERIFIED** — Lake Cumberland WMA: Wesley Bend and Yellowhole closed to public Oct. 15 – Mar. 15 (2:222 §3(11)).
- **VERIFIED** — Land Between the Lakes NRA: Long Creek Pond, east 1/3 of Smith Bay, east 2/3 of Duncan Bay closed Nov. 1 – Mar. 15; Environmental Education Center and Energy Lake closed to waterfowl; no inland waterfowl during quota deer hunts (2:222 §3(19)); **no migratory game bird hunting from the last Saturday in September through Nov. 30** (2:225 §7(6); [MIG] p. 7 "Land Between The Lakes NRA from Sept. 30 - Nov. 30"). LBL is federal (USFS); 2:050 §4(3): "Between sunrise and sunset, persons shall not: (a) Hunt raccoon or opossum; or (b) Chase foxes with dogs."
- **VERIFIED** — Grayson Lake WMA (no waterfowl within 3/4 mile of dam, Camp Webb shore, Deer Creek Fork), Yatesville Lake WMA (Greenbrier Creek embayment and lake north to dam), Robinson Forest main block (closed), Pioneer Weapons WMA (muzzleloader except Cave Run shoreline), South Shore WMA (closed Nov. 15 – Jan. 15 except dove and waterfowl), Cave Run and Laurel River Lake goose closures (2:222 §3(14), (28), (24), (23), (26); 2:221 §3(5)).
- **VERIFIED** — Miller Welch-Central Kentucky WMA: waterfowl only from Jan. 15; dove/snipe end Oct. 13; no woodcock (2:222 §3(9); 2:225 §7(4)). Ballard WMA and Swan Lake Unit of Boatwright: dove, rail, gallinule, snipe end Oct. 13; no woodcock (2:225 §7(3)). West Kentucky WMA closed to September geese (2:225 §7(7)).
- **VERIFIED** — Fish hatcheries (Minor Clark; Peter W. Pfeiffer): youth-mentor and mobility-impaired waterfowl hunts each Saturday/Sunday in January; "(a) Cease hunting by noon; and (b) Exit the area by 1 p.m." (2:222 §6(1), §6(14)). [MIG] p. 16 (PDF 18): 2027 dates Jan. 2-3, 9-10, 16-17, 23-24, 30-31. Hatchery counties/zone **UNVERIFIED** (believed Rowan and Franklin, both Eastern). No hatchery boundary layer checked.
- **VERIFIED** — State parks: waterfowl only Dec. 7 – Jan. 31 on designated areas of Greenbo Lake, Nolin Lake, Paintsville Lake, Yatesville Lake (2:222 §5).
- **VERIFIED** — "All designated goose refuge lakes within the Western Kentucky coalfields region are closed to all waterfowl hunting" ([MIG] p. 16, PDF 18). Which lakes: **UNVERIFIED**.

### 6c. Non-waterfowl own-hours land (state)

All **VERIFIED** from 301 KAR 2:049 §4-5 (eff. 11-5-2026) unless noted:
- Pheasant quota hunts 9 a.m. – 4 p.m.: Green River Lake WMA (3 days from the third Friday in November → Nov. 20-22, 2026, ET), Clay WMA and Yellowbank WMA (3 days from the first Friday in December → Dec. 4-6, 2026; Clay ET, Yellowbank CT) plus a one-day clean-up hunt after each (§5). 2026 dates derived (**UNVERIFIED** against a 2026 quota page).
- Clay WMA: bobwhite and grouse Nov. 1 – Dec. 31 on **Tuesday and Saturday, not after 3:00 p.m.** (§4(5)(d)).
- Rockcastle (River) WMA: bobwhite and grouse "on Tuesday and Saturday until 3:00 p.m. from November 1 through December 31" (§4(23)(c)).
- Peabody WMA: bobwhite on Sinclair Unit "Only hunt between 7:30 a.m. and 3:00 p.m.; Only hunt on Thursday and Sunday"; Ken Unit same hours, Wednesday and Saturday (§4(18)). This is a **fixed clock open** (7:30 a.m.), not sun-based. [PL] PDF 6 repeats "7:30 a.m. - 3 p.m.".
- West Kentucky WMA Tracts 1, 4, 5, "A": rabbit/quail Jan. 1-10 from 30 min before sunrise to 1:00 p.m. local (§4(26)(c)).
- Coyote and bobcat **daylight only** on Beaver Creek, Cane Creek, Mill Creek, Pioneer Weapons, Redbird WMAs (§4(2)(c), (3)(c), (13)(b), (20)(b), (21)); beaver daylight only on all state and federal public land (§3(8)).
- Deer quota/mentor hunts at West Kentucky WMA: "Not hunt outside of that tract, except after noon" (2:178 §6(44)(i)2) — movement rule, not hours.
- Otter Creek Outdoor Recreation Area (Meade Co., ET): current 2:142 §6(6) "shooting hours shall be from one-half (1/2) hour before sunrise to noon each day" for spring turkey. But [FALL] "New This Year" page (unnumbered, PDF 3): management "has been transferred to the Meade County Fiscal Court", and proposed 2:140REG (which repeals 2:142 via 2:141REG) has no Otter Creek clause (searched). Treat as **likely moot for spring 2027** (UNVERIFIED outcome).

### 6d. Federal land (50 CFR 32.36, eCFR 2026-12-01)

- **VERIFIED — Clarks River NWR** (Graves, Marshall, McCracken; CT): §32.36(a)(1)(vi) "We allow waterfowl hunting from legal shooting time until 12 p.m. (noon)." (a)(2)(ii) "We allow coyote hunting under Statewide regulations during daylight hours only." Access 2 h before legal sunrise to 2 h after legal sunset. Small game and migratory closed during muzzleloader and modern gun deer hunts (a)(3)(ii).
- **VERIFIED — Green River NWR** (Henderson; CT): §32.36(b)(1)(xi) "We allow duck, goose, coot, wood duck, teal, and merganser hunting from 1/2 hour before legal sunrise until 12 p.m. (noon). We allow dove hunting according to State shooting hours." (xv) "We prohibit waterfowl hunting during any Statewide seasons prior to December." (so no September teal/goose, no Nov. 21-22 youth/veteran days and no Thanksgiving segment there). Horseshoe Bend Unit waterfowl only for youth, seniors and disabled hunters (xiv). Deer/turkey archery only, "according to State shooting hours" (b)(3)(iii).
- **VERIFIED — Ohio River Islands NWR** (KY unit listed in [GIS] in Lewis County; ET): §32.36(c) refers to §32.67(b); migratory/upland/big game "on designated areas", entry 1 h before legal sunrise, exit 1 h after legal sunset; no hours override.
- **VERIFIED — Reelfoot NWR** (Long Point Unit, Fulton County KY; CT): §32.36(d) → §32.61(f); migratory bird hunting "[Reserved]" (not open); quota deer/turkey; no hours override in CFR. Kentucky 2:111 §2 / 2:178 §7 refer to it.
- **VERIFIED — Land Between the Lakes** quota deer/turkey: "Abide by the shooting hours of one-half (1/2) hour before sunrise until one-half (1/2) hour after sunset" (2:111 §2(2)(b); 2:178 §7(4)(b)2).
- **VERIFIED — no night bobcat** on Big South Fork, Daniel Boone NF (incl. Beaver Creek, Cane Creek, Mill Creek, Pioneer Weapons, Redbird WMAs), George Washington & Jefferson NFs, LBL, Clarks River, Reelfoot and Green River NWRs, Fort Knox ([FALL] addendum, PDF 2); no night beaver on any state or federal public land.
- Fort Knox and Fort Campbell run their own seasons ([MIG] p. 16 "special seasons and regulations for all hunting"); not researched (**UNVERIFIED**).

### 6e. GIS layers

- **VERIFIED exists, queryable** — KDFWR public hunting areas (copyright "Kentucky Department of Fish & Wildlife Resources"): `https://kygisserver.ky.gov/arcgis/rest/services/WGS84WM_Services/Ky_Public_Hunting_Areas_WGS84WM/MapServer`
  - Layer **1 "Hunting Areas"** (polygons, 134 features): fields `AREANAME`, `WMA` (Yes/No), `MANAGER` (KDFWR / Federal / State / Private), `KDFWR_ID`, `Counties`, `DETAIL` (link to the Public Lands Search page), `last_edited_date` (2026-01-09 on the features sampled). All nineteen 2 p.m. WMAs in 6a are present by name (Big Rivers appears as "Big Rivers WMA and State Forest", J.C. Williams as "John C. Williams WMA", Cedar Creek as "Cedar Creek Lake WMA"), as are Clarks River, Reelfoot and Ohio River Islands NWRs, LBL and Otter Creek ORA.
  - Layer **0 "Restricted Hunting Areas"** (polygons, 369 features): `Type` ∈ {Mobility Impaired Hunting Area, No Hunting Area, Off Limits Area, Primitive Hunting only, Recreation Area, Seasonally Restricted Area, **Waterfowl Refuge**}, with `Name` and `WMANAME`. Includes e.g. Ballard Refuge, Lake Barkley "North Waterfowl Refuge" and "Duck Island", Lake Cumberland Wesley Bend/Yellowhole, Peabody Goose Lake/Island Lake, Sloughs Sauerheber Unit, Doug Travis "Closed to all access Nov 1 to Mar 15", Ohio River "Smithland Dam to 911.5", LBL Smith/Duncan Bay and Long Creek Pond, Cave Run Lake, Greenbo Lake "No Waterfowl Hunting", Barren River and Green River Lake "Sandhill Crane No Hunting". Attribute text is free-form ("See Guide"), not machine dates.
  - Layer 2 "Elk Hunting Units".
  - It is a **MapServer** (capabilities "Map,Query,Data", maxRecordCount 1000), not a FeatureServer; queries with `returnGeometry=true` should work (not tested for geometry).
- **VERIFIED exists** — `.../Ky_Elk_Hunting_WGS84WM/MapServer` (elk units, elk public areas) and `.../Ky_TimeZoneLine_WGS84WM/MapServer/0` (time zone line).
- **VERIFIED exists (other states' research)** — USFWS interest boundaries for NWRs: https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (not re-queried for KY units this session).
- **Not found** — layers for: cooperative (leased) dove fields (the 11 a.m. Sept.-Oct. rule needs them; [MIG] p. 6 points to a "dove fields" web page/QR code), Sloughs/Boatwright hunt units, Doug Travis designated lakes, Peabody Sinclair/Ken quail units, Clay/Green River/Yellowbank pheasant units, hatcheries, state-park waterfowl areas, the Ballard Zone, Cave Run goose closure, Western/Eastern goose zones, rabbit/quail zones. **UNVERIFIED / not found.**

## 7. Validity and publication timing

- **VERIFIED — license year is March 1 to the last day of February**, not a fall-to-summer year. 2:172 §1(15): "'License year' means the period from March 1 through the last day of February." [MIG] p. 2 (PDF 4) and [SPRING] p. 4 (PDF 6): "Kentucky's license year begins March 1 and continues through the last day of February." Federal E-stamps run "from the date of purchase through June 30" ([MIG] p. 3).
- **VERIFIED — the 2026-27 documents and the periods they claim:**
  - [FALL] "August 2026 – March 2027", republished "Updated December 2026" (metadata 2026-12-03) with a mid-season addendum for rules effective Nov. 5, 2026. Its cover still reads "TBD" in two spots (art placeholder).
  - [MIG] "September 2026 – March 2027" (metadata 2026-10-15).
  - [SPRING] "March – June 2026" (2026-04-20). **No March–June 2027 spring guide yet.**
  - [PL] reprint 2026-12-02.
- **VERIFIED — Kentucky sets most dates by formula in the KAR**, so the dates roll forward without an annual amendment: waterfowl (2:221 §3, Thanksgiving-based), dove/teal/woodcock/snipe/rail/goose (2:225 §3), crane (2:228), deer (2:172 §5, §14), elk (2:132 §9), turkey (2:142/2:144), small game (2:122), furbearers (2:251). Every 2026-27 date checked in section 5 matched its formula.
- **VERIFIED — the rules move mid-season.** Effective Nov. 5, 2026: 2:222, 2:172, 2:228, 2:251, 2:049 (history lines "eff. 11-5-2026"). Pending (filed with LRC, hearings held): 2:140REG + 2:141REG (turkey consolidation; filed 2026-09-14, hearing 2026-11-24), 2:300REG (bear; filed 2026-07-14), 3:010REG (WMA use), 3:001REG (definitions). Proposed turkey text keeps the 30/30 hours.
- **VERIFIED — published "next year" notes:** a four-day Zone 1 antlerless season from the fourth Friday of September starts in **2027-28** (2:172 §14; [FALL] addendum).
- **VERIFIED — [APP] lags the guides:** it carries 2026 spring turkey and the **2026** light goose order (Feb. 16 – Mar. 31, 2026) but not the 2027 order that [MIG] prints. Its page says "All calendar events should be treated as if they are proposed dates."
- **UNVERIFIED — release cadence.** Inferred from the 2026 files: spring guide ~March/April, fall guide ~August (revised in December 2026), migratory guide ~August–October. No official schedule found.

## 8. Official source list (pollable)

1. Fall Hunting & Trapping Guide (stable filename): https://fw.ky.gov/Hunt/Documents/huntingguideentire.pdf
2. Migratory Birds & Waterfowl Guide: https://fw.ky.gov/Hunt/Documents/waterfowlguide.pdf (also served as https://fw.ky.gov/Hunt/Documents/DoveGuide.pdf)
3. Spring Hunting Guide (watch for the 2027 edition): https://fw.ky.gov/Hunt/Documents/springhuntingguideentire.pdf
4. Public Lands reprint: https://fw.ky.gov/Hunt/Documents/public-lands-print.pdf
5. KDFWR guides index: https://fw.ky.gov/Hunt/Pages/Guides.aspx (and https://fw.ky.gov/More/Pages/Guides.aspx)
6. KDFWR season-dates app (embedded JSON): https://app.fw.ky.gov/SeasonDates/Default.aspx
7. 301 KAR chapter 2 index (shows Current / Proposed / Emergency status per regulation): https://apps.legislature.ky.gov/law/kar/titles/301/002/ ; regulation pages: `https://apps.legislature.ky.gov/law/kar/titles/301/002/{221,222,225,228,260,172,178,111,132,140,142,144,122,049,050,251,300}/` (each links the current engrossed PDF; the doc number in the PDF URL changes on amendment)
8. 301 KAR chapter 3 (WMA use, definitions): https://apps.legislature.ky.gov/law/kar/titles/301/003/
9. Emergency regulations list: https://legislature.ky.gov/Law/kar/Pages/EmergencyRegs.aspx ; last effective dates: https://legislature.ky.gov/Law/kar/Pages/Certification.aspx (linked, not opened)
10. KRS 150.010 (daylight hours): https://apps.legislature.ky.gov/law/statutes/statute.aspx?id=55354 ; KRS 150.360: https://apps.legislature.ky.gov/law/statutes/statute.aspx?id=56841
11. KDFWR pages linked from the guides index (not opened): https://fw.ky.gov/Hunt/Pages/Migratory-Bird-Hunting.aspx , https://fw.ky.gov/Hunt/Pages/Waterfowl-Hunting.aspx , https://fw.ky.gov/Hunt/Pages/Waterfowl-Quota-Hunts.aspx , https://fw.ky.gov/Hunt/Pages/Spring-Turkey-Hunting.aspx , https://fw.ky.gov/Hunt/Pages/DoveFields.aspx
12. 49 CFR 71.5: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.5 (API: https://www.ecfr.gov/api/versioner/v1/full/{date}/title-49.xml?part=71&section=71.5)
13. 50 CFR 32.36 (Kentucky NWRs): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.36 ; plus 32.61 (Reelfoot) and 32.67 (Ohio River Islands)
14. GIS: https://kygisserver.ky.gov/arcgis/rest/services/WGS84WM_Services/Ky_Public_Hunting_Areas_WGS84WM/MapServer (layers 0, 1, 2); .../Ky_TimeZoneLine_WGS84WM/MapServer/0

## 9. Open questions / not verified

1. **Whose sunrise?** No Kentucky text says "at your location"; local sun is inference (same as IN/SD).
2. **Light goose order on 2 p.m. WMAs.** 2:222 §3(1) exempts only seasons opening before Oct. 15, so the 2 p.m. close (§3(6)-(30)(a)) reads as applying to the LGCO (Feb. 16 – Mar. 31) on Sloughs/Boatwright and other WMAs, overriding the LGCO's 30-min-after-sunset close. The guide says nothing either way. And Sloughs/Doug Travis are "2 p.m. CST" in the guide: after DST starts (Mar. 14, 2027) is that 2 p.m. CDT (KAR's plain "2 p.m.") or 3 p.m. CDT (literal CST)? KAR is the legal text and says "2 p.m."; needs a ruling.
3. **Youth/veteran days on 2 p.m. WMAs.** Same plain reading (they open after Oct. 15) puts Nov. 21-22 and Feb. 13-14 under the 2 p.m. close. Ballard/Boatwright/Doug Travis/Sloughs "stop hunting and exit by 2 p.m." clauses say "during the regular waterfowl season", which by definition (2:222 §1(11)) excludes youth/veteran days; the separate "(a) Shooting hours ... until 2 p.m." clause has no such limit. Ruling needed on whether to show 2 p.m. on those days.
4. **Green River Lake WMA waterfowl close: ET or CT?** The WMA straddles Taylor (ET) and Adair (CT); KAR pins it to Eastern only for deer (2:178) and pheasant (2:049). Lake Cumberland and Rough River Lake WMAs also straddle with no pin.
5. **Dennis-Gray WMA** (all Adair, CT) is declared Eastern for deer by 2:178. Does that reach anything else? Probably irrelevant (sun-based deer hours), but it shows KDFWR pins properties to a zone by rule.
6. **Cooperative dove fields** (11 a.m. through Oct. 26) have no GIS layer found; the app cannot draw them. A hunter on a leased field sees the private-land rule (11 a.m. only Sept. 1) unless told.
7. **Pheasant hours** outside the quota hunts (Green River Lake, Clay, Yellowbank, after the quota through Dec. 31): no KAR hours found.
8. **Groundhog hours** come from the guide only; KAR source not located.
9. **Spring 2027 turkey and spring squirrel dates** are rule-derived; not published.
10. **Bear season zone-to-date mapping** was read from layout text, not checked against 2:300.
11. **Western Kentucky coalfields goose refuge lakes** — not named anywhere I found.
12. **Fort Knox, Fort Campbell, Blue Grass Army Depot, Wendell H. Ford Training Center** — own seasons/hours not researched.
13. **Hatchery locations/zone** (Minor Clark, Pfeiffer) and whether any GIS layer covers them: not checked.
14. **[MIG] typos**: LGCO "Feb. 16-March 31, 2026" in text (table: 2027); hatchery shell limit 15 (guide) vs 25 (2:222 §6(11)). Not hours, but signs the guide lags the KAR.
15. **Proposed 2:140REG** (turkey) and 2:300REG (bear) may be adopted before spring 2027; both keep current hours as filed. Otter Creek's noon spring-turkey close disappears if 2:142 is repealed.
16. **Raccoon "night only" in modern gun season**: does "daylight hours" here mean the KRS 30/30 window (so raccoon is legal from 30 min after sunset to 30 min before sunrise)? Plain reading yes; [FALL] p. 24 confirms the prohibition "begins 30 minutes before sunrise on Saturday, Nov. 14".
17. **DST** assumed, not sourced.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js` lines 329-512 (IA/SD/IN/OH drafts). Shapes visible there: `SR(n)`/`SS(n)` sun offsets, `CLOCK(h[,m])`, `CLOCK_IN('CT', h)`, `season` (one range or a list), `adjust` entries `{from, to, counties | exceptCounties, close, why}`, `tz` + `tzCounties`, `tzSplit` + `tzSplitNote`, `siteRules` `{rules, windows, text}` or `{own: true}`, rule-level `site`/`siteKnown`, `none: true`, `regs`, `sources`/`watch`.

**Fits existing shapes**
- `tz: 'ET'` + `tzCounties: { CT: [41 counties] }` (section 2). No county split, so **no `tzSplit` needed** at county level.
- Waterfowl `SR(-30)`→`SS(0)`; teal/wood duck and September goose use the same rule (no sunrise-only teal row; a `teal` rule is not needed).
- `lightgoose` `SR(-30)`→`SS(30)`, `season: [D(2027,2,16), D(2027,3,31)]`.
- Deer, elk, bear, small game, fox/mink/muskrat/otter/weasel/skunk: one `SR(-30)`→`SS(30)` rule ("daylight hours").
- **Turkey `SR(-30)`→`SS(30)`** spring and fall: same shape as deer, but the note must stress it (every other live state closes turkey at sunset or noon).
- Crow `SR(-30)`→`SS(0)`; crane `SR(0)`→`SS(0)` with `season: [D(2026,12,7), D(2027,1,31)]` (IA/SD "upland" pattern).
- Dove opening day: an `adjust` `{from: D(2026,9,1), to: D(2026,9,1), open: CLOCK(11)}` — **only if `adjust` accepts `open`**; the excerpt shows `close` only.
- WMA 2 p.m. closes: `siteRules` like IN's `'in-waterfowl'`, with `close: CLOCK(14)` on the property's local clock and a window that starts with the Nov. 21 youth day (Oct. 15 rule) and runs through the LGCO if ruling 9.2 says so. Hatcheries (noon), Clarks River and Green River NWRs (noon) are the same shape; NWRs via the USFWS layer.
- Sources/watch lists map directly onto section 8.

**Needs something new (or a judgment call)**
1. **Day-of-week and holiday closures.** Ballard County WMAs: no hunting Mon, Tue, Dec. 24, 25, Jan. 1; Sloughs quota units Mon/Tue; Clay and Rockcastle quail Tue/Sat only; Peabody quail Thu/Sun (Sinclair) and Wed/Sat (Ken). Nothing in the excerpt models weekdays.
2. **Land-type-scoped date override that isn't a county list.** Dove 11 a.m. open runs Sept. 1 – Oct. 26 on WMA land and cooperative dove fields but only Sept. 1 elsewhere. WMA land can be a `siteRules` window; cooperative fields have **no polygon**, so they can only be a note.
3. **Property pinned to a zone by rule, independent of geography** (Green River Lake and Dennis-Gray → Eastern for deer; pheasant quota hunts ET/CT by WMA). Closest existing thing is `tzSplit`, which is county-level and hunter-chosen. A per-site `tz` override on the site record would cover it; Green River Lake's waterfowl zone is still unresolved (9.4).
4. **A 2 p.m. close that is not one instant statewide.** Indiana's noon CT / 1 p.m. ET collapses to one instant; Kentucky's "2 p.m." is local, so ET WMAs (Cedar Creek, Dix River, Kentucky River, Taylorsville, J.C. Williams) close an hour earlier in absolute time than CT ones. Needs `CLOCK(14)` evaluated in the site's own zone, plus a `CLOCK_IN('CST', 14)` variant if the literal-CST reading wins for Sloughs/Doug Travis after DST.
5. **Fixed clock open** for Peabody quail (7:30 a.m.), dove quota (1 p.m. ET / noon CT), mentor dove (2 p.m.), pheasant quota (9 a.m.). `CLOCK` exists for open/close in IA's pheasant rule, but these are site-scoped with weekday limits (see 1).
6. **"Night only" windows.** Raccoon/opossum are legal **outside** daylight hours during modern gun deer season (Nov. 14-29); coyote, bobcat and beaver flip between "any hour" and "daylight only" by date, county (where a deer/elk firearm season is open, including the county-scoped CWD and January antlerless seasons and the elk zone) and land type (public vs private). The `none: true` rule can only carry this as note text (as OH's coyote note does); an inverted window shape does not exist.
7. **Season-gated rule switch by Oct. 15** (2:222 §3(1)): WMA rules apply to seasons that *open* on or after Oct. 15, not to dates after Oct. 15. Expressible as windows if the season calendar is known, but it is a different trigger from a plain date range.
8. **Ballard County "stop hunting and exit by 2 p.m. during the regular season" vs "(a) shooting hours until 2 p.m."** — two overlapping site rules with different season scopes; `own: true` free text may be the honest representation until 9.2-9.3 are ruled.
9. **Mid-season rule changes** (Nov. 5, 2026 effective date for night bobcat/beaver) mean the KY `regs` window needs a watch on the KAR "Current/Proposed" status page, not just the guide PDF.

# Texas: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. My own arithmetic (date formulas, geography) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

All files are saved under `shooting-hours-sources/TX/` (filename -> URL). HTML pages were read as text; PDFs with `pdftotext`.

- **[PWC62]** `PWC_ch62.htm` -> https://tcss.legis.texas.gov/resources/PW/htm/PW.62.htm . Parks and Wildlife Code ch. 62, served by the Legislature's statutes site (statutes.capitol.texas.gov loads its chapter files from this host). Same host for `PWC_ch1.htm`, `PWC_ch42.htm`, `PWC_ch61.htm`, `PWC_ch63.htm`, `PWC_ch64.htm`, `PWC_ch65.htm`, `PWC_ch71.htm`, `PWC_ch81.htm` (…/PW.<n>.htm).
- **[GOV312]** `GovCode_ch312.htm` -> https://tcss.legis.texas.gov/resources/GV/htm/GV.312.htm (Government Code §312.016, standard time). **[HB1393]** `TXLeg_89R_HB1393_enrolled.htm` -> https://capitol.texas.gov/tlodocs/89R/billtext/html/HB01393F.htm .
- **[TAC]** 31 TAC ch. 65, read from the Secretary of State's TAC viewer (https://texas-sos.appianportalsgov.com/rules-and-meetings?interface=VIEW_TAC_SUMMARY&recordId=…). The viewer is a JavaScript app; I fetched its JSON responses with plain curl (no login, no challenge) and extracted the rule text. Saved as `TAC_31-65.<n>_portal.json` (raw response) and `TAC_31-65.<n>.html` (the extracted rule text plus source note, **my extraction, not a file the SOS serves**). Sections read: 65.3, 65.9, 65.11, 65.38-65.66 (game animals, deer, turkey, upland), 65.190-65.204 (Public Hunting Proclamation), 65.276 (falconry), 65.309-65.320 (Migratory Game Bird Proclamation). Edition: source notes show the migratory sections (65.314-65.320) "amended to be effective August 17, 2026, 51 TexReg 5444"; 65.3 and 65.64 "effective July 1, 2026, 51 TexReg 4193"; 65.42 last "effective September 29, 2026, 51 TexReg 6751"; 65.313 last amended "September 1, 2019, 44 TexReg 4063". Viewer queried "as of" 12/06/2026.
- **[OA-web]** TPWD *Outdoor Annual* web pages (the agency's own regulations publication), each headed "Valid Sep. 1, 2026 through Aug. 31, 2027." or "2026-2027 Seasons & Regulations": `OA_definitions.html` -> https://tpwd.texas.gov/regulations/outdoor-annual/hunting/general-regulations/definitions ; `OA_migratory_general-rules.html` -> …/hunting/migratory-game-bird-regulations/general-rules ; `OA_2026-2027-hunting-season-dates.html` -> …/hunting/2026-2027-hunting-season-dates ; `OA_nongame-and-other-species.html` -> …/hunting/nongame-and-other-species ; `OA_fur_general-regulations.html`, `OA_fur_definitions.html`, `OA_fur_seasons-bag-limits.html` -> …/hunting/fur-bearing-animal-regulations/{general-regulations,definitions,seasons-bag-limits} ; `OA_new-this-year-hunting.html` -> …/hunting/new-this-year-hunting ; `OA_means-and-methods.html`, `OA_restricted-areas-in-counties.html` -> …/hunting/general-regulations/… ; species pages `OA_animal_<species>.html` -> https://tpwd.texas.gov/regulations/outdoor-annual/regs/animals/<species> (20 pages) ; `OA_seasontype_falconry.html` -> …/regs/season-types/falconry .
- **[OA-PDF]** `TPWD_hunting-regulations_pwd_bk_l2000_1170a.pdf` -> https://tpwd.texas.gov/documents/237/pwd_bk_l2000_1170a.pdf (linked as "Hunting Regulations PDF" from https://tpwd.texas.gov/regulations/outdoor-annual/printable via a redirect from /publications/pwdpubs/media/pwd_bk_l2000_1170a.pdf). 26 PDF pages (two printed pages per PDF page); PDF Title "TPWD Outdoor Annual Regulations 2026 - 2027", created 2026-11-20; cover "SEPTEMBER 1, 2026 – AUGUST 31, 2027", imprint "PWD BK L2000-1170a (8/26)". Cited by PDF page.
- **[MB]** `TPWD_MapBooklet_PublicHuntingLands_2026-27_pwd_bk_w7000_0112a.pdf` -> https://tpwd.texas.gov/publications/pwdpubs/media/pwd_bk_w7000_0112a.pdf (67.6 MB, 179 pp; PDF Title "2026-27 Public Hunting Lands Map Booklet", created 2026-07-01, modified 2026-09-24). Linked as "2026-27 Map Booklet" from https://tpwd.texas.gov/huntwild/hunt/public/annual_public_hunting/ (`TPWD_annual_public_hunting.html`). Unit pages are images; I rendered and read them. Cited as PDF page [printed page].
- **[ADOPT]** `TPWC_2026-03-26_item3_statewide_migratory_adoption.html` -> https://tpwd.texas.gov/business/feedback/meetings/2026/0326/agenda/item.phtml?item=3 ; `TPWC_2026-03-26_meeting_agenda.html` -> https://tpwd.texas.gov/business/feedback/meetings/2026/0326/agenda/ .
- **[REL26]** `TPWD_release_20260401b.html` -> https://tpwd.texas.gov/newsmedia/releases/?req=20260401b (Apr. 1, 2026). **[REL24]** `TPWD_release_20240416b.html` -> https://tpwd.texas.gov/newsmedia/releases/?req=20240416b (Apr. 16, 2024).
- **[CFR49]** `eCFR_49CFR71_2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 . **[CFR50]** `eCFR_50CFR32.62_2026-12-03.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.62 (last amended "91 FR 56359, Sept. 1, 2026").
- **[GIS]** `GIS_TPWD_PublicHuntLocatorMap_layer9_{meta,query}.json` -> https://tpwd.texas.gov/server/rest/services/Wildlife/TPWD_PublicHuntLocatorMap/MapServer/9 ; `GIS_TPWD_WMA_Boundaries_{meta,query}.json` -> https://services1.arcgis.com/1mtXwieMId59thmg/arcgis/rest/services/WMA_Boundaries_4PublicDistribution/FeatureServer/0 ; `GIS_FWS_Interest_TX_refuges_query.json` -> https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 .

Not reachable: the old Texas Register HTML archive (sos.state.tx.us/texreg/archive/…) now 301-redirects to a generic page; the Feb. 20, 2026 proposal and Aug. 2026 adoption notices were not read in the Register itself (the adopted text was read in the TAC instead). The TPWD proposal page `…/public_comment/proposals/202603_statewide_hunting_and_migratory_game_bird.phtml` now serves an empty shell. Nothing refused an automated fetch.

Legal hierarchy: the Parks and Wildlife Code and 31 TAC are the legal text; the Outdoor Annual is TPWD's own summary of them.

---

## 1. How Texas turns the sun into legal time

**Short answer: bare "sunrise"/"sunset" in statute and rule; the agency guide says "official sunrise" and points hunters to location-based calculators (NOAA, sunrisesunset.com). No table, no reference city, no zones, no twilight. Model: local sun at the hunter's spot. Confidence: high.**

- **VERIFIED: the statute fixes the outer limit for all game.** [PWC62] Sec. 62.004 "HUNTING AT NIGHT": "No person may hunt any wild bird, wild game bird, wild fowl, or wild game animal protected by this code at any season of the year between one-half hour after sunset and one-half hour before sunrise." No definition of sunrise/sunset in [PWC62] or PWC ch. 1 (searched both for "sunrise", "sunset").
- **VERIFIED: the migratory rule.** [TAC] §65.313(c): "Shooting hours for migratory game birds are from one-half hour before sunrise to sunset, except during the special white-winged dove season." (The exception is moot for 2026-27, section 4.)
- **VERIFIED (absence): the Statewide Hunting Proclamation sets no daily hours of its own.** Searched the text of §§65.3, 65.9, 65.11, 65.38-65.66 for "sunrise", "sunset", "hour", "noon": the only hits are alligator line-set rules (§65.11) and 24-hour reporting. So the 30/30 window for game animals and upland birds rests on PWC 62.004. **DISPUTED: see 11.1**
- **VERIFIED: the guide's wording.** [OA-web] definitions page: "Legal shooting hours for all game animals and nonmigratory (upland) game birds — The period from one-half hour before official sunrise to one-half hour after official sunset. For information on sunrise/sunset hours: visit Sunrise Sunset Calendars" (link to http://sunrisesunset.com/USA/Texas). [OA-PDF] PDF p. 24 prints the same definition with "sunset hours: tpwd.texas.gov/oa/sun", which redirects to `http://www.sunrisesunset.com/USA/Texas/` (checked). [OA-web] migratory general rules: "Shooting Hours / One-half hour before sunrise to sunset. / See Sunrise/Sunset Computations." linking https://www.esrl.noaa.gov/gmd/grad/solcalc/sunrise.html .
- **VERIFIED (absence): no table.** Searched [OA-PDF] (26 pp.), [MB] text layer and all [OA-web] pages for "table", "sunrise", "sunset": the only tables are "County Listings" tables (bag limits); no sunrise/sunset table, no reference city, no longitude correction.
- **UNVERIFIED (inference): "official sunrise" means sunrise at the hunter's location** by the standard (USNO/NOAA) definition. Both linked tools compute for a chosen location; nothing defines "official".
- **Guide vs law:** they agree on the instants (30/30 and 30/sunset). The only wording gap is "official"; recommend local sun either way.

## 2. Time zones

- **VERIFIED: the Central/Mountain line.** [CFR49] §71.7(e) "Oklahoma-Texas-New Mexico": "…thence westerly along the Texas-New Mexico boundary to the east line of Hudspeth County, Tex.; thence southerly along the east line of Hudspeth County, Tex., to the boundary between the United States and Mexico." §71.7(g): municipalities on the line are Mountain.
- **Derived, UNVERIFIED (geography, not stated in the CFR): Mountain-time counties = El Paso and Hudspeth.** They are the only Texas counties west of Hudspeth's east line. No county is split. The other 252 counties are Central.
- **VERIFIED: state law describes the Mountain region by history, not by county.** [GOV312] §312.016(b): "The standard time in a region of this state that used mountain standard time before June 12, 1947, is the time at the 105th meridian…".
- **UNVERIFIED: places keeping the "other" clock.** Guadalupe Mountains National Park (Culberson County, legally Central) is commonly said to keep Mountain time; not checked, and there is no hunting there.
- **VERIFIED: Texas observes DST now.** TPWD's agenda [ADOPT] lists "Thursday, March 26, 2026 at 9:00 a.m. CDT". [GOV312] §312.016(d) (year-round DST, "Texas Time") is printed as effective "only if the United States Congress enacts legislation" ([HB1393] Sec. 2(b): "If the United States Congress does not enact legislation … this Act has no effect"). So: seasonal DST in both zones for 2026-27; watch for federal action.
- **VERIFIED: a statute names the clock for every rule.** [GOV312] §312.016(c): "Unless otherwise expressly provided, a reference in a statute, order, or rule to the time in which an act shall be performed means the appropriate standard time as provided by this section." Read literally, a "noon" close during DST would be 1 p.m. CDT. Ruling needed (open question 3). Sun-based hours are unaffected. **DISPUTED: see 11.2**
- **VERIFIED (absence): no statewide rule with a fixed clock time** in the [TAC] sections read (subch. A §§65.3-65.66 listed above, subch. N §§65.309-65.320) for 2026-27 (searched "noon", "a.m.", "p.m."; the only hit is §65.313(c)'s dead white-winged clause, section 4). Subch. A §§65.5-65.8, 65.10, 65.19-65.33 were not fetched. The fixed clocks are all on specific land (section 6), all in Central-time counties.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, coots, mergansers, geese (regular, youth, veteran/active-duty days) | 30 min before sunrise | sunset | **VERIFIED** [TAC] §65.313(c); [OA-web] duck and goose pages "Legal Shooting Hours / From one-half hour before sunrise to sunset."; [OA-PDF] PDF pp. 12-13 "Shooting hours are from one-half hour before sunrise to sunset." |
| September teal (Sept. 19-27, 2026) | **30 min before sunrise** (no sunrise-only rule) | sunset | **VERIFIED** [OA-web] teal page "From one-half hour before sunrise to sunset."; [TAC] §65.313(c) has no teal exception (searched). |
| September Canada goose, Eastern Zone (Sept. 12-27, 2026) | 30 min before sunrise | sunset | **VERIFIED** [TAC] §65.313(c), §65.316(c). |
| Light goose conservation order | **none in Texas** | | **VERIFIED absence**: [REL24] "Eliminate the Light Goose Conservation Order from both eastern and western zones"; no conservation order in [TAC] §65.316 or the [OA-web] season table (searched "conservation"). Light geese are hunted only in the regular season. |
| Doves (all three zones, incl. South Zone from Sept. 1) | 30 min before sunrise | sunset | **VERIFIED** [TAC] §65.313(c) + §65.314 (no special white-winged season remains); [OA-web] dove page; [OA-PDF] PDF p. 12. No noon opener (section 4). |
| Sandhill crane | 30 min before sunrise | sunset | **VERIFIED** [TAC] §65.313(c); [OA-PDF] PDF p. 13 (crane section). |
| Rails, gallinules, moorhens, snipe, woodcock | 30 min before sunrise | sunset | **VERIFIED** [OA-web] rails, snipe and woodcock pages "One-half hour before sunrise to sunset."; [TAC] §65.313(c). |
| Falconry, migratory birds | 30 min before sunrise | sunset | **VERIFIED** [OA-web] falconry page "from one half hour before sunrise to sunset during open seasons listed herein and during the following Falconry Seasons". |
| Falconry, game animals and non-migratory game birds | statute 30/30 | | **VERIFIED** [TAC] §65.276(a)(1) "Open season: September 1 - August 31." (no hours); hours then come from PWC 62.004 (inference, UNVERIFIED as a reading). |
| White-tailed and mule deer, pronghorn, javelina, desert bighorn sheep, squirrel (all "game animals") | 30 min before sunrise | 30 min after sunset | **VERIFIED** [PWC62] 62.004; game animals listed in PWC 63.001(a): "mule deer, white-tailed deer, pronghorn antelope, desert bighorn sheep, gray or cat squirrels, fox squirrels or red squirrels, and collared peccary or javelina"; [OA-web] definitions (quoted section 1). Same every season and weapon. |
| Turkey, fall and spring (incl. youth) | 30 min before sunrise | 30 min after sunset | **VERIFIED** turkey is a game bird (PWC 64.001: "Wild turkey, …"); 62.004 + [OA-web] definition for "nonmigratory (upland) game birds". §65.64 sets no hours and no midday close (searched). §65.9(c): "The hunting of roosting turkey is unlawful." |
| Quail, pheasant, chachalaca | 30 min before sunrise | 30 min after sunset | **VERIFIED** same basis (PWC 64.001 lists them as game birds). |
| Lesser prairie chicken | no season | | **VERIFIED** [TAC] §65.56 "There is no open season for lesser prairie chicken." |
| Alligator | 30 min before sunrise | sunset | **VERIFIED** [OA-PDF] PDF p. 9 "LAWFUL HUNTING HOURS: One-half hour before sunrise to sunset."; [TAC] §65.11 line-set limits "From sunset to one-half hour before sunrise". |
| Rabbits and hares | **no hours on private land**; daylight (30/30) on TPWD public hunting lands | | **VERIFIED** [OA-web] nongame page lists "Rabbits and Hares" as nongame: "There are no closed seasons, bag limits or possession limits; and, they may be hunted at any time by any lawful means or methods on private property." [MB] PDF p. 13 (public land, quoted section 6). |
| Coyote, bobcat, mountain lion and other nongame | no hours (day or night) on private land | | **VERIFIED** [OA-web] nongame page (same quote; list includes "Bobcats", "Coyotes", "Mountain lions"). [OA-web] fur definitions: "Coyotes and Bobcats are not classed as fur-bearing animals". |
| Furbearers (badger, beaver, fox, mink, muskrat, nutria, opossum, otter, raccoon, ringtail, skunk) | no hours; **night with a light allowed on private land** | | **VERIFIED** [OA-web] fur general regulations: "Furbearers may be hunted at night on private property with the aid of an artificial light." and "There is no closed season for recreational harvest." |
| Feral hogs, exotics (axis, aoudad, nilgai, elk, etc.) | no hours on private land | | **VERIFIED** [OA-web] nongame page: "On private property, there are no required means and methods of take, state bag or possession limits, or closed seasons (hunting hours) on exotic animals"; elk is named as an exotic. Feral hogs are daylight-only on public hunting land ([MB] PDF p. 13). |
| Black bear | no season | | **VERIFIED** [OA-web] nongame page: "They are protected and cannot be hunted or killed." |
| Crow | **no Texas season found** | | **VERIFIED absence** in the downloaded [OA-web] pages, [OA-PDF] and [TAC] (searched "crow"); the only hit is PWC 64.002(c), which lets crows be controlled without a permit when depredating. Whether a federal-framework crow season exists for Texas: **UNVERIFIED** (50 CFR 20.133 not opened). |

**Night hunting**, VERIFIED: legal for nongame and exotics on private land ([OA-web] nongame "at any time"), and for furbearers with a light on private land. 62.005 bars lights only for "a game animal or bird" ([PWC62]: "no person may hunt a game animal or bird protected by this code with the aid of an artificial light"). Described in text only, per standing ruling.

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Special White-winged Dove Days (South Zone, noon to sunset) are gone for 2026-27.** [REL26]: the South Zone change will "eliminate the Special White-winged Dove Days, and institute standardized daily bag limits and shooting hours across all days in the South Zone." [OA-web] new-this-year: "Elimination of Special White-winged Dove Days." [TAC] §65.314 (eff. Aug. 17, 2026) has only the three zone seasons and no special area (zone (3) is now plain "South Zone").
- **VERIFIED, stale text left behind (two places):** [TAC] §65.313(c) still says "In the special white-winged dove zone during the special white-winged dove season, shooting hours are from noon to sunset." (not amended since 2019). [OA-web] definitions still says "except during the Special Whitewinged Dove Days (noon to sunset)". With no such season in §65.314, both are dead letters for 2026-27 (open question 2). [OA-PDF] (Nov. 2026) does not repeat the migratory definition (searched).
- **VERIFIED (absence): no teal sunrise start, no opening-day late start, no Sunday or weekday closure, no statewide noon close** for any species. Searched the [TAC] sections read (subch. A and N, see section 2), [OA-PDF] and the 20 [OA-web] species pages for "noon", "Sunday", "a.m.", "p.m.".
- **VERIFIED: youth-only and veteran/active-duty waterfowl days use the ordinary waterfowl hours** ([TAC] §65.313(c) applies to all migratory seasons; §65.317 sets dates only).
- **County-scoped differences are dates, not hours.** E.g. turkey zones (§65.64), "doe days" in 21 Post Oak Savannah counties ([REL26]), muzzleloader in 90 counties. Hours never change by county.

## 5. 2026-27 season dates

All **VERIFIED** from [OA-web] season-dates page and, for migratory birds, the adopted [TAC] text; "✓" = I also checked against the TAC formula (derived).

**Zones (VERIFIED, [TAC]):** dove zones §65.314(a) (North / Central / South; South Zone line "International Toll Bridge in Del Rio … U.S. Highway 90 to State Loop 1604 … Interstate Highway 10 … to the Texas-Louisiana State Line"); duck zones §65.315(a) (HPMMU / North / South; teal statewide); goose zones §65.316(a) (Western = west of IH 35/35W–US 81/287 line; Eastern = rest); crane Zones A/B/C plus two closed areas §65.318(a). All follow highways and cut counties.

| Season | Dates | Source |
|---|---|---|
| Dove, North | Sept. 1-Nov. 8, 2026; Dec. 18, 2026-Jan. 7, 2027 | §65.314(b)(1) |
| Dove, Central | Sept. 1-Oct. 25, 2026; Dec. 11, 2026-Jan. 14, 2027 | §65.314(b)(2) |
| Dove, South | Sept. 1-Oct. 25, 2026; Dec. 18, 2026-Jan. 21, 2027 | §65.314(b)(3); [REL26]. (The proposal in [ADOPT] had Nov. 25-Dec. 29; the adopted rule changed it.) |
| Falconry dove / duck-gallinule-rail-woodcock | Nov. 13-29, 2026 / Feb. 1-21, 2027 (none in HPMMU) | §65.320 |
| Teal (statewide) | Sept. 19-27, 2026 | §65.315(b)(4) |
| Ducks, HPMMU | Oct. 24-25 and Oct. 30, 2026-Jan. 31, 2027 (dusky ducks from Oct. 31) | §65.315(b)(1) |
| Ducks, North | Nov. 14-29 and Dec. 5, 2026-Jan. 31, 2027 (dusky from Nov. 19) | §65.315(b)(2) |
| Ducks, South | Nov. 7-29 and Dec. 12, 2026-Jan. 31, 2027 (dusky from Nov. 12) | §65.315(b)(3) |
| Youth and veteran/active-duty waterfowl | HPMMU Oct. 17-18; North Nov. 7-8; South Oct. 31-Nov. 1, 2026 | §65.317 |
| Geese, Western | light and dark Nov. 7, 2026-Feb. 7, 2027 | §65.316(b)(1) |
| Geese, Eastern | light Nov. 7, 2026-Feb. 19, 2027; dark Nov. 7, 2026-Jan. 31, 2027; Sept. Canada Sept. 12-27, 2026 | §65.316(b)(2), (c) |
| Sandhill crane | A Oct. 31, 2026-Jan. 31, 2027; B Nov. 27, 2026-Jan. 31, 2027; C Dec. 12, 2026-Jan. 17, 2027 | §65.318(b) |
| Rails, gallinules | Sept. 19-27 and Nov. 7, 2026-Jan. 6, 2027 | §65.319(a)-(b) |
| Snipe / woodcock | Nov. 7, 2026-Feb. 21, 2027 / Dec. 18, 2026-Jan. 31, 2027 | §65.319(c)-(d) |
| White-tailed deer | archery Oct. 3-Nov. 6, 2026; youth Oct. 30-Nov. 1, 2026 and Jan. 4-17, 2027; general North Nov. 7, 2026-Jan. 3, 2027, South Nov. 7, 2026-Jan. 17, 2027; special late North Jan. 4-17, South Jan. 18-31, 2027; muzzleloader (90 counties) Jan. 4-17, 2027 | [OA-web] season dates |
| Mule deer | archery Oct. 3-Nov. 20 (Panhandle) / Nov. 26 (Trans-Pecos); general Panhandle Nov. 21-Dec. 6, Trans-Pecos Nov. 27-Dec. 13, 2026 | [OA-web] |
| Pronghorn / javelina | Oct. 3-18, 2026 (41 counties) / North Oct. 1, 2026-Feb. 28, 2027, South Sept. 1, 2026-Aug. 31, 2027 | [OA-web] |
| Squirrel | East Texas Oct. 1, 2026-Feb. 28, 2027 and May 1-31, 2027 (youth Sept. 25-27, 2026); other open counties Sept. 1, 2026-Aug. 31, 2027 | [OA-web] |
| Turkey, fall | archery Oct. 3-Nov. 6; North Nov. 7, 2026-Jan. 3, 2027; South Nov. 7, 2026-Jan. 17, 2027; Brooks, Kenedy, Kleberg, Willacy to Feb. 28, 2027; youth Oct. 30-Nov. 1 plus Jan. 4-17 (N) / Jan. 18-31 (S) | [OA-web]; §65.64 |
| Turkey, spring 2027 (**published**) | North Apr. 3-May 16 ✓; South Mar. 20-May 2 ✓; one-turkey counties Apr. 1-30; East Apr. 22-May 14; youth North Mar. 27-28 and May 22-23 ✓, South Mar. 13-14 and May 8-9 ✓ | [OA-web]; §65.64(b)(3) ("Saturday closest to April 1 for 44 consecutive days"; South "Saturday closest to March 18") |
| Quail / pheasant / chachalaca | Nov. 1, 2026-Feb. 28, 2027 / Dec. 5, 2026-Jan. 3, 2027 (Panhandle) / Nov. 1, 2026-Feb. 28, 2027 (4 counties) | [OA-web] |
| Alligator | 22 core counties and special properties Sept. 10-30, 2026; other counties Apr. 1-June 30, 2027 | [OA-web] |
| Rabbits/hares, furbearers (recreational), nongame | no closed season | [OA-web]; fur seasons page "Recreational Harvest September 1- August 31" |

## 6. Land with its own hours or closures

Legal hook, **VERIFIED**: [TAC] §65.192(c) "The executive director may designate hunt areas, legal species, hunt dates, shooting hours, bag limits, means and methods, and permit requirements … on public hunting lands." The designations are published per unit in [MB] (the "Legal Game Legend", named in §65.199). [MB] PDF p. 13: "Unless otherwise specified for a specific unit, shooting hours for feral hogs, rabbits, and hares will be restricted to daylight hours only, and furbearers and predators may be taken anytime day or night (unless restricted in the Legal Game box)." PDF p. 14: "Daylight hours—The period from 30 minutes before official sunrise to 30 minutes after official sunset."

**Scope of what I read:** only the coastal waterfowl units in Regions 7-8 and Huntsville SP. About 150 other unit pages of [MB] were not read (open question 8).

### 6a. TPWD public hunting land with different daily hours (all Central time)

| Unit (unit #) | County ([GIS]) | Hours rule (VERIFIED, [MB] PDF page [printed]) | Days |
|---|---|---|---|
| Justin Hurst WMA (721) | Brazoria | "Waterfowl: Shooting hours begin ½ hour before sunrise. Check out by noon." (p. 137 [108]) | duck Tue/Thu/Sat and last Sunday of each split; none on Thanksgiving, Dec. 24, 25, Jan. 1; teal Tue/Thu/Sat |
| J.D. Murphree WMA, Big Hill Unit (783N) | Jefferson | "ALL Hunters must check in and out through the WMA check station and exit the WMA before noon." (p. 141 [112]) | South Zone duck "Only on Wednesday, Friday, Sunday, and January 30"; no hunts Dec. 25 or Jan. 1; teal every day |
| J.D. Murphree WMA, Salt Bayou Unit (783S) | Jefferson | same "exit the WMA before noon" (p. 142 [113]) | duck "Only on Saturday, Tuesday, Thursday, Nov. 27 and Jan. 31"; no hunts Thanksgiving or Dec. 24 |
| Sea Rim SP (1055) | Jefferson | "All Hunters must check out before noon." (p. 143 [114]) | duck Tue/Thu/Sat except Thanksgiving, Christmas, New Year's Day |
| Mad Island WMA (729) | Matagorda | "Shooting hours are 30 minutes before official sunrise and hunters must be checked out and exit the area by noon." (p. 146 [117]) | teal Sat/Sun; duck Sat/Sun plus Tuesday of Thanksgiving week |
| Lower Neches WMA, Old River Unit (728) | Orange | "Hunts begin at 4:30 AM and end at noon the same day." (p. 148 [119]) | east of Hwy 87/73 Wed/Fri/Sun; west Tue/Thu/Sat; youth/adult area teal days and Tue/Thu/Sat |
| Lower Neches WMA, Nelda Stark Unit (738) | Orange | **runs to sunset**: "Hunts begin at 4:30 AM and end at sunset the same day." (p. 147 [118]) | duck Wed/Fri/Sun |
| Tony Houseman/Blue Elbow Swamp WMA (712) | Orange | "Waterfowl: Shooting hours end at noon." (p. 149 [120]) | teal daily; duck/goose Tue/Thu/Sat |
| Guadalupe Delta WMA, Mission Lake Unit (720) | Calhoun | "be off the area by NOON" (p. 159 [130]) | teal Sat/Sun; duck Saturdays and the last Sunday of each split; Buffalo Lake compartment also Tue/Thu of teal and duck |
| Guadalupe Delta WMA, Guadalupe River and Hynes Bay Units (723/724) | Refugio | "All waterfowl hunters must exit by noon." (p. 160 [131]) | every day of teal, South Zone duck, Eastern Zone goose |
| Matagorda Island WMA, Upland Unit (722) | Calhoun | "Shooting hours end at noon." (p. 158 [129]) | only Dec. 12-13, Jan. 9-10, 16-17, 23-24, 30-31 |
| Matagorda Island WMA, Bayside Marsh Unit (722) | Calhoun | **to sunset**: "Shooting hours are one-half hour before sunrise to sunset." (p. 158 [129]) | entire South Zone duck season |
| Huntsville SP (1044) squirrel hunt | Walker | "Shooting hours are from 30 minutes before sunrise to noon." (PDF p. 28) | Dec. 7 and 8 |

Youth/veteran special-season boxes on the same pages repeat the noon exit (e.g. Justin Hurst "Hunters must be checked out and exit the area by noon."). **DISPUTED: see 11.3**

### 6b. National Wildlife Refuges, [CFR50] 50 CFR 32.62 (all Central time; counties UNVERIFIED)

- **VERIFIED noon closes (waterfowl):** Aransas NWR, Matagorda Island upland units, (a)(1)(ii) "ends at 12 p.m. (noon)"; Big Boggy (c), Brazoria (d), San Bernard (n): "Hunting starts at the designated legal shooting time and ends at 12 p.m. (noon)"; Jocelyn Nungaray NWR (formerly Anahuac) (h)(1)(iv), same, plus "We close refuge hunt units on Thanksgiving, Christmas, and New Year's Day" and East Unit "on Saturdays, Sundays, and Tuesdays"; McFaddin (k) and Texas Point (o), "ends at 12 p.m. (noon)", same holiday closure (Texas Point Sat/Mon/Wed); Neches River (m)(1)(i) "from the State-designated legal shooting time until 12 p.m. (noon)"; Trinity River (p)(1)(ii) Champion Lake Saturdays and Sundays, "out of the hunt area by 12 p.m. (noon)".
- **VERIFIED other clocks:** Buffalo Lake (e) migratory birds "1/2 hour before legal sunrise until 12 p.m. (noon)"; upland "from 9 a.m. to 4:30 p.m.". Muleshoe (l) migratory birds "1/2 hour before legal sunrise until 12 p.m. (noon)"; quail "from 8:30 a.m. to 4:30 p.m.". Balcones Canyonlands (b)(1)(i) dove "from 12 p.m. (noon) to legal sunset" (a **noon opener**).
- **VERIFIED night hunting:** Neches River (m)(2)(iii) raccoon and coyote "from legal sunset to legal sunrise", lights allowed.
- Refuge brochures not opened (UNVERIFIED).

### 6c. Closures and access, summary

Waterfowl sanctuaries closed to waterfowl hunting sit inside most coastal units (drawn on the [MB] maps and in [GIS] `Class` = "Waterfowl Sanctuary"). [TAC] §65.199(18) bars leaving gear "more than one hour following the close of legal shooting hours". [OA-web] restricted areas: no firearms or archery in the Aransas River and Poesta Creek (Bee County), on La Salle and McMullen state-owned riverbeds, and on certain reservoirs; no pistol or rifle on Wallisville Reservoir and Lake Anahuac. These are place bans, not different hours. **DISPUTED: see 11.4**

### 6d. GIS (VERIFIED, queried 2026-12-06)

- **TPWD public hunt polygons:** https://tpwd.texas.gov/server/rest/services/Wildlife/TPWD_PublicHuntLocatorMap/MapServer/9 ("Public Hunt Area Polygon Features", 463 features). Name field `LocName`; unit field `PH_UnitNum`; `Class` ∈ {Property Boundary, Hunting Compartment, Waterfowl Sanctuary, No Hunt Zone, Marsh Hunting, Youth/Adult Only, Dove Field, …}. Every unit in 6a is present by name: Justin Hurst (721) and its North Stringfellow Unit; J. D. Murphree Big Hill and Salt Bayou (both `PH_UnitNum` 783, distinguished by `LocName`); Sea Rim SP (1055); Mad Island (729); Old River (728); Nelda Stark (738); Tony Houseman (712); Mission Lake (720); Guadalupe River/Hynes Bay (723/724); Matagorda Island (722, with a "Marsh Hunting" polygon for Bayside Marsh). Huntsville SP not checked. **No attribute carries hours or days.** MapServer (point layers 1 and 7, line layer 8 also exist).
- **TPWD WMA boundaries:** https://services1.arcgis.com/1mtXwieMId59thmg/arcgis/rest/services/WMA_Boundaries_4PublicDistribution/FeatureServer/0 (80 polygons; `LoName`, `LoCode`, `County1`-`County4`). This is the county source for 6a.
- **Zones (from the TPWD web map, not opened individually):** Dove, Duck, Goose and Sandhill Crane zone FeatureServers under https://services1.arcgis.com/1mtXwieMId59thmg/arcgis/rest/services/ (`Texas_Dove_Zones`, `Duck_Zones`, `Goose_Zones`, `Sandhill_Crane_Zones`). Vintage vs the 2026-27 text not checked (UNVERIFIED).
- **USFWS refuges:** https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 , `ORGNAME` returned all 12 refuges in 6b (Anahuac now appears as "JOCELYN NUNGARAY NATIONAL WILDLIFE REFUGE").

## 7. Validity and publication timing

- **VERIFIED: regulation year Sept. 1, 2026-Aug. 31, 2027.** [OA-web] pages "Valid Sep. 1, 2026 through Aug. 31, 2027."; [OA-PDF] cover "SEPTEMBER 1, 2026 – AUGUST 31, 2027"; [TAC] §65.3(5) annual bag limit runs "from September 1 of one year to August 31 of the following year". License-year statute not opened (UNVERIFIED cite).
- **VERIFIED: 2026 cycle.** Proposals authorized at the Jan. 21, 2026 work session, published "in the February 20, 2026, issue of the Texas Register (51 TexReg 1020)", adopted Mar. 26, 2026 ([ADOPT]); statewide rules effective July 1, 2026 and migratory rules Aug. 17, 2026 (TAC source notes). [REL26]: "Hunters can check the Outdoor Annual for approved season dates for the 2026-27 season beginning in early April".
- **UNVERIFIED (inferred from the 2026 cycle): 2027-28** proposals Jan. 2027, adoption late Mar. 2027, Outdoor Annual dates early Apr. 2027, new year Sept. 1, 2027.
- **VERIFIED: spring 2027 turkey is already in force** (the proclamation covers the whole Sept.-Aug. year), unlike MO/KY.
- **VERIFIED: the map booklet is ending.** APH page: "This will be the last season the Map Booklet for Public Hunting Lands will be printed." Later years' unit hours may exist only on the APH web pages.
- **Fit to REGS_2026 (Aug. 1, 2026-July 31, 2027):** misses Aug. 2027 (squirrel, javelina South, nongame run to Aug. 31) and covers Aug. 2026 with last year's rules. Recommend a Texas-specific window {from Sept. 1, 2026, through Aug. 31, 2027}, as PA has its own.

## 8. Official source list (pollable)

1. Outdoor Annual hunting index: https://tpwd.texas.gov/regulations/outdoor-annual/hunting/ ; season dates (slug carries the year): https://tpwd.texas.gov/regulations/outdoor-annual/hunting/2026-2027-hunting-season-dates ; definitions: …/hunting/general-regulations/definitions ; migratory general rules: …/hunting/migratory-game-bird-regulations/general-rules ; new this year: …/hunting/new-this-year-hunting ; species pages: https://tpwd.texas.gov/regulations/outdoor-annual/regs/animals/<species>
2. Printable regulations (stable filename, no year): https://tpwd.texas.gov/regulations/outdoor-annual/printable -> https://tpwd.texas.gov/publications/pwdpubs/media/pwd_bk_l2000_1170a.pdf
3. Public hunting (APH) page and map booklet (stable filename): https://tpwd.texas.gov/huntwild/hunt/public/annual_public_hunting/ ; https://tpwd.texas.gov/publications/pwdpubs/media/pwd_bk_w7000_0112a.pdf
4. Commission meetings (proposals each January, adoptions each March): https://tpwd.texas.gov/business/feedback/meetings/ ; public comment: https://tpwd.texas.gov/business/feedback/public_comment/
5. TPWD news releases: https://tpwd.texas.gov/newsmedia/releases/
6. 31 TAC ch. 65 browse: https://texas-sos.appianportalsgov.com/rules-and-meetings?interface=VIEW_TAC&title=31&part=2&chapter=65&subchapter=N (and subchapter=A, H, K). Rule recordIds change when a rule is amended (e.g. §65.314 = 229278 now), so poll the subchapter view.
7. Statutes: https://statutes.capitol.texas.gov/Docs/PW/htm/PW.62.htm (fetchable copy https://tcss.legis.texas.gov/resources/PW/htm/PW.62.htm); Gov. Code 312: …/GV/htm/GV.312.htm
8. 49 CFR 71.7: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.7 ; 50 CFR 32.62: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.62
9. GIS: section 6d.

## 9. Open questions / not verified

1. **Whose sunrise?** "Official sunrise" is undefined; TPWD links NOAA's calculator and sunrisesunset.com. Recommend: local sun (standard −0.833° definition) at the hunter's spot.
2. **Stale white-winged dove noon-to-sunset text** remains in §65.313(c) and the web definitions, but §65.314 has no special season for 2026-27. Recommend: no noon dove opener anywhere; say so in a note.
3. **Gov. Code §312.016(c) "standard time".** Read literally, every clock time in a rule (WMA noon closes, NWR noon closes are federal and outside it) means standard time, i.e. 1 p.m. CDT during DST. TPWD's own documents use local clock time (agenda "9:00 a.m. CDT"). Recommend: read state WMA clock times on the local clock (stricter: noon CDT is earlier than 1 p.m. CDT). Only matters Sept.-Nov. 1, 2026 (teal Sept. 19-27, youth Oct. 31-Nov. 1). **DISPUTED: see 11.5**
4. **"Check out / exit by noon" vs "shooting hours end at noon".** Several units word the noon rule as an exit deadline. Recommend: show noon as the close (stricter readings would need an unknown walk-out time).
5. **Rabbits, hares and feral hogs: no hours on private land, daylight-only on public hunting land.** Recommend a land choice (public assumed first, stricter) or a note.
6. **Crow:** no Texas season found. Recommend no crow rule until 50 CFR 20.133 and TPWD are checked.
7. **Mountain time area:** CFR line makes El Paso and Hudspeth Mountain (county list derived); Gov. Code (b) defines the region by 1947 usage. Recommend tzCounties MT = El Paso, Hudspeth.
8. **Section 6 coverage:** only Regions 7-8 coastal units (13 rows) and Huntsville SP read; ~150 other [MB] unit pages (Panhandle playas, East Texas WMAs, state parks, dove/small-game leases) and the APH web pages not read. Refuge brochures not opened. Military bases not researched.
9. **GIS zone layers** (dove/duck/goose/crane) not checked against the 2026-27 zone text.
10. **License-year statute** and 50 CFR 20 adoption by reference (§65.313(g)) not opened.
11. **Needs hand download:** none (no source refused a fetch).

## 10. Engine fit

Read-only: `ducktyping/public/shooting-hours-states.js` lines 1-90 (header, helpers) and 664-814 (KY, PA).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'CT'` with `tzCounties: { MT: ['El Paso', 'Hudspeth'] }`; no `tzSplit`.
- `regs: { label: '2026-27', from: D(2026, 9, 1), through: D(2027, 8, 31) }` (own window, like PA).
- Rules: waterfowl/dove/crane/rails/snipe/woodcock/teal/Sept. goose `SR(-30)`→`SS(0)` (one rule, no teal or LGCO rule); deer/pronghorn/javelina/bighorn/squirrel `SR(-30)`→`SS(30)`; turkey `SR(-30)`→`SS(30)` spring and fall, seasons published through May 23, 2027; quail/pheasant/chachalaca `SR(-30)`→`SS(30)`; alligator `SR(-30)`→`SS(0)` if wanted; `none: true` for coyote, bobcat, furbearers, hogs, exotics, rabbits.
- Season windows from section 5 (all years carried, nothing recurs).
- Rabbits/hogs public-vs-private: `choice` (land) with an `adjust` `when`, public first.
- WMA and NWR noon closes: `siteRules` with `own: true` and `close: CLOCK(12)` (all sites Central), keyed to the TPWD layer 9 `LocName` and the FWS `ORGNAME` polygons. Nelda Stark and Bayside Marsh keep sunset (no site rule).
- Sources/watch map to section 8.

**Needs something new**
1. **weekday-site-closure**: most 6a units and several NWRs hunt waterfowl only on set weekdays (Tue/Thu/Sat, Wed/Fri/Sun, Sat/Sun) plus named dates, and close on Thanksgiving, Dec. 24/25 and Jan. 1. `days` and `closed` exist for statewide `adjust`; site rules would need them.
2. **zone-scoped-override** (sub-unit polygons): Old River east vs west of Hwy 87/73 hunt on different days; Matagorda Island Upland (noon) vs Bayside Marsh (sunset). Layer 9 has compartment and "Marsh Hunting" polygons but no rule attributes; hand-built site data.
3. **site-clock-open** (fixed clock open on a site): Balcones Canyonlands dove noon to sunset; Buffalo Lake upland 9:00-4:30; Muleshoe quail 8:30-4:30. Same need as MO/KY.
4. **site-date-list** (site open only on listed dates): Matagorda Island Upland hunts on ten listed dates; Huntsville SP squirrel Dec. 7-8 (to noon).
5. **night-only-window**: not needed statewide (Texas has no night-only rule); Neches River NWR raccoon/coyote at night is text.
6. **standard-time-clock** (new label, only if ruling 9.3 goes literal): a clock bound read in standard time during DST, i.e. `CLOCK_IN('CST', 12)` semantics. With the recommended reading nothing new is needed.
7. **no-dst**: not needed now; HB 1393 would make Texas year-round DST if Congress acts (watch item, not a shape).

## 11. Verification pass (independent, 2026-12-06)

Second agent, same day. I re-read every VERIFIED claim in sections 1-4 and every claim in sections 5-6 (all hours/clock claims and all date, zone, refuge and GIS claims), plus the derived arithmetic. 100 claims checked: 95 confirmed, 5 disputed (below). Nothing in the body was changed except the five " **DISPUTED: see 11.n**" markers.

### What I opened and how

- **Edition first.** Re-fetched every main source live with curl and compared it to the saved copy:
  - [OA-web]: all 9 hunting pages, the falconry season-type page and all 20 species pages. Byte-identical to the saved files, except the hunting index and APH page, which differ only in a `surveys.js?1206-23` cache-buster.
  - [OA-PDF]: followed the printable page's "Hunting Regulations PDF" link (301 to /documents/237/pwd_bk_l2000_1170a.pdf) and downloaded it. SHA-1 `14f9e0a5…` is identical to the saved file (Last-Modified 23 Nov 2026).
  - [MB]: the APH page still links "2026-27 Map Booklet" at the same URL. The server reports the same Content-Length (67,573,681) and Last-Modified 26 Sep 2026. I hash-compared three byte ranges (start, middle, end), and all matched. I did not re-download the full 67 MB.
  - Statutes PW ch. 1/42/61-65/71/81, Gov. Code 312 and HB 1393: byte-identical.
  - eCFR 49 CFR 71 and 50 CFR 32.62 (2026-12-03 point-in-time; the API now requires `--compressed`): byte-identical. The versions API shows 71.7 last amended 2016-10-17 and 32.62 last versioned 2026-09-01. Titles 49/50 are current to 2026-12-03.
  - [ADOPT], [REL26], [REL24]: identical apart from the cache-buster.
- **TAC.** The SOS viewer serves its rule JSON at `/rules-and-meetings/_/ui?interface=VIEW_TAC_SUMMARY&queryAsDate=12/06/2026&recordId=…`. It is public, with no login, and needs only the portal's own Accept/feature headers (no refusal). I re-fetched all 34 saved records; the extracted text is identical. I also listed the subchapter views (A div. 1-2, H, K, N): every saved recordId is the current one. For the omission search I also pulled the unread subch. A sections (65.1, 65.5, 65.10, 65.19, 65.24, 65.25, 65.29-65.33 and two unnumbered) and every rule in subch. B, C, D, F, G, I, J, P (alligator), Q (furbearer), V, W, X (102 records).
- **Page checks.** I read the saved copies as text (my own HTML-to-text pass and `pdftotext -layout` with page tags). The [MB] unit pages are images, so I rendered PDF pp. 28, 137, 141-143, 146-149, 158-160 at 150 dpi and read them visually: all 13 rows of 6a match. For the omission hunt I OCR'd every [MB] page 15-179 with macOS Vision (upright and rotated) and grepped it. OCR-only hits are flagged below; I visually confirmed Richland Creek (p. 121).
- **Also opened:** GIS layer 9 (count 463; Sea Rim, Huntsville SP, Old River, Nelda Stark present), the WMA boundaries layer (80; counties for all 6a WMAs match), and the FWS layer (all 12 refuge ORGNAMEs returned). `tpwd.texas.gov/oa/sun` resolves through redirect.php to a meta-refresh to sunrisesunset.com/USA/Texas/ (confirmed). I also opened 15 U.S.C. 260a and 262 (govinfo, USCODE-2024).
- **Clock zones.** I read 49 CFR 71.7(e) and (g) myself. The line runs "southerly along the east line of Hudspeth County, Tex., to the boundary between the United States and Mexico", so Mountain = El Paso + Hudspeth (the derived list holds, and no county is split).
- **Derived arithmetic recomputed:**
  - Spring turkey: Saturday closest to Apr. 1, 2027 = Apr. 3, 44 days → May 16; Saturday closest to Mar. 18 = Mar. 20 → May 2. Youth weekends Mar. 27-28 / May 22-23 and Mar. 13-14 / May 8-9. Fall archery: Saturday closest to Sept. 30 = Oct. 3, 35 days → Nov. 6. All match.
  - DST: ends 2 a.m. Sun. Nov. 1, 2026; starts Mar. 14, 2027. Thanksgiving: Nov. 26, 2026.

### Disputed claims

1. **11.1 (section 1, "Statewide Hunting Proclamation sets no daily hours")**
   - Sheet: "the only hits are alligator line-set rules (§65.11) and 24-hour reporting."
   - Source: the same search also hits §65.11's laser-sight rules ("may use a laser sighting device to hunt game animals and game birds during lawful hunting hours in open seasons") and §65.3(15) ("Day--A 24-hour period of time that begins at midnight and ends at midnight").
   - Effect: the conclusion stands (no daily hours of its own), but the reported hit list is incomplete.
2. **11.2 (section 2, Gov. Code §312.016(c) "Read literally, a 'noon' close during DST would be 1 p.m. CDT")**
   - Sheet: reads "standard time" in (c) as unadvanced CST during DST.
   - Source: the sheet leaves out federal law. 15 U.S.C. 260a(a): during DST "the standard time of each zone … shall be advanced one hour and such time as so advanced shall for the purposes of such sections 261 to 264 … be the standard time of such zone during such period". 260a(b): Congress intends "to supersede any and all laws of the States … insofar as they may now or hereafter provide for advances in time or changeover dates different from those specified in this section". 15 U.S.C. 262: in rules on the time "within which any act shall or shall not be performed by any person", time means "the United States standard time of the zone".
   - Effect: the 1 p.m. CDT reading is very likely preempted. Noon in a state rule means noon on the local (DST) clock. The recommendation in 9.3 is right, but because of federal law, not because it is the stricter reading. Only a legal ruling settles this; the "literal" alternative should not ship.
3. **11.3 (section 6a, "Youth/veteran special-season boxes on the same pages repeat the noon exit")**
   - Not true of every page. [MB] PDF p. 147 [118], Nelda Stark Unit special season: "Each day of the special season. Hunts begin at 4:30 AM and end at sunset the same day." PDF p. 158 [129], Matagorda Island: no special-season box at all. PDF p. 159 [130], Mission Lake: the youth/veteran hunt is "(Buffalo Lake Compartment Only)".
   - Effect: a blanket noon close for youth/veteran days would be wrong (too strict) at Nelda Stark.
4. **11.4 (section 6c, restricted areas "and on certain reservoirs")**
   - Source ([OA-web] restricted-areas page): the firearm/archery ban covers the Aransas River and Poesta Creek (Bee), the state-owned riverbeds of La Salle and McMullen, "and on all land and public water in the state-owned riverbeds of the Nueces, Frio and Atascosa rivers in Live Oak County; except for waterfowl hunting on any reservoir (existing or to be constructed) owned, operated, or maintained by a government entity."
   - Effect: government reservoirs are an exception to the ban, not a banned place. The Live Oak riverbeds are missing from the sheet. The only reservoir hunting restriction is Stillhouse Hollow (Bell): "except for game birds hunted with a shotgun". Place rules, not hours.
5. **11.5 (section 9.3, "Only matters Sept.-Nov. 1, 2026 (teal Sept. 19-27, youth Oct. 31-Nov. 1)")**
   - Recomputed: DST ends at 2 a.m. on Nov. 1, 2026 (15 U.S.C. 260a(a), "first Sunday of November"), so noon on Nov. 1 is already CST. The DST window for state clock times is Sept. 1-Oct. 31, 2026 and again from Mar. 14, 2027.
   - The sheet's list also misses other noon-close days that fall in DST:
     - the Sept. Canada goose season, Sept. 12-27: Guadalupe River/Hynes Bay hunts "each day of the … Eastern Zone Goose seasons", PDF p. 160 [131];
     - concurrent rail/gallinule days Sept. 19-27;
     - the many inland noon-close units in Omission 1 below.
   - Effect: moot if 11.2 holds, but the window as written is wrong.

### Claims I could not re-open

- None of the VERIFIED claims. Two limits:
  - [MB] was edition-checked by headers plus three byte-range hashes, not a full re-download.
  - The Omission 1-7 findings come from OCR of the saved [MB] (all except Richland Creek were not visually confirmed). Read them by eye before building on them.
- No source refused a fetch, so no Internet Archive copies were used.

### Omissions (hours rules in the official sources that the sheet does not carry)

1. **Inland [MB] units with noon waterfowl closes** (OCR). The sheet read only the coastal units; this is the open-question-8 gap made concrete. Many units say "Shooting hours - one half hour before sunrise to noon", often "except all day hunting is allowed for Early Teal". PDF page [printed]:
   - Twin Buttes PHL 502, p. 72 [43]
   - Lake Ray Roberts, p. 80 [51]
   - Cooper WMA 731, p. 83 [54]
   - Caddo National Grasslands 901N/901S, pp. 85-86 [56-57]
   - Bois d'Arc Lake PHL 602, p. 87 [58]
   - Tawakoni WMA 708, p. 92 [63]
   - Pat Mayse WMA 705, p. 93 [64] (teal all day)
   - Big Lake Bottom WMA 733, p. 98 [69]
   - White Oak Creek WMA 727, p. 101 [72]
   - Caddo Lake WMA 730, p. 103 [74]
   - Angelina-Neches/Dam B WMA 707, p. 106 [77]
   - Alazan Bayou WMA 747E/747W, pp. 107-108 [78-79] (Mon/Wed/Sat; Tue/Thu/Sat)
   - Deadwood SRA 630, p. 109 [80]
   - Moore Plantation WMA 902, p. 110 [81]
   - Bannister WMA 903, p. 111 [82]
   - North Toledo Bend WMA 615, p. 112 [83] (Wed/Sat/Sun)
   - Old Sabine Bottom WMA 732, p. 113 [84] (Tue/Thu/Sat)
   - Alabama Creek WMA 904, p. 114 [85]
   - Somerville Flag Pond, p. 123 [94]
   - Luminant 607, p. 130 [101]
   - the Sam Houston NF unit on p. 152 [123]
   - Most of their youth/veteran boxes also say "Shooting hours end at noon".
2. **State noon opener:** White Oak Creek WMA 727 (Titus, Red River), p. 101 [72]: "Dove: Each day of the Central Zone Dove Season … Shooting hours are from noon to sunset." This is a state site-clock-open, not only the federal Balcones one.
3. **11 a.m. close and noon reopenings:** Richland Creek WMA, Carl Frentress Unit 703N (Navarro/Freestone), p. 121 [92], visually confirmed:
   - Special season: "Waterfowl: Shooting hours - one half hour before sunrise until 11 a.m."
   - "Waterfowl (Youth Only): Nov. 25, Nov. 28, Dec. 23, and Dec. 26".
   - "ENTIRE AREA CLOSED: Sept. 18-Nov. 5, Nov. 9-22, Nov. 30-Dec. 20, and Jan. 4-31. Noon Opening Dates: Nov. 6, Nov. 23, Dec. 21, and Feb. 1."
4. **Night-only and daylight-only windows on units** (OCR). These contradict section 10's "Texas has no night-only rule", which is true statewide only.
   - Raccoon "Night Hunting Only: ½ hour after sunset until ½ hour before sunrise": Caddo NG 901N/901S (pp. 85-86), Pat Mayse 705 (p. 93), White Oak Creek 727 (p. 101, Oct. 1-Feb. 28), Caddo Lake WMA 730 (p. 103, Jan. 4-Mar. 31), Old Sabine Bottom 732 (p. 113, Dec. 10-May 31).
   - Somerville PHL (p. 123): beaver, raccoon, opossum, muskrat, nutria, skunk "Jan. 4-Aug. 31, Night only".
   - Coyotes "Daylight Hunting Only" at 901N/901S and Pat Mayse/Old Sabine Bottom (Jan. 4-Mar. 31).
   - Furbearers daylight-only at Twin Buttes 502 (p. 72, "Feral Hogs, Exotic Mammals and Furbearers: Daylight hours only"). Tony Houseman 712 (p. 149, read by eye): "Furbearers and Predators: … Concurrent shooting hours for feral hog". Both are exceptions to the p. 13 "anytime day or night" default.
5. **Small-game and upland unit clocks** (OCR):
   - Nannie Stringfellow WMA 716, p. 136 [107]: squirrel/rabbit hunts Oct. 21, Nov. 18, Jan. 9, "Shooting hours end at noon".
   - Chaparral WMA 700, p. 172 [143]: "Quail: Nov. 7-8, Jan. 2-3, Jan. 19-20, and Jan. 26-27. Shooting hours are ½ hour before sunrise to sunset". That closes 30 minutes earlier than the statewide upland 30-after-sunset.
   - Rail/gallinule/snipe noon closes at Bois d'Arc Lake 602, Alazan Bayou 747E/W and North Toledo Bend 615.
6. **Extra hunt days on the 6a pages** (read by eye):
   - Justin Hurst special season "Youth/Adult Waterfowl: First Sunday of each split of the South Zone season … exit the area by noon".
   - Big Hill "Youth/Adult Waterfowl: The First Saturday of each split of the South Zone Duck season and Dec. 26 and Jan. 2. All Hunts begin at 4:30 AM and end at noon."
   - Salt Bayou "Youth/Adult Waterfowl: Dec. 23 … begin at 4:30 AM and end at noon".
   - Big Hill and Salt Bayou feral hog Feb. 1-Apr. 30, "one half hour before sunrise to one half hour after sunset".
   - Nelda Stark and Old River rabbits/hares only Feb. 1-28, 30/30.
7. **Statute:** PWC §61.021(b): "A documented member of the Kickapoo Traditional Tribe of Texas … may hunt antlerless white-tailed deer for religious ceremonial purposes on any day of the year between one-half hour before sunrise and one-half hour after sunset." The hours are the same 30/30, but it applies on any day of the year.
8. **Federal refuge, looser text:** 50 CFR 32.62(e)(3)(ii), Buffalo Lake big game: "Hunters may enter the hunting area and begin hunting 1 hour before legal sunrise and must exit the hunting area by 1 hour after legal sunset." State 62.004 still bars hunting before 30 min before sunrise; the sheet should say the state limit governs. Also not carried:
   - refuge entry and exit clocks: e.g., Big Boggy/Brazoria/San Bernard "Hunters must leave refuge hunt units by 1 p.m."; Aransas/Jocelyn Nungaray/McFaddin/Texas Point by 12:30 p.m.;
   - weekday patterns: Brazoria Alligator Marsh "Saturdays, Sundays, and Wednesdays"; McFaddin units Sat/Sun/Tue and Mud Bayou Sun/Wed/Fri; Jocelyn Nungaray Middleton Tract Sat/Sun/Wed.
9. **Alligator line sets:** [OA-web] alligator page: "Between sunset and one-half hour before sunrise, no person shall set any baited line capable of taking an alligator, or remove an alligator from a line set". §65.11 allows line sets (only) through the night. The table's "close: sunset" is right for other devices, but the night line-set allowance should be a note.
10. **Searched with no hours rule found:** subch. B, C, D, G, J, V, W, X and the unread subch. A sections. Subch. F aerial-management gunners (not hunters), subch. I depredation and §65.358(h) alligator egg collection have night limits that are not hunter hours. §65.199(5) "10 p.m. and 6 a.m." is a camping-noise rule.

### Edition check per main source

| Source | Live check | In force? |
|---|---|---|
| [OA-web] (all pages cited) | live = saved, "Valid Sep. 1, 2026 through Aug. 31, 2027." | yes |
| [OA-PDF] pwd_bk_l2000_1170a.pdf | live linked file SHA-1-identical; created 2026-11-20, Last-Modified 2026-11-23; cover Sept. 1, 2026-Aug. 31, 2027 | yes (current mid-year print of the 2026-27 edition) |
| [MB] pwd_bk_w7000_0112a.pdf | APH page links "2026-27 Map Booklet"; same size and Last-Modified; 3 byte ranges match | yes |
| [TAC] 31 TAC ch. 65 | 34 records re-fetched "as of" 12/06/2026, text identical; recordIds current in subchapter listings; source notes as stated | yes |
| [PWC]/[GOV312]/[HB1393] | byte-identical | yes (HB 1393 contingent, no effect) |
| [CFR49] 49 CFR 71 | identical; last amended 2016-10-17 | yes |
| [CFR50] 50 CFR 32.62 | identical; latest version 2026-09-01 | yes |
| [ADOPT], [REL26], [REL24] | identical apart from a script cache-buster | historical records, as cited |

## 12. Federal crow section read (2026-12-07)

**Result:** Texas has no crow hunting season, and the federal rule does not supply one. Recommendation stands and is now firm: no crow rule for Texas.

- 50 CFR 20.133 (as amended, 91 FR 55815, Aug. 31, 2026; eCFR copy dated 2026-12-03, saved under `OR/`): "(a) Crows may be taken, possessed, transported, exported, or imported, only in accordance with such laws or regulations as may be prescribed by a State or Tribe pursuant to this section." It lets a State set a season (at most 124 days a year, outside the peak nesting period, firearms, bow and falconry only). It sets no season of its own and no shooting hours. **VERIFIED.**
- Texas has prescribed no season: "crow" does not appear in the saved Outdoor Annual pages or in 31 TAC ch. 65 hunting sections, as section 3 found. The only state text is Parks and Wildlife Code 64.002(c), which lets crows be controlled without a permit "when found committing or about to commit depredations" or when they are a health hazard or nuisance. That is depredation control, not a hunting season, and it carries no hours.
- So the crow row in section 3 changes from "UNVERIFIED" to: no season under state or federal rule; nothing for the app to show.

## Top-up 2026-12-08

Unit pages of the 2026-27 Map Booklet [MB] (image pages, rendered and read by eye; PDF page [printed]). The rule: [MB] PDF p. 13 [x], "If a species or season is not listed in the Legal Game Legend, there is no hunting allowed for that species or by that particular means on the unit." VERIFIED.

- Twin Buttes PHL, p. 72 [43]: WT deer; "Feral Hogs, Exotic Mammals and Furbearers: Daylight hours only. Concurrent while hunting White-tailed Deer with hunting to end Feb. 21"; javelina; Rio Grande turkey; waterfowl (teal, High Plains Mallard Management, Western Zone goose); "Dove: Each day of the first split of the Central Zone Dove season"; "Quail, Squirrel, Rabbits & Hares: Jan. 1-Feb. 21". No alligator, coyote or bobcat.
- Ray Roberts PHL, p. 80 [51]: dove (North Zone), quail, "Archery Only Feral Hogs: Jan. 18-Aug. 31", waterfowl (teal, North Zone duck, Eastern Zone goose), squirrels/rabbits/hares/frogs, woodcock, snipe, gallinules. No deer, turkey, furbearers or predators.
- Cooper WMA, p. 83 [54]: archery WT deer Oct. 3-Nov. 6, Nov. 9-27, Dec. 1-Jan. 3; feral hogs archery same dates, shotgun and archery Jan. 12-May 31; dove first split North Zone; waterfowl; woodcock, snipe; squirrel, rabbits, hares Oct. 1-Nov. 6, Nov. 9-27, Dec. 1-Jan. 3, Jan. 12-Feb. 28 and May 1-31; bullfrogs. No turkey, quail, furbearers or predators.
- Caddo National Grasslands, Bois d'Arc p. 85 [56] and Ladonia p. 86 [57]: WT deer archery Oct. 3-Nov. 6, general Nov. 7-Jan. 3; feral hog; waterfowl; woodcock, snipe; "Dove: Sept. 1-30"; squirrel, rabbits, hares Oct. 1-Feb. 28 and May 15-31 (Bois d'Arc) or May 1-31 (Ladonia); coyotes; raccoons; bullfrogs. No turkey or quail.
- Bois d'Arc Lake PHL, p. 87 [58]: waterfowl; rail, gallinule, moorhen only; "No hunting for upland game animals or game birds on NTMWD property."
- Tawakoni WMA, p. 92 [63]: archery WT deer Oct. 3-Jan. 3; feral hogs; "Dove: First Split Central Zone ONLY"; waterfowl; snipe, woodcock; "Squirrel, Rabbits & Hares, & Racoons: Oct. 1-Feb. 28 and May 1-31"; bullfrogs. No turkey or quail.
- Pat Mayse WMA, p. 93 [64]: archery WT deer Oct. 3-Jan. 3; feral hogs Sept. 1-Aug. 31; "Dove: Sept. 1-30"; teal, waterfowl; woodcock, snipe; squirrel and rabbits Oct. 1-Feb. 28 and May 1-31; raccoons; bullfrogs; coyotes Jan. 4-Mar. 31. Turkey by e-postcard selection hunt only.
- Big Lake Bottom WMA, p. 98 [69]: waterfowl (listed dates), woodcock, gallinules, snipe; "Squirrel, Rabbits & Hares: ... Dec. 1-Feb. 4". E-postcard: deer, archery deer, feral hog, squirrel, youth deer.
- White Oak Creek WMA, p. 101 [72]: archery WT deer Oct. 3-Jan. 3; feral hog archery Oct. 3-Jan. 3, general Jan. 4-Feb. 28; dove (noon to sunset); waterfowl; woodcock, snipe; squirrel, rabbits, hares Oct. 1-Feb. 28; coyotes, bobcats, furbearers; raccoons; bullfrogs. "ENTIRE AREA CLOSED: Oct. 31-Nov. 1, Nov. 7-9, and Nov. 16-18."
- Caddo Lake WMA, p. 103 [74]: WT deer archery Oct. 3-Nov. 6, general Nov. 7-Jan. 3, muzzleloader Jan. 4-17; feral hog; waterfowl; woodcock, rails, gallinules, snipe; squirrels, rabbits, hares Oct. 1-Oct. 31, Nov. 23-Feb. 28 and May 1-31; bullfrogs; raccoon and coyotes Jan. 4-Mar. 31. No dove, turkey or quail.
- Angelina-Neches/Dam B p. 106 [77], Sabine River Authority p. 109 [80], Moore Plantation p. 110 [81], Bannister p. 111 [82], Alabama Creek p. 114 [85], Sam Houston NF p. 152 [123]: WT deer (archery Oct. 3-Nov. 6, general Nov. 7-Jan. 3, muzzleloader Jan. 4-17; SRA "as established for Panola County"), feral hogs and exotics, waterfowl, woodcock, rails, gallinules, snipe, dove, squirrel, rabbits and hares, furbearers, predators. No turkey or quail. Moore Plantation: turkey by e-postcard only.
- Alazan Bayou Blount Tract p. 107 [78]: archery WT deer Oct. 3-Nov. 1 and Nov. 24-Jan. 3; feral hogs and exotics, rabbits and hares, furbearers and predators Sept. 1-Nov. 1, Nov. 24-Jan. 3, Jan. 18-Aug. 31; squirrel Oct. 1-Nov. 1, Nov. 24-Jan. 3, Jan. 18-Feb. 22, May 1-31. Old River Tract p. 108 [79]: archery WT deer Oct. 3-Jan. 3, the rest year-round or statewide. No turkey or quail on either.
- North Toledo Bend p. 112 [83]: archery WT deer Oct. 3-Jan. 3; the East Texas list otherwise. Old Sabine Bottom p. 113 [84]: archery WT deer Oct. 3-Jan. 3; "Squirrel: Oct. 1-29, Dec. 10-Feb. 28, and May 1-31"; "Rabbits & Hares: Concurrent with squirrel hunts"; raccoon Dec. 10-May 31 (night); coyotes Jan. 4-Mar. 31. No turkey or quail on either.
- Richland Creek Carl Frentress p. 121 [92]: "Waterfowl (Youth Only): Nov. 25, Nov. 28, Dec. 23, and Dec. 26"; "Snipe season: Feb. 1-21"; "Squirrels, Rabbits, and Hares: May 1-31". E-postcard: early teal, feral hog, waterfowl, youth/adult.
- Trailway Flag Pond p. 123 [94]: "Waterfowl: FLAG POND ONLY ... each day of the Early Teal, North Zone Duck, and Extended Falconry seasons." Nothing else.
- Luminant p. 130 [101]: WT deer (Robertson County seasons); feral hog archery with the archery deer season, general "Beginning with established general deer season ... and ending March 31"; waterfowl; squirrel; woodcock, rail, gallinule, snipe; dove; quail; furbearers, predators, rabbits and hares. No turkey.
- Nannie Stringfellow p. 136 [107]: squirrel, rabbits and hares Oct. 21, Nov. 18, Jan. 9 only; e-postcard: youth/adult feral hog, feral hog, waterfowl.
- Justin Hurst p. 137 [108]: waterfowl, with "Dove, Geese, Snipe, Rail, Gallinules & Sandhill Cranes" during the waterfowl hunts. North Stringfellow Unit p. 138 [109]: "Dove: Each day of the First Split of South Zone Dove season" only.
- Sea Rim SP p. 143 [114]: early teal and South Zone duck; rails, gallinules and snipe during the waterfowl hunts. No geese.
- Mad Island p. 146 [117]: waterfowl; "Sandhill Cranes, Coots, Dove, Geese, Rail, Gallinule, and Snipe" on the teal and duck dates; e-postcard youth deer and youth archery deer.
- Nelda Stark p. 147 [118]: waterfowl; geese, woodcock, rails, gallinules, snipe; "Rabbits & Hares: Feb. 1-28"; "Feral Hogs: Feb. 1-April 30 (no bag limit)".
- Tony Houseman p. 149 [120]: feral hogs and exotics; waterfowl; woodcock, rail, gallinule; snipe; dove; squirrel; "Furbearers and Predators: ... Concurrent shooting hours for feral hog"; rabbits and hares. No deer, turkey or quail.
- Mission Lake p. 159 [130]: waterfowl; "Dove, Geese, Coots, Snipe, Rail, and Gallinule: May be taken during the waterfowl hunts provided the seasons are open".
- Guadalupe River and Hynes Bay p. 160 [131]: "Dove: Each day of South Zone Dove season"; waterfowl; rails, gallinule, snipe; "Feral Hog: (Hynes Bay Unit #724 only) Feb. 1-May 31".
- Huntsville SP p. 28 [xxv]: "Squirrel: Dec. 7 and 8 ... Park is closed to the public during these hunts." (The p. 150 [121] box was not found in the render.)
- Not re-read in this pass (lists as quoted by this morning's lane in the land file): Old River p. 148 [119], Big Hill p. 141 [112], Salt Bayou p. 142 [113], Chaparral p. 172 [143].
- Second pass (2026-12-08), pages re-read: Old River p. 148 [119] confirmed (waterfowl hunts 4:30 a.m. to noon; "Early Teal: Each day"; "South Zone Duck: Each day of the South Zone Duck Season as established for Orange County"; geese, woodcock, rails, gallinules, snipe only on waterfowl hunt dates; rabbits and hares Feb. 1-28). Big Hill p. 141 [112] and Salt Bayou p. 142 [113] confirmed (waterfowl, teal, South Zone duck, geese, rail, gallinule, snipe, feral hog Feb. 1-Apr. 30). Chaparral p. 172 [143] confirmed (dove, quail, rabbits and hares; "All deer, javelina, and feral hog hunts are by drawn special permit only"). Huntsville SP p. 150 [121] confirmed: "Squirrels: Regular (daily) Permit: Only Dec. 7 and 8 ... Shooting hours are one half hour before sunrise until noon."
- Pat Mayse p. 93 [64]: "LAND PORTION OF WMA CLOSED: Nov. 14-16, Nov. 21-23, Dec. 5-7 and Apr. 22-28." Youth Hunts box: "Youth Only Squirrel: Sept. 25-27"; "Youth Only Deer: Jan. 4-Jan. 17 (Bag limit - 1 deer, either sex.), Archery only."
- Old Sabine Bottom p. 113 [84]: "ENTIRE AREA CLOSED: Oct. 31-Nov. 1, Nov. 7-9 and Dec. 4-9."; Special Season "Youth Only Squirrel: Sept. 25-27."
- Youth squirrel Sept. 25-27 also printed on Cooper p. 83, Ladonia p. 86 ("Youth Only Squirrel: Sept. 25-27"; "Youth Only Deer" with no dates), Tawakoni p. 92, Caddo Lake p. 103 (and "Youth Only Deer: Oct. 30-Nov. 1 ... and Jan. 4-17"), White Oak Creek p. 101 ("Youth Only Squirrel: Sept. 25-27. Rabbits and Hares may also be taken"), Blount Tract p. 107 ("Youth/Adult Squirrel: Sept. 25-27"). Caddo NG Bois d'Arc p. 85: no Special Season box; turkey by e-postcard. North Toledo Bend p. 112: Youth/Adult Squirrel Sept. 25-27, no youth deer.
- Somerville PHL unit 711, p. 123 [94]: "Archery Only White-tailed Deer Season: Oct. 3-Nov. 6 and Nov. 14-29 (either sex) and Nov. 7-Jan. 3 (buck only)"; "Archery Only Feral Hog: No Closed season"; "Squirrel: Jan. 4-Aug. 31"; "Rabbits & Hares: Jan. 4-Aug. 31"; "Beaver, Racoon, Opossum, Muskrat, Nutria, and Skunk: Jan. 4-Aug. 31, Night only"; "Waterfowl: Hunting is allowed each day of the Early Teal, North Zone Duck, and Extended Falconry seasons"; "Dove: Every day of the first split of the Central Zone Dove season." Special Season (both units): youth and veteran/active-duty waterfowl.
- GIS (TPWD MapServer 9, cached query): "Somerville PHL" (PH_UnitNum 711) is on the layer (Property Boundary, No Hunt Zone); its boundary takes in 98% of the Flag Pond hunt area (1121). "Justin Hurst WMA-North Stringfellow Unit" is its own LocName (Property Boundary, 3 Dove Fields), but 99.9% of it lies inside the "Justin Hurst WMA" property boundary.

### Top-up 2026-12-08: zone job (ruling B16) and Pat Mayse land closure
- 31 TAC 65.315(a) (TAC_31-65.315.html), duck zones: HPMMU "west of a line from the international toll bridge at Del Rio, thence northward following U.S. Highway 277 to Abilene, State Highway 351 and State Highway 6 to Albany, and U.S. Highway 283 from Albany to Vernon, thence eastward along U.S. Highway 183 to the Texas-Oklahoma state line"; North Zone north of "U.S. Highway 277 Spur to U.S. Highway 90 in Del Rio; thence east along U.S. Highway 90 to Interstate Highway 10 at San Antonio; thence east along Interstate Highway 10 to the Texas-Louisiana State Line"; South Zone the rest.
- 31 TAC 65.316(a) (TAC_31-65.316.html), goose zones: Western "west of a line from the international toll bridge at Laredo, thence northward following IH 35 and 35W to Fort Worth, thence northwest along U.S. Highways 81 and 287 to Bowie, thence northward along U.S. Highway 81 to the Texas-Oklahoma state line"; Eastern the remainder. 65.316(c): September Canada geese Sept. 12-27, Eastern Zone.
- The Mar. 26, 2026 adoption (TPWC_2026-03-26_item3_statewide_migratory_adoption.html) prints "§65.315 ... (a) (No change.)" and "§65.316. Geese. (a) (No change.)": the zone lines did not change for 2026-27.
- 31 TAC 65.317 (TAC_31-65.317.html): youth waterfowl (16 and under, with a person 18 or older) and veterans/active-duty military days, HPMMU Oct. 17-18, North Duck Zone Nov. 7-8, South Duck Zone Oct. 31-Nov. 1, 2026.
- 31 TAC 65.318(a)(1) (TAC_31-65.318.html): sandhill crane Zone A lies west of I-35 (Laredo to San Antonio), I-10 (San Antonio to Junction) and US 83 (to US 62 north of Childress); Zone A Oct. 31-Jan. 31. No crane zone layer was found or drawn.
- 31 TAC 65.319: rails and gallinules Sept. 19-27 and Nov. 7-Jan. 6, snipe Nov. 7-Feb. 21, woodcock Dec. 18-Jan. 31, all "in any county". 65.320: falconry ducks etc. Feb. 1-21, none in the HPMMU.
- GIS: TPWD Duck_Zones (services1.arcgis.com/1mtXwieMId59thmg/ArcGIS/rest/services/Duck_Zones/FeatureServer/0, field Zone: High Plain Mallard Management Unit, North, South) and Goose_Zones (.../Goose_Zones/FeatureServer/0, Zone: Eastern, Western), both last edited 2021-02-03, no description or caveat. Sampled 2026-12-08 against Census 2023 place points: the HPMMU line passes within 2.2 km of Del Rio, Sonora, Eldorado, San Angelo, Bronte, Abilene, Albany (0.03 km), Throckmorton, Seymour, Vernon, Oklaunion, ends at the Del Rio bridge (29.327 N, 100.928 W) and the Red River at 34.213 N, 99.081 W; the North/South line within 1.6 km of Del Rio, Brackettville, Uvalde, Sabinal, Hondo, Castroville, Seguin, Schulenburg, Columbus, Sealy, Katy, Houston, Winnie, Beaumont, Vidor, Orange, ending at the I-10 Sabine bridge (30.128 N, 93.701 W); the goose line within 2.7 km of Laredo, Encinal, Cotulla, Dilley, Pearsall, New Braunfels, San Marcos, Georgetown, Temple, Hillsboro, Fort Worth, Rhome, Decatur, Bowie (0.08 km), Ringgold, from the Laredo bridge (27.500 N, 99.503 W) to the Red River on US 81 (33.877 N, 97.935 W). The HPMMU lies wholly in the Western goose zone. VERIFIED: the layers describe the 2026-27 zones; drawn.
- Every unit whose waterfowl dates were read from the zone its booklet page names lies in that zone on the layers (36 units, land file asserts). Tony Houseman/Blue Elbow Swamp WMA (p. 149 [120], "North Zone Duck") has about a sixth of its area south of I-10, in the South Zone (words on its line).
- Pat Mayse WMA p. 93 [64], read again from the rendered page: banner "LAND PORTION OF WMA CLOSED: Nov. 14-16, Nov. 21-23, Dec. 5-7 and Apr. 22-28"; the Archery Only White-tailed Deer, Feral Hogs, Squirrel & Rabbits and Raccoons lines each add "except dates ENTIRE AREA CLOSED"; "Waterfowl: Shooting hours end at noon. Hunting is allowed each day of the North Zone Duck, and Eastern Zone Goose seasons."; "Turkey: See the front of the booklet for E-Postcard Selection Hunt information."
- Turkey zones: 31 TAC 65.64(b) (TAC_31-65.64.html, on disk) prints the Fall South, Fall North, Spring North, Spring South, one-turkey and East Zone county lists, with split counties (Bell, Comal, Hays, Hill, McLennan, Travis, Williamson by I-35; Kinney, Medina, Uvalde by US 90; Val Verde by Spur 239/US 90; Guadalupe by I-10; Ellis by I-35; Bowie, Fannin, Lamar, Red River by US 82; Jasper less the Angelina National Forest). This sheet does not carry the lists; not placed.

### Top-up 2026-12-08 (second job): ruling B13, the joined waterfowl pick split

- Rules now: `waterfowl` = ducks, coots, mergansers, teal (31 TAC 65.315, 65.317) by duck zone; `goose` (kind waterfowl, so another state's goose pick still lands on `waterfowl`) by goose zone, with the youth/veterans days by duck zone (65.316, 65.317); `crane` (kind waterfowl) claims no season, zones are by highway (65.318); `rails` (rails, gallinules, moorhens; Sept. 19-27 and Nov. 7-Jan. 6, plus the 65.317(b) veterans days for moorhens and gallinules), `snipe` (Nov. 7-Feb. 21), `woodcock` (Dec. 18-Jan. 31), all statewide (65.319). Falconry Feb. 1-21 (65.320) is words only. Texas has no light goose conservation order.
- No-zone catch-alls (days open in every zone): ducks Sept. 19-27, Nov. 14-29, Dec. 12-Jan. 31; geese Nov. 7-Feb. 7.
- GIS check: the HPMMU polygon lies inside the Western goose zone (outside share 2e-6 of its area, edge noise).
- Unit pages re-read by eye 2026-12-08 for the minor birds: Alazan Bayou Blount p. 107 [78] ("Rail and Gallinules", "Snipe", "Woodcock"; no cranes); Old River Tract p. 108 [79] (same); North Toledo Bend p. 112 [83] ("Snipe", "Rail, and Gallinule", "Woodcock"; no cranes); Old Sabine Bottom p. 113 [84] ("Woodcock and Snipe"; no rails, gallinules or cranes).
- Per the booklet p. 13 [x] rule, each unit is closed to the parts its box does not list; "waterfowl" in a box is read as ducks, coots, mergansers and geese. Cranes are listed only on Justin Hurst and Mad Island. Sea Rim lists no geese. Ray Roberts and Big Lake Bottom list gallinules but not rails (said in words on the rails pick). Richland Creek: snipe Feb. 1-21 only.


## Season audit fixes 2026-12-09

- `goose`: not a duplicate key. The two Eastern Zone entries differ (first excludes the South duck zone, second is Eastern goose zone inside it and adds Oct. 31-Nov. 1); first match wins, so each duck/goose zone pair takes one entry and the spans are right. Comment added in the rule and checks for all five pairs.


## Zones from Census roads 2026-12-09

Ruling X32: the dove, sandhill crane and turkey zones follow highways and TPWD publishes no layer for them in this pass, so they are built in `scripts/shooting-hours-land/TX.py` from the 2023 Census TIGER primary and secondary roads (`shooting_hours_roads.py`, `Roads('48')`), along the routes the 2026-27 rules name, the way Wisconsin's duck line was built. No line was traced by hand. Every road leg is asserted to run within 0.3 km of the named roads (`off_km`, the share of the route on roads of other names). A stretch the road file lacks is not drawn: it is joined straight only to close the cut, and the land around it is left out of every zone of that layer (a pocket), so the page claims nothing there. The sides are closed through points off the state (Mexico, the Gulf, the next state) and clipped to the Census county land (which counts the bays as land). Layers: `tx_dove`, `tx_crane`, `tx_turkey`, simplified at 0.0003 degrees.

Proof: `check_sides` on Census 2023 gazetteer place points (internal points), each 1.5 km or more from its layer's lines and each in exactly its own zone. Cross-check against TPWD's own layers where the text names the same roads: US 90 Del Rio to Loop 1604 lies median 2 m (99% within 30 m, max 58 m) from the TPWD duck North/South line; I-10 Loop 1604 to Louisiana median 13 m (p99 33 m, max 108 m); the US 81 / US 287 / I-35W / I-35 line from the Red River to Laredo median 13 m (p99 43 m, max 147 m) from the TPWD goose line, and the land west of it differs from TPWD's Western goose zone by 0.010 of 41.1 square degrees.

### Dove, 31 TAC 65.314(a)

Text, North Zone: "north of a line beginning at the International Bridge south of Fort Hancock; thence north along FM 1088 to State Highway 20; thence west along State Highway 20 to State Highway 148; thence north along State Highway 148 to Interstate Highway 10 at Fort Hancock; thence east along Interstate Highway 10 to Interstate Highway 20; thence northeast along Interstate Highway 20 to Interstate Highway 30 at Fort Worth; thence northeast along Interstate Highway 30 to the Texas-Arkansas state line." South Zone: "south of a line beginning at the International Toll Bridge in Del Rio; thence northeast along U.S. Highway 277 Spur to U.S. Highway 90 in Del Rio; thence east along U.S. Highway 90 to State Loop 1604; thence following Loop 1604 south and east to Interstate Highway 10; thence east along Interstate Highway 10 to the Texas-Louisiana State Line." Central Zone: between. Seasons: North Sept. 1-Nov. 8 and Dec. 18-Jan. 7; Central Sept. 1-Oct. 25 and Dec. 11-Jan. 14; South Sept. 1-Oct. 25 and Dec. 18-Jan. 21.

| Line | Leg (TIGER names) | off_km | km |
|---|---|---|---|
| North | Rio Grande south of Fort Hancock (31.2739 N, 105.8557 W) to I-10 at Fort Hancock: FM 1088, SH 20, SH 148 | NOT DRAWN (FM 1088 and this SH 148 not in the file; the only SH 148 is in North Texas) | 3.6 straight |
| North | I- 10 east to I- 20 | 0.0 | 182.6 |
| North | I- 20 northeast to I- 30 at Fort Worth | 0.0 | 681.4 |
| North | I- 30 to the Arkansas line (33.4704 N, 94.0432 W; 0.00 km from it) | 0.0 | 365.9 |
| South | Del Rio bridge (29.3268 N, 100.9276 W; where Spr 239 meets the river) to US 90 (29.3658 N, 100.8979 W): "U.S. Highway 277 Spur" | NOT DRAWN (no road of that name in the file) | 5.17 straight |
| South | US Hwy 90 (and its directional names) east to State Loop 1604 | 0.0 | 219.2 |
| South | Loop 1604 south (its south arc) | 0.0 | 35.4 |
| South | Loop 1604 east to I- 10 | 0.0 | 45.5 |
| South | I- 10 east to the Louisiana line (30.1273 N, 93.7014 W; 0.01 km) | 0.01 | 463.9 |

Pockets (no dove zone, no claim): 2.5 km round the Del Rio bridge, the US 90 node and the straight between them; 3 km round the river point, Fort Hancock and the I-10 node there.

Proof places: North Zone El Paso, Fabens, Dell City, Monahans, Midland, Ranger, Mineral Wells, Haltom City, Irving, Garland, Sherman, Mount Vernon, Amarillo; Central Zone Balmorhea, Abilene, Stephenville, Arlington, Emory, Tyler, Leakey, Bandera, Converse, Luling, Hempstead, Lufkin; South Zone Laughlin AFB, Uvalde Estates, LaCoste, Poteet, Pleasanton, St. Hedwig, Floresville, Fannett, Anahuac, Wharton, Victoria, Eagle Pass, Galveston. (Seguin and Sulphur Springs were dropped: their Census points lie on the far side of, or within 1.5 km of, the interstate through them.)

### Sandhill crane, 31 TAC 65.318(a)

Text, Zone A: "west of a line beginning at the international toll bridge at Laredo, thence northeast along U.S. Highway 81 to its junction with Interstate Highway 35 in Laredo, thence north along Interstate Highway 35 to its junction with Interstate Highway 10 in San Antonio, thence northwest along Interstate Highway 10 to its junction with U.S. Highway 83 at Junction, thence north along U.S. Highway 83 to its junction with U.S. Highway 62, 16 miles north of Childress, thence east along U.S. Highway 62 to the Texas-Oklahoma state line." Zone B: "the junction of U.S. Highway 81 and the Texas-Oklahoma state line, thence southeast along U.S. Highway 81 to its junction with U.S. Highway 287 in Montague County, thence southeast along U.S. Highway 287 to its junction with Interstate Highway 35W in Fort Worth, thence southwest along Interstate Highway 35 to its junction with Interstate Highway 10 in San Antonio", then the Zone A line. Zone C: the remainder. Closed area (A): east and north of the same line "... to its junction with U.S. Highway 290 East in Austin, thence east along U.S. Highway 290 to its junction with Interstate Loop 610 in Harris County, thence south and east along Interstate Loop 610 to its junction with Interstate Highway 45 in Houston, thence south on Interstate Highway 45 to State Highway 342, thence to the shore of the Gulf of Mexico", and the Gulf shore to Louisiana. Closed area (B): "beginning at the Kleberg-Nueces county line and the shore of the Gulf of Mexico, thence west along the county line to Park Road 22 in Nueces County, thence north and west along Park Road 22 to its junction with State Highway 358 in Corpus Christi, thence west and north along State Highway 358 to its junction with State Highway 286, thence north along State Highway 286 to its junction with Interstate Highway 37, thence east along Interstate Highway 37 to its junction with U.S. Highway 181, thence north and west along U.S. Highway 181 to its junction with U.S. Highway 77 in Sinton, thence north and east along U.S. Highway 77 to its junction with U.S. Highway 87 in Victoria, thence south and east along U.S. Highway 87 to its junction with State Highway 35 at Port Lavaca, thence north and east along State Highway 35 to the south end of the Lavaca Bay Causeway, thence south and east along the shore of Lavaca Bay to its junction with the Port Lavaca Ship Channel, thence south and east along the Lavaca Bay Ship Channel to the Gulf of Mexico, and thence south and west along the shore of the Gulf of Mexico to the Kleberg-Nueces county line." Seasons: A Oct. 31-Jan. 31, B Nov. 27-Jan. 31, C Dec. 12-Jan. 17; the closed areas none.

| Line | Leg (TIGER names) | off_km | km |
|---|---|---|---|
| East | US Hwy 81 at the Oklahoma line (33.8780 N, 97.9343 W; 0.00 km) to US 287 at Bowie (33.5355 N, 97.8333 W) | 0.0 | 41.1 |
| East | US 287 with US 81 to I- 35 W in Fort Worth (32.8872 N, 97.3173 W) | 0.0 | 90.7 |
| East | I- 35 W to Hillsboro (32.0557 N, 97.0933 W), where it becomes I- 35 | 0.018 | 97.6 |
| East | I- 35 to US 290 East in Austin (30.3220 N, 97.7069 W) | 0.0 | 213.4 |
| East | I- 35 to I- 10 in San Antonio (29.4312 N, 98.5004 W) | 0.0 | 132.1 |
| East | I- 35 (with I- 10 through San Antonio) to its end in Laredo (27.5078 N, 99.5027 W), 0.80 km from the river | 0.0 | 249.5 |
| East | US 81 from the Laredo toll bridge to I-35 | NOT DRAWN (no US 81 filed in Laredo) | 0.8 straight |
| A | I- 10 northwest to US 83 at Junction (30.5080 N, 99.7751 W) | 0.023 | 182.4 |
| A | US Hwy 83 north through Menard, Paint Rock, Ballinger, Abilene, Anson, Aspermont, Guthrie, Paducah, Childress (each leg) | 0.0-0.027 | 47.4, 68.1, 26.0, 93.4, 35.3, 59.0, 55.9, 45.1, 46.4 |
| A | US 83 with US 62 to US 62 north of Childress (34.6636 N, 100.1889 W) | 0.0 | 29.2 |
| A | US Hwy 62 east to the Oklahoma line (34.6818 N, 100.0002 W; 0.02 km) | 0.0 | 18.6 |
| Closed A | US Hwy 290 east to I- 610 | 0.01 | 237.6 |
| Closed A | I- 610 south (West Loop) | 0.022 | 7.4 |
| Closed A | I- 610 east (South Loop) to I- 45 | 0.0 | 23.2 |
| Closed A | I- 45 south to "State Highway 342": filed in Galveston as State Spur 342 (61st Street) | 0.0 | 64.5 |
| Closed A | State Spur 342 to the Gulf shore (29.2665 N, 94.8263 W; 0.02 km from the shore) | 0.0 | 2.7 |
| Closed B | Kleberg-Nueces county line from the Gulf (27.5765 N, 97.2227 W) west to Park Road 22 (Census county file; PR 22 ends on it) | county edge | 0.63 |
| Closed B | State Park Road 22 to SH 358 | 0.0 | 13.4 |
| Closed B | State Hwy 358 to SH 286 | 0.018 | 15.7 |
| Closed B | State Hwy 286 north as far as the file carries it | 0.018 | 6.8 |
| Closed B | SH 286 on to I-37 (filed under other names) | NOT DRAWN | 0.41 straight |
| Closed B | I- 37 east to US 181 (junction 0.144 km) | 0.0 | 2.2 |
| Closed B | US Hwy 181 to US 77 in Sinton | 0.0 | 43.9 |
| Closed B | US Hwy 77 to US 87 in Victoria | 0.0 | 113.8 |
| Closed B | US Hwy 87 (in Victoria on Rio Grande St., filed as US Hwy 59 Bus / Bus 77-S, the same pavement) to SH 35 at Port Lavaca | 0.0 | 47.8 |
| Closed B | State Hwy 35 to the south end of the Lavaca Bay Causeway (28.6475 N, 96.6017 W; the start of SH 35's longest span) | 0.0 | 6.3 |
| Closed B | Lavaca Bay shore to the ship channel, and the channel to the Gulf | NOT DRAWN (water, in no file) | 28.3 + 3.2 straight |

Pockets (no crane zone, no claim): 15 km round the straight from the causeway to Port O'Connor and on to the Gulf; 0.008 degrees round the SH 286 gap; 1.2 km round the Laredo I-35 end and the river point. Areas (square degrees): Zone A 30.34, Zone B 10.76, Zone C 9.79, closed area A 13.92, closed area B 0.39.

Proof places: Zone A Devine, Leon Valley, Helotes, Kerrville, San Angelo, Buffalo Gap, Carrizo Springs, Lubbock, Amarillo, Del Rio; Zone B Abilene, Belton, Burleson, Olmos Park, Leander, Fredericksburg, Brady, Weatherford, Gatesville, Quanah, Vernon; Zone C Schertz, China Grove, Floresville, Lockhart, La Grange, Columbus, Sealy, Wharton, Beeville, Robstown, Kingsville, Zapata, Sugar Land, Pearland, Alvin; closed area A Brenham, Galena Park, South Houston, Texas City, Dallas, Tyler, Round Rock, Taylor, Everman, Haslet, Gainesville, Beaumont; closed area B Rockport, Fulton, Ingleside, Austwell, Port Aransas, Tivoli, Bayside, Holiday Beach, Bloomington, Seadrift. (Aransas Pass's point falls outside the county land; Portland, Gregory, Taft and Woodsboro lie within 1.5 km of US 181/77 and were dropped.)

### Turkey, 31 TAC 65.64(b)-(d)

The zones are the rule's county lists (read in the land file from the saved TAC_31-65.64.html; list lengths asserted 30, 4, 118, 120, 36, 17, 12), unioned by their (fall, spring) pair. The counties the rule splits are cut by road lines:

| Line | Text | Leg (TIGER names) | off_km | km |
|---|---|---|---|---|
| I-35 | Bell, Comal, Hays, McLennan, Travis, Williamson "west/east of Interstate Highway 35"; Hill "west/east of Interstate Highway 35 East"; Ellis "west of Interstate Hwy. 35" (in Ellis the road is I-35E, the only I-35 there) | I- 35 (with I- 10 in San Antonio) from Laredo (27.5078 N, 99.5027 W) to Hillsboro | 0.0 | 595.1 |
| | | I- 35 E to Denton | 0.0 | 156.4 |
| | | I- 35 to the Red River (33.7270 N, 97.1596 W; 0.02 km) | 0.014 | 58.8 |
| US 90 | Kinney, Medina, Uvalde "south/north of U.S. Highway 90"; Val Verde "south/north of a line beginning at the International Bridge and proceeding along Spur 239 to U.S. Hwy. 90 and thence to the Kinney County line" | Spr 239 from the Del Rio bridge as far as the file carries it | 0.0 | 2.4 |
| | | Spur 239 on to US 90 | NOT DRAWN | 2.96 straight |
| | | US Hwy 90 east to Loop 1604 (29.3818 N, 98.7009 W) | 0.0 | 219.2 |
| I-10 | Guadalupe "south of Interstate Highway 10" / "north of I-10" | I- 10 from Loop 1604 (29.4655 N, 98.2921 W) to Luling (29.6505 N, 97.6485 W) | 0.0 | 65.7 |
| US 82 | Bowie, Fannin, Lamar, Red River "(north of U.S. 82)" (East Zone) | US Hwy 82 from Sherman (33.6703 N, 96.6259 W) to the Arkansas line (33.4284 N, 94.0431 W; 0.01 km) | 0.0 | 259.0 |

Features and seasons wired (fall: archery Oct. 3-Nov. 6, general from Nov. 7, late youth after it; spring youth weekends in the Spring North and South zones only):

- North Zone (fall North, spring North; 118 counties or parts): Oct. 3-Jan. 17, Mar. 27-28, Apr. 3-May 16, May 22-23. Youth told Oct. 30-Nov. 1, Jan. 4-17, Mar. 27-28, May 22-23.
- South Zone (fall South, spring South; 30): Oct. 3-Jan. 31, Mar. 13-14, Mar. 20-May 2, May 8-9. Youth told Oct. 30-Nov. 1, Jan. 18-31, Mar. 13-14, May 8-9.
- Brooks, Kenedy, Kleberg and Willacy counties (65.64(b)(1)(B); spring South): Oct. 3-Feb. 28, Mar. 13-14, Mar. 20-May 2, May 8-9. The Outdoor Annual prints their youth days as Oct. 30-Nov. 1 only; the rule's "Monday after the close, 14 days" count would give Mar. 1-14, which is not printed, so Mar. 1-12 is shown out of season.
- Spring North Zone only (Ellis west of I-35E, Guadalupe south of I-10): Mar. 27-28, Apr. 3-May 16, May 22-23.
- Spring South Zone only (DeWitt, Victoria): Mar. 13-14, Mar. 20-May 2, May 8-9.
- One-turkey counties (65.64(b)(2)(C), 17 counties or parts): Apr. 1-30.
- East Zone (12 counties or parts): Apr. 22-May 14.
- No turkey season (65.64(d), every county not listed, and the other halves of the split counties): no season, shown closed with words.
- Jasper County: East Zone "other than the Angelina National Forest", which has no polygon here: no claim (words).
- 175 counties carry a season, the same 175 the Outdoor Annual turkey page's county selector lists ("175 of 254 counties have Wild Turkey seasons"); asserted.

Pocket: 2 km round the Spur 239 gap in Del Rio (no turkey zone, no claim).

Proof places: North Zone Kerrville, Dripping Springs, Lakeway, Leander, Killeen, McGregor, Whitney, Canyon Lake, San Antonio, Ozona, Bandera, Utopia, Amarillo; South Zone Pleasanton, Floresville, Devine, LaCoste, Uvalde Estates, Eagle Pass, Laredo, Beeville, Goliad, Laughlin AFB; Brooks group Kingsville, Falfurrias, Raymondville, Sarita, Lyford, San Perlita, Encino, Ricardo; Spring North only Midlothian, Maypearl, Ovilla, Oak Leaf, New Berlin (every Census place in it more than 1.5 km from the line: five; Zuehl and Seguin lie within 1.5 km of I-10); Spring South only Cuero, Yorktown, Nordheim, Victoria, Bloomington, Placedo, Inez; one-turkey Pflugerville, Manor, Mart, Hubbard, Marion, Bastrop, Lockhart, Alpine, Fort Stockton, Edna; East Zone Atlanta, Jefferson, Nacogdoches, Livingston, Denison, Ravenna; no season Taylor, Waxahachie, Ennis, Leonard, Bogata, Maud, Dallas, Houston, Tyler, Plainview; Jasper County Jasper, Kirbyville, Buna, Browndell, Evadale, Sam Rayburn.

### Left as words

- Deer (North and South zones, 31 TAC 65.42, county lists split by US 90, Spur 239, I-35 and US 59): the `deer` rule also carries mule deer, pronghorn, javelina and bighorn, whose seasons differ, so it cannot claim one season; unchanged.
- The pockets above (Del Rio bridge, Fort Hancock, Lavaca Bay shore and ship channel, SH 286 to I-37, Laredo's US 81, the Spur 239 gap) and Jasper County's Angelina National Forest: no claim there.
- Crane closed area A's "thence to the shore of the Gulf" from SH 342: drawn along State Spur 342 (61st Street), the only 342 on Galveston Island in the file.
- Falconry days (dove Nov. 13-29) are words, as for ducks.

### Conflicts noted

- The Outdoor Annual turkey page's "Western One-Gobbler" county list (Bastrop, Caldwell, Colorado, Fayette, Jackson, Lavaca, Lee, Matagorda, Milam, Wharton) does not match 65.64(b)(2)(C) (which has Brewster, Comal east, Guadalupe north, Hays east, Hill east, Jeff Davis, McLennan east, Pecos, Terrell, Travis east and not Matagorda, Milam or Wharton). The rule was followed; its 175-county total matches the page's selector.
- 2026-12-09 (coordinator, after check): turkey I-10 cut now runs past Guadalupe County's eastern tip (it stopped at Luling, ~1.5 km short, leaving a 1.7 km² strip south of I-10 in the one-turkey zone, looser Apr. 1-2). Check added at 29.640, -97.644.

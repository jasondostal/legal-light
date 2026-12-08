# Delaware: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote are given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations) is marked **derived** and is never VERIFIED on its own. All cited files are saved under `~/working/shooting-hours-sources/DE/` (filename -> URL below).

## Sources and how they were read

PDFs were read with `pdftotext` (plain and `-layout`); HTML was stripped to text. **Guide page numbers: printed page = PDF page − 2** (PDF 3 carries printed "1", PDF 54 carries printed "52"); citations give "p. 52 (PDF 54)".

- **[GUIDE]** DNREC Division of Fish and Wildlife, *2026/2027 Delaware Hunting & Trapping Guide*, 56 pp. `de-hunting-guide-2026-27.pdf` -> https://www.eregulations.com/assets/docs/guides/26DEHD_LR9.pdf . Hosted by the contracted publisher (Kalkomey/eRegulations); p. 2 (PDF 4): "This high-quality guide is brought to you by the Delaware Department of Natural Resources and Environmental Control through a partnership with Kalkomey". DNREC's own hunting page links "Delaware Hunting and Trapping Guide" to https://www.eregulations.com/delaware/hunting/ ([ARC-HUNT], archive copy). Edition: cover "2026/2027"; PDF CreationDate and ModDate 2026-11-19; server Last-Modified 2026-11-20 (a mid-season revision; it already prints "Suspended for spring 2027" for the conservation order). p. 2 (PDF 4): "This summary is for the convenience of the hunters and trappers and is not intended to cover all hunting laws and regulations. When federal and state laws conflict, the law which is more restrictive governs."
- **[EREG-MIG]** online guide page `eregs-de-migratory-bird-seasons-bag-limits.html` -> https://www.eregulations.com/delaware/hunting/migratory-bird-seasons-bag-limits ("Last Updated: November 20, 2026"); **[EREG-SUN]** `eregs-de-sunrise-sunset-table.html` -> https://www.eregulations.com/delaware/hunting/sunrise-sunset-table ("Last Updated: June 25, 2026"); **[EREG]** landing `eregs-de-hunting.html` -> https://www.eregulations.com/delaware/hunting .
- **[DELCODE-1]** 7 Del. C. ch. 7 subch. I (§§ 701-726) `delcode-t7-c7-sc01.html` -> https://delcode.delaware.gov/title7/c007/sc01/index.html ; **[DELCODE-6]** subch. VI (§§ 786-796) `delcode-t7-c7-sc06.html` -> https://delcode.delaware.gov/title7/c007/sc06/index.html ; chapter and title indexes `delcode-title7-ch7.html`, `delcode-title7-index.html`. Currency: the newest session law in the history notes is 85 Del. Laws c. 282 (153rd General Assembly), e.g. on § 712; the site prints no "current through" date.
- **[ADMIN]** 7 DE Admin. Code 3900 *Wildlife*, from the Register's API (the public site is a script-only app): HTML body `admincode-7-3900-wildlife.html` from POST https://regulations.delaware.gov/api/AdminCode/regulation `{"regulationUrl":"/AdminCode/title7/3900"}`; authenticated PDF `admincode-7-3900-wildlife.pdf` -> https://regulations.delaware.gov/api/file/download/71d62363-8a70-47e6-b7c8-417230c9a2cc (25 pp., ModDate 2026-03-06). Public URL: https://regulations.delaware.gov/AdminCode/title7/3900 . Latest amendment line on §§ 1-5, 7, 8: "29 DE Reg. 621 (01/01/26)". It already contains the 2026 changes the guide announces (turkey "fifth Sunday", crow Fri-Sun, coyote July 1-June 30), so it is the text in force.
- **[MAP-…]** DNREC wildlife area maps, one PDF per area/tract, each headed "Effective July 1, 2026 – June 30, 2027" (except Eagles Nest, see section 6), saved as `wamap-<name>.pdf` -> `https://documents.dnrec.delaware.gov/fw/Wildlife-Areas/<name>.pdf` (server Last-Modified 2026-08-27; PDF ModDate 2026-08-24). Each map says its rules are "established by Wildlife Regulations 3900 of the Division of Fish and Wildlife, pursuant to Section 103, 7 Delaware Code"; [ADMIN] 8.2.9 makes them binding ("except as permitted by the Director in writing and specified on current wildlife area maps"). 24 waterfowl/gamebird maps plus Blackiston, Ted-Harvey-Roberts-Island-Farm and Wildlife-Area-Rules-Regulations were opened.
- **[FWS-BH-WF]** USFWS *Bombay Hook NWR Waterfowl Hunting Regulations 2026-2027* `fws-bombay-waterfowl-2026-web_0.pdf` -> https://doifwsnextprod.prod.acquia-sites.com/sites/default/files/2026-11/bombay-waterfowl-2026-web_0.pdf (linked from the refuge hunting page `fws-bombay-hook-hunting.html` -> https://www.fws.gov/refuge/bombay-hook/visit-us/activities/hunting , listed there "November 2, 2026"); also `fws-bombay-upland-2026-web_0.pdf`, `fws-bombay-deer-2026-web.pdf` (same folder).
- **[FWS-PH-WF]** USFWS Prime Hook NWR 2026 waterfowl brochure `fws-prime-waterfowl-2026-web-final.pdf` -> https://doifwsnextprod.prod.acquia-sites.com/sites/default/files/2026-10/prime-waterfowl-2026-web-final.pdf (linked from `fws-prime-hook-hunting.html` -> https://www.fws.gov/refuge/prime-hook/visit-us/activities/hunting , "October 26, 2026"); also `fws-prime-upland-2026-web-final.pdf`, `fws-prime-deer-2026-web-final.pdf`.
- **[CFR49]** 49 CFR part 71, eCFR API point-in-time 2026-12-03, `ecfr-49cfr71.xml`. **[CFR20]** 50 CFR part 20, same date, `ecfr-50cfr20.xml`. **[CFR32]** 50 CFR 32.27 (Delaware), same date, `ecfr-50cfr32.27.xml` (last amended "86 FR 48857, Aug. 31, 2021"). API: `https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.27` etc.
- **[GIS-WA]** FirstMap `Environmental/DE_Protected_Natural_Resources/FeatureServer/17` "Wildlife Area Boundaries" (`gis-wildlife-area-boundaries-layer17.json`); **[GIS-PTS]** `Society/DE_Wildlife/FeatureServer/0` "WA Stands Blinds and Fields" (`gis-stands-blinds-fields-layer0.json`); **[GIS-TEAL]** `Society/DE_Wildlife/FeatureServer/7` "Teal Season Hunting Zone" (`gis-teal-zone-layer7.json`); base https://enterprise.firstmap.delaware.gov/arcgis/rest/services . **[GIS-FWS]** https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (`gis-fws-interest-DE.json`).
- **Archive copies (dnrec.delaware.gov reset every connection after the first; not the live files):** **[ARC-SUNDAY]** `archive-20260825-dnrec-sunday-hunting.html` = archive copy of 2026-08-25 of https://dnrec.delaware.gov/fish-wildlife/hunting/sunday/ ; **[ARC-MIG]** `archive-20261024-dnrec-migratory-birds.html` = archive copy of 2026-10-24 of …/fish-wildlife/hunting/migratory-birds/ ; **[ARC-CO]** `archive-20260616-dnrec-snow-goose-co.html` = archive copy of 2026-06-16 of …/fish-wildlife/hunting/snow-goose-conservation-order/ ; **[ARC-HUNT]** `archive-20261117-dnrec-hunting.html` = archive copy of 2026-11-17 of …/fish-wildlife/hunting/ . Claims resting only on these are tagged **UNVERIFIED-live**.

---

## 1. How Delaware turns the sun into legal time

**Short answer: the law says bare "sunrise"/"sunset" with no definition, table, reference city or zone. The guide prints a daily Dover sunrise/sunset table (NOAA, DST applied) with no instruction to use it and no correction. Recommended model: `local` sun at the hunter's spot. Confidence: fairly high that local sun is the legal reading; the Dover table never differs from local sun by more than about 4 minutes anywhere in the state (derived).**

- **VERIFIED: the statute uses bare offsets.** [DELCODE-1] 7 Del. C. § 709: "No person shall pursue, catch, take or kill any migratory bird or fowl except within the hours permitted by federal laws and regulations. No person shall pursue, catch, take or kill any animal protected by the laws of this State except frogs, muskrats, raccoons, opossums, skunks, minks, otter and foxes between a half an hour after sunset of 1 day and a 1 / 2 before sunrise the following day." (The "a 1 / 2 before sunrise" typo is in the official text.)
- **VERIFIED: the regulations use bare offsets too.** [ADMIN] 5.4.2: "It shall be unlawful for any person to hunt wild turkeys, except from ½ hour before sunrise to 1:00 p.m."; 4.12.3 raccoon "from 1 hour after sunset until midnight".
- **VERIFIED (absence): no definition of sunrise/sunset/daylight.** Searched [ADMIN] 1.0 Definitions and the whole 3900 text, and [DELCODE-1]/[DELCODE-6], for "sunrise", "sunset", "daylight", "night": the only hits are hours rules (above, §§ 703, 709, 713, 722, 786; [ADMIN] 3.4, 4.12.3, 5.4.2, 8.2.2, 8.8). Ch. 1 and 5 of Title 7 were not opened. **DISPUTED: see 11.1**
- **VERIFIED: the guide prints one Dover table.** [GUIDE] p. 52 (PDF 54): "SUNRISE AND SUNSET AT DOVER, DELAWARE (Eastern Standard Time) From July 2026– June 2027" … "Source: NOAA Global Monitoring Laboratory. Daylight Savings Time is observed in the chart (in black). Dover, DE: 39.161079, -75.525681". Daily rows, every day July 1, 2026 to June 30, 2027. The same table is online at [EREG-SUN].
- **VERIFIED (absence): no instruction to apply the table, no longitude or latitude correction, no statement that it is binding.** Searched every page of [GUIDE] for "sunrise"/"sunset" (hits on PDF 3, 15, 16, 26, 28, 31, 32, 34, 35, 37, 38, 42, 45, 54) and [EREG-SUN]: the table page carries only the header and source line quoted above. The table is not in [ADMIN]; [ADMIN] 4.1 incorporates the guide only for dates: "Season Dates. Hunting and trapping season dates will be published each year in an annual publication entitled "Delaware Hunting and Trapping Guide.""
- **Binding order, VERIFIED:** the guide calls itself a summary ([GUIDE] p. 2, quoted above). So the statute and [ADMIN] bind; the table is an aid.
- **Derived (my NOAA-algorithm arithmetic, UNVERIFIED): the table is plain geometric sunrise/sunset at Dover.** My computed Dover times match the printed ones to the minute on Jul. 1, Sept. 1, Dec. 21, Jan. 1, Mar. 14, Apr. 10, Jun. 21 (May 9 within 2 min).
- **Derived, UNVERIFIED: table vs local sun across the state** (July 2026-June 2027, local minus Dover): Fenwick Island (SE corner) sunrise −4.0 to +0.3 min, sunset −4.1 to +0.2; Lewes −2.8 to −0.3; Delmar (SW) −2.0 to +2.4; Newark (NW) −0.8 to +2.6; Claymont (N tip) −2.3 to +2.2. Worst case: at Fenwick Island near the June solstice local sunset is ~4 min before Dover's, so a hunter using the table would shoot ~4 min past local legal close.
- **Derived finding: one table row is wrong by an hour.** Nov. 1, 2026 (DST ended 2 a.m. that day) is printed "7:30 / 6:01", i.e. daylight time; my calculation gives 6:30 a.m. / 5:01 p.m. EST, and the printed Nov. 2 row ("6:31 5:00") is in EST. A hunter reading the Nov. 1 row would have closed waterfowl an hour late. The date is past; it shows the table is not a safe legal source.
- **Recommendation:** method `local`, `fidelity: 'local'`. Mention the Dover table in the fidelity text as DNREC's aid. Open question 1.

## 2. Time zones

- **VERIFIED: all of Delaware is Eastern.** [CFR49] § 71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5". § 71.5's line runs only through Michigan, Indiana, Kentucky, Tennessee, Georgia/Alabama and Florida ((a)-(f), read in full; "Delaware" does not appear in part 71). Delaware (≈75.0-75.8° W) is wholly east of it. No county on another clock; counties are New Castle, Kent, Sussex.
- **VERIFIED: the official table keeps daylight saving time** ([GUIDE] p. 52 "Daylight Savings Time is observed in the chart"). [CFR49] § 71.2(a): DST "beginning at 2 a.m. on the second Sunday in March … and ending at 2 a.m. on the first Sunday in November". No Delaware exemption statute was opened (**UNVERIFIED** that none exists; no sign of one). 2026-27 switches (derived): Nov. 1, 2026 and Mar. 14, 2027.
- **VERIFIED: fixed clock times name no zone** ([ADMIN] 5.4.2 "1:00 p.m."; map and refuge times "2:00 PM", "3:00 PM", "4:00 pm", "12 p.m.", "1:00-6:00 PM"). With one zone they read on local Eastern time (EDT in spring turkey season and September dove season).
- **UNVERIFIED:** no place in Delaware keeps a different clock. None turned up in any source read; tribal land was not checked.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, brant, coots, mergansers, mute swan, tundra swan (permit), rails, gallinules, moorhens, snipe, woodcock, dove (all migratory game birds), youth/veteran days | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 33 (PDF 35): "NOTE: The shooting hours for all mute swans and migratory game birds, including waterfowl except during the Snow Goose Conservation Order, are 1/2 hour before sunrise until sunset." Same at [EREG-MIG]. Legal text defers to federal hours: § 709 (quoted §1). Federal 2026-27 authorization conditions were not opened ([CFR20] § 20.23 now points to "subpart K", which holds no hours table; open question 12). **DISPUTED: see 11.3** |
| September teal (Sept. 5-13, teal zone only) | 30 min before sunrise | sunset | **VERIFIED** same note; **no sunrise-only teal rule** (VERIFIED absence: searched [GUIDE] pp. 32-36 and [EREG-MIG] for "sunrise"; only the general note). |
| Resident Canada goose, Sept. 1-25 | 30 min before sunrise | **30 min after sunset**, except inside the teal zone Sept. 5-13 (sunset) | **VERIFIED** [GUIDE] p. 35-36 (PDF 37-38): "special hunting methods include extended shooting hours of ½ hour before sunrise through ½ hour after sunset" … "the September Teal Zone … will be open to resident Canada goose hunting and teal hunting at same time, from Sat. September 5 – 13, but the special hunting methods (extended shooting hours, unplugged shotguns, and the use of electronic calls) will NOT be allowed during this time. Inside the September Teal Zone, these special hunting methods will be allowed for resident Canada geese from September 1– 4 and September 14 –25 … Outside of the September Teal Zone … during the entire September Resident Canada Goose season from September 1– 25." Past for 2026. |
| Snow Goose Conservation Order | (would be 30 before sunrise to 30 after sunset) | | **VERIFIED: not held in 2027.** [GUIDE] p. 32 (PDF 34) table: "Snow Goose Conservation Order … Suspended for spring 2027." Same at [EREG-MIG]; [FWS-BH-WF] table "Snow Goose Conservation Order  Season Suspended". Hours if held: [GUIDE] p. 32 "during the CO, shooting hours will be extended to ½ hour after sunset". |
| Crow (Fri/Sat/Sun only) | 30 min before sunrise | **conflict: sunset or 30 min after sunset** | **VERIFIED both sides, no explicit crow hours anywhere.** [ADMIN] 4.6 (days only, quoted in §4); [CFR20] § 20.133(b) sets no hours. [GUIDE] p. 33 lists crow in the migratory table, whose hours note covers "migratory game birds" (crows are not migratory game birds under [CFR20] § 20.11(a)); the general night ban ([GUIDE] p. 14, below) gives 30 after sunset. Open question 3; stricter = sunset. |
| Deer (all seasons and weapons, youth/non-ambulatory, sika) | 30 min before sunrise | 30 min after sunset | **VERIFIED** § 709 (deer are protected, not in the exception list); [GUIDE] p. 24 (PDF 26): "YOUTH AND NON-AMBULATORY DEER HUNT, SEPTEMBER 26–27 AND NOVEMBER 7–8, 2026 HOURS 1/2 hour before sunrise until 1/2 hour after sunset." The deer season table p. 20 (PDF 22) prints no hours (VERIFIED absence). [ARC-SUNDAY]: "Sunday deer hunting is permitted during the regular hunting hours of one-half hour before sunrise until one-half hour after sunset." (UNVERIFIED-live). **DISPUTED: see 11.2** |
| Spring turkey (youth/non-ambulatory and regular) | 30 min before sunrise | **1:00 p.m.** (EDT) every day | **VERIFIED** [ADMIN] 5.4.2 (quoted §1); [GUIDE] p. 30 (PDF 32): "Turkeys may be hunted 1/2 hour before sunrise until 1:00 PM." |
| Fall turkey | no season | | **VERIFIED** [ADMIN] 5.4.1 sets only the April-May season; [GUIDE] p. 30 lists only spring. |
| Elk, bear, other big game | no season | | **VERIFIED absence**: [GUIDE] contents (PDF 3) has no elk/bear section; text search for "elk"/"bear" hits only CWD carcass rules (PDF 24, 27) and "bear arms". |
| Gray squirrel, cottontail, pheasant (male), pen-raised quail, chukar, Hungarian partridge | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GUIDE] p. 29 (PDF 31): "Hours: Upland game (except raccoons, opossums and frogs) 1/2 hr. before sunrise to 1/2 hr. after sunset. Raccoons and frogs may be hunted at night." Legal text: § 709. Ruffed grouse and wild quail closed ([ADMIN] 4.14, 4.10.1). |
| Groundhog (year-round, "unprotected") | 30 min before sunrise | 30 min after sunset (guide) | **VERIFIED** [GUIDE] p. 29 calls groundhogs "an unprotected species"; § 709's night ban reaches only "any animal protected by the laws of this State", but the guide's general rule p. 14 (PDF 16) bans to "Hunt at night (1/2 hour after sunset to 1/2 hour before sunrise) except that frogs, raccoons and opossum may be hunted at night using a handheld light." Open question 5. |
| Red fox (harvest Nov. 1-Feb. 28), coyote (July 1-June 30), beaver | 30 min before sunrise | 30 min after sunset (stricter reading) | **VERIFIED conflict**: § 709 exempts "foxes" (and skunks, minks, otter, muskrats) from the night ban; [GUIDE] p. 14 exempts only frogs, raccoons, opossum; [GUIDE] p. 40 (PDF 42): "Only raccoons and opossums may be hunted at night with the aid of a light."; p. 41 (PDF 43): "It is unlawful to hunt red fox with the aid of a light." § 722(a) bars night hunting with any light or night-vision device except raccoon/opossum/frogs. Coyote is not in § 709's exception list. Open question 5. |
| Red fox **chase** (no kill), Oct. 1-Apr. 30 | 30 min before sunrise | 30 min after sunset | **VERIFIED** § 703(2): "shall be permitted by chase only from ½ hour before sunrise until ½ hour after sunset." Day limits in §4. |
| Raccoon, opossum | **night only**: no killing from 1 h before sunrise to 1 h after sunset | | **VERIFIED** [DELCODE-6] § 786(a): "No person shall kill any raccoon or opossum … at any time of the year, between 1 hour before sunrise and 1 hour after sunset." Dog hunts during firearm deer seasons only "from 1 hour after sunset until midnight" ([ADMIN] 4.12.3). Kill season Nov. 1-Feb. 28; chase-only Aug. 1-Oct. 31 and Mar. 1-31 ([ADMIN] 4.12.2). Night-only window: text, not modelled. |
| Muskrat, mink, otter | trapping only; shooting muskrat banned at night | | **VERIFIED** § 709 last sentence "No person shall shoot muskrats within the hours named in this section."; [GUIDE] p. 14 "Shoot or take muskrats or otters except by trap." |
| Falconry | resident game Sept. 1-Mar. 31; hours not stated | | **VERIFIED** [ADMIN] 14.4.2 (season, no hours; searched 14.0 for "hour"/"sunrise"); migratory "Hawking hours: One-half hour before sunrise until sunset" ([CFR20] § 20.109(4)); [GUIDE] p. 6 (PDF 8): "For falconry season dates and bag limits, please contact the Division". Inherit the quarry's rule (UNVERIFIED reading). **DISPUTED: see 11.6** |
| Special Mallard Release Areas (permitted private land, captive mallards) | **30 min after sunrise** | **1 h before sunset** | **VERIFIED** [ADMIN] 3.4: "Waterfowl may only be hunted on Special Mallard Release Areas from 1/2 hour after sunrise to 1 hour before sunset." No list or layer found. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Sunday hunting is legal statewide in season** on private land and designated public land. § 712(a)(4)-(5): "Within hunting seasons established by the Department for game birds and game animals; (5) Such Sunday hunting occurs on private lands at landowner discretion and on those public lands as may be designated by and at the discretion of the applicable government agency"; (b) otherwise no Sunday hunting. [GUIDE] cover: "SUNDAY HUNTING NOW OPEN FOR ALL GAME SPECIES IN DELAWARE"; every season table is headed "(INCLUDING SUNDAYS)" (p. 29, 32, 40). Public-land Sundays: section 6. **DISPUTED: see 11.4**
- **UNVERIFIED-live: Sunday hours for gamebirds and furbearers may end at sunset.** [ARC-SUNDAY] (archive copy of 2026-08-25): "Sunday hunting during regular waterfowl, furbearer and gamebird seasons is permitted one-half hour before sunrise until sunset." This would cut pheasant/quail/fox/coyote on Sundays to sunset, against the weekday 30-after-sunset. Not in [GUIDE] or [ADMIN]. Open question 6.
- **VERIFIED: spring turkey closes at 1:00 p.m. every day of both the youth and regular seasons** ([ADMIN] 5.4.2; [GUIDE] p. 30).
- **VERIFIED: September resident goose runs to 30 min after sunset Sept. 1-25, 2026, except Sept. 5-13 inside the teal zone** (section 3 quote). The teal zone is a non-county polygon ([GIS-TEAL]).
- **VERIFIED: crow only Fri/Sat/Sun.** [ADMIN] 4.6: "It shall be unlawful for any person to hunt crows during any period of the year, except Fridays, Saturdays, and Sundays between and including the fourth Friday of June and the last Sunday of March." [GUIDE] p. 33 footnote 4 "Friday, Saturday and Sunday only".
- **VERIFIED: squirrel closed during the November general firearm deer season** ([ADMIN] 4.7.1 "Squirrel hunting shall be unlawful during the November deer firearms season"; [GUIDE] p. 29 "Closed during Nov. General Firearm Deer Season") = Nov. 13-22, 2026.
- **VERIFIED: raccoon/opossum dog hunts 1 h after sunset to midnight during the Oct. and Dec. antlerless, Jan. handgun/straight-walled rifle, Jan. general firearm and Jan. muzzleloader seasons; season closed during the Nov. youth and Nov. general firearm seasons.** [GUIDE] p. 40 (PDF 42): "Season closed during the Nov. youth and non-ambulatory hunt and Nov. general firearm deer seasons. Special hunting hours during the Oct. and Dec. antlerless, Jan. straight-walled pistol-caliber rifle and handgun, Jan. general firearm, and Jan. muzzleloader seasons are 1 hour after sunset until midnight." Legal text [ADMIN] 4.12.3 (dog hunts).
- **VERIFIED: raccoon zone** open all year on private land east of Rt. 13 from Federal School Lane to the St. Jones River ([GUIDE] p. 41; § 786(d); [ADMIN] 4.12.2 "except on Sundays"). Hours unchanged (night-only kill).
- **VERIFIED: red fox chase days.** § 703(2): chase "only on a Tuesday, Wednesday or Thursday during such time when it is lawful to take deer with a firearm or projectile weapon. However, red fox shall not be hunted by chase at all during deer hunting season that takes place in October, November or December."
- **VERIFIED (absence): no noon or late opener statewide** for dove, waterfowl, deer or turkey; searched all 56 pages of [GUIDE] for "noon", "p.m.", "a.m.", "1/2 hour", "½ hour", "shooting hours", "hunting hours". The only clock times are turkey 1:00 PM (PDF 32), raccoon midnight (PDF 42), deer drives 9:00 a.m.-3:00 p.m. (PDF 45) and office/lottery times. The 1-6 PM dove hours are site rules (section 6). Youth days (deer Sept. 26-27/Nov. 7-8, waterfowl Oct. 24/Feb. 7, turkey Apr. 3-4) keep the normal hours.
- **VERIFIED: deer drives on wildlife areas only 9:00 a.m.-3:00 p.m.** ([ADMIN] 8.3.6). A method rule, not shooting hours.

## 5. 2026-27 season dates

All **VERIFIED** against [GUIDE] (page given). ✓ = I also checked the date against the [ADMIN]/statute formula (derived).

| Season | Dates | Source |
|---|---|---|
| Ducks, coots, mergansers, sea ducks | Oct. 31-Nov. 7; Nov. 25-29; Dec. 16, 2026-Jan. 31, 2027 | p. 32 (PDF 34) |
| September teal (teal zone only) | Sept. 5-13, 2026 | p. 32 |
| Youth / veteran / active military waterfowl | Oct. 24, 2026; Feb. 7, 2027 | p. 32, p. 35 |
| Resident Canada goose | Sept. 1-25, 2026 | p. 32 |
| Migratory Canada goose (incl. white-fronted) | Nov. 25-29; Dec. 23, 2026-Jan. 31, 2027 | p. 32 |
| Brant | Dec. 19, 2026-Jan. 2, 2027; Jan. 16-30, 2027 | p. 32 |
| Snow goose (regular) | Nov. 25, 2026-Jan. 31; Feb. 1-6; Feb. 8-Mar. 10, 2027 (table). **Text on p. 36 says "November 25-January 31; February 1-February 5, and February 6-March 10"** | p. 32 / p. 36 (conflict, open question 10) |
| Snow Goose Conservation Order | **Suspended for spring 2027** | p. 32 |
| Tundra swan (permit) | Nov. 8, 2026-Jan. 31, 2027 | p. 32 |
| Mourning dove | Sept. 1-27; Nov. 23-29; Dec. 7, 2026-Jan. 31, 2027 | p. 33 (PDF 35) |
| King/clapper, sora/Virginia rails; moorhens, gallinules | Sept. 1-Nov. 9, 2026 | p. 33 |
| Woodcock | Nov. 23-Dec. 6; Dec. 25, 2026-Jan. 24, 2027 | p. 33 |
| Snipe | Sept. 29-Dec. 6; Dec. 25, 2026-Jan. 31, 2027 | p. 33 |
| Crow (Fri/Sat/Sun) | "July 3rd, 2026–Mar. 26, 2027 and Jun. 24–27, 2027". **Rule formula gives June 26, 2026-Mar. 28, 2027 and from June 25, 2027 (derived)** | p. 33; [ADMIN] 4.6 (conflict, open question 4) |
| Deer archery, crossbow | Sept. 1, 2026-Jan. 31, 2027 ✓ | p. 20 (PDF 22) |
| Deer muzzleloader | Oct. 9-18, 2026 ✓; Jan. 25-31, 2027 ✓ | p. 20 |
| Deer general firearm | Nov. 13-22, 2026 ✓; Jan. 16-24, 2027 ✓ | p. 20 |
| Deer special antlerless | Oct. 2-4, 23-25, 30-31; Dec. 12-20, 2026 ✓ | p. 20 |
| Deer handgun / straight-walled rifle (closed in WMZ 1A, 1B) | Jan. 2-10, 2027 ✓ (§ 704 "first Saturday in January through the second Sunday following") | p. 20 |
| Deer youth / non-ambulatory | Sept. 26-27; Nov. 7-8, 2026 ✓ | p. 20 |
| Spring turkey 2027 | **Apr. 10-May 9, 2027** ✓; youth/non-ambulatory **Apr. 3-4, 2027** ✓ (second Saturday in April through fifth Sunday after; Sat/Sun before) | p. 30 (PDF 32): "Delaware's spring wild turkey hunting season will run from April 10, 2027– May 9, 2027. A special two-day hunt for youth and nonambulatory hunters will occur on Saturday April 3rd and Sunday April 4th." |
| Gray squirrel | Sept. 15, 2026-Feb. 28, 2027, closed Nov. 13-22 | p. 29 (PDF 31) |
| Rabbit, pheasant (male), pen-raised quail | Nov. 23, 2026-Feb. 28, 2027 ✓ (Monday before Thanksgiving) | p. 29 |
| Groundhog | July 1-June 30 | p. 29 |
| Raccoon, opossum | kill Nov. 1, 2026-Feb. 28, 2027; chase only Aug. 1-Oct. 31 and Mar. 1-31 | p. 40 (PDF 42) |
| Red fox | harvest Nov. 1, 2026-Feb. 28, 2027; chase Oct. 1-Apr. 30 (closed in Oct.-Dec. deer firearm seasons) | p. 40 |
| Coyote | July 1, 2026-June 30, 2027 | p. 40 |
| Beaver | Dec. 1, 2026-Mar. 20, 2027 | p. 40 |

Migratory dates are marked "contingent upon approval from the US Fish and Wildlife Service" ([GUIDE] p. 33); the Nov. 20, 2026 online page [EREG-MIG] prints the same dates, so they are treated as final (federal approval itself **UNVERIFIED**).

## 6. Land with its own hours or closures

### 6a. Different daily hours (drawn-land candidates)

All are Eastern time; county from [GUIDE] p. 42 (PDF 44) public-lands table unless noted.

| Land | Rule | Legal cite (VERIFIED quote) | County | GIS |
|---|---|---|---|---|
| Little Creek WA, Main Tract (state) | waterfowl blinds must be vacated by **2:00 PM**; hunting only opening day, Tue, Thu, Sat, Sun | [MAP] `wamap-Little-Creek-Main-Waterfowl.pdf` p. 2: "4. All blinds must be vacated by 2:00 PM." "3. Hunting permitted on opening day, Tuesdays, Thursdays, Saturdays, and Sundays during all regular waterfowl seasons." | Kent | [GIS-WA] AREA_NAME "Little Creek Wildlife Area", TRACT_NAME "Main Tract" |
| Ted Harvey CA, Logan Lane / Wilson-Slaughter tracts (state) | field (16-22) and impoundment (23-31) blinds vacated by **2:00 PM**, open opening day, Wed, Sat, Sun; marsh/river blinds normal hours all days | `wamap-Ted-Harvey-Logan-Wilson-Slaughter-Waterfowl.pdf`: "4. Hunters must vacate field and impoundment blinds by 2:00 PM." "5. Marsh and river blinds and blind sites (32-44) open all days of all seasons during legal shooting hours." | Kent | [GIS-WA] "Ted Harvey Conservation Area" / "Logan Lane Tract", "Wilson-Slaughter Tract" (blinds are points in [GIS-PTS], no sub-polygons) |
| Prime Hook WA (state) | waterfowl **½ h before sunrise to 3:00 PM**, vacate by 4 PM; open opening day, Mon, Wed, Fri, Sat, Sun (federal blinds closed Sundays) | `wamap-Prime-Hook-Waterfowl.pdf`: "5. Hunting permitted from ½ hour before sunrise until 3:00 PM. Hunters must vacate the area by 4:00 PM." | Sussex | [GIS-WA] "Prime Hook Wildlife Area" (one polygon) |
| Prime Hook NWR (federal) | waterfowl hunts conclude **4:00 pm**; Mon, Wed, Fri, Sat; no Sunday hunting | [FWS-PH-WF]: "Waterfowl hunts conclude at 4:00 pm." "Days - Monday, Wednesday, Friday, and Saturday during designated seasons. There is no Sunday hunting." [CFR32] § 32.27(b) gives no hours (VERIFIED absence). | Sussex | [GIS-FWS] ORGNAME "PRIME HOOK NATIONAL WILDLIFE REFUGE" (5 features) |
| Bombay Hook NWR, West Waterfowl Area (Fischer Tract, Regular Area, Steamboat Landing) | waterfowl **concludes 12 p.m.**, out by 1 p.m., only on Nov. 25, 27, 28; Dec. 23, 24, 26, 28, 30; Jan. 1, 2, 4, 5, 7, 8, 9; small game on those days **opens 12:00 pm** | [FWS-BH-WF]: "Hunting concludes at 12 p.m. and hunters must be out by 1 p.m. to reduce conflicts with other refuge uses."; `fws-bombay-upland-2026-web_0.pdf`: "On West Waterfowl hunt days small game opens at 12:00pm." Kelly Island/Mahon: Mon, Wed, Fri, Sat, normal hours. | Kent | [GIS-FWS] "BOMBAY HOOK NATIONAL WILDLIFE REFUGE" (whole refuge); [GIS-WA] one Bombay Hook polygon. **No sub-unit layer found.** |
| Regulated (lottery) dove fields, early dove season only (Sept. 1-27, 2026): Eagles Nest WA Black Diamond Tract; Cedar Swamp WA (Rocks Tract per [GIS-PTS]); Little Creek WA Main Tract; Ted Harvey Logan Lane, Morris and Buckaloo tracts; Milford Neck WA Penuel Tract; Assawoman WA Muddy Neck Tract | **1:00-6:00 PM** fixed clock, on opening day, Labor Day and set weekdays (Kent fields Wed/Sat/Sun; New Castle and Sussex fields Sat/Sun) | e.g. `wamap-Cedar-Swamp-Rocks-Waterfowl.pdf`: "Regulated dove fields are available by lottery only on Opening day, Labor Day, and all Saturdays and Sundays of the early season. … Hunting hours on regulated fields are from 1:00-6:00 PM."; `wamap-Milford-Neck-Main-Waterfowl.pdf`: "Regulated dove fields (D) available by lottery only on the Penuel Tract on Opening day, Labor Day, Wednesdays, Saturdays, and Sundays of the early season. … Hunting hours are 1:00-6:00 PM."; same wording on the Assawoman, Little Creek Main, Ted Harvey and Eagles Nest maps | New Castle (Eagles Nest, Cedar Swamp), Kent (Little Creek, Ted Harvey), Milford Neck listed under Kent and Sussex (Penuel county **UNVERIFIED**), Sussex (Assawoman) | [GIS-PTS] 12 points STANDTYPE "Field", ANIMAL "Dove", with AREA_NAME/TRACT_NAME (all listed tracts present, plus Blackiston and Norman G. Wilder Petersburg, which are no-permit fields). Field polygons: none; tract polygons in [GIS-WA]. **DISPUTED: see 11.5** |

Notes, VERIFIED: the Eagles Nest map still on the server is the old edition ("Effective July 1, 2025 – June 30, 2026"); Augustine, Woodland Beach and Cedar Swamp maps say "Blinds issued until 1:00 PM" (issue time, not a close; not listed above). The dove-field rule is also on DNREC's migratory page ([ARC-MIG], UNVERIFIED-live): "These areas are open to hunting on Opening Day, Labor Day and all Saturdays and Sundays in September. Hunting hours are 1 to 6 p.m."

### 6b. Plain closures and access rules (summary)

Wildlife areas: entry only from ½ h before sunrise to ½ h after sunset unless lawfully hunting ([ADMIN] 8.2.2); waterfowl only from state blinds ([ADMIN] 8.3.2.1); firearm discharge on Sundays only where the Director designates ([ADMIN] 8.3.4.3), and each area map sets its own open weekdays (e.g. Little Creek Tue/Thu/Sat/Sun, Prime Hook WA Mon/Wed/Fri/Sat/Sun). [GIS-WA] carries a `SUN_HUNT` attribute per tract ("Sunday Firearm Hunting OPEN" 30, "OPEN except Oct. Antlerless" 26, "CLOSED" 22, null 6), which covers firearm deer Sundays only. State parks and state forests: no Sunday hunting ([GUIDE] p. 45 (PDF 47) "Sunday hunting and hunting with a handgun are not permitted in Delaware state parks."; p. 44 (PDF 46) "Sunday hunting is prohibited on all State Forest property."); small game closed on state forests during firearm deer seasons and on wildlife areas during the Dec./Jan. general firearm seasons ([GUIDE] p. 43-44). NWRs: no Sunday hunting ([FWS-BH-WF], [FWS-PH-WF]). Waterfowl refuge in Drawer Creek ([ADMIN] 12.0); 900-ft/1,500-ft shoreline permission zones on the Delaware River and Bay ([GUIDE] p. 36). All VERIFIED as quoted or cited.

## 7. Validity and publication timing

- **VERIFIED: the year runs July 1-June 30.** [ADMIN] 7.1.1.5: "during a license year between July 1 and June 30 of the next calendar year"; [GUIDE] p. 20: "any license year (July 1 – June 30)"; the Dover table "From July 2026– June 2027"; every area map "Effective July 1, 2026 – June 30, 2027"; HIP numbers "valid from July 1st through June 30th" ([GUIDE] p. 35).
- **VERIFIED: dates live in the guide by rule** ([ADMIN] 4.1, quoted §1); hours live in statute and [ADMIN] (amended rarely; last 01/01/26).
- **VERIFIED: the guide is revised mid-year.** PDF dated 2026-11-19; [EREG-MIG] "Last Updated: November 20, 2026"; [EREG-SUN] "Last Updated: June 25, 2026". [GUIDE] p. 6: "At the time this guide was developed, changes were being considered … Please visit https://de.gov/fw for additional information."
- **UNVERIFIED: publication cadence.** The sunrise page date (June 25, 2026) and [GUIDE] p. 33 ("check … in September for the final season dates") suggest the next guide appears around late June-July 2027 with migratory dates firmed in September. No official schedule found.
- Fits a regs window of **July 1, 2026-June 30, 2027**; spring 2027 turkey dates are already published.

## 8. Official source list (pollable)

1. Guide (online, stable): https://www.eregulations.com/delaware/hunting (PDF filename changes per edition, now `/assets/docs/guides/26DEHD_LR9.pdf`; also https://www.eregulations.com/delaware/hunting/pdf)
2. Migratory dates page: https://www.eregulations.com/delaware/hunting/migratory-bird-seasons-bag-limits ; sunrise table: https://www.eregulations.com/delaware/hunting/sunrise-sunset-table
3. 7 Del. C. ch. 7: https://delcode.delaware.gov/title7/c007/sc01/index.html and …/sc06/index.html
4. 7 DE Admin. Code 3900: https://regulations.delaware.gov/AdminCode/title7/3900 (API: POST https://regulations.delaware.gov/api/AdminCode/regulation with `{"regulationUrl":"/AdminCode/title7/3900"}`; returns `htmlBody` and `pdfId`)
5. DNREC hunting pages (blocked to scripts; poll by hand): https://dnrec.delaware.gov/fish-wildlife/hunting/ , …/hunting/sunday/ , …/hunting/migratory-birds/ , …/hunting/snow-goose-conservation-order/ , https://de.gov/wamaps (-> …/fish-wildlife/wildlife-areas/)
6. Area maps (stable filenames, replaced each summer): https://documents.dnrec.delaware.gov/fw/Wildlife-Areas/Little-Creek-Main-Waterfowl.pdf , …/Ted-Harvey-Logan-Wilson-Slaughter-Waterfowl.pdf , …/Prime-Hook-Waterfowl.pdf , …/Eagles-Nest-Waterfowl.pdf , …/Cedar-Swamp-Rocks-Waterfowl.pdf , …/Milford-Neck-Main-Waterfowl.pdf , …/Ted-Harvey-Morris-Buckaloo-Waterfowl.pdf , …/Assawoman-Muddy-Neck-Waterfowl.pdf
7. Refuge hunting pages: https://www.fws.gov/refuge/bombay-hook/visit-us/activities/hunting , https://www.fws.gov/refuge/prime-hook/visit-us/activities/hunting
8. 50 CFR 32.27: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.27 ; 50 CFR part 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
9. GIS: FirstMap `Environmental/DE_Protected_Natural_Resources/FeatureServer/17`, `Society/DE_Wildlife/FeatureServer/0` and `/7`; USFWS `FWSInterest_Simplified_Authoritative/FeatureServer/0`

## 9. Open questions / not verified

1. **Local sun or the Dover table?** Law: bare "sunrise"; guide: Dover table without instructions. Recommend local sun; optionally show the Dover time in the note. Differences ≤ ~4 min (derived), and the table's Nov. 1 row was an hour off.
2. **Sunrise is undefined** in Delaware law. Recommend NOAA standard (−0.833°), which the guide's own NOAA table uses.
3. **Crow close: sunset or 30 min after sunset?** No crow-specific hours. Recommend **sunset** (stricter; the guide prints crow under the migratory hours note).
4. **Crow dates:** guide (July 3-Mar. 26; June 24-27) vs [ADMIN] 4.6 formula (June 26-Mar. 28; from June 25). Recommend the guide's shorter span (stricter).
5. **Fox, coyote, skunk, groundhog at night:** statute exempts foxes and skunks from the night ban and does not reach unprotected groundhogs; the guide allows night hunting only for raccoon, opossum, frogs. Recommend 30 before sunrise to 30 after sunset for all four (stricter).
6. **Sunday close at sunset for gamebirds and furbearers?** Only on DNREC's Sunday page (archive copy). Recommend: hand-download the live page; if it still says so, apply a Sunday sunset close to pheasant/quail/chukar and fox/coyote.
7. **Sunday on public land:** legal only where designated. The `SUN_HUNT` attribute covers firearm deer only; waterfowl/gamebird Sundays are per area map. Recommend a note plus `closed` Sundays on state parks, state forests and NWRs.
8. **"Vacate blinds by 2:00 PM"** (Little Creek Main, Ted Harvey Logan/Wilson-Slaughter): recommend treating as a 2:00 PM shooting close.
9. **Eagles Nest map** still the 2025-26 edition; recommend carrying its 1-6 PM dove rule as last year's text, marked.
10. **Snow goose February dates:** p. 32 table (Feb. 1-6, Feb. 8-Mar. 10) vs p. 36 text (Feb. 1-5, Feb. 6-Mar. 10). Recommend the table (matches [FWS-BH-WF]); Feb. 7 is the youth/veteran day.
11. **Conservation order suspended** per the guide and Bombay Hook brochure; DNREC's CO page (archive copy is the June 2026 page with 2026 dates) could not be fetched live.
12. **Federal authorization conditions** for 2026-27 (where federal shooting hours now live, [CFR20] § 20.23 -> subpart K) were not opened; migratory hours rest on the guide note and § 709.
13. **Teal-zone goose rule** (Sept. 5-13) is zone-scoped by a non-county polygon ([GIS-TEAL], 1 polygon, field `ZONE`). Past for 2026; recommend modelling only if the engine gets zone polygons.
14. **Bombay Hook West Waterfowl Area** has no sub-unit layer; recommend a note on the whole-refuge polygon.
15. **Milford Neck Penuel Tract county** not confirmed (both Kent and Sussex listed). Irrelevant to the clock (one zone).
16. **Special Mallard Release Areas** (½ h after sunrise to 1 h before sunset): no list or layer; recommend a note only.
17. **DST statute** and tribal land not checked (no reservations expected).
18. Not done: Delaware state park hunting rules (https://destateparks.com/hunting), state forest maps, the 2026-27 federal frameworks, falconry dates (by phone only).

**Needs hand download** (dnrec.delaware.gov reset the connection; archive copies used where they exist):
- https://dnrec.delaware.gov/fish-wildlife/hunting/sunday/
- https://dnrec.delaware.gov/fish-wildlife/hunting/migratory-birds/
- https://dnrec.delaware.gov/fish-wildlife/hunting/snow-goose-conservation-order/
- https://dnrec.delaware.gov/fish-wildlife/hunting/
- https://dnrec.delaware.gov/fish-wildlife/wildlife-areas/

## 10. Engine fit

Read-only: `ducktyping/public/shooting-hours-states.js` header comment and helpers (lines 1-90) and the KY (664-740) and PA (742-814) entries.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`, no `tzCounties`, no `tzSplit`.
- `regs: { label: '2026-27', from: D(2026, 7, 1), through: D(2027, 6, 30) }` (own window, as PA).
- `waterfowl` `SR(-30)`→`SS(0)` (all migratory game birds, teal, dove, woodcock, snipe, rails; mute swan).
- `earlygoose` `SR(-30)`→`SS(30)`, `season: [D(2026,9,1), D(2026,9,25)]`, with a `choice` "inside the September teal zone?" whose stricter answer (inside) gets `{ from: D(2026,9,5), to: D(2026,9,13), when: 'teal', close: SS(0) }`.
- `deer` `SR(-30)`→`SS(30)`; `small` `SR(-30)`→`SS(30)` with `{ from: D(2026,11,13), to: D(2026,11,22), closed: true }` for squirrel (note: rabbit/pheasant stay open).
- `turkey` `SR(-30)`→`CLOCK(13)`, `season: [[D(2027,4,3), D(2027,4,4)], [D(2027,4,10), D(2027,5,9)]]`.
- `crow` `SR(-30)`→`SS(0)`, `adjust: [{ days: [1,2,3,4], closed: true }]`, season windows per open question 4.
- `nohours`-style rule (`none: true`) for raccoon/opossum with the night-only window in the note.
- `siteRules` with `own: true` text for Little Creek Main (2 PM), Ted Harvey Logan/Wilson-Slaughter (2 PM), Prime Hook WA (3 PM), Prime Hook NWR (4 PM), Bombay Hook West Waterfowl (noon), keyed to [GIS-WA] tracts and [GIS-FWS].
- `sources`/`watch` from section 8.

**Needs something new**
- `weekday-site-closure`: area maps and refuges open waterfowl only on set weekdays (Little Creek Tue/Thu/Sat/Sun, Prime Hook NWR Mon/Wed/Fri/Sat, Bombay Kelly Island Mon/Wed/Fri/Sat, no NWR Sundays, Sunday firearm closures per `SUN_HUNT`).
- `site-clock-window`: 1:00-6:00 PM dove fields (fixed clock open and close) on opening day, Labor Day and set weekdays of the early season; Bombay Hook small game opening at noon on listed dates.
- `zone-scoped-override`: the teal-zone goose rule, if done by polygon rather than a hunter `choice`.
- `night-only-window`: raccoon/opossum (1 h after sunset to 1 h before sunrise; dog hunts to midnight in firearm deer seasons). Text only per standing ruling.
- `sunday-land-type`: Sunday legal on private land and designated public land only; state parks, forests and NWRs closed. A `choice` (private/public) could carry it, with public as the stricter default.
- `daily-reference-table` (only if a ruling makes the Dover table binding): one city's daily times with no correction; `meridian` is weekly and banded, so it does not fit as is.

## 11. Verification pass (independent, 2026-12-06)

**What was opened and how.** Every VERIFIED claim in sections 1-4 was re-checked against the source text, with no sampling. In section 5 every date row was re-checked against [GUIDE] pp. 20, 29, 30, 32, 33, 40, and the formula dates were recomputed from [ADMIN] 4.6, 4.9-4.11, 5.4.1, 5.5, 7.5 and § 704. In section 6, every hours and clock claim was re-checked, along with about two thirds of the other claims (county, day-of-week, GIS attribute and closure claims). Method: `pdftotext` (plain, `-layout`, and `-bbox` for word positions on PDF 26) on the saved guide, the admin-code PDF, all 27 saved area maps and the 6 refuge brochures. HTML was stripped to text. The Register API, Delaware Code pages, eCFR API (49 CFR 71, 50 CFR 20, 50 CFR 32.27, point-in-time 2026-12-03, the newest date eCFR offers for titles 49 and 50), eRegulations, DNREC and FWS pages were all fetched live today with curl. Sun times were recomputed with my own NOAA-algorithm script (−0.833°).

**Recomputed derived arithmetic (all agree with the sheet):**
- The Dover table matches NOAA geometric sunrise and sunset. Examples: Jul. 1 5:40/8:32 EDT, Sept. 1 6:31/7:33, Jan. 1 7:21/4:50 EST, Mar. 14 7:15/7:08, Apr. 10 6:33/7:34.
- The Nov. 1, 2026 row is an hour off. Computed EST is 6:30/5:01, but the row prints 7:30/6:01.
- Local sun minus Dover sun over Jul. 2026-Jun. 2027: Fenwick Island −4.0..+0.3 (rise) and −4.1..+0.2 (set); Lewes −2.7..−0.3; Delmar −1.9..+2.4; Newark −0.8..+2.6. Claymont is ±2 min (the sheet's +2.2 depends on the exact point used).
- DST switches fall on Nov. 1, 2026 and Mar. 14, 2027.
- Crow formula: June 26, 2026-Mar. 28, 2027 and from June 25, 2027. The guide's "Jun. 24-27, 2027" starts on a Thursday, which is not a legal crow day.
- Deer: muzzleloader Oct. 9-18 and Jan. 25-31; general Nov. 13-22 and Jan. 16-24; antlerless Oct. 2-4, 23-25, 30-31 and Dec. 12-20; handgun Jan. 2-10; youth Sept. 26-27. Note that § 7.5's "first Saturday and Sunday of November" could also be read as Nov. 1 (a Sunday) + Nov. 7. The guide prints Nov. 7-8.
- Turkey Apr. 10-May 9 and youth Apr. 3-4, 2027. Rabbit, pheasant and quail open Nov. 23.

**DISPUTED claims**

1. **Section 1, "VERIFIED (absence)" hit list.** The sheet says the only hits for "sunrise"/"sunset"/"daylight"/"night" are hours rules in "§§ 703, 709, 713, 722, 786". Source: § 713 (Fire regulations) contains none of those words. Hits the sheet left out:
   - § 707(b): "Whoever violates this section in the daytime, between sunrise and sunset, shall be guilty of a class C environmental violation … between sunset and sunrise … class B environmental misdemeanor". This is a penalty tier, not an hours rule.
   - § 718(a): "a daylight fluorescent orange color".
   - § 792: "in any 1 day or night".
   - [ADMIN] 9.1.2.6: "Illegally hunting at night".

   The conclusion (no definition of sunrise or sunset anywhere) still holds. The hit list is wrong.
2. **Section 3, deer row: quote spliced from two headings.** The sheet quotes p. 24 (PDF 26) as "YOUTH AND NON-AMBULATORY DEER HUNT, SEPTEMBER 26–27 AND NOVEMBER 7–8, 2026 HOURS 1/2 hour before sunrise until 1/2 hour after sunset." On the page (word boxes, `pdftotext -bbox`), the youth heading sits in the middle column (x≈207). A separate right-column heading reads "DEER HUNTING HOURS" (x≈378, y 133-150), followed by "1/2 hour before sunrise until 1/2 hour after sunset." (x≈378, y 174). The hours line is a general deer-hours rule, not part of the youth heading. The row's open/close is still right, and the source supports it more broadly than quoted. The guide does print general deer hours, on p. 24 rather than in the p. 20 table.
3. **Section 3, ducks/migratory row: "subpart K, which holds no hours table".** The saved and live [CFR20] subpart K, § 20.117 "Duck season regulatory alternatives", (f) reads: "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." So federal duck hours are in the file the researcher saved. That settles part of open question 12. The finding was not searched for authorization conditions for other species. The row's hours are unchanged.
4. **Section 4, Sunday bullet: "every season table is headed '(INCLUDING SUNDAYS)' (p. 29, 32, 40)".** The deer season table on p. 20 (PDF 22) is headed only "DEER SEASONS", and the turkey section has no table. The cover points to "pages 29, 40" for Sunday hunting. The Sunday legality claim itself is correct (§ 712(a)(4)-(5)).
5. **Section 6a, dove-field GIS: "all listed tracts present".** [GIS-PTS] has 12 STANDTYPE "Field"/ANIMAL "Dove" points. Their Ted Harvey tracts are only "Buckaloo Tract" and "Logan Lane Tract". There is no "Morris Tract" dove point. The 1:00-6:00 PM rule and the day lists match every map quoted.
6. **Section 3, falconry row: cite "[CFR20] § 20.109(4)".** The text is at § 20.109(b)(4). The full sentence is "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations." The sheet's quote cuts off before "except as otherwise restricted". Hours unchanged.

**Claims that could not be re-opened:** none. Every claim the sheet tagged UNVERIFIED-live was re-opened live today:
- **DNREC Sunday page** (live, WordPress dateModified 2026-06-18): the body text is identical to [ARC-SUNDAY]. It says "Sunday hunting during regular waterfowl, furbearer and gamebird seasons is permitted one-half hour before sunrise until sunset." So the section 4 Sunday-sunset claim and open question 6 are now confirmed live. They are still unreconciled with [GUIDE] and [ADMIN], which carry no Sunday-specific hours.
- **DNREC migratory-birds page** (dateModified 2026-10-02): body identical to [ARC-MIG]. Dove fields "Hunting hours are 1 to 6 p.m."
- **DNREC hunting landing page:** body identical to [ARC-HUNT].
- **DNREC snow-goose CO page:** this one differs from the June archive. The live page (dateModified 2026-09-30) says "Based on results of the 2026 Greater Snow Goose Spring Population Survey, the DNREC Division of Fish and Wildlife has determined that there will not be a conservation order held for 2027". Saved as `dnrec-snow-goose-co-live.html` next to [ARC-CO]. This settles open question 11.

The DNREC wildlife-areas landing page reset the connection, but no VERIFIED claim rests on it. Wayback has a copy from 2026-11-21, which was not used.

**Omissions found (hours rules in official sources that the sheet does not carry):**
1. **Resident Canada goose on state wildlife areas closes at sunset, not 30 min after sunset.** Source: DNREC migratory page (live, 2026-10-02). New Castle: "Resident Canada goose hunting will be available on the C&D Canal Conservation Area, on and around Reedy Island … and on the Eagles Nest Wildlife Area … Hunting hours are half an hour before sunrise to sunset." Kent: "Blackiston, Norman G. Wilder, Little Creek-Davey Crockett Tract, Ted Harvey-Morris and Buckaloo Tracts and Milford Neck-Penuel, Main and Rawley's Island Tracts … Hours are half an hour before sunrise to sunset." This conflicts with the statewide extended hours the sheet models (`earlygoose` SS(30)). It is past for 2026 but recurs each September.
2. **September teal at Prime Hook WA/NWR runs to sunset.** Same page: "Hunting hours are half an hour before sunrise to sunset." The sheet carries the Prime Hook WA map's 3:00 PM close with no season scope.
3. **Snow geese are legal on Sunday, Feb. 7, 2027.** [GUIDE] p. 32 and [EREG-MIG]: "Snow geese, including Ross' geese, may be harvested on Sunday, February 7, 2027 within the regular season framework. No liberal methods … and a daily bag limit of 25 applies." Section 5 and open question 10 treat Feb. 7 as a gap (youth/veteran day only).
4. **[ADMIN] 8.3.1 is the legal hook for permit-area hours:** "The Director may specify the hours of a permit's effectiveness and determine the conditions of its issuance." This covers lottery areas such as Augustine, Cedar Swamp, Little Creek, Woodland Beach, Ted Harvey, Prime Hook and Assawoman. It supports reading the 2:00 PM and 3:00 PM map limits as binding hours (open question 8).
5. **Fox chase and dog training on two areas not before 1:00 PM during turkey season.**
   - `wamap-Blackiston.pdf`: "No fox chasing permitted during any deer firearm season or prior to 1:00 PM during turkey season."
   - Norman G. Wilder maps: "Dog training and field trials permitted year-round except during firearm deer seasons and before 1:00 PM during turkey season."
6. **Raccoon/opossum chase season is closed during the Oct. muzzleloader deer season.** [GUIDE] p. 40: "Chase Only Season: Season closed during the Oct. muzzleloader deer season." This is not in section 4. Also, [ADMIN] 4.12.3's midnight exception names only "raccoon", while the guide applies the special hours to raccoon and opossum.
7. **Private shooting preserves have their own season.** [GUIDE] p. 29: "Season for hunting on private shooting preserves is October 15 – March 31." It is not in section 5. (§ 712(a)(1)-(3) also allows Sunday dog training, fox hunting with dogs and commercial game-preserve hunting outside (a)(4)-(5).)
8. **Refuge access hours.** These are access limits, not shooting hours, but relevant to notes:
   - Prime Hook NWR: "All hunters and assistants must exit the hunting areas by 6:00pm. Hunters are prohibited from being on the refuge (including parking lots) between 9:00 pm & 4:00 am".
   - Both refuges' brochures: "Shooting hours and methods of take may differ from the state."

Not disputed, but worth noting: § 786(d) describes the year-round raccoon zone by Route 380 / U.S. 13 / U.S. 113 and excludes Kent land east of 113 and south of the St. Jones. The guide describes it by "Federal School Lane … south to the St. Jones River" with a Rt. 1 westerly boundary in Dover. The two descriptions are close but not worded alike.

**Edition check per main source (live today vs saved copy):**
- **[GUIDE]:** the eRegulations landing page still links `26DEHD_LR9.pdf` (Last-Modified 2026-11-20). The live PDF is byte-identical to the saved copy (SHA-256 77f46d12…72ff). Current.
- **[EREG-MIG] / [EREG-SUN]:** live "Last Updated: November 20, 2026" / "June 25, 2026". Same as saved.
- **[DELCODE-1] / [DELCODE-6]:** live pages byte-identical to the saved copies. The site prints no currency date.
- **[ADMIN]:** a live Register API call returns the same `htmlBody` text (1,618 lines identical) and the same `pdfId`. Latest amendment is 29 DE Reg. 621 (01/01/26). Current.
- **[MAP-…]:** all 27 saved maps match the live files' Content-Length. 26 of them are headed "Effective July 1, 2026 – June 30, 2027". Eagles Nest is the live file but is still headed "Effective July 1, 2025 – June 30, 2026". It was re-uploaded on 2026-09-02 (Last-Modified and PDF ModDate), not 2026-08-27 as the general note says. So the posted file is current, but its text is last year's (already flagged in 6a and open question 9).
- **[FWS-BH-WF] / [FWS-PH-WF] and the upland/deer brochures:** the live refuge pages (now at fws.gov/locations/…-national-wildlife-refuge/hunting, dated "November 2, 2026" and "October 26, 2026") link the same six PDFs, and each matches the saved Content-Length. Current.
- **[CFR49] / [CFR20] / [CFR32]:** eCFR shows titles 49 and 50 up to date as of 2026-12-03. Re-fetched files are byte-identical to the saved ones. Current.
- **DNREC pages:** see "could not be re-opened" above. The live Sunday, migratory and hunting pages match the archives. The CO page is newer than the archive and was saved as `-live`.

Tally: 84 claims checked, 78 confirmed, 6 disputed (none changes an open or close time), 0 could not be re-opened.

## 12. Live agency pages compared (2026-12-07)

**Result:** the five live DNREC pages agree with the sheet. One open point closes: the Sunday sunset sentence is on the live page, not just the archive copy.

Files: `DE/live/DE01-sunday` … `DE05-wildlife-areas`, fetched 2026-12-07 with a plain request (the server no longer resets automated connections).

- **Sunday page** (dateModified 2026-06-18): "Sunday hunting during regular waterfowl, furbearer and gamebird seasons is permitted one-half hour before sunrise until sunset." and "Sunday deer hunting is permitted during the regular hunting hours of one-half hour before sunrise until one-half hour after sunset." Same words as the August archive copy. Section 4's "UNVERIFIED-live" Sunday bullet is now **VERIFIED live**. It is still agency web text only: neither the guide nor the regulation repeats it. The raccoon and opossum sentence (one hour after sunset to midnight in the listed firearm deer seasons) matches section 4.
- **Migratory birds page** (dateModified 2026-10-02): dove-field hours "1 to 6 p.m." on the listed days and the half-hour-before-sunrise-to-sunset lines match section 6a, as the verifier found.
- **Snow goose conservation order page** (dateModified 2026-09-30): "there will not be a conservation order held for 2027". Matches.
- **Hunting page** (2026-08-21) and **wildlife areas page** (2026-08-27): no hours text beyond the wildlife-area entry rule already in section 6 ("Entry permitted between ½ hour before sunrise and ½ hour after sunset unless lawfully hunting, fishing, or boating").

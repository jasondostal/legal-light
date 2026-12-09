# Florida: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section, and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, county lists read off a boundary description) is marked **derived** and is never VERIFIED on its own. No earlier draft of this file existed when I started, and `shooting-hours-sources/FL/` was empty; everything below was fetched fresh.

## Sources and how they were read

Every file is saved under `shooting-hours-sources/FL/`. PDFs were read with `pdftotext -layout`, one page at a time. The Florida Administrative Code (FAC) chapter files are Word `.doc` files, which I converted with macOS `textutil`.

- **[HB]** FWC, *Florida 2026–2027 Hunting Regulations*. File `FL-hunting-regulations-2026-27.pdf` <- https://www.eregulations.com/assets/docs/resources/FL/26FLHD_LR2.pdf . It has 44 pp., was created 2026-06-23 (InDesign), and the server's Last-Modified is 2026-06-23. The cover reads "Valid from July 1, 2026 – June 30, 2027". It is hosted by the contracted publisher. FWC's own page **[WEB-REGS]** links it as "2026-2027 Florida Hunting Regulations", and PDF p. 6 says the guide is "produced by Kalkomey Enterprises" for "the FWC's Division of Hunting and Game Management". So it counts as the agency guide. **Printed page = PDF page − 2** (checked on PDF 4, 6, 16 and 26). Citations read "p. 14 (PDF 16)".
- **[FAC-1] [FAC-4] [FAC-9] [FAC-12] [FAC-13] [FAC-15] [FAC-16] [FAC-17] [FAC-24]**: whole-chapter files of FAC Title 68A from the official Florida Administrative Code site. Files are `FAC-68A-<n>.doc`, each from `https://www.flrules.org/gateway/readFile.asp?sid=0&tid=0&cno=68A-<n>&caid=<id>&type=4&file=68A-<n>.doc`. The caid values are 68A-1 1725162; 68A-4 1732049; 68A-9 1732146; 68A-12 1725453; 68A-13 1725550; 68A-15 1732243; 68A-16 1329499; 68A-17 1732340; 68A-24 1725647.
  - The chapter index pages are saved as `flrules-chapterhome-68A-<n>.html` <- `https://www.flrules.org/gateway/ChapterHome.asp?Chapter=68A-<n>`. They list each rule's effective date, e.g. 68A-12.002 "7/1/2026", 68A-13.003 "7/10/2025", 68A-13.004 "7/1/2026", 68A-15.061/.062/.065 "7/1/2026", 68A-15.063 "4/30/2026", 68A-15.064 "7/31/2026", 68A-24.002 "7/1/2026" and 68A-4.002 "7/1/2026".
  - **How I know these are the edition in force:** each rule's history line in the `.doc` ends with the same latest amendment that the index page shows. Examples: 68A-12.002 "…9-16-25, 7-1-26"; 68A-4.001 "…7-1-26, 7-31-26". 68A-15 also contains the three WMAs that are new for 2026-27 (Catlett, Lochloosa Slough, Creek Ranch).
- **[WEB-REGS]** FWC Hunting Regulations landing page, `fwc-hunting-regulations.html` <- https://myfwc.com/hunting/regulations/ .
- **[WEB-GI]** `fwc-regs-general-information.html` <- https://myfwc.com/hunting/regulations/general-information/ .
- **[WEB-BIRDS]** `fwc-regs-birds.html` <- https://myfwc.com/hunting/regulations/birds/ .
- **[WEB-FALC]** `fwc-regs-falconry.html` <- https://myfwc.com/hunting/regulations/falconry/ .
- **[WEB-CHG]** "Hunting Rule Changes" page (2026-27 changes), `fwc-regs-proposed-rules.html` <- https://myfwc.com/hunting/regulations/proposed-rules/ .
- Also saved but only skimmed: `fwc-regs-taking-game.html`, `-message`, `-military-nwr`, `fwc-hunting-season-dates.html` (<- https://myfwc.com/hunting/season-dates/, headed "2026-2027 Florida Resident Game and Furbearer Hunting Season Dates and Bag Limits"), and `fwc-hunting-wma-brochures.html` (<- https://myfwc.com/hunting/wma-brochures/).
- **[WEB-BEAR]** `fwc-hunting-bear.html` <- https://myfwc.com/hunting/bear/ .
- **[BEAR]** *2026 Guide to Bear Hunting in Florida*, `FWC-2026-bear-hunt-guide.pdf` <- https://myfwc.com/media/dmfbres3/2026-bear-hunt-guide.pdf (18 pp.; PDF title as quoted; created 2026-09-21).
- **[FS1.02] [FS1.025]** Florida Statutes (2026) ss. 1.02 and 1.025, `FS-1.02.html` and `FS-1.025.html` <- http://www.leg.state.fl.us/statutes/index.cfm?App_mode=Display_Statute&URL=0000-0099/0001/Sections/0001.02.html (and `…0001.025.html`). The chapter index is `FS-ch1.html`. Each page is headed "The 2026 Florida Statutes".
- **[USC260a]** 15 U.S.C. 260a, **2023 edition** on govinfo, `USC-2023-15-260a.htm` <- https://www.govinfo.gov/content/pkg/USCODE-2023-title15/html/USCODE-2023-title15-chap6-subchapIX-sec260a.htm . The 2026 currency of this text is not confirmed: the House OLRC page for it returned "Page Not Found".
- **[CFR49]** 49 CFR part 71, eCFR API point-in-time 2026-12-01, `eCFR-49-71.xml` <- https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71 .
- **[CFR32]** 50 CFR 32.28 (Florida refuges), eCFR 2026-12-01, `eCFR-50-32.28.xml` <- …/title-50.xml?part=32&section=32.28 . Its source note reads "[84 FR 47675, Sept. 10, 2019, as amended at … 88 FR 74063, Oct. 30, 2023]".
- **[CFR20]** 50 CFR 20.133, eCFR 2026-12-01, `eCFR-50-20.133.xml` <- …/title-50.xml?part=20&section=20.133 ("[91 FR 55815, Aug. 31, 2026]").
- **[GIS-WMA]** FWC Open Data layer `Wildlife_Management_Areas_Florida/MapServer/1`. The metadata is saved as `gis-fwc-wma-layer1-meta.json` and a full attribute query (284 features) as `gis-fwc-wma-layer1-attributes.json`. Base URL: https://gis.myfwc.com/mapping/rest/services/Open_Data/Wildlife_Management_Areas_Florida/MapServer/1 .
- **[GIS-FWS]** USFWS `FWSInterest_Simplified_Authoritative/FeatureServer/0`, with the query result saved as `gis-usfws-fl-refuges-query.json` <- https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0/query .

**Legal hierarchy, VERIFIED.** [HB] p. 6 (PDF 8), "Introduction": "This publication is provided as a guide to Florida hunting laws and regulations; however, the Wildlife Code of the State of Florida is the final authority on hunting laws. The Florida Wildlife Code, Division Number 68A of the Florida Administrative Code, can be obtained at www.flrules.org. The FWC … assumes no liability for substantive or typographical differences between this publication and the Florida Administrative Code."

No official site refused an automated fetch. Nothing needs a hand download.

---

## 1. How Florida turns the sun into legal time

**Short answer: the rules use plain offsets from "sunrise" and "sunset". There is no table, no reference city, no zone correction and no twilight. Model: `method: 'local'`, i.e. the sun at the hunter's spot. Confidence: high that no table exists. That "sunrise" means the sun at the spot is an inference, though a strong one.**

- **VERIFIED: the general hours rule.** [FAC-12] 68A-12.002(2): "Game and crows may be taken only during the daytime between one-half hour before sunrise and one-half hour after sunset in the open season established by the Commission, provided that the hours in which the taking of gobblers or bearded turkeys is permitted during the spring season shall be from one-half hour before sunrise until sunset and that the hours in which the taking of migratory game birds is permitted shall be as specified in Rules 68A-13.003 and 68A-13.008, F.A.C."
- **VERIFIED: the code defines "daylight hours".** [FAC-1] 68A-1.004(26): "Daylight hours – The time of day from one-half hour before sunrise until one-half hour after sunset." The furbearer rules hang on this term (section 3).
- **VERIFIED: a statewide night-gun ban.** [FAC-4] 68A-4.002(1): "the take of wildlife or freshwater fish with a gun between one-half hour after sunset and one-half hour before sunrise is prohibited", except where a rule or permit authorizes it.
- **VERIFIED (absence): no definition of sunrise or sunset**, and no table, reference city or correction.
  - I searched [FAC-1], [FAC-4], [FAC-9], [FAC-12], [FAC-13], [FAC-15], [FAC-17] and [FAC-24] for "sunrise" and "sunset". Every hit is an offset rule.
  - In [HB], "sunrise" occurs only on PDF pp. 16, 26, 28, 31, 35 and 38, all in hours or access sentences. No page holds a sunrise/sunset table. **DISPUTED: see 11.6**
  - [HB] p. 2 (PDF 4) instead sends hunters to the agency app: "The FWC also has a Fish|Hunt FL mobile app that lets you … get sunrise/sunset times".
- **VERIFIED: the guide repeats the rule and does not conflict with it on the sun model.** [HB] p. 14 (PDF 16), "Shooting hours for resident game birds, crows and game mammals": "One-half hour before sunrise to one-half hour after sunset except when hunting wild turkeys during spring turkey season." [WEB-GI] says the same, adding "…or hunting migratory game birds."
- **UNVERIFIED (inference): sunrise and sunset at the hunter's location.** No Florida text says "at your location". With no table and no reference city, local sun is the only workable reading (same position as KY, IN and SD). The FWC app pointer supports it.

## 2. Time zones

- **VERIFIED: the legal Eastern/Central boundary.** [CFR49] §71.5(f) "Florida": "From the southwest corner of the State of Georgia to the midpoint of the Apalachicola River on the downstream side of Jim Woodruff Dam; thence southerly along the middle of the main channel of the Apalachicola River to its intersection with the Jackson River; thence westerly along the center of the Jackson River to its intersection with the Intracoastal Waterway; thence westerly along the center of the Intracoastal Waterway to the west line of Gulf County; thence southerly along the west line of Gulf County to the Gulf of Mexico." §71.5(h): "All municipalities located upon the zone boundary line described in this section are in the central standard time zone."
- **Derived, UNVERIFIED: Central-time counties.** The CFR names lines, not counties. Reading the line against county geography (my own, not from a source):
  - Central counties: Escambia, Santa Rosa, Okaloosa, Walton, Holmes, Washington, Bay, Jackson, Calhoun, plus the part of **Gulf** north of the Intracoastal Waterway and Jackson River.
  - **Gulf County is split**: its southern part (south of the ICW, e.g. Port St. Joe and Cape San Blas) is Eastern.
  - Gadsden, Liberty and Franklin (east of the river) and the rest of the state are Eastern.
  - Whether any sliver of **Franklin** County lies west of the Apalachicola and north of the Jackson River (and so in Central) is not checked. No official time-zone polygon was searched for.
- **VERIFIED: Florida keeps daylight saving time.**
  - [FS1.025]: "If the United States Congress amends 15 U.S.C. s. 260a to authorize states to observe daylight saving time year-round, it is the intent of the Legislature that daylight saving time shall be the year-round standard time of the entire state". So permanent DST is contingent on Congress, and Florida did not exempt itself.
  - [USC260a] (2023 edition): "During the period commencing at 2 o'clock antemeridian on the second Sunday of March … and ending at 2 o'clock antemeridian on the first Sunday of November … the standard time of each zone … shall be advanced one hour".
  - Derived: DST ends 2026-11-01 and starts 2027-03-14. That the federal text is unchanged in 2026 is **UNVERIFIED** (see the source note).
- **VERIFIED: the state legal-time statute.** [FS1.02]: "it shall be understood and intended that the said time shall be the United States standard time of the zone within which the act is to be performed". So a fixed clock time in a rule (1 p.m., noon) is read on the local zone's clock, advanced during DST under [USC260a].
- **VERIFIED: two WMA rules name their clock explicitly.** Both are Central and both concern quail:
  - [FAC-15] 68A-15.063(1)(d)7. (Apalachee WMA): "During quail season, taking quail after 3:00 p.m. Central Standard Time is prohibited."
  - 68A-15.063(5)(d)4. (Blackwater–Hutton Unit): "Taking quail after 3:00 p.m. (Central Standard Time) is prohibited."
  - 68A-15.063(4)(d) (Blackwater field-trial area): "after 3:00 p.m. (Central Time)".
  - Derived: all three quail seasons fall between Nov. 1 and Mar. 14, i.e. on standard time, so "CST" never collides with DST in 2026-27.
- **VERIFIED: the 1 p.m. and noon WMA and refuge closes name no zone** (section 6). Eglin AFB WMA is the only one in Central-clock counties: "Eglin AFB: 250,000 acres in Santa Rosa, Okaloosa, and Walton counties", [HB] p. 28 (PDF 30). The others are on Eastern time (counties in section 6).

## 3. Per-game shooting hours (statewide)

Statewide = private land and general open land. WMAs can differ (section 6). [HB] p. 18 (PDF 20) and p. 24 (PDF 26) both say "Seasons, dates and bag limits do not apply to wildlife management areas". **DISPUTED: see 11.5**

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, light geese, coots (regular, youth, veterans days) | 30 min before sunrise | sunset | **VERIFIED** [FAC-13] 68A-13.003(1)(d): "Shooting hours: One-half hour before sunrise until sunset." [HB] p. 24 (PDF 26): "Shooting hours: One-half hour before sunrise until sunset, unless otherwise noted". |
| September teal and wood duck (Sept. 19-23, 2026) | **30 min before sunrise** (not sunrise) | sunset | **VERIFIED** 68A-13.003(3)(b): "Shooting hours: One-half hour before sunrise until sunset." |
| Canada goose (all three phases) | 30 min before sunrise | sunset | **VERIFIED** 68A-13.003(4)(b), same words. |
| Light goose conservation order | **none in Florida** | | **VERIFIED absence**: 68A-13.003 sets no conservation order. The [HB] p. 24 season table lists only the regular light-goose segments. "Conservation Order" appears in [HB] only in the federal electronic-call boilerplate (p. 25, PDF 27). |
| Mourning and white-winged dove | 30 min before sunrise | sunset | **VERIFIED** [FAC-13] 68A-13.008(1)(b). **No noon or late opener**: no "noon" or clock time appears anywhere in 68A-13 or 68A-12 except unrelated equipment times (searched). WMA default is the same ([FAC-15] 68A-15.004(4)(k)). |
| Rails, common gallinule, woodcock, snipe | 30 min before sunrise | sunset | **VERIFIED** 68A-13.008(2)(b), (3)(b), (4)(b). |
| Crow | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [FAC-12] 68A-12.002(2) ("Game and crows … one-half hour after sunset"). 68A-13.008(5) gives seasons only. [HB] p. 24 footnote: "Shooting hours is one-half hour before sunrise until one-half hour after sunset. No hunting license or permit is required." Federal [CFR20] §20.133 leaves hours to the state. **Unlike most states, crow is not sunset-closed.** |
| Falconry, waterfowl and other migratory birds | 30 min before sunrise | sunset | **VERIFIED** 68A-13.003(5)(a) and 68A-13.008(6)(a), e.g. "Migratory game birds other than ducks and coots may be taken from one-half hour before sunrise to sunset by the use of a falcon". |
| Falconry, resident game (quail Oct. 1-Mar. 31, squirrel, rabbit) | 30 min before sunrise | 30 min after sunset | **VERIFIED by structure**: the falconry rule [FAC-9] 68A-9.005 contains no "sunrise"/"sunset" (searched all of 68A-9), so 68A-12.002(2) governs. Seasons: [WEB-FALC]. |
| Deer (archery, crossbow, muzzleloading gun, general gun, youth weekend) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 68A-12.002(2) (deer are game; quoted section 1). [HB] p. 14 (PDF 16). |
| Black bear (permit hunt) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [FAC-12] 68A-12.012(3)(d): "The general methods and prohibitions for take of bear are as provided in Rule 68A-12.002". [BEAR] PDF p. 8: "What are the shooting hours? The same as for most game mammals – a half-hour before sunrise until a half-hour after sunset." |
| Elk, other big game | no season | | **UNVERIFIED absence**: no elk season appears in 68A-13.004 or [HB] pp. 18-19 (PDF 20-21). I did not search further. |
| Wild turkey, **fall** (incl. archery, crossbow, muzzleloader portions) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** 68A-12.002(2) (the sunset close is limited to "the spring season"). |
| Wild turkey, **spring** and youth turkey hunt | 30 min before sunrise | **sunset** | **VERIFIED** 68A-12.002(2) (quoted section 1). [HB] p. 14: "Shooting hours during spring turkey season on private lands and most WMAs are one-half hour before sunrise to sunset. On some WMAs, spring turkey shooting hours are one-half hour before sunrise to 1 p.m." The youth hunt is part of the "spring season" under 68A-13.004(3)(c)2.b.; that it takes the sunset close is **UNVERIFIED** (plain reading, open question 4). |
| Quail, gray squirrel, rabbit | 30 min before sunrise | 30 min after sunset | **VERIFIED** 68A-12.002(2) (game). |
| Wild hog, private land | **any hour** | | **VERIFIED** [HB] p. 14 (PDF 16): "On private property with landowner permission, wild hogs may be hunted year-round day or night without restriction". [FAC-4] 68A-4.002(2): "On privately owned lands, the landowner or designee may take wild hog, coyote, armadillo, black and brown rats, house mouse, and nutria with a gun and light during non-daylight hours." On WMAs: 30/30 ([FAC-15] 68A-15.004(4)(i)1.). |
| Bobcat, otter (Dec. 1-Mar. 1; bobcat also Mar. 2-31 non-commercial) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [FAC-24] 68A-24.002(2)(c) "guns (during daylight hours only)" + 68A-1.004(26). [HB] p. 26 (PDF 28): "Shooting hours for bobcats, otters, skunks and beavers is one half-hour before sunrise until one half-hour after sunset." Bobcat by gun is closed on WMAs Mar. 2-31 ([FAC-15] 68A-15.004(4)(g)). |
| Skunk, beaver (year-round) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 68A-24.002(2)(a) "(during daylight hours only…)". |
| Raccoon, opossum (year-round) | day: 30/30; **night allowed** | | **VERIFIED** 68A-24.002(2)(b): "During nighttime hours, raccoon or opossum may be taken with a gun only by the aid of a light and dogs, with .22 rimfire firearms other than .22 magnum, or with a single-shot, .410-gauge … shotgun using shot no larger than No. 6." **Guide differs**: [HB] p. 26 says night raccoon/opossum hunting "is allowed, but only .22-caliber rimfire … or single-shot .410-gauge shotguns" and does **not** mention the dogs requirement (open question 6). |
| Coyote (year-round) | **conflict**: rule = 30/30 by gun except landowner/designee at night on private land; guide = day and night | | **VERIFIED both.** 68A-24.002(2)(a): "Raccoon, coyote, opossum, skunk, and beaver may be taken throughout the year by the use of guns (during daylight hours only, except as provided in paragraph (2)(b) below and Rule 68A-4.002, F.A.C.)". 68A-4.002(2) is quoted in the wild-hog row. [HB] p. 26: "Raccoons, opossums and coyotes may be taken by gun during daytime and nighttime hours." The stricter (rule) reading is recommended (open question 5). |
| Fox | no take | | **VERIFIED** 68A-24.002(2)(c): "No person shall kill or possess fox unless authorized by permit". Chase with dogs any hour. |
| Armadillo, non-protected birds, nutria, rats | 30/30 with a gun (statewide night-gun ban), except landowner/designee at night on private land | | **VERIFIED** [FAC-4] 68A-4.001(9) "may be taken throughout the year, without restrictions" "Unless otherwise specifically provided"; 68A-4.002(1)-(2). |
| Thermal / night-vision at night | prohibited off WMAs unless a rule or permit authorizes night take | | **VERIFIED** 68A-4.002(3). [WEB-CHG] (68A-15.004) adds a 2026-27 ban "on WMAs at night (from 30 minutes after sunset through 30 minutes before sunrise)". |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): no noon or late opener** for dove, waterfowl, deer or turkey, and no statewide Sunday or weekday closure for any species. I searched [FAC-12] and [FAC-13] for "noon", "p.m." and "Sunday". Every "Sunday" hit is a season-date formula, apart from the waterfowl weekday rules below. **DISPUTED: see 11.3**
- **VERIFIED: waterfowl weekday rule in Leon County and on Lake Miccosukee.**
  - [FAC-13] 68A-13.003(1)(b): "In Leon County (except below or within the ordinary high water line for Lake Talquin and the Ochlockonee River) and below the ordinary high water line for Lake Miccosukee in Jefferson County, waterfowl hunting is permitted only on Wednesdays, Saturdays and Sundays during the open season. In addition … on Thanksgiving and the day after; December 24, 25, 26 and 31; January 1 and 2; Martin Luther King, Jr. Day …; and the first, last, and next-to-the-last days of the open season".
  - [HB] p. 24 (PDF 26) spells out 2026-27: "Wednesdays, Saturdays and Sundays during the Regular Duck Season (Nov. 21–29 and Dec. 12–Jan. 31) and on Nov. 26–27, Dec. 24–25 and 31, and Jan. 1 and 18."
  - Derived: the guide's shorter list matches the rule for 2026-27. The rule's other extra days (Dec. 26, Jan. 2, Nov. 21/28/29, Dec. 12, Jan. 30/31) are all Saturdays or Sundays.
  - The scope is part-county (water bodies excluded or included), and whether it reaches the Canada-goose third phase on weekdays is open question 7.
- **VERIFIED: waterfowl weekday rule in Hernando County Gulf waters.** 68A-13.003(1)(c): "Waterfowl hunting is permitted only on Wednesdays, Saturdays and Sundays during the open season in the State waters of the Gulf of America in Hernando County north of Raccoon Point … and east of Saddle Key as designated by posted signs."
- **VERIFIED: crow summer phase is weekends only.** 68A-13.008(5)(b): "On Saturdays and Sundays only starting the second Saturday in August through 78 days thereafter". [HB] p. 24: "Aug. 8–Oct. 25 (Sat. & Sun. only)".
- **VERIFIED: the spring-turkey close is set by season, not by date or land.** The sunset close applies statewide to the whole spring season, including private land. Only specific WMAs and refuges close at 1 p.m. (section 6). There is no mid-season switch.
- **VERIFIED: spring turkey season dates differ north and south of State Road 70** ([FAC-13] 68A-13.004(3)(c)2.a.-b.; dates in section 5). The hours do not differ. SR 70 cuts across counties.
- **VERIFIED: deer zones A-D cut counties** ([FAC-13] 68A-13.0001(2), e.g. "Gadsden (west of US Highway 27)" in Zone D, "Leon (west of US Highway 27, west of State Road 61, and west of US Highway 319)"). This affects season windows only; the hours are the same in every zone.
- **VERIFIED: new trapping rules take effect Dec. 31, 2026** ([HB] p. 4 (PDF 6): "New trapping rule changes take effect Dec. 31, 2026"; [WEB-CHG]: "the delayed effective date of 12-31-2026 for Rule 68A-32.002"). These are trap rules, not gun hours. The 68A-32 text was not opened (UNVERIFIED that it touches hours).

## 5. 2026-27 season dates

Dates are **VERIFIED** from [HB] pp. 18-19 (PDF 20-21) and p. 24 (PDF 26). "✓" means I also checked the date against the FAC formula (derived).

| Season | Dates | Source / check |
|---|---|---|
| Crow | Aug. 8-Oct. 25, 2026 (Sat/Sun only); Nov. 11, 2026-Feb. 18, 2027 | ✓ 68A-13.008(5) |
| September teal and wood duck | Sept. 19-23, 2026 | ✓ 68A-13.003(3)(a): last Sunday in Sept. = Sept. 27, minus 8 days |
| Canada goose | Sept. 5-27; Nov. 21-29, 2026; Dec. 1, 2026-Jan. 30, 2027 | ✓ 68A-13.003(4)(a) |
| Ducks, mergansers, light geese, coots | Nov. 21-29, 2026 and Dec. 12, 2026-Jan. 31, 2027 | ✓ 68A-13.003(1)(a): Sat before Thanksgiving to the following Sun; 50 days before the last Sun in Jan. |
| Youth waterfowl days | Nov. 14, 2026 and Feb. 13, 2027 | ✓ 68A-13.003(1)(a)3. |
| Veterans and military waterfowl days | Feb. 6-7, 2027 | ✓ 68A-13.003(1)(a)4. |
| Dove | Sept. 26-Oct. 18; Nov. 14-Dec. 6, 2026; Dec. 19, 2026-Jan. 31, 2027 | ✓ 68A-13.008(1)(a) |
| Rails, common gallinule | Sept. 1-Nov. 9, 2026 | 68A-13.008(2)(a) |
| Woodcock | Dec. 18, 2026-Jan. 31, 2027 | 68A-13.008(3)(a) |
| Snipe | Nov. 1, 2026-Feb. 15, 2027 | 68A-13.008(4)(a) |
| Deer, Zone A | archery Aug. 1-30; crossbow Aug. 1-Sept. 4; muzzleloader Sept. 5-18; youth Sept. 12-13; general gun Sept. 19-Oct. 18 and Nov. 21, 2026-Jan. 3, 2027 | ✓ 68A-13.004(3)(a)1. |
| Deer, Zone B | archery Oct. 17-Nov. 15; crossbow Oct. 17-Nov. 20; muzzleloader Nov. 21-Dec. 4; youth Nov. 28-29; general gun Dec. 5, 2026-Feb. 21, 2027 | ✓ (3)(a)2. |
| Deer, Zone C | archery Sept. 19-Oct. 18; crossbow Sept. 19-Oct. 23; muzzleloader Oct. 24-Nov. 6; youth Oct. 31-Nov. 1; general gun Nov. 7, 2026-Jan. 24, 2027 | ✓ (3)(a)3. |
| Deer, Zone D | archery Oct. 24-Nov. 25; crossbow Oct. 24-Nov. 25 and Nov. 30-Dec. 4; general gun Nov. 26-29 and Dec. 12, 2026-Feb. 21, 2027; youth Dec. 5-6; muzzleloader Dec. 5-11 and Feb. 22-28, 2027 | ✓ (3)(a)4. |
| Fall turkey (general) | Zone A Oct. 5-18 and Nov. 21-Jan. 3; Zone B Dec. 5-Jan. 31; Zone C Nov. 7-Jan. 3; Zone D Nov. 26-29 and Dec. 12-Jan. 17 | ✓ Zone A = the last 58 days of 74 antlered days (68A-13.004(3)(c)1.) |
| **Spring turkey 2027, north of SR 70** | youth Mar. 12-15; season **Mar. 20-Apr. 25, 2027** | ✓ third Sat in March + 36 days; youth the day before the second Sat in March + 3. **Published**: [HB] p. 19 (PDF 21) prints these 2027 dates. |
| **Spring turkey 2027, south of SR 70** | youth Feb. 26-Mar. 1; season **Mar. 6-Apr. 11, 2027** | ✓ first Sat in March + 36 days |
| Quail | Nov. 14, 2026-Mar. 7, 2027 (falconry Oct. 1-Mar. 31) | ✓ 68A-13.004(3)(d) |
| Gray squirrel, rabbit, raccoon, opossum, skunk, beaver, coyote, wild hog | year-round | 68A-13.004(3)(e)-(f); 68A-24.002(2)(a) |
| Bobcat / otter | Dec. 1, 2026-Mar. 31, 2027 / Dec. 1, 2026-Mar. 1, 2027 | 68A-24.002(2)(c); [HB] p. 19 |
| Black bear (permit) | **Dec. 5-27, 2026** | **VERIFIED** [WEB-BEAR] "2026 Statewide Bear Hunt Season Dates December 5-27"; [BEAR] PDF p. 2 "will run Dec. 5-27". Dates are set annually under 68A-12.012(3)(c). |

DST falls inside two seasons. The south-of-SR 70 spring turkey season (Mar. 6-Apr. 11) crosses the Mar. 14, 2027 change. The Zone A deer and turkey reopening and many winter seasons start after the Nov. 1, 2026 change (derived). **DISPUTED: see 11.2**

## 6. Land with its own hours or closures

### 6a. State land with different daily hours (the drawn-land set)

Legal text: [FAC-15] (WMAs). The default WMA hours are the statewide ones (68A-15.004(4)(i)1., (4)(k)). Every row below is **VERIFIED** from the cited rule. Counties come from the [HB] area list. Clocks are derived from those counties (section 2).

| Area | FAC cite | Different hours (quote) | Counties ([HB] page) | Clock |
|---|---|---|---|---|
| Green Swamp WMA – West Unit | 68A-15.061(2)(b) | "Turkey may be taken only during the special-opportunity turkey hunts and only from one-half hour before sunrise until 1 p.m." | "Pasco County" (p. 35, PDF 37) | ET |
| Avon Park Air Force Range WMA | 68A-15.061(12)(b); (12)(d)14. | spring turkey "from one-half hour before sunrise until 1 p.m. or as specified by the Installation Commander"; hog-dog hours "specified by the Installation Commander" | Polk, Highlands (p. 34, PDF 36) | ET |
| Big Bend WMA – Hickory Mound Unit (Impoundment only) | 68A-15.062(8)(d)1. | "Waterfowl and coot shooting hours for the Hickory Mound Impoundment: From the beginning of shooting hours … until 12:00 noon." Impoundment open Mon/Wed/Sat (+ first day of each phase), (8)(a)5.-6. | Taylor (p. 30, PDF 32) | ET |
| Nutrien – White Springs WMA | 68A-15.062(11)(b) | "Waterfowl and coots may be hunted from the beginning of shooting hours … until 12:00 noon." Wed and Sat only, (11)(a)1. | Hamilton (p. 31, PDF 33) | ET |
| Flying Eagle WMA | 68A-15.062(22)(d)7. | "During the September duck season, shooting hours are from one-half hour before sunrise until noon each day." | Citrus (p. 30, PDF 32) | ET |
| Devil's Hammock WMA | 68A-15.062(25)(d)7. | "Shooting hours during the youth turkey hunt and spring turkey season shall be from one-half hour before sunrise until 1 p.m." | Levy (p. 30, PDF 32) | ET |
| Apalachee WMA | 68A-15.063(1)(d)7. | quail: "taking quail after 3:00 p.m. Central Standard Time is prohibited" | Jackson (p. 28, PDF 30) | CT (named) |
| Blackwater WMA, field-trial area | 68A-15.063(4)(d) | "Taking quail after 3:00 p.m. (Central Time) is prohibited during the quail season on the field trial area." | Santa Rosa, Okaloosa (p. 28) | CT (named) |
| Blackwater WMA – Hutton Unit | 68A-15.063(5)(d)4. | "Taking quail after 3:00 p.m. (Central Standard Time) is prohibited." | Santa Rosa (p. 28) | CT (named) |
| Eglin AFB WMA | 68A-15.063(15)(b) | "During spring turkey season, gobblers or bearded turkeys may only be taken from 1/2 hour before sunrise until 1 p.m." | Santa Rosa, Okaloosa, Walton (p. 28) | **CT** |
| Fisheating Creek WMA (east of US 27 only) | 68A-15.064(7)(b) | "East of US Highway 27, gobblers or bearded turkeys may only be taken during the special-opportunity spring turkey season from one-half hour before sunrise until 1:00 p.m." | Glades (p. 36, PDF 38) | ET |
| Guana River WMA | 68A-15.065(13)(b) | "Legal shooting hours for duck, light goose and coot: From the beginning of legal shooting hours … until noon." | St. Johns (p. 32, PDF 34) | ET |
| Lake George WMA – Dexter/Mary Farms Unit | 68A-15.065(17)(b)1. | "Turkey may be taken only during special-opportunity spring turkey hunts and only from one-half hour before sunrise until 1 pm." | Volusia (p. 33, PDF 35) | ET |

- **How the list was built (VERIFIED absence beyond it).** I scripted a pass over every sentence of [FAC-15] and [FAC-17] (wildlife and environmental areas) matching "shooting hours", "hunting hours", "noon", "p.m.", "until sunset", "before sunrise to/until" and "at night". I then dropped access, vehicle, camping and equipment times.
- **Clauses that restate the statewide hours** (not drawn): Hilochee, Andrews, Lake Panasoffkee and a WEA (68A-17.005) say turkey runs "until sunset". Dinner Island Ranch states dove to sunset. Hatchineha Unit states 30/30. Holey Land, Everglades & Francis S. Taylor, Rotenberger and the Southern Glades WEA state 30/30 "Beginning the day after small game season ends through the second Sunday in April".
- **Night hog-dog hunts** on several WMAs (Camp Blanding night only; Mallory Swamp, Steinhatchee Springs, Blackwater, Aucilla, Escambia River, Choctawhatchee River, Box-R, Beaverdam Creek, Apalachicola–Bradwell, Richloam) are night windows and are described, not modelled (standing ruling).
- **The other big Florida pattern is access, not hours.** Many WMAs allow access only from 1.5 h before sunrise to 1.5 h after sunset, or open only on named weekdays. Examples: Hickory Mound Impoundment Mon/Wed/Sat; Nutrien Wed/Sat; Guana River archery and gun hunts Fri-Sun ([FAC-15] 68A-15.065(13)(a)1., 3.); Apalachee Zone A quail with "Mondays, Wednesdays and Fridays closed" (68A-15.063(1)(a)8.); Joe Budd entry blackout from 30 min before to 1 h after sunrise during archery (68A-15.063(7)). Hunting on most WMAs is by season window and quota permit. These are closures and access rules, not different daily hours, so they are not tabled here. Area-by-area dates live in the WMA brochures ([WEB-GI]: check "the specific WMA brochure for the area you want to hunt to verify shooting hours, season dates and other rules").

### 6b. National wildlife refuges with their own hours ([CFR32] 50 CFR 32.28; Florida adopts these, [FAC-13] 68A-13.006)

All **VERIFIED** quotes. Counties and clocks are **UNVERIFIED** (from general knowledge only; all believed Eastern).
- **Merritt Island NWR**, 32.28(k)(1)(v): "We allow hunting of waterfowl on refuge-established hunt days from 1/2 hour before legal sunrise until 12 p.m. (noon)."
- **Ten Thousand Islands NWR**, 32.28(p)(1)(ii) and (iv): waterfowl only "on Wednesdays, Saturdays, Sundays, and Federal holidays", "from 1/2 hour before legal sunrise until 12 p.m. (noon)"; every day during the early wood duck/teal season ((p)(1)(i)).
- **Lake Woodruff NWR**, 32.28(i)(3)(ix): "Shooting hours for spring turkey begin 1/2 hour before legal sunrise and end at 1 p.m." **DISPUTED: see 11.1**
- **St. Marks NWR**, 32.28(n)(3)(ix): turkey "We prohibit hunting after 1 p.m."
- **Florida Panther NWR** (turkey quota hunt only), 32.28(f)(3)(vii): "We allow hunting from 1/2 hour before legal sunrise until 1 p.m."
- **St. Vincent NWR**, 32.28(o)(3)(iv): "Hunt hours are 1/2 hour before legal sunrise until 3 p.m. for the sambar deer hunt."
- **Lower Suwannee NWR**, 32.28(j)(2)(iii): "We allow night hunting for raccoon and opossum from legal sunset until legal sunrise as governed by State regulations." This is a night window, so text only.
- **Chassahowitzka NWR** (Citrus portion): waterfowl "on Wednesdays, Saturdays, and Sundays", 32.28(c)(1)(i)(B). This is a weekday closure with no hours change. **DISPUTED: see 11.4**
- Arthur R. Marshall Loxahatchee: I found no shooting-hours override (searched "sunrise", "noon", "p.m." in 32.28(a)); there are boat-movement times only.
- Refuge hunt brochures, which can add hours ("Hunters may only hunt during designated days and times", 32.28(j)(2)(ii)), were not opened (UNVERIFIED).

### 6c. GIS

- **VERIFIED, FWC WMA boundaries.** https://gis.myfwc.com/mapping/rest/services/Open_Data/Wildlife_Management_Areas_Florida/MapServer/1 .
  - Polygon MapServer layer; displayField `NAME`; maxRecordCount 2000; 284 features.
  - Fields include `NAME`, `NAME_SHORT`, `TYPE_SHORT` (WMA/WEA/PUA/PSGHA/AFB/AFR…), `UNIT`, `FWC_REGION`, `YR_LAST_UP`, `MTH_LST_UP` and `last_edited_date` (latest value 1796416764000, i.e. 2026-12-04).
  - **The name field is `NAME`, plus `UNIT` for sub-units.** Present by name: Green Swamp West Unit (as three Zone A/B/C pieces), Avon Park Air Force Range, Big Bend (`UNIT` "Hickory Mound Unit"), "Nutrien - White Springs", Flying Eagle, "Devils Hammock", Apalachee, "Blackwater River" (with `UNIT` "Hutton Unit"), "Eglin Air Force Base", Fisheating Creek, Guana River, and Lake George (`UNIT` "Dexter/Mary Farms Unit").
  - **Not in the layer**: the Hickory Mound **Impoundment**, Fisheating Creek **east of US 27**, and the Blackwater **field-trial area** (no sub-polygons). Two of the new 2026-27 WMAs, Catlett and Lochloosa Slough, are also missing (Creek Ranch is present). The service description warns the layer is "intended as a general reference map only".
- **VERIFIED, USFWS refuges.** [GIS-FWS] `ORGNAME` returns "MERRITT ISLAND NATIONAL WILDLIFE REFUGE", "TEN THOUSAND ISLANDS …", "LAKE WOODRUFF …", "ST. MARKS …", "FLORIDA PANTHER …" and "ST. VINCENT …".
- Not checked: FWC zone layers (deer zones, the SR 70 turkey line) and any official Florida time-zone polygon.

## 7. Validity and publication timing

- **VERIFIED: the regulation year runs July 1 to June 30.** [HB] cover: "Valid from July 1, 2026 – June 30, 2027". [HB] p. 6 (PDF 8): "This publication is valid from July 1, 2026 through June 30, 2027." Most 2026-27 FAC amendments are effective 7-1-26 (history lines, section "Sources").
- **VERIFIED: seasons are set by formula in the FAC**, so dates roll forward without an annual amendment. Every 2026-27 date I checked in section 5 matched its formula. Bear dates are the exception: they are set yearly by notice at MyFWC.com/Bear ([FAC-12] 68A-12.012(3)(c)).
- **VERIFIED: the 2026-27 handbook already prints spring 2027 turkey**, so the whole window to June 30, 2027 is covered.
- **VERIFIED: rule changes arrive mid-year.** 68A-15.063 is effective 4/30/2026, 68A-15.064 7/31/2026, and 68A-15.004 and 68A-4.001 7/31/2026. 68A-32 (trapping) takes effect 12-31-2026 ([WEB-CHG]).
- **UNVERIFIED (inference from file dates): cadence.** The handbook PDF was created 2026-06-23 for a July 1 start. [WEB-REGS] still links the 2024 file `24FLHD_LR.pdf`, which suggests the filename pattern `YYFLHD_LR*.pdf` (2026's is `26FLHD_LR2.pdf`, i.e. a second release). Expect the 2027-28 handbook around late June 2027. No official schedule was found.

## 8. Official source list (pollable)

1. FWC Hunting Regulations landing (links the current handbook): https://myfwc.com/hunting/regulations/
2. FWC season dates: https://myfwc.com/hunting/season-dates/ ; general information (shooting hours): https://myfwc.com/hunting/regulations/general-information/ ; migratory birds: https://myfwc.com/hunting/regulations/birds/
3. FWC "Hunting Rule Changes" (the year's approved changes): https://myfwc.com/hunting/regulations/proposed-rules/ ; FWC proposed rules: https://myfwc.com/about/rules-regulations/proposed-rule-changes/ (linked, not opened)
4. WMA brochures index: https://myfwc.com/hunting/wma-brochures/
5. Bear: https://myfwc.com/hunting/bear/
6. FAC chapter indexes (effective date per rule): `https://www.flrules.org/gateway/ChapterHome.asp?Chapter=68A-{1,4,12,13,15,16,17,24}`
7. Handbook PDF (this year's filename): https://www.eregulations.com/assets/docs/resources/FL/26FLHD_LR2.pdf ; interactive version https://www.eregulations.com/florida/hunting
8. 49 CFR 71.5: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.5
9. 50 CFR 32.28: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.28
10. Florida Statutes 1.025 (watch for permanent DST): http://www.leg.state.fl.us/statutes/index.cfm?App_mode=Display_Statute&URL=0000-0099/0001/Sections/0001.025.html
11. GIS: the [GIS-WMA] and [GIS-FWS] layers (section 6c)

## 9. Open questions / not verified

1. **Whose sunrise?** No Florida text says "at your location", and none defines sunrise. Recommend: local sun, NOAA standard sunrise (−0.833°).
2. **Central/Eastern county list and the Gulf split.** Derived from the CFR line, not read from a list. Recommend: `tzCounties.CT` = the nine whole counties, `tzSplit: ['Gulf']`. Have a human confirm whether any part of Franklin County is west of the river and north of the Jackson River.
3. **WMA 1 p.m. and noon closes are on the local clock**, by [FS1.02] and the absence of a named zone. Eglin's 1 p.m. is CDT; the others are EDT/EST. Recommend: evaluate on the site's own clock.
4. **Youth turkey hunt close.** Is the youth hunt part of "the spring season" for the 68A-12.002(2) sunset close? It is in the spring-season paragraph of 68A-13.004, so the plain reading is yes. If not, it would run to 30 min after sunset. Recommend: sunset (the stricter reading).
5. **Coyote at night.** The rule says daylight only by gun, except landowner/designee with gun and light on private land; the guide says day and night. Recommend: the rule (stricter). Show "night only for the landowner or designee, private land" in text.
6. **Raccoon/opossum at night.** The rule requires light **and dogs**; the guide omits dogs. Recommend: the rule's wording in text.
7. **Leon County / Lake Miccosukee weekday rule scope.** Does it reach the Canada-goose third phase (Dec. 1-Jan. 30) and the September teal days? It sits in the duck/light-goose/coot subsection. The scope is part-county (Lake Talquin and Ochlockonee excluded; Lake Miccosukee in Jefferson included). Recommend: apply on waterfowl rules Nov. 14-Feb. 13 in Leon as a note, not a closed day, unless a water-body polygon is built.
8. **Avon Park AFR: "or as specified by the Installation Commander"** means the hours can change outside the rule. Recommend: show 1 p.m. with a "base may differ" note.
9. **WMA brochures not cross-checked.** [WEB-GI] tells hunters to verify hours in each WMA brochure. I read the FAC only, so a brochure-only 1 p.m. rule would be missed.
10. **Military bases** (Eglin, Avon Park, Camp Blanding, Tyndall) set extra rules by commander. Not researched.
11. **Tribal lands** (Seminole, Miccosukee) not researched.
12. **15 U.S.C. 260a currency**: read from the 2023 edition only.
13. **Sub-area polygons missing**: Hickory Mound Impoundment, Fisheating Creek east of US 27, Blackwater field-trial area. Also Catlett and Lochloosa Slough WMAs, which have no special hours.
14. **Elk/other big game absence** was not searched beyond the season tables.
15. **68A-32 (trapping, effective 12-31-2026)** not opened.

Needs hand download: none.

## 10. Engine fit

I read `ducktyping/public/shooting-hours-states.js` read-only: the header comment and helpers (lines 1-89) and the KY (664-740) and PA (742-814) entries.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`, `tzCounties: { CT: [Escambia, Santa Rosa, Okaloosa, Walton, Holmes, Washington, Bay, Jackson, Calhoun] }`, `tzSplit: ['Gulf']` (pending ruling 2).
- `regs: { label: '2026-27', from: D(2026,7,1), through: D(2027,6,30) }`, as PA does.
- Waterfowl / dove / rails / woodcock / snipe / teal / Canada goose: one rule `SR(-30)`→`SS(0)`. No sunrise-only teal row and no noon dove opener.
- Crow `SR(-30)`→`SS(30)`, with `adjust { from: D(2026,8,8), to: D(2026,10,25), days: [1,2,3,4,5], closed: true }` for the weekend-only summer phase.
- Deer / bear / quail / squirrel / rabbit / fall turkey / bobcat / otter / skunk / beaver: `SR(-30)`→`SS(30)`.
- Spring turkey `SR(-30)`→`SS(0)`.
- Raccoon/opossum/coyote/hog night allowances: notes on the 30/30 rule or a `none`-style note.
- WMA 1 p.m. turkey closes and noon waterfowl closes: `siteRules` with `own: true` and the site's clock, keyed to [GIS-WMA] `NAME`/`UNIT`. The refuge noon and 1 p.m. closes use [GIS-FWS] `ORGNAME`.
- Apalachee and Blackwater 3 p.m. quail close: `CLOCK_IN('CT', 15)` on a site rule.

**Needs something new**
1. **zone-scoped-override**: three cases.
   - Spring turkey season windows split at State Road 70, which cuts counties. The hours are the same; only "season open" differs.
   - The Leon/Lake Miccosukee waterfowl weekday rule (part-county, water bodies in and out).
   - Hernando Gulf waters.
2. **weekday-site-closure**: Hickory Mound Impoundment Mon/Wed/Sat, Nutrien Wed/Sat, Ten Thousand Islands and Chassahowitzka Wed/Sat/Sun.
3. **sub-site polygons**: noon and 1 p.m. rules that cover only part of a WMA (Hickory Mound Impoundment, Fisheating Creek east of US 27, Blackwater field-trial area). The FWC layer has no such pieces.
4. **night-only-window**: Camp Blanding hog-dog (night only) and Lower Suwannee raccoon/opossum. These are text only, per the standing ruling.
5. **commander-set hours**: Avon Park AFR's "or as specified by the Installation Commander". A site note, but the engine cannot know the true time.
6. **tribal-land**: not researched (open question 11).

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** I re-checked every VERIFIED claim in sections 1 to 4. In sections 5 and 6 I checked every hours or clock claim and all of the remaining rows bar a few repeats.
- Saved copies: I re-converted the `FAC-68A-*.doc` files with `textutil` and the handbook and bear guide with `pdftotext -layout`, then searched them one PDF page and one FAC area paragraph at a time.
- Live pages, all fetched with curl:
  - myfwc.com: regulations landing, general-information, birds, falconry, proposed-rules and bear pages.
  - flrules.org: ChapterHome for 68A-1, -4, -9, -12, -13, -15, -16, -17 and -24, plus fresh downloads of the 68A-12, 68A-13 and 68A-15 `.doc` files.
  - HEAD requests on the handbook and bear-guide PDFs.
  - eCFR versioner API (2026-12-02 for title 49, 2026-12-03 for title 50) for 49 CFR part 71, 50 CFR 32.28 and 50 CFR 20.133, plus the eCFR titles and versions endpoints.
  - leg.state.fl.us: ss. 1.02 and 1.025.
  - govinfo: the **2024** edition of 15 U.S.C. 260a. uscode.house.gov returned 404 again.
- No site refused a fetch. Nothing was saved into the sources folder, because no live file differed from its saved copy (section "Edition check" below).
- Date and sun arithmetic was recomputed with Python's `datetime`.

### Disputed claims

**11.1 Lake Woodruff NWR has no 1 p.m. turkey close. That rule belongs to Lower Suwannee NWR (section 6b).**
- *Sheet:* "Lake Woodruff NWR, 32.28(i)(3)(ix): 'Shooting hours for spring turkey begin 1/2 hour before legal sunrise and end at 1 p.m.'"
- *Source:* 50 CFR 32.28(i)(3)(ix) (Lake Woodruff) reads: "Hunters age 15 and younger do not need a quota permit, but they must be accompanied by an adult age 18 or older…". Lake Woodruff's paragraph (i) holds no shooting-hours sentence; its only sun times are access and fishing times ((i)(3)(iv), (i)(4)(ii)).
- The quoted sentence is **32.28(j)(3)(ix), Lower Suwannee NWR** ("Big game hunting", after "(viii) Hunters may take only bearded turkeys and only during the State Zone C youth turkey hunts and spring turkey season"): "(ix) Shooting hours for spring turkey begin 1/2 hour before legal sunrise and end at 1 p.m."
- *Consequence:* the 1 p.m. site rule must key to Lower Suwannee, not Lake Woodruff. The [GIS-FWS] pull in 6c includes LAKE WOODRUFF but not LOWER SUWANNEE (checked in `gis-usfws-fl-refuges-query.json`), so the refuge polygon has to be fetched again. Lower Suwannee lies in Dixie and Levy counties, so its clock is Eastern (derived).

**11.2 The DST changes fall inside many seasons, not "two" (section 5, the paragraph after the table).**
- *Sheet:* "DST falls inside two seasons…"
- *Recomputed* from the section 5 dates (DST ends Sun 2026-11-01 and starts Sun 2027-03-14; first Sunday of Nov. 2026 and second Sunday of Mar. 2027 under [USC260a]).
- Seasons that span Nov. 1, 2026:
  - rails and common gallinule, Sept. 1-Nov. 9;
  - Zone B archery (Oct. 17-Nov. 15) and crossbow (Oct. 17-Nov. 20);
  - Zone C muzzleloader (Oct. 24-Nov. 6) and youth weekend (Oct. 31-Nov. 1);
  - Zone D archery and crossbow (Oct. 24-Nov. 25);
  - falconry quail (Oct. 1-Mar. 31);
  - every year-round species.
- Seasons that span Mar. 14, 2027:
  - spring turkey south of SR 70 (Mar. 6-Apr. 11);
  - **the north-of-SR 70 youth turkey hunt, Mar. 12-15** (HB p. 19, PDF 21: "Youth turkey hunt: March 12– 15"), which the sheet misses;
  - bobcat by gun Mar. 2-31 (68A-24.002(2)(c));
  - falconry quail;
  - every year-round species.
- The engine must handle offset changes mid-season everywhere. It cannot special-case two seasons.

**11.3 Florida does have a statewide weekday closure: the summer crow phase (section 4, first bullet).**
- *Sheet:* "no statewide Sunday or weekday closure for any species".
- *Source:* [FAC-13] 68A-13.008(5)(b): "Second phase – On Saturdays and Sundays only starting the second Saturday in August through 78 days thereafter". [HB] p. 24 (PDF 26): "Aug. 8–Oct. 25 (Sat. & Sun. only)".
- That is a statewide Monday-to-Friday closure (Aug. 8-Oct. 25, 2026; recomputed Aug. 8 + 78 days = Oct. 25). The sheet's own crow bullet four lines further down, and the section 10 `adjust`, already handle it; only the absence claim is wrong.

**11.4 The Chassahowitzka NWR Wed/Sat/Sun rule covers the whole refuge, not only the Citrus portion (section 6b).**
- *Sheet:* "Chassahowitzka NWR (Citrus portion): waterfowl 'on Wednesdays, Saturdays, and Sundays', 32.28(c)(1)(i)(B)."
- *Source:* 32.28(c)(1)(ii) "In Hernando County: … (C) We allow hunting of geese, duck, and coot only on Wednesdays, Saturdays, and Sundays."
- The Hernando portion has the same weekday restriction, and it adds geese.

**11.5 Misquote: the migratory-bird table does not say "Seasons, dates and bag limits do not apply" (section 3, intro).**
- *Sheet:* "[HB] p. 18 (PDF 20) and p. 24 (PDF 26) both say 'Seasons, dates and bag limits do not apply to wildlife management areas'".
- *Source:* PDF 20 does say that. PDF 26 (printed p. 24) says "Seasons and dates **may not** apply to wildlife management areas."
- The meaning is close, but the quote does not appear on PDF 26.

**11.6 "sunrise" appears on more HB pages than listed (section 1).**
- *Sheet:* "In [HB], 'sunrise' occurs only on PDF pp. 16, 26, 28, 31, 35 and 38".
- *Source:* it also occurs on PDF 4 ("get sunrise/sunset times", the app pointer the sheet quotes separately) and on **PDF 30**, in an area access entry ("…prohibited 1.5 hours after sunset until 1.5 hours before sunrise").
- The conclusion (no table, every hit an offset) still holds. Only the page list is wrong.

Everything else I checked in sections 1 to 6 matched the cited source: quote present at the cited page, rule or paragraph, and supporting the claim as worded.
- Section 1: every quote.
- Section 2: the 49 CFR 71.5(f) and (h) text (re-read on eCFR), the FS 1.02 and 1.025 text, and all three named-clock quail rules (Apalachee and Hutton quail seasons recomputed: Dec. 22-Feb. 14 and Nov. 25-Feb. 28, so all three named-clock quail seasons fall on standard time).
- Section 3: every table row (quotes, rule paragraphs and HB pages).
- Section 4: the Leon/Lake Miccosukee extra-day arithmetic (Dec. 26 and Jan. 2 are Saturdays; MLK Day = Jan. 18).
- Section 5: every FAC-formula date.
- Section 6a: all 13 rows, including paragraph cites and HB county pages.
- Section 6b: Merritt Island, Ten Thousand Islands, St. Marks, Florida Panther, St. Vincent, Lower Suwannee night hunting and Loxahatchee.
- Section 6c: the GIS counts and fields (284 features; last edit 2026-12-04; Catlett and Lochloosa Slough absent; the "Lochloosa" WMA present is a different area).

The derived Central-county list in section 2 agrees with my own reading of 71.5(f) and stays UNVERIFIED, as the sheet says.

### Could not re-open

- **15 U.S.C. 260a as currently in force.** uscode.house.gov still returns "Page Not Found" for the section, so currency through late 2026 is unconfirmed. I did open the govinfo **2024** edition, and the §260a body text is identical to the saved 2023 copy. This is not a dispute.
- No other claim was blocked. Every official site answered automated fetches, and no Internet Archive copy was needed.

### Omissions (hours rules in the official texts that the sheet does not mention)

Searched: [FAC-1], [FAC-4], [FAC-9], [FAC-12], [FAC-13], [FAC-15], [FAC-16], [FAC-17], [FAC-24], [HB] and 50 CFR 32.28, for sunrise, sunset, shooting/legal/hunting hours, daylight, night, a.m., p.m., noon and Sunday.

1. **Public small-game hunting areas (PSGHAs) set their own hours outside the FAC.** [FAC-13] 68A-13.007(2)(e): "Shooting hours for ducks, geese, coots, and mourning and white-winged doves – During the shooting hours established pursuant to Rules 68A-13.003 and 68A-13.008, F.A.C., unless otherwise provided by area-specific regulation. Shooting hours for other legal game shall be provided by specific area regulation." Under 68A-13.007(1)(b), area-specific PSGHA rules are set "by order of the executive director" and posting or notice, not by FAC text. So PSGHA hours for non-migratory game cannot be read from the FAC at all. [WEB-CHG] also lists a 2026-27 PSGHA night thermal/night-vision ban. The sheet never mentions 68A-13.007 or PSGHAs as a source of hours.
2. **Merritt Island NWR waterfowl days.** 32.28(k)(1)(iii): "During the State's waterfowl season, we allow hunting on Wednesdays, Saturdays, Sundays, and the following Federal holidays: Thanksgiving, Christmas, and New Year's Day." Sections 6b and 10 (weekday-site-closure) list only the noon close for Merritt Island. Ten Thousand Islands' Federal-holiday days ((p)(1)(ii)) are also missing from the section 10 day list.
3. **Night windows bounded by sun offsets on WMAs, other than hog-dog.** These are text-only under the standing ruling, but they are not listed:
   - Night raccoon seasons running "from 1.5 hours before sunset on Thursday until 1.5 hours after sunrise on Sunday": Hilochee (68A-15.061(10)(a)9.) and Chassahowitzka WMA (68A-15.061(14)(a)9.).
   - The same window from Monday: Herky Huffman/Bull Creek (68A-15.065(1)(a)7.). From Friday: Three Lakes (68A-15.065(5)(a)11.).
   - Croom: "Hunting is allowed from 5:00 p.m. Thursday to sunrise Sunday with dogs only. Taking wildlife with guns is prohibited" (68A-15.061(13)(a)5.).
   - No quota permit is needed for night raccoon from 1 h after sunset to 1 h before sunrise on Osceola, Blackwater, Tate's Hell, Aucilla, Pine Log, Econfina Creek and Beaverdam Creek.
4. Minor, access only: the Joe Budd blackout in 6a also covers the evening, "from one hour before sunset to one-half hour after sunset" (68A-15.063(7)(d)8.). The L. Kirk Edwards WEA restricts access "from one-half hour before sunrise to 1:00 p.m." during youth and spring turkey hunts, while its turkey hours run to sunset (68A-17.005, L. Kirk Edwards paragraphs 3. and 4.e.). The HB entry (PDF 31) could be misread as a 1 p.m. close.

### Edition check per main source

- **[HB]** The live FWC landing page still links `26FLHD_LR2.pdf` as "2026-2027 Florida Hunting Regulations". A live HEAD gives Content-Length 20906893 and Last-Modified 2026-06-23, the same as the saved file. The cover reads "Valid from July 1, 2026 – June 30, 2027". **In force.**
- **[FAC-*]** The live ChapterHome text for all nine chapters is identical to the saved copies, and the caid values are unchanged. Fresh downloads of 68A-12, 68A-13 and 68A-15 are byte-identical (md5). Live effective dates match the sheet, e.g. 68A-12.002 7/1/2026, 68A-13.003 7/10/2025, 68A-15.063 4/30/2026, 68A-15.064 7/31/2026, 68A-4.001 7/31/2026. **In force.**
- **[CFR49] / [CFR32] / [CFR20]** eCFR reports title 49 up to date as of 2026-12-03 and title 50 as of 2026-12-03. Point-in-time text at those dates is identical to the saved 2026-12-01 files. §71.5 was last amended 2016-10-17. **In force.**
- **[FS1.02] / [FS1.025]** The live pages are headed "The 2026 Florida Statutes" and are identical to the saved copies. **In force.**
- **[USC260a]** The saved copy is the 2023 edition. The govinfo 2024 edition has identical text. The current OLRC text could not be opened (see above).
- **[BEAR] / [WEB-BEAR]** The bear page still links `/media/dmfbres3/2026-bear-hunt-guide.pdf`. A live HEAD gives Content-Length 2910773 (equal to the saved file) and Last-Modified 2026-09-22. The page text is identical apart from Cloudflare tokens. **In force.**
- **[WEB-GI] / [WEB-BIRDS] / [WEB-FALC] / [WEB-CHG] / [WEB-REGS]** The live text is identical to the saved copies apart from per-request Cloudflare script tokens.

## Top-up 2026-12-08

Read on disk only (FAC-68A-15.doc, FAC-68A-13.doc, FAC-68A-1.doc via textutil; eCFR-50-32.28.xml; handbook PDF). Dates marked **calculated** are worked out from the rule's formula under ruling B14; no source on disk prints them (the handbook covers only general WMA rules, PDF 30: "Only general wildlife management area (WMA) regulations are covered in this booklet"; the WMA brochures are not on disk).

- Anchors, VERIFIED [FAC-13] 68A-13.004(3)(a)4.: Zone D antlered deer "Opening the fourth Thursday in November" (Nov. 26, 2026); (3)(a)3. Zone C "the first Saturday in November" (Nov. 7); (3)(a)2. Zone B "9 days after the fourth Thursday in November" (Dec. 5); (3)(c)2.a. spring turkey "the first Saturday of March ... south of State Road 70", "the third Saturday of March ... north of State Road 70" (Mar. 6 / Mar. 20, 2027; closes 36 days later); (3)(c)2.b. youth hunt "the day before the last Saturday of February" south, "the day before the second Saturday of March" north (Feb. 26-Mar. 1 / Mar. 12-15).
- VERIFIED [FAC-15] 68A-15.004(1): hunting on a WMA "shall only be at the time and in the manner provided by the regulations for the particular wildlife management area". (4)(c): "During the spring turkey season, the hunting or taking of any other species of wildlife is prohibited unless otherwise provided for a specific area." (4)(a): "Wild turkey may not be taken during any fall season in which firearms may be used unless otherwise provided for a specific area."
- VERIFIED [FAC-1] 68A-1.004(73): "Small game – Game species other than deer, bear or wild turkey"; (74) small game season, "provided that migratory game birds may be taken only during seasons established under Rules 68A-13.003 and 68A-13.008".
- Blackwater Hutton Unit, VERIFIED 68A-15.063(5)(a)3.: "Quail – Opening 1 day prior to the first day of Zone D antlered deer season ..., and closing 1 day thereafter, reopening 18 days later and closing 1 day thereafter, reopening 4 days later and closing 1 day thereafter, reopening 8 days later and closing 1 day thereafter, reopening 4 days later and closing 1 day thereafter, reopening the third Monday in February and closing 1 day thereafter, and reopening the fourth Saturday in February and closing 1 day thereafter." Calculated: Nov. 25-26, Dec. 14-15, 19-20, 28-29, Jan. 2-3, Feb. 15-16, Feb. 27-28 (agrees with the earlier checker). (b): "only quail may be taken during the quail season. Taking quail is prohibited except during the quail season."
- Hutton Unit, VERIFIED (a)11.: dove "During the first 2 weekends of the first and second phases" (Sept. 26-27, Oct. 3-4, Nov. 14-15, 21-22); (a)7.: spring turkey "Opening the first day of spring turkey season ... and closing 2 days thereafter, reopening 11 days later and closing 2 days thereafter and reopening 12 days later and closing 2 days thereafter" (calculated Mar. 20-22, Apr. 2-4, Apr. 16-18); (a)6. youth hunt as statewide (Mar. 12-15).
- Blackwater field trial area, VERIFIED 68A-15.063(4)(c)7.: quail "Opening the first Wednesday in February and closing 1 day thereafter, reopening 4 days later ..., reopening 8 days later ..., reopening 4 days later and closing 1 day thereafter" (calculated Feb. 3-4, 8-9, 17-18, 22-23); (d) "Taking quail is prohibited on the field trial area except during the quail season." Quail enhancement area: "as established annually by order of the Executive Director" (not on disk).
- Green Swamp West, VERIFIED 68A-15.061(2)(a)6.: special-opportunity turkey "Opening the first day of the spring turkey season ..., and closing 3 days thereafter, reopening 6 days later and closing 3 days thereafter, reopening 2 days later ..., reopening 6 days later ..., reopening 2 days later and closing 3 days thereafter" (calculated Mar. 20-23, Mar. 29-Apr. 1, Apr. 3-6, Apr. 12-15, Apr. 17-20); (b) turkey "only during the special-opportunity turkey hunts". No youth hunt listed.
- Lake George Dexter/Mary Farms, VERIFIED 68A-15.065(17)(a)2.: "closing 6 days thereafter, reopening 8 days later and closing 6 days thereafter, and reopening 8 days later and closing 6 days thereafter" (calculated Mar. 20-26, Apr. 3-9, Apr. 17-23).
- Fisheating Creek, VERIFIED 68A-15.064(7)(a)4.-6.: west of US 27 youth hunt (statewide) and spring hunts "closing 3 days thereafter, reopening 3 days later ..., reopening 4 days later ..." (calculated Mar. 6-9, 12-15, 19-22, 26-29, Apr. 2-5); east of US 27 special-opportunity "closing 6 days thereafter and reopening 8 days later and closing 6 days thereafter" (calculated Mar. 6-12, Mar. 20-26). South of State Road 70 is derived: 68A-13.0001(2)(a) puts all of Glades in Zone A while the SR 70 line splits Highlands, DeSoto and Okeechobee to its north. (b): "turkeys may not be taken during the archery season"; no fall turkey (with 68A-15.004(4)(a)).
- Devils Hammock, VERIFIED 68A-15.062(25)(a)7.: youth turkey "Opening the second Saturday in March and closing one day thereafter" (Mar. 13-14); (a)8. spring "closing 3 days thereafter and reopening 1 day later and closing 4 days thereafter" (calculated Mar. 20-28).
- Guana River, VERIFIED 68A-15.065(13)(a)5.: spring "closing 2 days thereafter, reopening 4 days later ..., and reopening 5 days later and closing 2 days thereafter" (calculated Mar. 20-22, 26-28, Apr. 2-4); (a)7. rails "only in the marsh adjacent to the intercoastal waterway".
- Flying Eagle, VERIFIED 68A-15.062(22)(a)5.: spring "closing 3 days thereafter and reopening 10 days later and closing 4 days thereafter" (calculated Mar. 20-23, Apr. 2-6).
- Box-R, VERIFIED 68A-15.063(22)(a)5.: wild hog-dog "Opening the second Wednesday and closing 5 days thereafter in May, June, July, August, and September" (calculated July 8-13, Aug. 12-17, Sept. 9-14, 2026; May 12-17, June 9-14, 2027); (d)9.: "hunts will begin at noon on the first day of the hunt and end at noon on the last day of the hunt"; (a)6. spring turkey (calculated Mar. 20-23, 26-29, Apr. 1-4, 9-12, 15-18); (a)7. dove "Saturdays and Sundays during the first phase"; (a)9. youth turkey as statewide. Boundary: FWC layer NAME 'Box-R Wildlife Management Area' (1 feature).
- Apalachee, VERIFIED 68A-15.063(1)(a)5.-9.: September duck and "Duck, geese and coot – On Tuesdays, Thursdays, Saturdays and Sundays of the duck, light goose, and coot season"; dove the same days; "Quail (Zone A) – Opening 10 days after the second Saturday in December and closing 54 days thereafter (Mondays, Wednesdays and Fridays closed to hunting)" (calculated Dec. 22-Feb. 14); "Spring turkey (Zones A, B and C) – ... (Fridays, Saturdays and Sundays only)"; no youth turkey hunt listed; (b) "Quail may be taken in Zone A only during the archery, muzzleloading gun, and quail seasons". FWC layer: Apalachee has no Zone A feature (checked gis-fwc-wma-layer1-attributes.json).
- Nutrien - White Springs, VERIFIED 68A-15.062(11)(b): "Legal to take: Waterfowl, coots, fish and frogs."
- Eglin, Avon Park, Camp Blanding: every season "in areas and during days specified by the Installation Commander" / Post Commander (68A-15.063(15)(a), 68A-15.061(12)(a), 68A-15.062(1)(a)4.-5.): no dates on disk.
- St. Marks NWR, VERIFIED 50 CFR 32.28(n)(3)(iii): "We allow feral hog to be taken during any refuge hunt"; (ix) turkey: "We prohibit hunting after 1 p.m."; (3) seasons "designated in the hunting brochure" (not on disk).
- Lower Suwannee NWR, VERIFIED 32.28(j)(3)(viii): "Hunters may take only bearded turkeys and only during the State Zone C youth turkey hunts and spring turkey season"; (j)(2)(ii): "The refuge prints dates for all the refuge hunting seasons in the annual refuge hunt brochure" (not on disk).
- Black bear, VERIFIED: no drawn refuge's 32.28 paragraph lists bear ((c), (f), (j), (k), (n), (o), (p)); season Dec. 5-27, 2026 ([WEB-BEAR], [BEAR] p. 2), hours 68A-12.012(3)(d). Split from `deer` under ruling B13.

## Documents read 2026-12-09

Refuge hunt brochures saved 2026-12-08 in `shooting-hours-sources/FL/dl-20261208/` (facts file `FL/facts/docs-20261208.jsonl`), each fact below confirmed on its page with `pdftotext`. 50 CFR 32.28 re-read from `eCFR-50-32.28.xml`.

- St. Marks NWR brochure (May 2026, "Hunting Regulations 2026-2027") p. 1: Panacea Unit fall archery "Nov. 3-Nov. 7, 2026"; Wakulla Unit fall archery "Nov. 10-14, 2026"; Wakulla gun "Dec. 12-14, 2026"; Panacea gun "Dec. 19-21, 2026"; mobility-impaired gun "Dec. 12-14, 2026"; species "white-tailed deer; hogs".
- St. Marks p. 1, Newport Hunt Area: "Archery Season Sept. 12 - Oct. 11, 2026" ("Archery hunters may also take ... turkey of either sex"); "Muzzleloading Gun Season Oct. 17 - Oct. 31, 2026"; "General Gun Season Nov. 7, 2026- Jan. 17, 2027"; "Small Game Season Nov. 7, 2026 - Feb 28, 2027 Species: gray squirrels, rabbits, raccoons, and hogs"; "Youth Turkey: March 12-15, 2027"; "Spring Turkey: March 20 - April 25, 2027"; "Hunting allowed 1/2 hour before sunrise until sunset".
- St. Marks p. 1: non-quota "Small Game and Hogs Dec. 26, 2026 - Jan. 11, 2027", Panacea and Wakulla Units and Aucilla River Area; Port Leon "Youth Deer Hunt: Dec. 4-6, 2026", "Youth Spring Turkey Hunt: March 26-28, 2027"; Panacea/Wakulla spring turkey quota printed "April 6-10, 2026" (year as printed; inside the Mar. 20-Apr. 25 season either way); "Piney Island Waterfowl Hunt State Season Species: ducks and coots. Area: Piney Island only."
- St. Marks p. 2 (map legend): "Executive Closure Area Closed to Migratory Bird Hunting"; "Seasonal Closure December 1 - March 31" (place on the map only); "Boat access not permitted except to Piney Island for waterfowl hunting."
- 50 CFR 32.28(n)(3)(iii) "We allow feral hog to be taken during any refuge hunt"; (n)(3)(ix) "We prohibit hunting after 1 p.m." (the turkey item; stricter than the brochure's sunset, S1).
- Lower Suwannee NWR brochure (2026-27, June 2026) p. 2: archery and crossbow "September 12 - October 11, 2026" (deer, wild hog, coyote, small game); muzzleloader "October 15 – 28, 2026"; "GG No. 1: November 1 - 30, 2026" (antlerless Nov. 21-30); "GG No. 2: December 6-19, 2026"; "GG No. 3: January 3-17, 2026" (year as printed, a year before this season: shown closed, S1); "Hogs and Coyotes: May be hunted from the beginning of Archery and crossbow Deer Season until the end of Spring Turkey season ... may not be hunted at night"; small game "September 13, 2026 - April 25, 2027"; small game night hunting "January 3-17, 2027 ... dog hunting only, from sunset until sunrise"; "Youth Spring Gobbler Hunt March 12-14, 2027 ... until legal sunset"; spring season "March 20 – April 25, 2027 ... until ½ hour after sunset" (32.28(j)(3)(ix) 1 p.m. is earlier and is shown, S1).
- Merritt Island NWR big game brochure (Sept. 2026, "2026-2027") p. 2: "Archery I October 9-11", "Archery II November 13-15", "Archery III November 27 - 29"; "Legal shooting hours are ½hour before legal sunrise to ½ hour before legal sunset" (32.28(k)(3)(iv) says after sunset; the earlier is shown, S1); p. 1 deer and feral hog only, five hunt zones north of Haulover Canal (no outlines).
- Merritt Island waterfowl sheet (Sept. 2026) pp. 1-2: "The waters of the Banana River are closed to hunting at all times"; weekdays and holidays and "½ hour before legal sunrise until 12 noon" as 32.28(k)(1); the season dates printed are "proposed" (youth hunt "November 14, 2026 and February 8, 2027"): not used as dates.
- St. Vincent NWR brochure (May 2026, "2026-2027") p. 2: white-tailed deer archery "October 29-October 31, 2026 ... 1/2 hour before sunrise until 1/2 hour after sunset"; sambar "November 19-November 21, 2026 ... 1/2 hour before sunrise until 3 pm each day. Species: Sambar deer (either sex), feral hogs, raccoons"; white-tailed deer muzzleloader "January 14-January 16, 2027". 32.28(o)(3)(ii): in the white-tailed deer hunts "only white-tailed deer, feral hog, and raccoon can be harvested".
- Lake Woodruff NWR turkey brochure ("Spring Turkey Hunt Regulations 2026", Mar. 2026; applications Nov. 1-30, 2026) pp. 1-2: "Spring Family Turkey Hunt March 12-14, 2027 and March 19-21, 2027"; "Legal shooting hours are from ½ hour before sunrise until 1 pm"; "Only turkey and hogs are legal to take"; "Only the youth is permitted to harvest."
- Lake Woodruff big game brochure ("Hunting Regulations 2026-2027", Mar. 2026) p. 2: "Archery I: September 19 - 27", "Archery II: October 3 - 11"; "Primitive Gun I: October 24 - 26", "Primitive Gun II: Oct 30 - Nov 1", primitive gun "only in the Western Unit"; "Only deer and hogs are legal to take." 32.28(i)(3): white-tailed deer, feral hog and turkey only.
- A.R.M. Loxahatchee NWR brochure ("Hunting Regulations 2026–2027", Apr. 2026) pp. 2-4: duck and coot "Season: State regulations", "Shooting Hours: State regulations"; Refuge Interior deer/hog "Season: November 6-8, 2026"; Strazzulla archery and crossbow deer/hog "Season: August 7-9, 2026"; "We close the Refuge Interior to all other uses during the limited quota white-tailed deer hunt". 32.28(a): duck, coot, alligator, white-tailed deer, feral hog.
- Ten Thousand Islands NWR brochure (Aug. 2026, "2026-2027") p. 1: "Only duck and coot hunting is permitted", Wednesdays, Saturdays, Sundays and Federal holidays, every day of the September season, "until 12pm", gear out by 1 pm, youth and veterans days: matches 32.28(p), already in the app. p. 2: hunting only in the mapped area; Marsh Trail area closed (map only).
- Chassahowitzka NWR brochure on disk is the May 2009 edition (file named 2025): not used for 2026-27 dates.
- Boundaries: Lake Woodruff and Loxahatchee from the USFWS FWSInterest_Simplified_Authoritative layer by ORGNAME (`land/FL/fws-refuges-2.geojson`, fetched 2026-12-09 before the no-fetch rule). No refuge unit has an outline in the USFWS or FWC layer (checked `gis-fwc-wma-layer1-attributes.json`).

## Owner decisions applied 2026-12-09

Applied under S1 (stricter reading) and B12; no owner question. Each line confirmed on its brochure page (`shooting-hours-sources/FL/dl-20261208/`, read with `pdftotext`) and on 50 CFR 32.28 (`eCFR-50-32.28.xml`). The sheet had no "FOR A PERSON TO DECIDE" text on these items.

- **St. Vincent, raccoon / opossum / hog (`nohours`)**: Oct. 29-31 and Jan. 14-16 showed 00:00-24:00. Brochure p. 2: the white-tailed deer hunts run "1/2 hour before sunrise until 1/2 hour after sunset", hogs and raccoons are taken inside them, and "Use of artificial light to locate or take wildlife is prohibited". The data now gives `nohours` (and deer) those hours on those days. The Nov. 19-21 sambar hunt keeps 30 minutes before sunrise to 3 p.m.
- **St. Vincent, words**: Nov. 19-21 only sambar deer, feral hog and raccoon (32.28(o)(3)(ii)); white-tailed deer closed then, sambar closed in the Oct. and Jan. hunts. Now in the site text.
- **Lower Suwannee small game / raccoon / hog / coyote (`nohours`)**: Sept. 12-Apr. 25 showed all night. Brochure p. 2: "Hogs and Coyotes may not be hunted at night"; "Small game night hunting season: January 3-17, 2027 ... dog hunting only, from sunset until sunrise. No more than two opossums or racoons per night"; 32.28(j)(2)(iii) allows night hunting only for raccoon and opossum. No daytime hours are printed for these animals, so the data shows sunrise to sunset (S1) outside Jan. 3-17. Jan. 3-17, 2027 lifts the daylight limit (full day, as before) with words that only raccoon and opossum may be taken at night. The site record is shared with `small`, so small game also shows sunrise to sunset on the non-night days (stricter than the statewide 30 minutes either side; on Jan. 3-17 it keeps the statewide hours).
- **St. Marks raccoon (`nohours`)**: Nov. 7-Feb. 28 showed all night. Brochure p. 2: "The Refuge is open to daylight use only, except for authorized hunting activities"; no night hunt is listed. Data: sunrise to sunset (S1), matching the words "by day". No daytime hours are printed for small game, so sunrise (not 30 minutes before) is used.
- **Weapon limits in words** (one clause per refuge line): St. Marks turkey (shotgun with #2 shot or smaller, bow, crossbow: brochure p. 1 and 32.28(n)(3)(ix)) and small game (.22 rimfire or smaller, shotgun with #4 shot or smaller, muzzleloader; slugs, buckshot, centerfire and pistols for hog only: 32.28(n)(2)(iii)); Lower Suwannee spring turkey and archery/crossbow-only areas (brochure p. 2, 32.28(j)(3)(ii)-(iii)); Lake Woodruff turkey (turkey brochure p. 2: bows, crossbows, shotgun with #2 shot or smaller) and big game (archery hunts bows only; primitive gun hunts muzzleloaders in the Western Unit only; the map's archery-only area takes no muzzleloader).
- **Lower Suwannee third gun hunt**: printed "GG No. 3: January 3-17, 2026" (very likely 2027). Named unresolved in the deer site text and shown closed.
- Land unchanged: land script and pack builder not run. Gate: `node scripts/check-shooting-hours-states.mjs --state FL`, 7354/7354.

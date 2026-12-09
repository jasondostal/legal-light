# Mississippi: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, weekday checks, county look-ups) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

Every file below is saved in `~/working/shooting-hours-sources/MS/` (filename -> URL). PDFs were read with `pdftotext` (layout and plain); HTML pages were stripped to text. "PDF p." is the PDF page index.

- **[P2]** `sos-40MAC-part2-wildlife-00000368c.pdf` -> https://www.sos.ms.gov/adminsearch/ACCode/00000368c.pdf . Mississippi Secretary of State, Administrative Code **Title 40, Part 2: Wildlife**, all chapters (WMAs ch. 1, deer ch. 2, turkey ch. 3, small game/crow/dove field ch. 4, alligator ch. 5, trapping ch. 6, nuisance animals ch. 7, enclosures ch. 8, opening/closing days ch. 9). 218 pp; PDF created 2026-11-17. History lines read "Updated April 2026" / "Revised April 2026" on the 2026-27 rules. Found by web search; the SOS server is the official code host (MDWFP links https://www.sos.ms.gov/regulation-enforcement/administrative-code). I diffed its chapter 1 against MDWFP's own copy (next item): identical apart from a page-number line.
- **[WMA-MDWFP]** `40MAC-pt2-rule1.1-wma-basic.pdf` -> https://www.mdwfp.com/sites/default/files/2026-06/40%20Miss.%20Admin.%20Code%2C%20Part%202%2C%20Rule%201.1%20Basic%20Regulations%20for%20All%20Wildlife%20Management%20Areas%20FINAL.pdf (138 pp, created 2026-06-09, modified 2026-06-26; linked from the MDWFP "Rules & Regulations Record" page).
- **[R3.1]** `40MAC-pt2-rule3.1-turkey-2026-27.pdf` -> MDWFP "…Rule 3.1 2026-27 Wild Turkey Seasons and Bag Limits FINAL.pdf" (2026-05 folder; created 2026-05-27). **[R4.1]** `40MAC-pt2-rule4.1-small-game-2026-27.pdf` -> "…Rule 4.1 2026-27 Small Game Seasons and Bag Limits FINAL.pdf" (created 2026-05-27). **[R9.1]** `40MAC-pt2-rule91-opening-closing-days.pdf` -> https://www.mdwfp.com/sites/default/files/2024-04/40-miss-admin-code-part-2-rule-91-opening-and-closing-days-of-hunting-seasons-final.pdf ("Promulgated September 2020"). All three match the [P2] text (spot-checked).
- **[SEAS]** `mdwfp-2026-27-hunting-seasons.pdf` -> https://www.mdwfp.com/sites/default/files/2026-06/2026-2027%20hunting%20seasons.pdf . Title "2026–2027 Hunting Seasons"; 4 pp; created 2026-06-26. Linked from https://www.mdwfp.com/wildlife-hunting/hunting-seasons-and-bag-limits (saved as `mdwfp-hunting-seasons-and-bag-limits.html`).
- **[MIG]** `mdwfp-migratory-gamebird-digest-2026-27.pdf` -> https://www.mdwfp.com/sites/default/files/2026-05/Migratory%20Gamebird%20Digest%2026-27_3.pdf . Cover "2026-2027 Digest of Migratory Game Bird Regulations, Published by Mississippi Department of Wildlife, Fisheries, and Parks"; 9 pp; created 2026-05-12. **The PDF Title metadata says "2006-2007"** (stale template); every date inside is 2026-27. Linked from the same seasons page.
- **[GEN]** `mdwfp-general-hunting-rules-regulations.html` -> https://www.mdwfp.com/wildlife-hunting/general-hunting-rules-regulations (fetched 2026-12-06).
- **[EREG]** MDWFP's *Mississippi Outdoor Digest 2026–2027 Hunting Edition* on eRegulations (the agency's contracted publisher). MDWFP's page https://www.mdwfp.com/mississippi-outdoors/mississippi-outdoor-digest (`mdwfp-outdoor-digest-landing.html`) links "View Publication" to https://www.eregulations.com/mississippi . Pages saved as `ereg-hunting*.html` (e.g. `ereg-hunting_hunting-regulations-requirements.html` -> https://www.eregulations.com/mississippi/hunting/hunting-regulations-requirements , "Last Updated: August 14, 2026"; landing `ereg-hunting.html` "Mississippi Hunting Regulations 2026-27", "Last Updated: November 3, 2026").
- **[DEERPG]** `mdwfp-white-tailed-deer-regulations.html`, **[NUISPG]** `mdwfp-nuisance-species-regulations.html`, plus `mdwfp-wild-turkey-regulations.html`, `mdwfp-migratory-birds-regulations.html`, `mdwfp-furbearing-and-trapping-regulations.html` -> the same paths under https://www.mdwfp.com/ (`enforcement-education/…` for deer and turkey, `wildlife-hunting/…` for the rest).
- **[LIC]** `mdwfp-hunting-and-fishing-license-prices.html` -> https://www.mdwfp.com/licenses-permits/hunting-and-fishing-license-prices . **[REC]** `mdwfp-rules-regulations-record.html` -> https://www.mdwfp.com/rules-regulations-record .
- **[HB1124]** `ms-leg-2019-HB1124-as-introduced.htm` -> https://billstatus.ls.state.ms.us/documents/2019/html/HB/1100-1199/HB1124IN.htm . Mississippi Legislature, 2019 House Bill 1124 as introduced, which reprints Miss. Code § 49-7-59 with its proposed changes marked (underline = insert, strike = delete). **It shows the 2019 text, not the current text** (section 9, "Needs hand download").
- **[CFR49]** `ecfr-49cfr71-2026-12-01.xml`, **[CFR20]** `ecfr-50cfr20-2026-12-01.xml`, **[CFR32]** `ecfr-50cfr32.43-2026-12-01.xml` -> eCFR versioner API, point-in-time 2026-12-01 (`https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-50.xml?part=32&section=32.43` and likewise). 50 CFR 20 subpart K is new ("Source: 91 FR 55810, Aug. 31, 2026"); 32.43 last amended "91 FR 56342, Sept. 1, 2026".
- **[GIS]** `mdwfp-gis-Public_WMA_Data-MapServer.json`, `-layer2.json`, `-layer2-attributes.json`, `-layer4-dovefields.json` -> https://arcgis.mdwfp.com/arcgis/rest/services/Public/Public_WMA_Data/MapServer (found through MDWFP's interactive map, webmap item 1c437453cd134a49b47ecadb64f48d02). `usfws-FWSInterest-MS-refuges.json` -> https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 .

Legal hierarchy: [MIG] p.9 says the rules "are not intended to be a full and complete statement of the laws relating to migratory bird hunting. For further regulations and restrictions, see the Mississippi Code". The statute (Miss. Code Title 49) and the Administrative Code [P2] are the legal text; [SEAS], [MIG], [GEN] and [EREG] are agency summaries.

---

## 1. How Mississippi turns the sun into legal time

**Short answer: bare "sunrise"/"sunset" everywhere, no table, no reference city, no zones, no definition. The migratory digest sends hunters to NOAA's calculator for "your specific location". Model: local sun at the hunter's spot (`method: 'local'`). Confidence: high on the model, with one gap: I could not read the current text of the night-hunting statute (§ 49-7-59).**

- **VERIFIED: the agency's statewide hours, in plain sun offsets.** [GEN] "Legal Shooting Hours": "Legal shooting hours for resident game are one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset. Legal shooting hours for migratory birds are one-half (1/2) hour before sunrise to sunset." The same two sentences appear in [EREG] hunting-regulations-requirements, "Shooting Hours".
- **VERIFIED (2019 text) / UNVERIFIED (current): the statute is a night-hunting ban, not an hours grant.** [HB1124] reprints § 49-7-59(1) as it stood in 2019: "it is unlawful for any person to hunt any wild animal or wild bird … during the night, from one-half (1/2) hour after sunset to one-half (1/2) hour before sunrise, either with or without the use of a light, except: (a) Beavers, bobcats, fox, opossums, nutria and raccoons; and (b) Coyotes by a landowner, agricultural leaseholder or his designated agent on lands owned or leased by the owner or leaseholder." The 30-before-sunrise / 30-after-sunset bound for resident game is this statute's window. Whether it has been amended since 2019 is **UNVERIFIED** (section 9).
- **VERIFIED: the rules themselves use the same words.** [R9.1] B.1 (= [P2] PDF p.218): "When the open season on deer ends on a Friday, the season shall be extended until thirty (30) minutes after sunset on the following Sunday." WMA rules read e.g. "from one-half hour before sunrise until 12 p.m." ([P2] Rule 1.7, PDF p.19).
- **VERIFIED: the digest points to local times from NOAA, not a table.** [MIG] PDF p.9, "SUNRISE AND SUNSET": "Times for sunrise and sunset will vary slightly throughout the state." and "Exact sunrise and sunset times for your specific location can be found on the NOAA’s website at the following link: http://www.esrl.noaa.gov/gmd/grad/solcalc/".
- **VERIFIED (absence): no table, reference city or correction.** Searched [SEAS] (4 pp), [MIG] (9 pp), [P2] (218 pp) and the [EREG] page list (no sunrise page in its navigation) for "sunrise", "sunset", "table", "longitude", "Jackson": only the hours sentences above and WMA clauses turned up.
- **VERIFIED (absence): no definition of sunrise** (upper limb, refraction) in [P2]; the statute text in [HB1124] has none either.
- **Guide vs legal text:** they agree on the sun model. They differ on details in sections 3 and 9 (coyote at night, crow hours).

## 2. Time zones

- **VERIFIED: all of Mississippi is Central.** [CFR49] § 71.6(a): "The third zone, the central standard time zone, includes that part of the United States that is west of the boundary line between the eastern and central standard time zones described in § 71.5 and east of the boundary line between the central and mountain standard time zones described in § 71.7." In the south the § 71.5 line follows the Tennessee–Georgia, Alabama–Georgia and Florida–Georgia boundaries (§ 71.5(e): "westerly along that boundary to its junction with the Alabama-Georgia boundary; thence southerly along that boundary and the Florida-Georgia boundary"), so it lies east of Alabama; § 71.7 runs through the plains states. "Mississippi" appears nowhere in the part 71 text (searched). No county split; no `tzCounties`.
- **UNVERIFIED (absence): no place legally in one zone that keeps another.** I found none, but I did not search for local custom or the Mississippi Band of Choctaw Indians' lands.
- **VERIFIED (implied) DST observed.** No state statute was opened. [P2] Rule 5.2 (private-land alligator, PDF p.159) names the clock: "Starting at 12:00 Noon CDT on the last Friday in August". [CFR49] § 71.2(a): DST applies to "each State observing Daylight Saving Time"; the state's exemption status is not stated there (UNVERIFIED).
- **VERIFIED: no hunting-hours rule names a clock.** All WMA and refuge fixed times are bare ("12 p.m.", "2 p.m.", "noon"). With one zone statewide they read on local Central time: CDT until 2026-11-01, CST to 2027-03-14, CDT after (derived from 49 CFR 71.2's DST dates).

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, brant, coots, mergansers (regular season) | 30 min before sunrise | sunset | **VERIFIED** [MIG] PDF p.3 "Shooting hours for all migratory game birds are one-half hour before sunrise to sunset, except during the Light Goose Conservation order"; [SEAS] PDF p.4 same; [GEN]. Federal: [CFR20] § 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." |
| Youth, veterans and active military waterfowl days (Feb. 6-7, 2027) | 30 min before sunrise | sunset | **VERIFIED** [MIG] PDF p.3 "Bag limits and shooting hours during youth, veterans, and active military waterfowl hunt days are the same as during the regular season." |
| Early teal (Sept. 19-27, 2026) | **30 min before sunrise** (not sunrise) | sunset | **VERIFIED** by the "all migratory game birds" sentence above; **VERIFIED absence** of a sunrise-only teal rule (searched [MIG], [SEAS] for "sunrise": only the general sentence and LGCO lines). |
| September Canada goose (Sept. 1-30, 2026) | 30 min before sunrise | sunset | **VERIFIED** as teal. |
| Light goose conservation order (4 windows, section 5) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [SEAS] PDF p.4 "Shooting hours are from ½ hour before sunrise to ½ hour after sunset"; [MIG] PDF p.3 "allows hunting light geese until 30 minutes after sunset". Free permit. |
| Mourning and white-winged dove | 30 min before sunrise | sunset | **VERIFIED** (general migratory sentence). **VERIFIED absence: no noon or afternoon opener statewide** (searched [MIG], [SEAS] dove entries for "noon", "12", "p.m."). A 2019 bill to bar dove hunting until 12:01 p.m. exists ([HB1124] (2), underlined = proposed); its fate is UNVERIFIED, but the 2026-27 documents print no such rule. Afternoon dove hours exist on WMAs and enrolled private dove fields (sections 4, 6). |
| Woodcock, snipe, rails, gallinules | 30 min before sunrise | sunset | **VERIFIED** (general migratory sentence). |
| Crow | **conflict**: rule none; seasons sheet 30 min before sunrise to sunset | | **VERIFIED both**: [P2] Rule 4.2 (PDF p.158) gives season and methods only ("From the first Saturday in November through the last day of February next following"; no hours, searched). [SEAS] PDF p.4 lists "Crows" in the "Migratory Game Birds" table whose footnote reads "Shooting hours for all migratory game birds are from one-half hour before sunrise to sunset". [CFR20] § 20.133 sets no hours. Statute floor: no night hunting (2019 text). Open question 3. |
| White-tailed deer, every season and weapon | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GEN] "resident game" sentence; [R9.1] B.1 (extension "until thirty (30) minutes after sunset"). **VERIFIED absence**: [P2] Rule 2.2 (deer seasons, PDF pp.138-146) states no hours (searched "sunrise", "sunset"). |
| Wild turkey, spring and youth | 30 min before sunrise | **30 min after sunset** | **VERIFIED** via [GEN] "resident game"; **VERIFIED absence**: [R3.1] has no hours and no noon close (searched). [R9.1] B.2 extends turkey seasons "until thirty (30) minutes after sunset on the following Sunday". No fall turkey season (**VERIFIED**: [SEAS] lists only "Spring Turkey"; [R3.1] has only spring and youth). |
| Squirrel, rabbit, bobwhite quail | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GEN] "resident game"; [R4.1] has no hours (searched); [R9.1] B.3 same extension wording. |
| Raccoon, opossum, bobcat, fox, beaver, nutria, coyote | **day or night**, except **no night hunting during the spring turkey season** | | **VERIFIED (guide)** [EREG] hunting-regulations-requirements: "Raccoons, foxes, opossums, beavers, nutrias, coyotes, and bobcats may be legally hunted at night, with or without the use of a light and with or without dogs, except during the spring turkey season. Hunters may hunt raccoon with dogs during the spring turkey season with a permit issued from MDWFP." **Legal text differs on coyote**: 2019 § 49-7-59(1)(b) lets only "a landowner, agricultural leaseholder or his designated agent" hunt coyotes at night (open question 2). Daytime hunting of these follows the season, no stated hours. Night weapons: "handguns or rifles using no larger than .22 standard rim-fire cartridges (no 22 magnums) and shotguns with shot no larger than No. 6" ([GEN] "Weapons and Loads"). |
| Nuisance animals (nutria, beaver, fox, skunk, coyote, wild hog) on private land, by landowner/leaseholder or written-permission agent | any hour, year-round | | **VERIFIED** [P2] Rule 7.1 B.1-2 (PDF p.179): "Landowners and any leaseholders may hunt nuisance animals year-round at any time of day or night with no weapon/caliber restrictions on property titled in their name or otherwise owned, or leased by them." Others hunting hogs at night: not covered by the 2019 statute's exception list (UNVERIFIED reading). |
| Black bear | no season (protected) | | **VERIFIED** [GEN] lists "Black bear" among protected species; [P2] Rule 1.1 FF "Bears are State protected". |
| Elk | no season | | **VERIFIED absence** in [SEAS] and the [P2] chapter list. |
| Falconry | migratory: 30 min before sunrise to sunset (federal); other game: not found | | **VERIFIED** [CFR20] § 20.109: "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations." No falconry chapter in [P2] (chapter list checked); state falconry rules not located (UNVERIFIED). |
| Frog (Apr. 1-Sept. 30), alligator (special night seasons) | night seasons | | **VERIFIED** [R4.1] A "Only 25 may be taken in any one night"; [P2] Rules 5.2-5.4. Out of scope for a gun-hours app. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): no opening-day late start, noon opener, early close, or weekday/Sunday closure statewide** for waterfowl, dove, deer, turkey or small game. Searched [SEAS], [MIG], [R3.1], [R4.1], [P2] Rule 2.2 for "noon", "p.m.", "Sunday", "Monday" etc.: hits are only the season-date roll rules below and land-specific rules (section 6).
- **VERIFIED: light goose order changes the close on its dates only** (30 min after sunset): Oct. 1-Nov. 12, Nov. 30-Dec. 3, 2026; Feb. 1-5 and Feb. 8-Mar. 31, 2027 ([MIG] PDF p.3). These windows sit in the gaps between goose segments and the youth days.
- **VERIFIED: season-end roll-over keeps the 30-after-sunset close.** [R9.1] B.1-4: deer, quail, turkey, small game and furbearer seasons ending on a Friday are "extended until thirty (30) minutes after sunset on the following Sunday"; A: a Sunday opener moves to Saturday. [R9.1] C: this applies "to private lands and open public lands", not WMAs. Already folded into the [SEAS] dates (e.g. spring turkey to May 2, 2027). **DISPUTED: see 11.1**
- **VERIFIED (guide): spring turkey season switches furbearers to day-only.** [EREG] (quoted in section 3): night hunting of raccoon, fox, opossum, beaver, nutria, coyote, bobcat is not allowed "during the spring turkey season" (2027: Mar. 15-May 2; whether the Mar. 8-14 youth turkey week counts is open question 4). [P2] Rule 7.1 E: "Nuisance animals may not be hunted or pursued with dogs during the open spring turkey season."
- **VERIFIED: Private Lands Dove Field Program** (enrolled private fields, by permit): [P2] Rule 4.3 A (PDF p.159): "Hunting is allowed on Mondays, Wednesdays, and Saturdays after 12:00 PM, during the first two dove seasons only." For 2026-27 that is Sept. 5-Oct. 4 and Oct. 24-Nov. 22 (derived from [SEAS]). No field list or GIS layer found (section 6e).
- **VERIFIED: WMA first-season dove starts at 2 p.m.** on many WMAs (section 6a); statewide dove has no such rule.
- **VERIFIED: youth seasons share the hours.** Youth deer (from Nov. 7), youth squirrel (Sept. 24-30), youth turkey (Mar. 8-14, 2027) and youth waterfowl days change who may hunt, not the hours (no hours text in [P2] Rules 2.2 A.6, 3.1 D, 4.1 D.3; [MIG] PDF p.3 for waterfowl).
- **No zone- or county-scoped hours.** Deer Management Units (Delta, Hills, Southeast, North Central) change dates and bag only ([SEAS] PDF p.2); duck/goose/dove seasons are statewide single-zone ([MIG] PDF p.2, "Statewide" for dove; one date list for ducks). **VERIFIED.** **DISPUTED: see 11.3**

## 5. 2026-27 season dates

All from [SEAS] (PDF page given) and, for migratory birds, [MIG] PDF p.2-3; ✓ = I checked the date against the rule formula in [P2]/[R3.1]/[R4.1] (derived weekday checks).

| Season | Dates | Source |
|---|---|---|
| Ducks, mergansers, coots | Nov. 27-29; Dec. 4-6; Dec. 9, 2026-Jan. 31, 2027 | [MIG] p.2; [SEAS] p.4 **DISPUTED: see 11.3** |
| Geese (Canada, white-fronted, light) and brant | Nov. 13-29; Dec. 4-6; Dec. 9, 2026-Jan. 31, 2027 | same |
| September Canada goose | Sept. 1-30, 2026 (closed on Roebuck Lake, Leflore Co.) | same |
| Early teal | Sept. 19-27, 2026 | same |
| Youth / veterans / active military waterfowl | Feb. 6-7, 2027 | [MIG] p.3 |
| Light goose conservation order | Oct. 1-Nov. 12; Nov. 30-Dec. 3, 2026; Feb. 1-5; Feb. 8-Mar. 31, 2027 | [MIG] p.3; [SEAS] p.4 |
| Dove (statewide) | Sept. 5-Oct. 4; Oct. 24-Nov. 22, 2026; Dec. 26, 2026-Jan. 24, 2027 | [MIG] p.2 |
| Woodcock / snipe | Dec. 18, 2026-Jan. 31, 2027 / Nov. 14, 2026-Feb. 28, 2027 | [MIG] p.2 |
| Rails, gallinules | Sept. 1-30 and Nov. 22-Dec. 31, 2026 | [MIG] p.2 **DISPUTED: see 11.3** |
| Crow | Nov. 7, 2026-Feb. 28, 2027 ✓ (first Saturday in Nov.) | [MIG] p.2; [P2] Rule 4.2 **DISPUTED: see 11.3** |
| Deer, Delta / North Central / Hills DMUs | velvet archery (permit) Sept. 11-13; archery Oct. 1-Nov. 20; youth from Nov. 7 (private: to Jan. 31); antlerless primitive (private) Nov. 9-20; gun with dogs Nov. 21-Dec. 1; primitive Dec. 2-15; gun without dogs Dec. 16-23; gun with dogs Dec. 24, 2026-Jan. 20, 2027; archery/primitive Jan. 21-31, 2027 | [SEAS] p.2; [P2] Rule 2.2 A.5 |
| Deer, Southeast DMU | archery Oct. 15-Nov. 20; then as above (no early antlerless primitive), plus youth and archery/primitive (legal bucks) Feb. 1-15, 2027 | [SEAS] p.2 |
| Spring turkey 2027 | youth Mar. 8-14; regular Mar. 15-May 2, 2027 ✓ (Mar. 15 is a Monday; May 1 is a Saturday, so "extended through the Sunday immediately following") | [SEAS] p.3; [R3.1] A, D.1. **Published**: the rule is a formula and [SEAS] prints 2027 dates. |
| Squirrel | youth Sept. 24-30; Oct. 1, 2026-Feb. 28, 2027; spring May 15-June 1, 2027 | [SEAS] p.3; [R4.1] D |
| Rabbit | Oct. 17, 2026-Feb. 28, 2027 ✓ (Saturday nearest Oct. 15) | [SEAS] p.3; [R4.1] F |
| Bobwhite quail | Nov. 26, 2026-Mar. 7, 2027 ✓ (Thanksgiving to first Sunday in March) | [SEAS] p.3; [R4.1] E |
| Raccoon (summer) | July 1-Sept. 30, 2026 (and July 1, 2027 opens next year's) | [SEAS] p.3; [R4.1] B |
| Raccoon, opossum, bobcat | Oct. 1-31 (food and sport); Nov. 1, 2026-Mar. 15, 2027 | [SEAS] p.3; [R4.1] C |
| Trapping | Nov. 1, 2026-Mar. 15, 2027 | [SEAS] p.3 |
| Frog | Apr. 1-Sept. 30 | [SEAS] p.3 |

WMA seasons differ from these and are set in each WMA rule ([R9.1] C); not tabulated here.

## 6. Land with its own hours or closures

All times are on local Central time (section 2). Counties are from each rule's own heading ("A. Regulations for … in X County") in [P2] (**VERIFIED**), except Shipland and Deviney, whose headings do not name a county; theirs come from the [MIG] PDF p.4 area list (**VERIFIED**). **DISPUTED: see 11.2** I cross-checked every county by intersecting the WMA's extent in [GIS] layer 2 with Census TIGERweb counties (derived; all agree).

### 6a. WMAs with their own daily hours (40 Miss. Admin. Code Pt. 2, Rule 1.x, in [P2])

| WMA | Rule ([P2] PDF p.) | County | Own hours (verbatim core) | Days / scope |
|---|---|---|---|---|
| Canal Section and John Bell Williams | 1.7 (p.19) | Itawamba, Monroe, Prentiss, Tishomingo | waterfowl "from one-half hour before sunrise until 12 p.m." | gear out by 1 p.m.; river-gauge closures (6c) |
| Divide Section | 1.9 (p.25) | Tishomingo, Prentiss | waterfowl "until 12 p.m."; dove "from 2 P.M. – sunset during the first season" | |
| Leroy Percy | 1.11 (p.30) | Washington | dove "from 2 p.m. until sunset on opening day" | first season Wed/Sat only after youth opener |
| Mahannah | 1.12 (pp.34-35) | Issaquena, Warren | waterfowl "Shooting hours end at 12 p.m."; dove "daily from 2 p.m. until sunset during the first dove season" | draw hunts |
| Malmaison | 1.13 (p.38) | Grenada, Carroll, Leflore | "Waterfowl hunting closes at noon, except during the Youth, Veterans, and Active Military waterfowl hunt" | |
| Okatibbee | 1.15 (p.43) | Lauderdale, Kemper | waterfowl "Shooting hours end at 12 p.m." (season table) | |
| O'Keefe | 1.16 (p.47) | Quitman | "Waterfowl hunting closes at 12 p.m."; dove "opening day are 2:00 p.m. until sunset" | |
| Shipland | 1.21 (p.61) | Issaquena | dove "Hunting hours the first season are 2:00 pm until sunset" | |
| Sunflower | 1.23 (p.66) | Sharkey | "Shooting hours end at 12:00 noon in the greentree reservoir, except during the youth, veterans, and active military waterfowl hunt" | **sub-area only** |
| Twin Oaks | 1.24 (p.70) | Sharkey | waterfowl "Shooting hours end at 12 p.m." | Saturdays through Dec. 31; Mon/Wed/Sat after |
| Black Prairie | 1.28 (p.82) | Lowndes | dove "from 2 p.m. - sunset, on Wednesdays and Saturdays only, during the first season only"; youth hunt "Sept. 7, 2026, from 2 p.m. - sunset" | |
| Hell Creek | 1.29 (p.86) | Union, Tippah | dove "from 2 p.m. – sunset during the first season" | |
| Trim Cane | 1.30 (pp.88-89) | Oktibbeha | waterfowl "one half hour before sunrise until 12 p.m."; dove "2 p.m. – sunset on Wednesdays and Saturdays during the first season only" | |
| Harvey Moss at Tuscumbia | 1.32 (pp.94-95) | Alcorn | waterfowl **Unit 1** "until 3 p.m."; **Unit 2** "until 12 p.m."; dove Unit 2 "2 p.m. – sunset during the first season" | **unit-scoped**; gauge closure |
| Muscadine Farms | 1.34 (p.98) | Washington | "Shooting hours for waterfowl end at 12 p.m."; "first season dove hunting shooting hours are from 2 p.m. until sunset" | |
| Yockanookany | 1.35 (p.101) | Attala | dove "2 p.m. – sunset on Wednesdays and Saturdays during the first season" | |
| Charles Ray Nix | 1.36 (p.104) | Panola | dove "opening day are 2:00 p.m. until sunset" | |
| Sky Lake | 1.37 (pp.105, 107) | Humphreys, Leflore | "Waterfowl hunting closes at 12 p.m." | waterfowl Sat/Sun/Wed only |
| Howard Miller | 1.38 (p.109) | Issaquena | waterfowl "end at 12 p.m., except during the youth, Veterans, and Active Military waterfowl hunt"; dove from 2 p.m. (first season) | |
| Charlie Capps | 1.40 (p.113) | Bolivar | "Shooting hours for waterfowl end at 12 p.m." | |
| William C. (Billy) Deviney | 1.41 (p.116) | Sunflower | waterfowl "end at 12 p.m."; opening-day dove "beginning at 2:00pm" (permit) | |
| Phil Bryant | 1.46 (p.132) | Issaquena, Warren | "Shooting hours end at 12 p.m. for all hunt units" | Ten Point and Goose Lake no-draw Mon/Tue/Wed; gauge-dependent opening |

All quotes **VERIFIED** in [P2] at the page shown. "First season" dove in 2026-27 = Sept. 5-Oct. 4, 2026 (derived from [SEAS]); dove openers above are therefore past for this year but the 2 p.m. rule held through Oct. 4.

### 6b. National Wildlife Refuges with their own hours (50 CFR 32.43, [CFR32])

| Refuge | Cite | County ([MIG] p.4) **DISPUTED: see 11.3** | Own hours (verbatim) |
|---|---|---|---|
| Bogue Chitto NWR | 32.43(a)(1)(ii), (a)(2)(viii) | Pearl River (refuge also in Louisiana; same zone) | duck, merganser, teal, goose, gallinule "from 1/2 hour before legal sunrise until 2 p.m. of the State seasons, including during the State teal season, State youth waterfowl season, State veterans season, and special light goose conservation season"; "We only allow quail hunting until 2 p.m." |
| Coldwater River NWR | 32.43(b)(1)(ii)-(iii) | Quitman | "Hunters may enter the refuge at 4 a.m. and must exit the refuge no later than 12 p.m. (noon)"; migratory birds "only on Wednesdays, Saturdays, and Sundays" |
| Dahomey NWR | 32.43(c)(1)(iii) | Bolivar | waterfowl, rail, snipe incl. LGCO "only on Wednesdays, Saturdays, and Sundays ending at 12 p.m. (noon)" |
| Sam D. Hamilton Noxubee NWR | 32.43(j)(1)(iv), (viii); (j)(2)(ii) | Noxubee | waterfowl incl. LGCO "only on Wednesday and Saturdays ending at 12 p.m."; "We allow raccoon and opossum hunting between the hours of legal sunset and legal sunrise" |
| Tallahatchie River NWR | 32.43(l)(1)(iii) | Tallahatchie | waterfowl, rail, snipe incl. LGCO "only on Wednesdays, Saturdays, and Sundays ending at 12 p.m. (noon)" |

All **VERIFIED** in [CFR32]. Eight other Mississippi refuges in 32.43 (Hillside, Holt Collier, Mathews Brake, Morgan Brake, Panther Swamp, St. Catherine Creek, Theodore Roosevelt, Yazoo) state no hunting-hour change but require hunters to "remove all decoys, blind material, and harvested waterfowl from the area no later than 1 p.m. each day" (e.g. 32.43(e)(1)(v)). That forces a de facto end before 1 p.m. without setting one; treat as text (open question 7). Grand Bay NWR has no hours clause. Refuge brochures were not opened (UNVERIFIED).

### 6c. Closures and access rules (summary, not drawn)

WMA rules also carry many day-of-week limits (waterfowl only on set weekdays at Twin Oaks, Sky Lake, Phil Bryant units; draw-only waterfowl at Mahannah, Trim Cane, Harvey Moss Unit 2), 1 p.m. check-out or gear-out deadlines, "no entry prior to 1:00 p.m. on opening day" for dove fields, and gauge-driven closures (Canal Section: "closed for 24 hours … when the 5 a.m. Tombigbee River gauge at Fulton reads 16" ft, Rule 1.7; Harvey Moss: "closed when the Tuscumbia River gauge at Corinth reads 14.0 ft. or higher", Rule 1.32; Phil Bryant: Steele Bayou gauge, Rule 1.46). On **every** WMA, [P2] Rule 1.1 S-T (PDF p.3): raccoon, opossum and bobcat "without dogs during daylight hours and with dogs from one-half hour after sunset until 4 a.m."; "Beavers, Coyotes, and Hogs may be killed during daylight hours only". "Daylight hours" is undefined (open question 5). WMA seasons and dates are set per area ([R9.1] C). All **VERIFIED** at the cites given. Corps of Engineers lakes, national forests outside WMAs, state parks (40 Miss. Admin. Code Part 6) and tribal land were not researched (UNVERIFIED).

### 6d. GIS

- **VERIFIED: MDWFP WMA boundary layer exists and answers queries.** https://arcgis.mdwfp.com/arcgis/rest/services/Public/Public_WMA_Data/MapServer/2 ("WMA PROPERTY BOUNDARY", polygons, MapServer, capabilities "Map,Query,Data", maxRecordCount 1000). Fields: `OBJECTID`, `TYPE`, `Name`, `FROM_DESC`, `state_owned`, `COMM_DISTRICT`. 564 features; `TYPE` values include "WMA" (136), "Greentree" (8, all `Name` "SUNFLOWER WMA"), "Greentree System" (Twin Oaks), "Waterfowl" (Trim Cane 7, Malmaison 2, O'Keefe 1), "IMPOUNDMENT" (Deviney 5), "Refuge", "NO Hunting", "PRIVATE" (inholdings). **Every WMA in 6a is present by `Name`** (Harvey Moss as "TUSCUMBIA WMA", Deviney as "WILLIAM (BILLY) C. DEVINEY  WMA" with a double space, Muscadine Farms and Phil Bryant as several "… WMA - <unit>" names). No county field; no hours attribute.
- **VERIFIED: the layer does not hand out geometry.** Queries with `returnGeometry=true` return attributes only (`f=json`), and `f=geojson` returns `"geometry":null`; `returnExtentOnly=true` works. Polygons would need another route (MDWFP data request, or the map image). Layer 4 "WMA DOVE FIELDS" (31 features, field `WMA`) covers WMA dove fields only; geometry not tested. Layer 7 "MDWFP DEER ZONES", layer 6 CWD zones also exist.
- **Not found**: Harvey Moss Unit 1 vs Unit 2 split as attributes; Sunflower greentree is present only as `TYPE` "Greentree"; no layer of Private Lands Dove Field Program fields.
- **VERIFIED: USFWS refuge boundaries** — `FWSInterest_Simplified_Authoritative/FeatureServer/0` returns `ORGNAME` "BOGUE CHITTO NATIONAL WILDLIFE REFUGE", "COLDWATER RIVER …", "DAHOMEY …", "SAM D. HAMILTON NOXUBEE …", "TALLAHATCHIE NATIONAL WILDLIFE REFUGE" (ORGCODEs 43616, 43676, 43635, 43620, 43645), with polygon geometry.

## 7. Validity and publication timing

- **VERIFIED: no licence year.** [LIC]: e.g. Sportsman's License "Valid one year from license start date"; All Game "valid for one year from license start date". State waterfowl stamp "valid for one year from date of purchase"; federal stamp "July 1 through the following June 30" ([MIG] p.8).
- **VERIFIED: the regulation year is the season year.** [SEAS] "2026–2027 Hunting Seasons" (Sept. 1, 2026 to June 1, 2027 spring squirrel; summer raccoon from July 1, 2026); [MIG] "2026-2027". [EREG] "Mississippi Outdoor Digest 2026–2027 Hunting Edition".
- **VERIFIED: rules are re-adopted each spring.** [R3.1], [R4.1] and the WMA rules carry "Revised/Updated April 2026"; MDWFP's final PDFs are dated May-June 2026 (metadata above). Effective dates are not printed in [P2]; UNVERIFIED (a third-party mirror labels last year's WMA rules "[Effective 6/30/2025]", not relied on).
- **VERIFIED: publication pattern in 2026**: migratory digest PDF created 2026-05-12; seasons sheet 2026-06-26; eRegulations pages "Last Updated: August 14, 2026". Expect the 2027-28 set around April-August 2027 (UNVERIFIED, inferred from one year).
- **Fit to REGS_2026 (Aug. 1, 2026-July 31, 2027)**: fits; the only July item is the summer raccoon season (no hours).

## 8. Official source list (pollable)

1. MDWFP seasons and bag limits (stable; links the yearly PDFs): https://www.mdwfp.com/wildlife-hunting/hunting-seasons-and-bag-limits
2. MDWFP general hunting rules (hours sentence): https://www.mdwfp.com/wildlife-hunting/general-hunting-rules-regulations
3. MDWFP rules record (final rule PDFs, incl. the yearly WMA compilation): https://www.mdwfp.com/rules-regulations-record ; proposed rules: https://www.mdwfp.com/proposed-rules-regulations
4. Outdoor Digest landing: https://www.mdwfp.com/mississippi-outdoors/mississippi-outdoor-digest -> https://www.eregulations.com/mississippi ; hours page https://www.eregulations.com/mississippi/hunting/hunting-regulations-requirements
5. Administrative Code, Title 40 Part 2 (whole part, one PDF): https://www.sos.ms.gov/adminsearch/ACCode/00000368c.pdf ; SOS code landing https://www.sos.ms.gov/regulation-enforcement/administrative-code
6. MDWFP WMA pages: https://www.mdwfp.com/wildlife-hunting/wildlife-management-areas ; WMA closures (gauges) per rules: www.mdwfp.com/wma (cited in Rule 1.32; not opened)
7. 50 CFR 32.43: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.43 ; 50 CFR 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
8. GIS: https://arcgis.mdwfp.com/arcgis/rest/services/Public/Public_WMA_Data/MapServer (layers 2, 4); USFWS FWSInterest_Simplified_Authoritative/FeatureServer/0
9. Mississippi Legislature bill status (for § 49-7-59 amendments): https://billstatus.ls.state.ms.us/

## 9. Open questions / not verified

1. **Current text of Miss. Code § 49-7-59 (night hunting).** Only the 2019 text was read. Ruling: until someone reads the current section, use MDWFP's stated hours (30/30 resident game, 30/sunset migratory), which match the 2019 statute's window. Recommendation: accept; low risk for hours.
2. **Coyote at night.** [EREG] lets anyone hunt coyotes at night (outside spring turkey season); the 2019 statute lets only landowners, agricultural leaseholders and their agents do so; Rule 7.1 lets landowners and written-permission agents hunt nuisance animals "at any time of day or night". Recommend the stricter reading in the note: coyote at night only for landowners, leaseholders and their agents, unless the current statute says otherwise.
3. **Crow hours.** Rule 4.2 none; seasons sheet's migratory footnote 30 min before sunrise to sunset. Recommend the stricter: `SR(-30)`-`SS(0)`.
4. **"Spring turkey season" for the furbearer night ban**: does it include the youth week (Mar. 8-14, 2027)? Recommend yes (stricter): Mar. 8-May 2, 2027.
5. **"Daylight hours"** on WMAs (raccoon without dogs; beaver, coyote, hog) is undefined. Recommend sunrise to sunset as text only; or 30/30 to match resident game. Needs a ruling; it is text either way.
6. **Youth/veterans days on noon-close WMAs.** Malmaison, Sunflower and Howard Miller exempt the youth hunt from the noon close itself; Mahannah, O'Keefe, Charlie Capps, Deviney and Phil Bryant attach the exemption to the 1 p.m. check-out sentence; Canal, Divide, Okatibbee, Trim Cane, Sky Lake, Muscadine and Twin Oaks say nothing. Recommend: noon close on Feb. 6-7, 2027 except where the noon sentence itself carries the exemption.
7. **Refuges with "remove decoys by 1 p.m."** (eight NWRs): show as text, not as a close? Recommend text.
8. **Private Lands Dove Field Program** (after 12:00 PM Mon/Wed/Sat): no field list or layer found; recommend a note on the dove rule.
9. **Harvey Moss Unit 1 (3 p.m.) vs Unit 2 (noon)** and Sunflower's greentree-only noon close need sub-area polygons; MDWFP's layer has names/types but returns no geometry. Recommend asking MDWFP for the polygons or showing the whole-WMA stricter close (noon) with text.
10. **Mississippi Band of Choctaw Indians** reservation lands: own hunting code, not researched.
11. **DST**: inferred from Rule 5.2's "CDT", no statute opened.
12. **Not researched**: Corps of Engineers lake rules, national forest special rules beyond Rule 1.2, state parks (Part 6), falconry for non-migratory game, refuge brochures, Rule 1.2 (non-state WMAs) beyond hog clauses.

### Needs hand download

- Miss. Code Ann. § 49-7-59 (current): the official public code is hosted on LexisNexis (`advance.lexis.com`, linked from the Legislature); a plain fetch returned only a JavaScript application shell (3.6 KB, no statute text). Not a refusal, but unreadable without a browser. No archive copy sought.

## 10. Engine fit

Read (read-only) the header comment and helpers of `ducktyping/public/shooting-hours-states.js` (lines 1-90) and the KY (664-740) and PA (742-814) entries.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz` omitted (CT), no `tzCounties`/`tzSplit`; `regs: REGS_2026`.
- `waterfowl` `SR(-30)`-`SS(0)` covering ducks, geese, teal, September goose, youth days, dove, woodcock, snipe, rails, gallinules (no sunrise teal, no dove adjust).
- `lightgoose` `SR(-30)`-`SS(30)`, `season: [[D(2026,10,1),D(2026,11,12)],[D(2026,11,30),D(2026,12,3)],[D(2027,2,1),D(2027,2,5)],[D(2027,2,8),D(2027,3,31)]]`.
- `deer` and `turkey` and `small` `SR(-30)`-`SS(30)`; turkey `season` Mar. 8-May 2, 2027 (note that it closes 30 min after sunset, no noon close).
- `crow` `SR(-30)`-`SS(0)`, `season: [D(2026,11,7), D(2027,2,28)]` (pending ruling 3).
- `none: true` rule for raccoon/opossum/bobcat/fox/beaver/nutria/coyote/hog with the night and spring-turkey text.
- Site waterfowl noon closes and the Harvey Moss Unit 1 3 p.m. close: `siteRules` `{ rules: ['waterfowl','lightgoose'], own: true }` keyed to MDWFP layer 2 names, `CLOCK(12)`/`CLOCK(15)`, like KY's `'ky-waterfowl'`. NWR noon/2 p.m. closes: same, keyed to the USFWS layer (KY's `'ky-refuge'` pattern).
- Sources/watch map onto section 8.

**Needs something new**
1. `weekday-site-closure` — waterfowl only on set weekdays at Twin Oaks (Sat to Dec. 31, then Mon/Wed/Sat), Sky Lake (Sat/Sun/Wed), Phil Bryant no-draw units (Mon/Tue/Wed), Coldwater River and Dahomey and Tallahatchie NWRs (Wed/Sat/Sun), Noxubee NWR (Wed/Sat); WMA dove Wed/Sat at Black Prairie, Trim Cane, Yockanookany, Leroy Percy.
2. `site-clock-open` — a fixed **opening** time on a site within a date window: WMA dove "2 p.m. – sunset" for the first season (Sept. 5-Oct. 4) or opening day only, depending on the WMA; Private Lands Dove Field Program after 12:00 PM (no polygon: text only).
3. `sub-site-polygon` — hours that hold on part of a WMA only (Sunflower greentree reservoir; Harvey Moss Unit 1 vs Unit 2). Layer 2 carries the sub-areas by `TYPE` but serves no geometry.
4. `gis-geometry-withheld` — MDWFP's public WMA layer returns attributes and extents but null geometry; drawing any MS site needs another source.
5. `gauge-closure` — Canal Section, Harvey Moss and Phil Bryant open or close on river-gauge readings (text with a link; no live feed found).
6. `night-only-window` — WMA raccoon/opossum/bobcat with dogs from 30 min after sunset to 4 a.m. (Rule 1.1 S): text per standing ruling.
7. `tribal-land` — Choctaw reservation lands not covered (open question 10).

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** Every saved PDF was re-extracted with `pdftotext` (layout and plain) and searched page by page (PDF page index = form-feed count); HTML pages were stripped to text. For edition checks I fetched the live landing pages (MDWFP seasons page, rules record, proposed rules, general rules, Outdoor Digest landing, eRegulations hours page) and every main PDF they link, plus the SOS Part 2 PDF, with curl, and compared SHA-1 hashes with the saved copies. eCFR: versioner `versions` API for the latest amendment dates of 49 CFR 71, 50 CFR 20 and 50 CFR 32.43, and a fresh 49 CFR 71 download at 2026-12-03 (byte-identical to the saved 2026-12-01 file); I read §§ 71.2, 71.5, 71.6 myself. Statute: the Mississippi Legislature's "Report of All Measures" XML for 2019-2026 (billstatus.ls.state.ms.us), filtered by short title, then the enrolled ("As Sent to Governor") PDFs of 2026 SB 2420, 2025 SB 2276, 2024 HB 1206 and 2023 HB 979. GIS: live queries to the MDWFP layer 2 and the USFWS FWSInterest layer. I also downloaded MDWFP's live 2026-27 Rule 2.2 (deer) to compare with [P2] Rule 2.2 (word-identical; no hours text). Nothing new was saved into the sources folder because no live file differed from its saved copy.

**Result.** I checked 94 claims: all of sections 1-4, every hours or clock claim in sections 5-6 (all 22 WMA rows and their counties, all 5 refuge rows, the 8-refuge 1 p.m. clause, Grand Bay), all section 5 dates, and the 6c/6d claims. 87 hold as worded. Every quote I checked is verbatim at the cited page, apart from the page slips in 11.3. All derived dates recompute: first Saturday in Nov. 2026 = Nov. 7; Saturday nearest Oct. 15, 2026 = Oct. 17; Thanksgiving = Nov. 26; first Sunday in March 2027 = Mar. 7; Mar. 15, 2027 = Monday; May 1, 2027 = Saturday; Mar. 8, 2027 = Monday; Sept. 11, 2026 = Friday; youth deer start (Saturday two weeks before Nov. 21) = Nov. 7; gun-with-dogs days 11 + 28 = 39; DST ends 2026-11-01 and starts 2027-03-14.

### Disputed

1. **Season-end rollover (section 4, third bullet).** The sheet says: [R9.1] B extends seasons "ending on a Friday", with spring turkey to May 2, 2027 as its example. The law now in force covers **Friday or Saturday**. 2026 SB 2420 (enrolled text, "03/19 Approved by Governor", "This act shall take effect and be in force from and after its passage") amends Miss. Code § 49-7-31(1)(g): "When the open season on deer ends on a Friday or Saturday, the season shall extend until thirty (30) minutes after sunset on the following Sunday". It makes the same change in § 49-7-31.2(a) (quail), (c) (turkey), § 49-7-31.3(a)-(b) (squirrel, rabbit) and § 49-7-31.4(3) (furbearers, including summer raccoon). The 2026-27 rules agree: [R4.1] B.3, C.5, D.4, F.3 say "When the season ending date falls on a Friday or a Saturday, the season shall be extended through the Sunday immediately following". [R3.1] A says "If May 1 falls on a Friday or Saturday, the season shall be extended through the Sunday immediately following". [R9.1] ("Promulgated September 2020", citing 2020 SB 2723) is stale on this point. The May 2 turkey date cannot come from [R9.1] B.2: May 1, 2027 is a Saturday. It comes from [R3.1] A and § 49-7-31.2(c). No 2026-27 date changes: the only statewide season ending on a Saturday is quail under the statute's "first Saturday in March" (Mar. 6), and that rolls to Mar. 7, the same date [R4.1] E gives. Raccoon ends Oct. 31 (Saturday), but the next raccoon season opens Nov. 1. Any formula in the engine must still use Friday **or Saturday**, with the close at 30 minutes after sunset on Sunday.
2. **Shipland and Deviney county source (section 6 intro).** The sheet says their headings do not name a county. Both do. [P2] p.60: "RULE 1.21 SHIPLAND WMA REGULATIONS. 12. Regulations for Shipland Wildlife Management Area in Issaquena County". p.114: "A. Regulations for William C. (Billy) Deviney Wildlife Management Area in Sunflower County." The county values in 6a are right; only the stated source is wrong.
3. **Page citations to [MIG].** The ducks/mergansers/coots dates, crows and rails are on [MIG] PDF **p.3** ("CROWS: November 7, 2026 – February 28, 2027", "RAILS: September 1, 2026 …", "DUCKS, MERGANSERS, and COOTS: November 27, 2026 …"), not p.2 (gallinules, geese, dove, teal, woodcock and snipe are on p.2). The refuge county list ("U.S. Fish and Wildlife Service National Wildlife Refuges … 34. Bogue Chitto NWR Pearl River …") is on **p.5**, not p.4 (p.4 holds the MDWFP-area list). Dates and counties are correct.

### Could not re-open

- **Current text of Miss. Code § 49-7-59.** It is hosted on LexisNexis. I did not read it. Indirect evidence: 2019 HB 1124, the only source of the quoted text, "Died In Committee" on 02/05/2019, so its proposed dove clause (2) never became law. In the 2020-2026 measure indexes, the only enacted bill whose short title concerns night hunting is 2023 HB 979, and it amends § 49-7-95 (lights, FLIR, wounded-game recovery), not § 49-7-59. A title search can miss amendments, so the section 3 and section 9 caveats stand.
- **SOS Administrative Code landing page** (https://www.sos.ms.gov/regulation-enforcement/administrative-code): curl got a Cloudflare "Attention Required" 403 page, and I did not try to get around it. An Internet Archive copy dated 2026-11-04 exists (web.archive.org/web/20261104210815/…); I did not rely on it. The Part 2 PDF itself downloaded live (HTTP 200) and is byte-identical to [P2]. MDWFP's own pages (seasons, rules record, general rules, digest landing) all link to that SOS page.

### Omissions found

1. **Statutory rollover close (see 11.1).** The statute itself sets "until thirty (30) minutes after sunset on the following Sunday" for Friday or Saturday ends (§§ 49-7-31(1)(g), 49-7-31.2(a),(c), 49-7-31.3, 49-7-31.4(3), as amended by 2026 SB 2420). The sheet cites only the 2020 rule.
2. **WMA deer hours on sub-areas.** O'Keefe (Rule 1.16 B.2, [P2] p.46): "No deer hunting in flooded greentree reservoir prior to 1 p.m." Harvey Moss Unit 2 (Rule 1.32 B.6, p.94): once waterfowl draws begin, "On Wednesday and Saturday, archery hunting, youth gun hunting, and scouting will be allowed after 1 p.m." Neither is in 6a or 6c.
3. **Muscadine Farms dove days** (Rule 1.34, p.98): youth dove hunt "Sept. 5, 2026, from 2 p.m. until sunset", then "Saturdays, Sundays, Tuesdays, and Thursdays only from Sept. 6, 2026 at 2 p.m. until sunset for the remainder of the first statewide dove season". The weekday limit is missing from 6a and from engine item 1.
4. **Youth-day exemptions (open question 6).** Harvey Moss Unit 1's close carries the exemption itself ("until 3 p.m., except during the waterfowl youth, Veterans, and Active Military hunt", p.94), but the WMA is not listed. Sky Lake is listed as "say nothing", but its 1 p.m. removal sentence carries the exemption ("…removed from the WMA by 1 p.m., except during the Youth/Veteran/Active Military waterfowl hunt", p.107).
5. **"Daylight hours" defined elsewhere in Part 2.** Rule 5.2 (private-lands alligator, [P2] p.162) says "During daylight hours (from ½ hour prior to sunrise until ½ hour after sunset)" and "During nighttime hours (from ½ hour after sunset until ½ hour before sunrise)". This is relevant to open question 5, though it is not a general definition.
6. **Night firearm discharge from boats** ([EREG] hunting-regulations-requirements, citing § 49-7-45): "It is unlawful to discharge any firearm from a boat or other watercraft operating on the public waters of this state during night-time hours from 30 minutes after sunset until 30 minutes before sunrise", alligator seasons excepted. This limits the furbearer night rule on water.
7. **Wounded-deer recovery after hours** (§ 49-7-95(6) as amended by 2023 HB 979; [DEERPG] "Tracking and/or Retrieval of Wounded Deer after Legal Hunting Hours"). Tracking and dispatch into the night is lawful. Text only; no hours change.
8. **NWR daylight-only take.** Coldwater River (32.43(b)(1)(ix)) and Tallahatchie River (32.43(l)(1)(ix)): "We allow the take of beavers, coyotes, nutria, and feral hog during daylight hours only". Bogue Chitto (32.43(a)(3)): hog "from 1/2 hour before legal sunrise until 1/2 hour after legal sunset". There is also a guide-versus-law difference on refuge exit times: [EREG] wildlife-management-areas says North Mississippi refuge hunters "must exit no later than one hour after sunset", while 32.43(c)(1)(ii), (j)(1)(iv) and (l)(1)(ii) say "no later than 2 hours after legal sunset".
9. **Other dated or timed hunts.** Okatibbee handicapped hunt "starting at 12 p.m. on Jan. 29 and ending at 12: p.m. on Jan. 31" (Rule 1.15, p.44). Alligator public-waters and Pelahatchie Bay seasons open and close at "12 p.m." (Rules 5.3, 5.4; out of scope like 5.2).
10. **More gauge closures than the three in 6c/engine item 5.** Lake George (Rule 1.10, p.28), Mahannah (p.35), Sunflower (p.67) and Twin Oaks (p.70) also close on Steele Bayou or Vicksburg gauge readings.

### Edition check per main source

- [P2] SOS Title 40 Part 2 PDF: live file byte-identical (SHA-1 879edb18e2f5…), created 2026-11-17. It includes Rule 2.4 (finalized 2026-09), so it is current. Its chapter 1 is word-identical to [WMA-MDWFP]. **In force.** Its Rule 9.1 text is stale against the statute (11.1).
- [WMA-MDWFP] Rule 1.1 compilation (2026-06 FINAL): linked from the live rules record and byte-identical. **In force.**
- [R3.1] and [R4.1] (2026-05, "2026-27 … FINAL"): linked from the live rules record and byte-identical. **In force.**
- [R9.1] (2024-04 folder, "Promulgated September 2020"): linked from the live rules record and byte-identical. It is the current edition of the rule (no newer one listed, and no Part 2 proposals on the proposed-rules page), but statute amended in 2025 and 2026 now supersedes its Friday-only wording.
- MDWFP Rule 2.2 deer (2026-06 FINAL; not saved by the researcher): word-identical to [P2] Rule 2.2. **In force.**
- [SEAS] 2026-2027 hunting seasons PDF and [MIG] digest: the live seasons page links exactly these two files, and both are byte-identical. **In force.**
- [GEN] and [EREG] hunting-regulations-requirements: live text identical to the saved copies (only F5 session tokens differ); eRegulations still shows "Last Updated: August 14, 2026". **Current.**
- [CFR49], [CFR20], [CFR32]: the latest eCFR versions are 2016-10-17 (part 71), 2026-08-31 (part 20) and 2026-09-01 (32.43), all before the 2026-12-01 snapshot; titles 49 and 50 are up to date as of 2026-12-03. **Current.**
- [HB1124]: a 2019 introduced bill that died in committee. It is not law in force, and the sheet already labels it as 2019 text only.

## 12. Live check from hand downloads (2026-12-07)

The owner saved the current Miss. Code Ann. § 49-7-59 from the state's free-access code site on 2026-12-07 (`shooting-hours-sources/MS/hand/`; "Current with legislation from the 2026 Regular and First Extraordinary Sessions"; last amended by Laws 2005, ch. 373).

"(1) It is unlawful for any person to hunt any wild animal or wild bird during the night from one-half (½) hour after sunset to one-half (½) hour before sunrise, either with or without the use of a light, except: (a) Beavers, bobcats, fox, opossums, nutria and raccoons; and (b) Coyotes by a landowner, agricultural leaseholder or his designated agent on lands owned or leased by the owner or leaseholder."

- The current text is the 2019 text the sheet quoted from HB 1124: the section has not been amended since 2005. This closes the "Needs hand download" item and the one confidence gap in section 1.
- The statewide window (30 minutes before sunrise to 30 minutes after sunset) rests on the statute, so the agency's stated hours are confirmed in law.
- Coyote at night is limited by the statute to a landowner, agricultural leaseholder or designated agent on their own land. The guide's broader sentence ("coyotes ... may be legally hunted at night") does not carry that limit; the statute's does (ruling 1).

## Own-dates marking 2026-12-08

Ruling on "depth" (owner, 2026-12-08): land whose own season dates have not been read for this season claims no season there and says so (`ownDates: true`). Light read only; no dates modelled.

Marked, drawn (USFWS refuge layer, the outlines the land file already draws):
- Bogue Chitto NWR: deer, turkey, squirrel/rabbit/quail (`deer`, `turkey`, `small`). 50 CFR 32.43(a)(3)(viii): "We describe the dates for turkey hunts and deer general gun hunts, youth hunts, and veterans hunts in the refuge user brochure"; (a)(2)(vii): "We prohibit upland game hunting on days corresponding with refuge deer gun and primitive firearm hunts"; (a)(2)(i) dogs for rabbit and squirrel "on specific dates listed in the refuge hunt brochure". Brochure not on disk.
- Coldwater River NWR: deer. 32.43(b)(3)(v) "the opening of archery season on the refuge"; (b)(3)(iv) "general gun and primitive weapon hunts". (The weakest of the five: the paragraph implies refuge hunts without saying their dates are its own.)
- Dahomey NWR: deer. 32.43(c)(3)(iv) "up to 7 days prior to the hunt ... within 7 days after the refuge's deer season closes".
- Sam D. Hamilton Noxubee NWR: deer. 32.43(j)(3)(vi) "7 days prior to the hunt ... after the refuge's deer season closes".
- Tallahatchie River NWR: deer. 32.43(l)(3)(v) "7 days prior to the hunt ... after the refuge's deer season closes".

Marked, undrawn (MDWFP's WMA layer returns no geometry, 6d), in words:
- Every WMA: deer, turkey, small game. Rule 9.1 C ([R91] p.1): "Season opening and closing days on wildlife management areas ... shall still be set by the Commission ... and as set forth elsewhere in these rules"; each WMA rule 1.7-1.48 in [P2] carries its own season table (e.g. Canal Section, Rule 1.7, PDF p.16-17: "TURKEY - PERMIT ONLY March 15 - March 31", rabbit "Saturday nearest Oct. 15 - Feb. 28").
- Waterfowl by draw only, "See application for hunt dates": Mahannah (Rule 1.12, PDF p.34), Trim Cane (1.30, p.87), Harvey Moss Unit 2 (1.32, p.94), Muscadine Farms (1.34, p.97), Howard Miller (1.38, p.108), Charlie Capps (1.40, p.113), Billy Deviney (1.41, p.116). Phil Bryant's Backwoods unit draw was already in the words.

Left as words or unmarked:
- Every WMA stays words (no geometry served).
- Noxubee turkey: the refuge opens turkey (32.43(j)(3)) but no date language for it is on disk; keeps the statewide claim. Its refuge brochure would settle it.
- Small game on Coldwater River, Dahomey, Tallahatchie River and Noxubee: no date language in 32.43; statewide claim kept.
- The eight refuges the app does not draw (Hillside, Holt Collier, Mathews Brake, Morgan Brake, Panther Swamp, St. Catherine Creek, Theodore Roosevelt, Yazoo) and Grand Bay: not drawn (no own hours), not marked.
- No standing closure added.

## Gap pass 2026-12-09

Read from the saved sources only (no downloads, no new GIS requests). Each line: the fact, then where it is printed.

- Rails, gallinules, snipe and woodcock are four seasons with their own bag limits: [MIG] p.2 "WOODCOCK: December 18, 2026 – January 31, 2027", "SNIPE: November 14, 2026 – February 28, 2027", "GALLINULES (Common and Purple): September 1, 2026 – September 30, 2026 / November 22, 2026 – December 31, 2026"; p.3 "RAILS: September 1, 2026 – September 30, 2026 / November 22, 2026 – December 31, 2026"; [SEAS] p.4 lists "Gallinules (Common & Purple)", "Rails: Clapper and King", "Rails: Sora and Virginia", "Woodcock", "Snipe" as separate rows. Split in the app under ruling B13.
- Bobwhite quail has its own season row: [SEAS] p.3 "Bobwhite Quail Nov. 26 - Mar. 7"; squirrel "Oct. 1 - Feb. 28", rabbit "Oct. 17 - Feb. 28". Split from squirrel and rabbit under B13.
- Coldwater River NWR opens rails but not gallinules: 50 CFR 32.43(b)(1) "We allow hunting of migratory ducks, geese, mergansers, coot, rails, snipe, and woodcock".
- Dahomey and Tallahatchie River NWRs open rails and snipe (Wed/Sat/Sun to noon) but not gallinules; woodcock is open but not in the noon sentence: 32.43(c)(1), (l)(1) "duck, goose/geese, merganser, coot, rail, snipe, woodcock, and dove"; (c)(1)(iii), (l)(1)(iii) "waterfowl (ducks, teal, mergansers, coots, and geese), rail and snipe ... only on Wednesdays, Saturdays, and Sundays ending at 12 p.m. (noon)".
- Noxubee NWR opens gallinules (Wed/Sat to noon) but not rails: 32.43(j)(1) "duck, light and dark goose, merganser, woodcock, crow, gallinule (purple and common), snipe, and coot"; (j)(1)(viii) "waterfowl (duck, light and dark goose, merganser, coot, and gallinule) ... only on Wednesday and Saturdays ending at 12 p.m."
- Bogue Chitto NWR: gallinule to 2 p.m. (32.43(a)(1)(ii)); "We only allow quail hunting until 2 p.m." (32.43(a)(2)(viii)); "We will close the refuge to hunting (except waterfowl) and camping when the Pearl River reaches 15.5 feet (4.72 meters) on the Pearl River Gauge at Pearl River, Louisiana" (32.43(a)(2)(v), applied to big game by (a)(3)(i)); "We hold a special dog hog hunt in February ... We allow take of hog from 1/2 hour before legal sunrise until 1/2 hour after legal sunset" (32.43(a)(3)(iv)).
- Furbearers on the drawn refuges (none opens bobcat): Bogue Chitto "incidental take of feral hog, raccoon, armadillo, opossum, coyote, and nutria" (32.43(a)(1)(ix)), no bobcat, fox or beaver; Dahomey "quail, squirrel, rabbit, and raccoon" with "a valid general Special Use Permit (FWS Form 3-1383-G) to hunt raccoon" (32.43(c)(2), (c)(2)(i)), coyote, beaver, nutria and feral hog "incidental to other lawful hunting" (32.43(c)(1)(ix)); Tallahatchie River "quail, squirrel, rabbit, nutria and raccoon" (32.43(l)(2)), beavers, coyotes, nutria and feral hogs "during daylight hours only" (32.43(l)(1)(ix)); Noxubee "squirrel, rabbit, quail, opossum, and raccoon, and incidental take of coyote, fox, skunk, beaver, and nutria" (32.43(j)(2)), "raccoon and opossum hunting between the hours of legal sunset and legal sunrise" (32.43(j)(2)(ii)); Coldwater River opens none of raccoon, opossum, bobcat, fox (32.43(b)).
- Hell Creek WMA dove: [P2] p.86, Rule 1.29 B.11 "A youth dove hunt will be held on a designated field on the statewide opening day from 2 p.m. - sunset. After the youth dove hunt, dove hunting will be allowed from 2 p.m. – sunset during the first season, except during scheduled deer gun hunts. After the first season, dove hunting is allowed during the statewide season dates, except during special event days." Deer gun hunt in the first dove season: p.83 "Gun – Permit Only Oct. 1 Oct. 4" (the other gun hunts, Oct. 8-11, Oct. 15-18, Dec. 12-20 and senior gun Dec. 26-29, fall outside the first season). Special events: p.86 B.9.b "Special events will be restricted to the following dates: Oct. 22 – Nov. 13, Nov. 30 – Dec. 11, Jan. 3 – 10, Jan. 14 – 17, Jan. 28 – Jan. 31, Feb. 11 – 14, Mar. 1 – 7, Mar. 11 – 14." and B.9.c "The WMA is closed to all firearm hunting during special event dates." Inside the later dove seasons: Oct. 24-Nov. 13, Jan. 3-10, Jan. 14-17 (derived). The app shows them all shut (S1: whether an event is booked is not printed).
- Roebuck Lake: [MIG] p.2 "* - Roebuck Lake (Leflore County) is closed to Canada goose hunting." (the asterisk marks "*Canada Geese", every Canada goose season); [SEAS] p.4 "*Sept. Canada Goose season is closed on Roebuck Lake in Leflore County." The stricter, every Canada goose season, is shown (S1). No boundary layer on disk.
- WMA high water closing waterfowl too: Harvey Moss, [P2] p.95 Rule 1.32 B.16 "All hunting seasons are closed when the Tuscumbia River gauge at Corinth reads 14.0 ft. or higher"; Riverfront, p.121 Rule 1.44 B.13 "The WMA will be closed when the Mississippi River gauge at Arkansas City reads 26 feet or higher". Others close all but waterfowl (e.g. Canal Section p.18 "All hunting seasons (excluding waterfowl season) are closed for 24 hours ... when the 5 a.m. Tombigbee River gauge at Fulton reads 16.0 ft or higher"; also pp.28, 35, 50, 54, 62, 67, 70, 73, 133).
- Phil Bryant WMA, [P2] p.132 Rule 1.46 B.9: "Waterfowl hunting shall open daily on the Ten Point and Goose Lake units during the waterfowl season while the Steele Bayou Landside Gauge is at or above 82.0 feet."
- Still not on disk: the Bogue Chitto refuge user brochure (deer gun, youth, veterans and turkey hunt dates, dog dates, the February hog hunt dates), the North Mississippi refuges' and Noxubee's hunt dates, any WMA polygon (MDWFP layer 2 serves no geometry), the WMA dove field layer geometry (layer 4, not cached), a Roebuck Lake boundary, and USFWS outlines for the eight undrawn refuges (not cached).

## Owner decisions applied 2026-12-09

Decided by X25 and S1; no owner question.

- Hell Creek WMA dove, Sept. 5 (`ms-hellcreek-dove`): words only. Rule 1.29 B.11 ([P2] p.86): "A youth dove hunt will be held on a designated field on the statewide opening day from 2 p.m. - sunset. After the youth dove hunt, dove hunting will be allowed from 2 p.m. - sunset during the first season". The tell now says Sept. 5 is a youth dove hunt on a designated field and that on the strictest reading adults start Sept. 6; the site text says the same. Times and closed days are unchanged (2 p.m. from Sept. 5; shut Oct. 1-4 and on the special-event dates). Checks added for the tell and for Sept. 6.
- Noxubee NWR turkey: NOT APPLIED. 50 CFR 32.43(j)(3) opens turkey with no dates on disk, so the intent is an ownDates site rule for turkey on Noxubee alone, with the words "it sets its own turkey hunt dates; check the refuge's page". It cannot be built in this lane: a site rule only acts through a site line in the land file, and the only Noxubee own-dates line (`noxubee-own`) shares the rule `ms-nwr-deer-own` with Coldwater River, Dahomey and Tallahatchie River, which are shut to turkey (adding turkey there would claim "own turkey dates" on land that is closed to it). A rule with no site fails the standing "drawn, or marked undrawn" check, and marking it undrawn would be false. Needs, in scripts/shooting-hours-land/MS.py, `nwr_site('noxubee-turkey-own', 'ms-noxubee-turkey-own', 'noxubee')` plus the rule `'ms-noxubee-turkey-own': { rules: ['turkey'], ownDates: true, text: 'it sets its own turkey hunt dates; check the refuge’s page' }`, and the own-dates count check (5 drawn sites, 8 pairs) moved to 6 and 9.
- Refuge small game, squirrel, rabbit and quail on "designated areas" (Coldwater River, Dahomey, Tallahatchie River, Noxubee) have no date language in 32.43 and keep the state seasons; their claim is left as it is.

- 2026-12-09 (coordinator): Noxubee NWR turkey now APPLIED: `ms-noxubee-turkey-own` (turkey, ownDates) drawn on the cached Noxubee outline (MS.py `noxubee-turkey-own`); turkey claims no season there (X25). Checks: 6 drawn own-dates sites, 9 pairs; just east of the refuge keeps the statewide claim.

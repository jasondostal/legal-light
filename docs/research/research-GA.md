# Georgia: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section, and a short verbatim quote are given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, county look-ups) is marked "derived" and is never VERIFIED on its own.

One extra tag: the Secretary of State's rules site refused automated fetches (HTTP 403 on 2026-12-06, twice), so the Board's hunting rules (Subject 391-4-2) were read from an Internet Archive copy. A claim that rests only on that copy is tagged **UNVERIFIED-live (archive)**. Where the agency guide says the same thing, the claim is VERIFIED on the guide and the archive is cited as a second witness.

## Sources and how they were read

All files are in `shooting-hours-sources/GA/`. PDFs were read with `pdftotext` (plain, `-layout`, and `-bbox-layout` for the three-column area pages). In [GUIDE], **printed page = PDF page − 2** (checked on PDF 19, 22, 35, 45, 56, 58, 59); citations read "p. 9 (PDF 11)".

- **[GUIDE]** `eregs-26GAAB-LR3-guide-2026-27.pdf` ← https://www.eregulations.com/assets/docs/resources/GA/26GAAB-LR3.pdf (also the target of the 302 redirect at https://www.eregulations.com/georgia/hunting/pdf). *Georgia's Guide to Hunting & Fishing Regulations and Seasons 2026-2027*, 92 pp., 16,722,069 bytes; PDF CreationDate 2026-10-07 (InDesign), server Last-Modified 2026-10-07. Edition: PDF 2 "Regulations, information and dates contained in this guide are effective for the period of July 1, 2026 through June 30, 2027." Agency status: PDF 2 names the editor and assistant editor as "Georgia DNR" and says "For complete rules and exact wording, refer to the Game and Fish Code (Title 27) and the current copy of the Department of Natural Resources, regulations (Chapter 391) on file with the Secretary of State." It is hosted by the contracted publisher eRegulations. **Caveat:** the WRD page that the guide names as its online home (www.gohuntgeorgia.com → https://georgiawildlife.com/hunting/hunter-resources) links the same-titled guide as a Publuu flip-book ("2026-2027 Hunting and Fishing Popular Guide", https://publuu.com/flip-book/1025508/2375523, page title "Georgia Guide to Hunting & Fishing"), not the eRegulations PDF. I found no WRD link to eRegulations and could not compare the flip-book (JavaScript viewer) with the PDF. See ruling 9.1.
- **[EREGS]** eRegulations HTML edition of the same guide (same wording wherever compared): `eregs-georgia-hunting-landing.html` ← https://www.eregulations.com/georgia/hunting ("Welcome to the 2026-2027 Georgia Hunting and Fishing Regulations and Seasons."); `eregs-hunting-information.html`, `eregs-migratory-birds-seasons.html` (both "Last Updated: August 27, 2026"); `eregs-wma-regulations-{a-c,d-h,i-p,q-s,t-z}.html`, `eregs-state-park-hunting-opportunities.html`, `eregs-voluntary-public-access-opportunities.html`, `eregs-federal-area-regulations.html` ← https://www.eregulations.com/georgia/hunting/<page> (five "August 27, 2026", one "October 6, 2026") **DISPUTED: see 11.1**. Used to attribute area text to the right area heading; the citation is always the [GUIDE] page.
- **[GAC]** `archive-20261103-sos-gac-391-4-2.html` ← **archive copy of 2026-11-03, not the live file**: http://web.archive.org/web/20261103164532/https://rules.sos.ga.gov/gac/391-4-2 (latest capture in the Wayback CDX index; the one before it is 2025-06-21). Ga. Comp. R. & Regs. Subject 391-4-2 "Hunting Regulations", every rule on one page, no history notes. Edition evidence: rule .70 carries "2025-26" and "2026-27" date blocks, and every statewide date formula I checked reproduces the 2026-27 dates in [GUIDE] (section 5). Live URL https://rules.sos.ga.gov/gac/391-4-2: HTTP 403 (section 9, Needs hand download).
- **[OCGA]** `ocga-27-1-2-fastcase-809873322.json` ← https://public.fastcase.com/api/document/809873322 . O.C.G.A. § 27-1-2 "Definitions", labelled "Georgia Code (2026 Edition)", history ending "Amended by 2026 Ga. Laws 723,§27, eff. 7/1/2026". Reached through the Fastcase link that the Secretary of State's rules page itself uses for "27-1-2" (in [GAC]). Fastcase is the state rules site's statute viewer, not the official LexisNexis edition of the O.C.G.A.
- **[WRD]** Georgia DNR Wildlife Resources Division: `wrd-hunter-resources.html` ← https://georgiawildlife.com/hunting/hunter-resources ; `wrd-regulations-landing.html` ← https://georgiawildlife.com/regulations ; `wrd-regulations-proposed.html` ← https://georgiawildlife.com/regulations/proposed ; `wrd-migratory-bird-info.html` ← https://georgiawildlife.com/migratory-bird-info ; `wrd-locations-hunting.html` ← https://georgiawildlife.com/locations/hunting . All fetched 2026-12-06.
- **[PROP]** `wrd-proposed-2026-12-pine-log-wma.pdf` ← https://georgiawildlife.com/sites/default/files/wrd/pdf/regulations/December%202026_Proposed%20Amendment%20to%20Subject%20391-4-2%20Hunting%20Regulations%20%20Pine%20Log%20Public%20Notice.pdf (linked from [WRD] proposed).
- **[CFR49]** `ecfr-49cfr71-2026-12-03.xml` ← https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 (eCFR title 49 "up to date as of" 2026-12-03 per the titles API).
- **[CFR20]** `ecfr-50cfr20-2026-12-03.xml` ← https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=20 . **[CFR32]** `ecfr-50cfr32.29-2026-12-03.xml` ← …/title-50.xml?part=32&section=32.29 (Georgia refuges; last amended "90 FR 41914, Aug. 28, 2025"). Title 50 up to date as of 2026-12-03.
- **[GIS-WRD]** WRD hosted feature service https://services6.arcgis.com/9QlSLDqa0P1cHLhu/arcgis/rest/services/WRD_WMA_Public/FeatureServer . Chain: [WRD] locations/hunting links the map app https://experience.arcgis.com/experience/bb61bc833d69436cbe9c6782111c91be/ , whose item data (`gis-arcgis-experience-bb61bc833d69436cbe9c6782111c91be-data.json`) names web map aa0bf80ac4c94d5892713849d1df2e52 (`gis-arcgis-webmap-aa0bf80ac4c94d5892713849d1df2e52-data.json`, "HuntingOpps_WebMap"), which lists `WRD_WMA_Public/FeatureServer/14`. Saved: `gis-wrd-wma-public-service-meta.json`, `gis-wrd-wma-public-layer14-meta.json`, `gis-wrd-wma-public-layer14-query.json`, `gis-wrd-wma-public-layer16-meta.json`, `gis-wrd-wma-public-layer16-designation-counts.json`, `gis-wrd-wma-public-layer16-marsh-refuge.json`.
- **[GIS-FWS]** `gis-fws-interest-ga-refuges-query.json` ← https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0/query (ORGNAME in Bond Swamp, Okefenokee, Piedmont).
- Files left in the folder by an earlier run and **not cited** here: `ecfr-50cfr20.11/.21/.133-*.xml`, `gis-wma-huntingopps-layer0-meta.json`, `gis-wrd-wma-public-layer16-query.json`, `gis-wrd-wma-public-layer17-*.json`, `eregs-bear-turkey-feral-hog-alligator-small-game.html`, `eregs-public-hunting-opportunities.html`.
- **Derived county look-ups**: centroid of every [GIS-WRD] layer-14 polygon (`returnCentroid=true`), dropped into Census TIGERweb `https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/State_County/MapServer/1`. Not saved (recomputable).

---

## 1. How Georgia turns the sun into legal time

**Short answer: bare "sunrise" and "sunset" with fixed offsets. No table, no reference city, no zone correction, no definition of sunrise. The general 30-minutes-before / 30-minutes-after rule is printed in the agency guide and matches the statute's definition of "night"; the Board's rules (391-4-2) set hours only for migratory birds and particular areas. Recommended model: local sunrise and sunset at the hunter's spot (`method: 'local'`). Confidence: high for the model, moderate for the legal source of the general rule (statute § 27-3-2 not opened).**

- **VERIFIED: the general rule is plain offsets.** [GUIDE] p. 9 (PDF 11), "LEGAL HOURS": "Legal hours for hunting are 30 minutes before sunrise until 30 minutes after sunset, except alligators, raccoons, opossums, foxes, coyotes, bobcats and feral hogs which may be hunted at night." Same page: "Legal hours for migratory birds are 30 minutes before sunrise to sunset (see page 17). Sunrise and sunset times are available on the Go Outdoors GA App." [EREGS] hunting-information prints both sentences word for word.
- **VERIFIED: the statute defines "night" with the same offsets.** [OCGA] § 27-1-2(45): "'Night' means between the hours of 30 minutes after sunset and 30 minutes before sunrise." No definition of "sunrise", "sunset" or "daylight" in § 27-1-2 (searched the full text).
- **UNVERIFIED: the statute that forbids hunting at night.** A search-result snippet (not evidence) points to O.C.G.A. § 27-3-2 "Hunting at night" covering "any game bird or game animal" with exceptions for alligators, raccoons, opossums, foxes and bobcats. I could not open § 27-3-2 in any official or state-linked copy (its Fastcase id is not linked from [GAC]). If the snippet is right, the guide's night list (which adds coyotes and feral hogs) reflects that coyote and feral hog are not "game animals" ([OCGA] § 27-1-2(34) "'Game animals' means … bear, bobcat, deer, fox, opossum, rabbit, raccoon, sea turtles and their eggs, squirrel, cougar …", **VERIFIED**).
- **UNVERIFIED-live (archive): the Board's rules carry no general hours rule.** Searching all of [GAC] rules .01-.69 for "sunrise", "sunset", "night", "noon", "a.m.", "p.m." finds hours only in .40(2) (migratory birds conform to federal hours), .42(4)(b) (Lake Lanier), .51(3) (doves) and .67(6)-(7) (WMA quota waterfowl, WMA night hunting), plus rule .70 area entries. **DISPUTED: see 11.2**
- **VERIFIED (absence): no table, reference city or zone correction.** Every [GUIDE] page with "sunrise" or "sunset" (PDF 11, 18, 19, 21-23, 35, 45, 48, 54, 56, 66, 71, 88, 89) holds an hours rule, an access time or a fishing rule; none prints a table. "Meridian" and "table" do not occur in an hours context. PDF 5 "Definitions" has no sun term.
- **Which text binds:** [GUIDE] PDF 2 defers to "the Game and Fish Code (Title 27)" and "Chapter 391" (**VERIFIED**, quoted above). [WRD] regulations: "Laws take precedence over regulations" (**VERIFIED**). On every hours point I could compare, guide and rules agree except where noted in sections 3 and 6.
- **UNVERIFIED (inference): use the sun at the hunter's location.** Bare "sunrise"/"sunset" plus the pointer to an app for times leaves local sun as the only workable reading. How the Go Outdoors GA app computes times was not checked.
- Derived: Georgia spans about 80.8°W to 85.6°W on one clock (section 2), so on a given day local sunrise differs by roughly 19 minutes between the Savannah coast and the Alabama line.

## 2. Time zones

- **VERIFIED: all of Georgia is Eastern.** [CFR49] § 71.5(e) "Georgia-Alabama. From the junction of the west line of Hamilton County, Tenn., with the Tennessee-Georgia boundary westerly along that boundary to its junction with the Alabama-Georgia boundary; thence southerly along that boundary and the Florida-Georgia boundary to the southwest corner of the State of Georgia." § 71.4: the eastern zone "includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5". The line is the state's west border, so no county is on Central time and none is split.
- **VERIFIED text, UNVERIFIED effect: boundary municipalities.** [CFR49] § 71.5(h): "Municipalities on boundary line. All municipalities located upon the zone boundary line described in this section are in the central standard time zone." Georgia cities on the Chattahoochee (Columbus, West Point) could be read as "upon" the line. No Georgia source I opened says any Georgia place keeps Central time, and every clock label in [GAC]/[GUIDE] is Eastern (next bullet). Ruling 9.8.
- **VERIFIED: the only zone label used is Eastern, and never on a shooting-hours rule.** [GAC] .70 and [GUIDE] write "EST" only on access and check-in times, e.g. [GUIDE] Allatoona WMA "closed … before 10 am EST" ([EREGS] wma-regulations-a-c), Ossabaw Island "12:00 pm EST one day prior to check-in", quota deadlines "(EST)". The noon closes in section 6 name no zone; with one clock statewide they read as local Eastern (EST until Mar. 14, 2027, EDT after).
- **UNVERIFIED: Georgia observes DST.** [CFR49] § 71.2(a) (VERIFIED text): states observing DST advance "1 hour beginning at 2 a.m. on the second Sunday in March … and ending at 2 a.m. on the first Sunday in November", and "The Act authorizes any State to exempt itself". I did not open a Georgia statute or official list showing Georgia has not exempted itself. Derived 2026-27 dates: DST ended Nov. 1, 2026, resumes Mar. 14, 2027.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, coots, gallinules, mergansers, sea ducks | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17 (PDF 19) "LEGAL HOURS ALL MIGRATORY BIRDS: ½ hour before sunrise to sunset."; p. 9 same. [GAC] .40(2) "Legal hours for hunting migratory game birds shall conform to Federal Regulations except as may be otherwise specified in this Subject." Federal: [CFR20] § 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." **DISPUTED: see 11.3** |
| Early teal (Sept. 12-20, 2026) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17 (all migratory birds). **No sunrise-only teal start**: VERIFIED absence, p. 17 has no separate teal hours and [GAC] .54 gives dates and bag only (archive). |
| Canada goose September and October segments | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17; no other goose hours line on pp. 17-18. |
| Youth, active-duty military, veteran waterfowl days (Nov. 14-15, 2026) | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17 ("FEDERAL YOUTH, ACTIVE DUTY MILITARY, & VETERANS WATERFOWL DAYS Nov. 14-15, 2026", same page as the hours line). |
| Light goose conservation order | none held | | **VERIFIED absence**: "conservation order" and "light goose" occur nowhere in [GUIDE], [GAC] or [EREGS]. |
| Mourning and white-winged dove | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17. [GAC] .51(3) "Daily shooting hours are from one-half hour before sunrise to sunset." (archive). **No noon opener** statewide or on WMAs: VERIFIED absence, every "noon" in [GUIDE] and [EREGS] checked; the only afternoon dove hunt is one youth quota field (section 6). |
| Eurasian collared dove | "May be taken at any time; no limit." | | **VERIFIED text** [GUIDE] p. 17. Whether "any time" covers hours or only dates is not stated (ruling 9.5). |
| Rails, snipe, woodcock | 30 min before sunrise | sunset | **VERIFIED** [GUIDE] p. 17 (all migratory birds). |
| Falconry, migratory birds | 30 min before sunrise | sunset | **VERIFIED** [CFR20] § 20.109(b)(4) "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations."; § 20.109(a) "General hunting regulations, including seasons and shooting hours, apply to falconry." |
| Crow (Nov. 7-Feb. 28) | 30 min before sunrise | **conflict: sunset or 30 min after sunset** | **VERIFIED both sides**: crow sits in the [GUIDE] p. 17 "Migratory Birds" table beside "LEGAL HOURS ALL MIGRATORY BIRDS: ½ hour before sunrise to sunset"; the p. 9 general rule gives everything not in the night list 30 min after sunset. Crow is not a "migratory game bird" in state law ([OCGA] § 27-1-2(43) lists "brant, coots, cranes, doves, ducks, gallinules, geese, rails, snipe, swans, and woodcock"). [GAC] .46 sets dates, no hours (archive); [CFR20] § 20.133 sets no hours. Stricter: **sunset** (ruling 9.3). |
| Deer, every season and weapon | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GUIDE] p. 9 general rule. VERIFIED absence of deer-specific hours on pp. 11-14 (PDF 13-16). |
| Black bear (all zones) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GUIDE] p. 9; no bear hours on p. 14 (absence). |
| Elk | no season | | **VERIFIED** [GUIDE] p. 9 "Free-ranging elk should be reported to your local Game Management Region Office and may not be harvested without written permission from DNR." |
| Turkey, spring (statewide, WMA/VPA/national forest, special opportunity) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [GUIDE] p. 9 general rule; VERIFIED absence of turkey hours on pp. 15-16 and of any turkey noon close in the [EREGS] area pages. Turkey is a "game bird" ([OCGA] § 27-1-2(35), VERIFIED). **No fall turkey season**: VERIFIED absence, p. 16 lists spring dates only. |
| Squirrel, rabbit, quail, grouse | 30 min before sunrise | 30 min after sunset | **VERIFIED** [GUIDE] p. 9 (not in the night list). |
| Raccoon, opossum, fox, bobcat | no hours (day or night) | | **VERIFIED** [GUIDE] p. 9 night list; p. 15 bobcat and fox "Night hunting allowed." Lights must be carried on the hunter's body (p. 9). |
| Coyote | no closed season, no hours | | **VERIFIED** [GUIDE] p. 9 night list; p. 15 "Coyotes, armadillos, groundhogs, beavers, starlings, pigeons, English sparrows, and nutria are unprotected species. No closed season. No limit." |
| Feral hog, private land | no hours | | **VERIFIED** [GUIDE] p. 15 "Feral hogs may be hunted at night on private land." |
| Groundhog, armadillo, beaver, nutria | **unclear** | | **VERIFIED** they are unprotected with "No closed season" (p. 15) and are not in the p. 9 night list. Whether 30/30 applies is open (ruling 9.4). |
| Alligator (quota permit) | season opens at sunset Aug. 14, closes at sunrise Oct. 5, 2026; day or night | | **VERIFIED** [GUIDE] p. 16 (PDF 18) "Aug. 14 (Sunset) - Oct. 5 (Sunrise)". Closed now; not a firearm-hours question. |

**Night hunting on WMAs is narrower than statewide.** **VERIFIED** [GUIDE] p. 21 (PDF 23): "RACCOONS, OPOSSUMS, FOXES & BOBCATS may be hunted at night unless otherwise noted in the specific area listing but is restricted to small game weapons only (no centerfire rifles)." p. 15: on WMAs and national forest, feral hogs "No night hunting." p. 20 (PDF 22), May 16-31 WMA coyote season: "No night hunting or baiting allowed." [GAC] .67(7) (archive): "No night hunting is allowed on any WMA except for raccoon, fox, opossum, or bobcat on open dates. Coyotes may be taken at night, with small game weapons, while hunting raccoon, fox, opossum, or bobcat."

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): nothing statewide changes the hours by date or weekday.** Searched [GUIDE] and [EREGS] for "noon", "a.m.", "p.m.", "opening day", "Sunday", "weekday": no opening-day late start, no dove noon opener, no early close for any species statewide, no Sunday or weekday closure statewide. Weekday and clock rules exist only on named areas (section 6).
- **VERIFIED: dove opening day keeps normal hours.** [GUIDE] p. 20 (PDF 22): "DOVE: On opening day, hunters may not enter a managed dove field or set up more than one hour before shooting hours unless otherwise noted in area listing. Dove hunters may not enter the field prior to 1 hour before sunrise." An entry rule, not an hours rule.
- **VERIFIED: WMA quota waterfowl ends at noon, except the season's last Saturday.** [GUIDE] p. 20 (PDF 22): "DUCK hunting on managed impoundments at Altamaha (Butler & Champney Islands), B. F. Grant, Oconee, Rum Creek, and West Point (Glovers Creek) WMAs and Cordele Hatchery is by quota only. … Shooting hours end at noon, except the last Saturday of the season when hunting is allowed until sunset." [GAC] .67(6) (archive) says the same for all "quota waterfowl hunts". Derived: last Saturday of the 2026-27 duck season = Jan. 30, 2027. Area wording differs (section 6, ruling 9.2).
- **UNVERIFIED-live (archive): Lake Sidney Lanier, 10 a.m. close in September.** [GAC] .42(4)(b): "Hunting hours are from 30 minutes before sunrise to 10:00 AM daily during September and conform to federal legal hunting hours thereafter." .42(2) opens Lanier "(after Labor Day)". [GUIDE] p. 18 (PDF 20) does not print it ("Contact the local Game Management Region Office … for open dates, closed recreation areas open for hunting and other special rules for waterfowl hunting on Lakes Allatoona & Lanier", VERIFIED), nor does [WRD] migratory-bird-info (VERIFIED absence). Derived: Sept. 8-30, 2026, already past; no September falls in the rest of the July 2026-June 2027 year.
- **VERIFIED: special-opportunity turkey Mar. 20-21, 2027** (youth under 16 and mobility-impaired), general hours; "This season does not apply to public lands unless otherwise specified." ([GUIDE] p. 15-16).
- **VERIFIED: WMA turkey opens later than private land** (Apr. 3 vs Mar. 27, 2027, section 5). Season, not hours.

## 5. 2026-27 season dates

All **VERIFIED** in [GUIDE] at the page given. "✓" = I checked the date against the formula in [GAC] (archive) and it matches (derived weekday arithmetic).

| Season | Dates | Source |
|---|---|---|
| Ducks, coots, gallinules, mergansers, sea ducks | Nov. 21-29, 2026; Dec. 12, 2026-Jan. 31, 2027 | p. 17 ✓ .47 "the Saturday preceding Thanksgiving Day and 8 days thereafter and from December 12 through January 31" |
| Early teal | Sept. 12-20, 2026 (past) | p. 17. .54 "second Saturday in September and 9 days thereafter" gives Sept. 12-21 (derived); one day off; past. |
| Canada goose | Sept. 5-27, Oct. 10-25, Nov. 21-29, Dec. 12-Jan. 31 | p. 17 ✓ .43(1) |
| Snow and white-fronted goose | Oct. 10-25, Nov. 21-29, Dec. 12-Jan. 31 | p. 17 ✓ .43(2) "except during September" |
| Youth / military / veteran waterfowl | Nov. 14-15, 2026 | p. 17 ✓ .56 |
| Falconry ducks, coots, rails | Sept. 5-27, Oct. 10-25, Nov. 14-15, Nov. 21-Dec. 6, Dec. 12-Jan. 31 | p. 17 (.48 extension "Monday immediately following Thanksgiving Day and 5 days thereafter" = Nov. 30-Dec. 5, derived; guide says Dec. 6) |
| Mourning / white-winged dove | Sept. 5-Oct. 11, Nov. 21-29, Dec. 19, 2026-Jan. 31, 2027 | p. 17 ✓ .51(1) |
| Woodcock | Dec. 5, 2026-Jan. 18, 2027 | p. 17 ✓ .55 |
| Snipe | Nov. 15, 2026-Feb. 28, 2027 | p. 17 ✓ .44 |
| King and clapper; sora and Virginia rails | Sept. 11-14 and Sept. 26-Nov. 30, 2026 | p. 17 (.52 leaves dates to the department) |
| Crow | Nov. 7, 2026-Feb. 28, 2027 | p. 17 ✓ .46 "first Saturday in November through the last day in February" |
| Deer archery | Sept. 12-Oct. 9; extended archery counties Sept. 12-Jan. 31 | p. 16 (PDF 18) |
| Deer primitive weapons and youth-only firearms | Oct. 10-16, 2026 | p. 16 ✓ .26 "first Saturday after Oct. 8 through the following Friday" |
| Deer firearms | Oct. 17, 2026-Jan. 10, 2027 (county exceptions pp. 11-13) | p. 16 |
| Bear | North: archery Sept. 12-Oct. 9, primitive/youth Oct. 10-16, firearms Oct. 17-Jan. 10; Central: Dec. 19, 2026 (second day in January if fewer than 6 females); South: Sept. 17-19, 24-26, Oct. 1-3, 8-10 | p. 16 |
| Turkey, private land | Mar. 27-May 15, 2027 | p. 16 ✓ .32(1) "first Saturday after March 26 through May 15" |
| Turkey, WMAs, VPAs, national forest | Apr. 3-May 15, 2027 | p. 16 |
| Turkey special opportunity | Mar. 20-21, 2027 | p. 16 ✓ .33(1) |
| Quail, rabbit | Nov. 14, 2026-Feb. 28, 2027 | p. 16 |
| Squirrel | Aug. 15, 2026-Feb. 28, 2027 | p. 16 |
| Grouse | Oct. 15, 2026-Feb. 28, 2027 | p. 16 ✓ .31(1)(c) |
| Fox, bobcat | Dec. 1, 2026-Feb. 28, 2027 | p. 16 ✓ .31(1)(a)-(b) |
| Raccoon, opossum | private land no closed season; public land Aug. 15-Feb. 28 | p. 16 |
| WMA special coyote (and some feral hog) season | May 16-31, 2027 | p. 20 (PDF 22) |

**Spring 2027 turkey dates are published** in this guide, so nothing is carried forward from 2026. Duck and goose seasons are statewide, single zone (p. 17 shows one row per species).

## 6. Land with its own hours or closures

### 6a. Areas where waterfowl hunting ends at noon (the drawn-land set)

Legal sources: each area's waterfowl entry in [GAC] rule .70 (**UNVERIFIED-live (archive)**) and its listing in [GUIDE] pp. 33-57 (**VERIFIED**, page given; text attributed to the area through the [EREGS] HTML headings). Open = 30 min before sunrise. Close = **12:00 noon local Eastern**, every waterfowl segment the area is open, unless noted. County: **derived** (TIGERweb county under each layer-14 tract centroid). GIS: [GIS-WRD] layer 14, field `PropName` (and `Tract_Name` where given).

| Area | GIS PropName / Tract_Name | County (derived) | Close and limits | Guide (VERIFIED) | Rule .70 (archive) |
|---|---|---|---|---|---|
| Altamaha WMA, Waterfowl Management Area (Butler, Champney, Rhett's islands) | ALTAMAHA WMA (no island tracts) | McIntosh | noon; sunset on the last day | p. 33 "Shooting hours end at noon, last day of season ends at sunset." | "Shooting hours end at 12 noon, except last day of season when shooting hours end at sunset." Butler Sat only; Champney Sat-Sun; Rhett's "Wed., Sat., Sun. & State Holidays" **DISPUTED: see 11.4** |
| B. F. Grant WMA | B. F. GRANT WMA | Putnam | noon; MARSH ponds quota only | p. 33 "Shooting hours end at noon." | same |
| Bartram Forest WMA | BARTRAM FOREST WMA | Baldwin | noon (outside MARSH pond) | p. 33 | same |
| Big Dukes Pond WMA | BIG DUKES POND WMA | Jenkins | noon; Wed and Sat only | p. 34 | same |
| Big Lazer Creek WMA, PFA lake | BIG LAZER CREEK WMA | Talbot | noon; Wed and Sat | p. 34 "Wednesdays, Saturdays during State Seasons Legal hours end at noon." | days only, **no noon** (conflict, ruling 9.6) |
| Blanton Creek WMA | BLANTON CREEK WMA | Harris | noon; no MARSH pond | p. 34 | same |
| Cedar Creek WMA | CEDAR CREEK WMA | Putnam | noon | p. 35 "Legal hours for waterfowl end at noon." | same |
| Chattahoochee Fall Line WMA (Almo, Ft. Perry, Hilliard) | CHATTAHOOCHEE FALL LINE WMA - ALMO / - FORT PERRY / - FORT PERRY EAST / - HILLIARD | Talbot, Marion | noon | p. 35 | same |
| Chattahoochee Fall Line WMA, Satellite tracts | … - SATELLITE TRACTS | Marion | noon | p. 36 "Waterfowl hunting ends at noon." | same |
| Chattahoochee Fall Line WMA, VPA tracts | … - VPA TRACTS | Marion, Muscogee | noon | p. 54 | same |
| Clybel WMA | CLYBEL WMA (only tract: MARBEN PFA) | Jasper | noon | pp. 36-37 (listing starts PDF 38, its waterfowl line runs onto PDF 39) | same |
| Cordele Fish Hatchery | CORDELE FISH HATCHERY | Crisp | noon; Wed and Sat (guide); designated pond, quota | p. 37 | same close |
| Echeconnee Creek WMA | ECHECONNEE CREEK WMA | Bibb, Houston | noon | p. 38 | same |
| Fishing Creek WMA | FISHING CREEK WMA | Wilkes | noon; impoundments Wed and Sat | p. 39 | same |
| Flat Creek PFA | FLAT CREEK PFA | Houston | noon; quota Nov. 21, 28; second season Wed and Sat | p. 39 | same |
| Gaither WMA | GAITHER WMA | Newton | noon | p. 39 | same |
| Grand Bay WMA | GRAND BAY WMA | Lanier, Lowndes | noon; Sat and Sun | p. 40 | same |
| Joe Kurz WMA | JOE KURZ WMA | Meriwether | noon; Wed and Sat on small-game dates and federal youth day | p. 41 | same |
| Little River WMA | LITTLE RIVER WMA | Putnam | noon | p. 41 | same |
| McDuffie PFA | MCDUFFIE PFA | McDuffie | noon; designated ponds | p. 42 | same |
| McGraw Ford WMA | MCGRAW FORD WMA | Cherokee | noon; Wed and Sat | p. 42 | same |
| Mead Farm WMA | MEAD FARM WMA | Burke | noon; Wed and Sat except youth dates | p. 42 | same |
| Oaky Woods WMA | OAKY WOODS WMA | Houston | noon | p. 43 | same |
| Ocmulgee WMA | OCMULGEE WMA | Bleckley, Twiggs | guide: PFA lake "Wednesdays: Dec. 16-Jan. 28 Legal hours end at 12 noon"; rule: whole-WMA waterfowl noon | p. 43 | broader (ruling 9.6) |
| Ocmulgee WMA, Gum Swamp Creek | OCMULGEE WMA - GUM SWAMP CREEK | Bleckley | noon | p. 43 | same |
| Oconee WMA, Dan Denton Waterfowl Area | OCONEE WMA (no impoundment tract) | Hancock | noon; sunset on "the last hunt of the season"; impoundments 1 and 3 quota only | p. 43 "shooting ends at noon, except the last hunt of the season when shooting ends at sunset" | same ("legal sunset") |
| Paradise PFA | PARADISE PFA | Berrien | noon; designated areas | p. 44 | same |
| Phinizy Swamp WMA | PHINIZY SWAMP WMA | Richmond | noon; Wed and Sat | p. 45 | same **DISPUTED: see 11.5** |
| Redlands WMA | REDLANDS WMA | Greene | noon | p. 45 | same |
| River Bend WMA | RIVER BEND WMA | Laurens | noon; impoundment Wed, Sat, Sun | p. 45 | same |
| Rum Creek WMA (East, Youth, MARSH areas) | RUM CREEK WMA | Monroe | "Shooting hours end at noon for all areas"; East area Sat-Wed | p. 46 | "shooting hours 30 minutes before sunrise until noon" **DISPUTED: see 11.6** |
| Rum Creek WMA, Berry Creek Area | RUM CREEK WMA / BERRY CREEK AREA | Monroe | noon | p. 46 | same |
| Sandhills WMA East; West | SANDHILLS WMA / EAST, WEST | Taylor | noon | p. 46 | same |
| Sprewell Bluff WMA East; West | SPREWELL BLUFF WMA / Sprewell Bluff East, West | Upson, Meriwether | noon | p. 48 | same |
| West Point WMA | WEST POINT WMA (tracts GLOVERS CREEK AREA, DIXIE CREEK AREA) | Troup, Heard | noon; Daniels Pond and Pond 1 youth days and Sat only | p. 49 | same **DISPUTED: see 11.7** |
| Balls Ferry State Park | BALLS FERRY STATE PARK | Wilkinson | noon | p. 52 | same |
| Camp Thunder VPA | CAMP THUNDER VPA | Upson | rule: noon; guide: no close printed | p. 54 (absence) | noon (conflict, ruling 9.6) |
| Bond Swamp NWR (quota Dec. 18-19, Jan. 1-2, 15-16, 29-30) | not in layer; [GIS-FWS] ORGNAME "BOND SWAMP NATIONAL WILDLIFE REFUGE" | Twiggs/Bibb (UNVERIFIED) | noon | p. 56 "Legal hours end at noon." | same |

So 39 entries in rule .70 close waterfowl at noon (archive), and the guide prints a noon close for 38 of the same areas plus Big Lazer Creek PFA. [CFR32] § 32.29(c)(1) (Bond Swamp) prints no noon but requires blinds and decoys removed "by 1:00 p.m. on that same day" (**VERIFIED**).

### 6b. Other land with its own daily hours

- **VERIFIED: Okefenokee NWR, Suwannee Canal Unit, deer hunts: noon close.** [GUIDE] p. 57 (PDF 59): "Youth are those 16 and under and supervised by an adult 21 or older. Hunter Education is required for youth hunters. Shooting hours close at noon; Shotguns and muzzleloaders only". Not in [CFR32] § 32.29(f) (searched "noon", "p.m."); the refuge brochure was not opened. County (Charlton) UNVERIFIED; Eastern. GIS: [GIS-FWS] ORGNAME "OKEFENOKEE NATIONAL WILDLIFE REFUGE" (whole refuge, no unit split).
- **VERIFIED: Piedmont NWR raccoon and opossum 6 p.m.-6 a.m.** [CFR32] § 32.29(g)(2)(v): "We allow hunting for raccoon and opossum from 6 p.m. to 6 a.m. on the days listed as open in the refuge hunt brochure." A night-only window: text only (standing ruling).
- **VERIFIED: Indian Ford Farm Dove Fields youth quota, Sept. 12, 2026: "Hunt is 12:00 p.m. -7:00 p.m."** ([GUIDE] p. 40; [EREGS] wma-regulations-i-p). Past for this year.
- **VERIFIED: night-only alligator areas** (closed season now): Banks Lake NWR "from legal sunset Friday through legal sunrise Monday" ([CFR32] § 32.29(a)(3)); Flat Creek PFA "Night only. No daytime hunting." and Little Ocmulgee State Park "only between 30 minutes after sunset to 30 minutes before sunrise", Sunday-Thursday ([GAC] .70, archive). **DISPUTED: see 11.8**

**Closures and access rules (summary, not drawn).** Many WMAs hunt waterfowl only on named weekdays (shown in 6a); MARSH ponds are closed outside quota hunts; horse and bike trails close "before 10:00 a.m." in deer and turkey seasons on Allatoona, Clybel, Paulding Forest and others (access rules, not hours). All hunting is banned on the Fulton County part of Morgan Falls Lake (Bull Sluice) and Willeo Creek ([GUIDE] p. 9, VERIFIED). Lake Sinclair above Shoulder Bone Creek and the main body of Lake Jackson are closed to waterfowl ([GAC] .42(9)-(10), archive). Federal refuges set access windows such as "2 hours before legal sunrise until 2 hours after legal sunset" ([CFR32] § 32.29(c)(1)(iv), (g)(2)(iv), VERIFIED) but, apart from Piedmont's raccoon window, no shooting hours (searched § 32.29 for "noon", "a.m.", "p.m.", "sunrise", "sunset"). Military installations (Fort Stewart, Fort Eisenhower) were not researched.

### 6c. GIS layers

- **VERIFIED: WRD WMA boundaries**, https://services6.arcgis.com/9QlSLDqa0P1cHLhu/arcgis/rest/services/WRD_WMA_Public/FeatureServer/14 ("Boundary", esriGeometryPolygon, 222 features, 169 distinct `PropName`; data last edited 2026-12-04 per `editingInfo`). Fields: `PropName`, `Tract_Name`, `Owner`, `WRD_managed`, `GM_Region`, `Acres`, `Public_Map`. **No county field, no hours field.** Every 6a area except Bond Swamp NWR is present by `PropName` (checked one by one).
- **Not separate polygons:** Altamaha's Butler, Champney and Rhett's islands (Altamaha tracts are only "EAST", "WEST" and "BUFFALO SWAMP, LEWIS ISLAND, AND MCGOWAN LAKE TRACTS"), Oconee's Dan Denton impoundments, Rum Creek's East/Youth/MARSH areas, Ocmulgee's PFA lake, Big Lazer Creek's PFA lake, Clybel's main tract (only "MARBEN PFA").
- **VERIFIED: Designated_Areas** (layer 16; fields `PropName`, `Name`, `Designation`, `Comments`): counts include "Waterfowl Refuge" 13, "Marsh" 6, "No Hunting Zone" 50. Waterfowl Refuge polygons exist for Altamaha (8) and Oconee (2), Marsh polygons for B. F. Grant, West Point, Joe Kurz, Rum Creek. No hours attribute.
- **VERIFIED: USFWS refuges** [GIS-FWS]: Bond Swamp (2 features), Okefenokee (2), Piedmont (3).
- **Not found:** any layer for Lake Sidney Lanier's hunting waters, or any layer carrying a closing time.

## 7. Validity and publication timing

- **VERIFIED: regulation year July 1-June 30.** [GUIDE] PDF 2 "effective for the period of July 1, 2026 through June 30, 2027."
- **VERIFIED: the Board works on a two-year cycle with a fixed calendar.** [WRD] regulations: "Every two years, the Wildlife Resources Division (WRD) invites all hunters and other interested persons to attend public meetings"; "January: A series of public meetings…", "May: Formal action on proposed regulations by the Board of Natural Resources.", "July: Complete development and publication of the annual Hunting Seasons and Regulations booklet.", "August: Hunting Seasons and Regulations booklet is made available on the website". Rule .70 carries both 2025-26 and 2026-27 blocks (archive), consistent with two-year packages.
- **VERIFIED: the next cycle has started.** [GUIDE] p. 2 (PDF 4) "REGULATION CHANGES PUBLIC MEETINGS January 11, 2027 Virtual meeting …" then Jan. 12 and later dates. Expect Board action in May 2027 and a 2027-28 guide effective July 1, 2027 (UNVERIFIED expectation).
- **VERIFIED: one pending change, no hours effect.** [WRD] proposed: "The proposed rule change will set spring hunting regulations for the 2027 turkey season for The Neel Family-Pine Log WMA", comments by Jan. 8, 2027. [PROP]: Board meeting "February 23, 2027"; text sets "a quota of 40 hunters for 7 days beginning on the second Saturday of the statewide general turkey season"; no hours (searched "hour", "noon", "sunrise", "sunset").
- **VERIFIED: the guide is revised mid-year.** The PDF in hand is "LR3", created 2026-10-07; [EREGS] pages say "Last Updated: August 27, 2026" or "October 6, 2026". A search result showed an earlier "26GAAB-LR2" file (not opened).
- **Fit to REGS_2026 (Aug. 1, 2026-July 31, 2027):** Georgia's year is July 1-June 30; use Georgia's own window as PA does, or July 2027 falls under unpublished 2027-28 rules.

## 8. Official source list (pollable)

1. WRD hunter resources (links the current guide flip-book and the quick-reference season sheets; www.gohuntgeorgia.com points here): https://georgiawildlife.com/hunting/hunter-resources
2. WRD regulations hub: https://georgiawildlife.com/regulations ; proposed rules: https://georgiawildlife.com/regulations/proposed
3. WRD migratory bird page: https://georgiawildlife.com/migratory-bird-info
4. eRegulations guide landing (stable; the PDF name changes, e.g. `26GAAB-LR3.pdf`): https://www.eregulations.com/georgia/hunting ; PDF redirect https://www.eregulations.com/georgia/hunting/pdf ; area pages …/georgia/hunting/wma-regulations-a-c (…-d-h, -i-p, -q-s, -t-z), …/state-park-hunting-opportunities , …/voluntary-public-access-opportunities , …/federal-area-regulations
5. Subject 391-4-2 (legal text; live site refuses automated fetch): https://rules.sos.ga.gov/gac/391-4-2 ; archive index https://web.archive.org/web/2026*/rules.sos.ga.gov/gac/391-4-2
6. WRD public-land map: https://georgiawildlife.com/locations/hunting ; layer https://services6.arcgis.com/9QlSLDqa0P1cHLhu/arcgis/rest/services/WRD_WMA_Public/FeatureServer/14
7. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
8. 50 CFR 32.29: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.29 ; 50 CFR part 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20
9. USFWS refuge layer: https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0

## 9. Open questions / not verified

1. **Accept the eRegulations PDF as the agency guide?** It names Georgia DNR editors and matches every rule I compared, but WRD links a Publuu flip-book, not eRegulations. Recommendation: accept, and have a human open the flip-book once and confirm the p. 9 and p. 17 hours text match.
2. **Which day gets the sunset close on WMA quota waterfowl?** [GUIDE] p. 20 and .67(6) say "the last Saturday of the season" (Jan. 30, 2027); Altamaha says "last day of season" (Jan. 31; Champney hunts Jan. 30-31); Dan Denton says "the last hunt of the season" (Jan. 30 by the 2026-27 quota list). Recommendation (stricter): show noon every day, with a note that the last hunt may run to sunset.
3. **Crow close: sunset or 30 min after?** Migratory page says sunset for "ALL MIGRATORY BIRDS" and lists crow; the general rule says 30 min after sunset; .46 is silent. Recommendation (stricter): sunset.
4. **Unprotected species** (groundhog, armadillo, beaver, nutria): no closed season, not in the night list. Recommendation (stricter): show 30/30 with a note; alternative `none: true`.
5. **Eurasian collared dove "at any time"**: dates only, or hours too? Recommendation (stricter): migratory hours, any date.
6. **Guide vs rule .70 noon list.** Big Lazer Creek PFA (guide noon, rule silent), Camp Thunder VPA (rule noon, guide silent), Ocmulgee WMA (rule: whole WMA; guide: PFA lake). Recommendation (stricter): noon on all three, whole property.
7. **Lake Lanier 10 a.m. September close** (archive only): waterfowl only (rule title) or all hunting ("Hunting hours")? Recommendation (stricter): all hunting; matters only from Sept. 2027 if re-adopted.
8. **49 CFR 71.5(h) and Georgia border cities.** Recommendation: all of Georgia on Eastern.
9. **Statute behind the 30/30 rule** (O.C.G.A. § 27-3-2) not opened; the guide is the only opened statement of it. Recommendation: use 30/30.
10. **DST** assumed, not sourced to a Georgia statute.
11. **Counties in 6a** derived from tract centroids; multi-county areas may be incomplete. Bond Swamp and Okefenokee counties not checked.
12. **Not done:** refuge hunt brochures (Bond Swamp, Piedmont, Okefenokee, Savannah coastal refuges); military installations; state park rules beyond rule .70 and the guide; Suwannee Canal deer hunt dates; a Lake Lanier boundary layer; rule .70 entries were matched to the guide only for the noon-close set.

**Needs hand download**
- https://rules.sos.ga.gov/gac/391-4-2 (HTTP 403 to automated fetch on 2026-12-06). Re-check rules .40, .42, .46, .51, .54, .67 and .70 against the live text and read each rule's effective date.
- O.C.G.A. § 27-3-2 "Hunting at night" from the official LexisNexis O.C.G.A. (no machine-readable state copy reachable).

## 10. Engine fit

Read (read-only) `ducktyping/public/shooting-hours-states.js` lines 1-90 (header, `D`, `REGS_2026`, `SR`/`SS`/`CLOCK`/`CLOCK_IN`, `TZ_SHIFT`, `zoneOf`, `looseZones`), the KY (664-740) and PA (742-814) entries, `adjustFor` (871-889) and `sitesAt` (1086-1101).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`; no `tzCounties`, no `tzSplit`.
- `regs: { label: '2026-27', from: D(2026, 7, 1), through: D(2027, 6, 30) }`, as PA.
- `waterfowl` `SR(-30)`→`SS(0)` for ducks, geese, coots, gallinules, mergansers, teal, September and October geese, youth days, rails, snipe, woodcock. No `teal` or `lightgoose` rule.
- `dove` `SR(-30)`→`SS(0)`, `season` [[D(2026,9,5), D(2026,10,11)], [D(2026,11,21), D(2026,11,29)], [D(2026,12,19), D(2027,1,31)]], no `adjust`.
- `deer` (deer, bear) and `small` (squirrel, rabbit, quail, grouse) `SR(-30)`→`SS(30)`.
- `turkey` `SR(-30)`→`SS(30)`, `season` [[D(2027,3,20), D(2027,3,21)], [D(2027,3,27), D(2027,5,15)]], note that WMAs, VPAs and national forest open Apr. 3.
- `crow` `SR(-30)`→`SS(0)` (ruling 9.3), `season` [D(2026,11,7), D(2027,2,28)].
- `nohours` `none: true` for raccoon, opossum, fox, bobcat, coyote, private-land feral hog, with the WMA night limits in the note.
- Noon closes: `siteRules` `{ rules: ['waterfowl'], own: true }` with per-site `close` = noon Eastern, keyed to layer 14 `PropName` (plus `Tract_Name` for Sandhills, Sprewell Bluff, Rum Creek Berry Creek), like KY's `ky-waterfowl`; Bond Swamp and Okefenokee (deer rule) via [GIS-FWS] `ORGNAME`.
- `sources`/`watch` map onto section 8.

**Needs something new**
1. **weekday-site-closure**: about a dozen noon sites hunt waterfowl only on set weekdays (Wed/Sat; Sat/Sun; Wed/Sat/Sun; Sat-Wed; Butler Island Sat only) and Rhett's Island adds "State Holidays". `sitesAt` knows only a weekdays-only flag (`sr.weekdays`) and `except` dates; it needs a weekday list per site, and a state-holiday list.
2. **site-last-day-exception**: a site's noon close lifts to sunset on one date (last Saturday / last day / last hunt). A dated per-site override could carry it once ruling 9.2 picks the date.
3. **zone-scoped-override**: Lake Lanier's September 10 a.m. close is scoped by a multi-county lake polygon with no official layer.
4. **night-only-window**: Piedmont NWR raccoon/opossum 6 p.m.-6 a.m., WMA night limits, night-only alligator areas. Text only, per the standing ruling.
5. **Sub-area polygons missing**: Altamaha islands, Dan Denton impoundments, Rum Creek's three areas, Ocmulgee and Big Lazer PFA lakes. The noon rule must attach to the whole property (over-broad on land, right on the water) or be hand-drawn.

## 11. Verification pass (independent, 2026-12-06)

Second agent, same day. Nothing above was taken on trust. Body text is unchanged except for the " **DISPUTED: see 11.n**" tags.

**What I opened and how**
- [GUIDE]: the saved PDF, page by page with `pdftotext` (raw and `-layout`). Printed page = PDF − 2 holds (PDF 11 = p. 9, PDF 18 = p. 16, PDF 19 = p. 17). Three-column area text was matched to its area through the [EREGS] HTML headings (h2 area, h3/h4 section), then located on the PDF page.
- Live checks, 2026-12-06: `https://www.eregulations.com/georgia/hunting/pdf` still 302s to `26GAAB-LR3.pdf`, 16,722,069 bytes, Last-Modified 2026-10-07 18:13 GMT, the same as the saved copy. All 11 [EREGS] pages were re-fetched. Their extracted text matches the saved copies. All five [WRD] pages were re-fetched and are byte-identical. `https://rules.sos.ga.gov/gac/391-4-2` answered **HTTP 200** today (plain curl), and the live page is **byte-identical** to `archive-20261103-sos-gac-391-4-2.html` (661,177 bytes). Fastcase [OCGA] was re-fetched and is byte-identical. eCFR: the 49 CFR 71 text is identical to the saved copy, and the versions API shows part 71 last changed 2016-10-17. The 50 CFR 20 and § 32.29 XML for 2026-12-03 are byte-identical. The titles API gives "up to date as of" 2026-12-03 for titles 49 and 50. Last versions: part 20 on 2026-08-31, § 32.29 on 2025-08-28. No live file differed, so no `-live` copies were saved.
- [GIS-WRD] layers 14 and 16 and [GIS-FWS] were re-queried live: 222 features, 169 distinct `PropName`, `dataLastEditDate` 2026-12-04, the same designation counts and the same refuge feature counts. Derived counties were spot-checked for 7 tracts (Big Dukes Pond, Grand Bay ×2, Paradise, Cordele, Phinizy, McGraw Ford) through centroid → TIGERweb, and all match.
- Omission hunt: every listed term was searched across all 92 PDF pages, all [EREGS] area pages (each hit tied to its area heading), all of 391-4-2 including rules .70-.74 (rule .70 was parsed into area → species blocks), § 27-1-2, 50 CFR 20 and § 32.29.
- Derived arithmetic recomputed: every ✓ formula in section 5, the teal and falconry mismatches, rule .21(1) for alligators (sunset Aug. 14 to sunrise Oct. 5, 2026, matching p. 16), Labor Day (Sept. 7, so Lanier opens Sept. 8), the last Saturday of the duck season (Jan. 30, 2027), DST (Nov. 1, 2026 and Mar. 14, 2027) and the longitude span (4.77° × 4 min ≈ 19 min, state extremes only, longitude only). All reproduce as the sheet states.

**Disputed claims**

11.1 **Sources, [EREGS] "five 'August 27, 2026', one 'October 6, 2026'".** Eight area pages are listed. Seven read "Last Updated: August 27, 2026" (a-c, d-h, i-p, q-s, state-park, voluntary-public-access, federal-area) and one (t-z) reads "October 6, 2026". The landing page reads "Last Updated: November 3, 2026", which the sheet does not mention. This is about edition bookkeeping only. No hours text changed.

11.2 **Section 1, "Searching all of [GAC] rules .01-.69 for 'sunrise', 'sunset', 'night', 'noon', 'a.m.', 'p.m.' finds hours only in .40(2), .42(4)(b), .51(3) and .67(6)-(7)."** The same search also hits hunting-time text in several other rules:
- .21(1): "The open season for alligators is from sunset on the day immediately preceding the 3rd Saturday in August through sunrise the day immediately following the 1st Sunday in October".
- .60(15): "The use of centerfire rifles to hunt at night is prohibited on WMAs, state parks, voluntary public access areas, and federal lands".
- .67(9): "Permitted alligator hunters may hunt during day or night on open small game and big game dates".
- .67(11)(d), for the May 16-31 WMA coyote season: "Night hunting is prohibited."
- .67(13), found with "daylight": "Centerfire rifles may be used for fox and bobcat during daylight hours from December 1 through the last day of February only if a non-quota big game season is open on the area".

The headline holds: no general statewide hours rule exists in 391-4-2. Rules .71-.74 also exist, outside the searched range, and I found no hours text in them.

11.3 **Section 3, ducks/geese/coots row, "Federal: [CFR20] § 20.117(f)".** The quote is real, but § 20.117 is titled "Duck season regulatory alternatives", so (f) supports the duck season only. Part 20 as of 2026-12-03 has no codified hours line for geese, coots or other species: "sunrise" occurs only in § 20.109(b)(4) and § 20.117(f), and § 20.23 refers to "subpart K". The state sources ([GUIDE] p. 17 and [GAC] .40(2)) carry this row, so the hours stay the same. Minor.

11.4 **Section 6a, Altamaha row.** There are two problems:
- (a) Scope. In [GUIDE] p. 33 (PDF 35) the noon sentence "Shooting hours end at noon, last day of season ends at sunset." prints under the Butler Island heading ([EREGS] a-c: "Altamaha WMA—Waterfowl Management Area > Butler Island > Waterfowl"). The Champney Island and Rhett's Island entries print days only. Champney still gets noon from the p. 20 quota rule ("Altamaha (Butler & Champney Islands) … Shooting hours end at noon"). **Rhett's Island (non-quota) has a noon close only in rule .70.** This is the same kind of guide-vs-rule scope difference as Ocmulgee in ruling 9.6, and the sheet does not flag it.
- (b) GIS key. `PropName` "ALTAMAHA WMA" includes the tract "BUFFALO SWAMP, LEWIS ISLAND, AND MCGOWAN LAKE TRACTS". The guide lists that tract separately ("Altamaha WMA—Buffalo Swamp, Lewis Island, and McGowan Lake Tracts … Waterfowl Seasons: State Seasons", no noon). Rule .70 also has a separate entry for it with no waterfowl noon. Keying the noon close to the whole `PropName` therefore puts a noon close on a tract that has none. The usable key is `Tract_Name` EAST/WEST.

11.5 **Section 6a, Phinizy Swamp, "noon; Wed and Sat … same".** [GUIDE] p. 45 (PDF 47; [EREGS] i-p) prints a date list, not a weekday rule: "Legal hours end at noon. C Nov. 14 Nov. 25, 28, Dec. 12, 16, 19, 21, 23, 26, 30, Jan. 2, 6, 9, 13, 16, 20, 23, 27, 30". Dec. 21, 2026 is a **Monday**, and Sat. Nov. 21 is missing. Rule .70 says "Wednesdays and Saturdays only during statewide season". The guide and rule differ on the hunt days, and the sheet does not flag it.

11.6 **Section 6a, Rum Creek row, "East area Sat-Wed" with guide "same".** [GUIDE] p. 46 (PDF 48; [EREGS] q-s) gives the East of Ebenezer Rd. area as "Open for all hunters. Federal Youth Waterfowl Days & **Wed.-Sun.**, during state season", and the Youth Area the same. Rule .70 (Rum Creek, Waterfowl) gives "Youth Waterfowl Days (youth only) and **Sat.-Wed.** during statewide season" for both areas. These are different weekday sets: Wed-Thu-Fri-Sat-Sun against Sat-Sun-Mon-Tue-Wed. The sheet takes the rule's days without flagging the conflict. This matters for new shape 10.1 (weekday-site-closure).

11.7 **Section 6a, West Point row, GIS "WEST POINT WMA (tracts GLOVERS CREEK AREA, DIXIE CREEK AREA)", noon.** [GUIDE] p. 49 ([EREGS] t-z) lists "West Point WMA—Dixie Creek Area" separately with "Waterfowl Seasons: State Seasons" and no noon. Rule .70 "West Point WMA - Dixie Creek" has no waterfowl block. The main West Point WMA noon ("Waterfowl hours end at 12 noon. … The rest of the WMA …") is printed for the main listing. The Dixie Creek tract should not take the noon close on this evidence. Glovers Creek gets noon from the p. 20 quota rule, so it is fine.

11.8 **Section 6b, "night-only alligator areas … Banks Lake NWR 'from legal sunset Friday through legal sunrise Monday'".** That window is not night-only. [CFR32] § 32.29(a)(3) reads "We only allow alligator hunting on dates outlined by the State of Georgia during the first two weekends (from legal sunset Friday through legal sunrise Monday) of the State alligator season". This is a continuous weekend window that includes all of Saturday and Sunday daylight. Flat Creek and Little Ocmulgee are night-only as stated. The list also misses three areas (see omissions).

**Could not re-open**
- None of the VERIFIED claims in sections 1-6. The one access gap the sheet reported, the 403 on rules.sos.ga.gov, did not recur: the live page loaded and is identical to the saved copy. Every claim tagged "UNVERIFIED-live (archive)" can therefore now be read against live text that matches. I did not change those tags.
- Not openable (both already UNVERIFIED in the sheet): O.C.G.A. § 27-3-2, because no state-linked copy exists and [GAC] links 27-3-1 and 27-3-1.1 but not 27-3-2; and the WRD Publuu flip-book text, which is in a JavaScript viewer. The flip-book page metadata does support ruling 9.1: "pages":92 at 576×756 pt (the PDF's page size), "published_at" 2026-10-09 (two days after the LR3 PDF), "version":8, description "The 2026-2027 guide to hunting and fishing seasons and regulations".

**Omissions (hours rules in the sources that the sheet does not carry)**
1. **Rocky Mountain Recreation Area & PFA, "Closes at sunset."** ([GUIDE] p. 46, PDF 48; [EREGS] q-s area notes; not in rule .70). This cuts archery deer/bear, turkey and small game there from 30 min after sunset back to sunset. On the same listing, Antioch Lake waterfowl runs "Jan. 1–2, 4–9, 11–16, 18–23, 25–30", which skips every Sunday (Jan. 3, 10, 17, 24, 31). GIS `PropName` "ROCKY MOUNTAIN RECREATION PFA" exists.
2. **More night-only alligator areas:** Dodge County PFA ("Sept. 11-13, Night hunting only."), Evans County PFA ("Sept. 4-6. Night hunting only.") and Ocmulgee WMA PFA ("Sept. 4-6. No hunting during daylight hours."), all in [GUIDE]/[EREGS] d-h and i-p and in rule .70. The rule's Ocmulgee dates are stale ("9/5-7/2025 & 9/4-6/2024").
3. **Area bans that override the WMA raccoon/opossum/fox/bobcat night allowance:**
   - Berry College WMA ("Night hunting small game is prohibited on the WMA").
   - Buck Shoals WMA (small game, "No night hunting.").
   - J. L. Lester WMA ("No night hunting.").
   - Sprewell Bluff WMA East (small game, "No night hunting.").
   - Chattahoochee and Oconee National Forests outside WMAs ([GUIDE] pp. 56-57; rule .70 Oconee NF): "Hogs may be taken during daylight hours only" and, for coyotes, "night hunting is prohibited". The sheet's `nohours` coyote entry needs this land exception.
4. **Weapon-by-time rules on WMAs:** .67(13) daylight-only centerfire rifles for fox and bobcat; .60(15) no centerfire at night on WMAs, state parks, VPAs or federal land; .67(9) alligators day or night on WMA dates.
5. **Rule .42(11):** "It is unlawful to hunt waterfowl on Lake North Highlands" (closure; rule only).
6. **Crow depredation take outside the season:** .46(4), and [GUIDE] p. 17 "Crows may be taken outside of these dates only when causing agricultural damage". These are dates, not hours.
7. **An unflagged guide-vs-rule conflict on special-opportunity turkey eligibility:** [GUIDE] p. 16 "youth under 16 years of age" against .33(1) "youth (not greater than 16 years of age)".
8. **Section 5 leaves out the p. 16 falconry seasons** (grouse, quail and rabbit Oct. 1-Mar. 15; squirrel Aug. 15-Mar. 15). It also leaves out the deer firearms county splits in .27(f) (nine SW counties through "January 15th") and .27(g) (antlerless-only "First Saturday in October and the following Sunday" = Oct. 3-4, 2026). These are dates only.
- Checked and consistent, so not omissions: London Farms VPA dove ("hunt from 30 minutes before sunrise until sunset"), Paradise PFA dove ("shooting hours follow state regulations") and Appling County Dove Field VPA (entry 1 hour before sunrise).
- Two guide quirks, noted only: Ocmulgee PFA "Wednesdays: Dec. 16-Jan. 28", where Jan. 28, 2027 is a Thursday; and the WRD hunter-resources "Youth Hunts" link, which still points to "GA Hunting & Fishing Popular Guide 2024-25.pdf".

**Edition check per main source**
- [GUIDE]: **in force.** The live eRegulations redirect serves the same LR3 file (same size and Last-Modified). The edition statement reads "effective for the period of July 1, 2026 through June 30, 2027". WRD's own link is the Publuu flip-book of the same 92-page, same-size 2026-2027 guide, published 2026-10-09, which is consistent with LR3 of 2026-10-07. The text was not compared, so ruling 9.1 stays open.
- [EREGS]: **in force.** The live text is identical. Update dates are as in 11.1.
- [GAC]: **in force as published.** The live SOS page is byte-identical to the saved file today and carries 2026-27 blocks in .70. The SOS page shows no per-rule effective dates, so I could not check them.
- [OCGA]: **current per Fastcase** ("Georgia Code (2026 Edition)", amended through "2026 Ga. Laws 723, §27, eff. 7/1/2026"). It is not the official LexisNexis O.C.G.A. The API payload also carries the message "The Document you have selected is no longer the most up-to-date, re-directing you to the most up to date version." The returned document is the 2026 edition with the same id, so I read the message as a redirect notice, not a staleness flag.
- [CFR49], [CFR20], [CFR32]: **current** (eCFR up to date as of 2026-12-03, byte-identical).
- [WRD], [PROP]: **current** (byte-identical live; the Pine Log notice is still the only proposed rule listed).

Scripts for this pass are kept outside the sources folder, in `scratchpad/gav-k4z/code/`.

## 12. Live check from hand downloads (2026-12-07)

The owner saved O.C.G.A. § 27-3-2 from the state's free-access code site and a second copy of the agency guide (`26GAAB-LR2.pdf`) on 2026-12-07 (`shooting-hours-sources/GA/hand/`).

- **O.C.G.A. § 27-3-2, "Hunting at night"** ("Current through the 2026 Regular and Special Sessions of the General Assembly"): "It shall be unlawful to hunt at night any game bird or game animal in this state except for alligators, raccoons, opossums, foxes, and bobcats. Any light used to hunt raccoons, opossums, foxes, or bobcats shall be carried on the person of a hunter, affixed to a helmet or hat worn by a hunter, or be part of a belt system worn by a hunter." This turns the UNVERIFIED statute bullet in section 1 into a verified one and supports the guide's general rule (open question on § 27-3-2). The statute's exceptions do not name coyote or feral hog; the guide adds them, and they are not game animals.
- **Guide copies compared.** The hand copy is revision LR2 (created 2026-08-11, 92 pp.); the copy this sheet used is LR3 (created 2026-10-07, 92 pp.), so the sheet's copy is the newer one. Page-by-page text comparison: three PDF pages differ (20, 50, 51), none in hours text. PDF 20 changes the list of WMAs with DNR firearms ranges (LR2 lists Chestnut Mountain and Sumac Creek; LR3 does not); PDF 50 adds one WMA archery date line in LR3; PDF 51 differs only in extraction order. The legal-hours pages (printed pp. 9 and 17) are identical in both.

## Top-up 2026-12-08

Closing known gaps for the app. Area text read from [EREGS] area pages (the guide's own area listings) and [GAC] rule .70 (2026-27 blocks); the FWS refuge layer and WRD layer 16 queried through the land file. One line per fact.

- **VERIFIED** guide, WMA preface ([EREGS] wma-regulations-a-c; [GUIDE] PDF): "Unless otherwise stated, hunters are allowed to hunt any small game with an open state season during small game dates specified on each WMA. No small game or furbearer hunting is allowed during deer, quail, quota hunts except that waterfowl may be hunted during archery deer hunts during open state season."
- **VERIFIED** guide p. 20: "Small game and furbearer hunting are not allowed during quota hunts for any species unless otherwise noted"; "Waterfowl on all other WMA locations may be hunted any day of the waterfowl season or as otherwise specified."; "GOOSE hunting is allowed on WMAs when the area is open for small game, except on managed waterfowl impoundments, geese may be taken by drawn hunters during the statewide goose season."
- **VERIFIED** [GAC] .67(3): "Small game and furbearer hunting are not allowed during big game quota hunts unless otherwise provided in Rule .70."
- **VERIFIED** guide p. 54 (VPAs): "Hunting opportunities are limited to those species and dates specified for each VPA property."
- **VERIFIED** B. F. Grant small game, [GAC] .70: "Aug 15-Nov 04, Nov 08-Nov 18, Nov 22-Feb 28"; waterfowl "State season during small game dates for rest of WMA"; MARSH quota Nov 14 (youth), Nov 28, Dec 12, Jan 16; "No waterfowl hunting on MARSH ponds outside of quota hunts". MARSH ponds are WRD layer 16 Designation "Marsh" (2 polygons, PropName B. F. GRANT WMA).
- **VERIFIED** Cedar Creek small game [GAC] .70 "Aug 15-Feb 28"; Balls Ferry "Aug 15-Feb 28"; Echeconnee and Camp Thunder "Archery - Aug 15-Feb 28"; West Point "Aug 15-Feb 28" with "The rest of the WMA is open for waterfowl hunting during small game dates concurrent with state season".
- **VERIFIED** Clybel small game (guide and [GAC] .70 agree): "Aug 15-Sep 25, Oct 05-Nov 04, Nov 08, Nov 11-Nov 18, Nov 22-Dec 11, Dec 13-Jan 07, Jan 11-Feb 28"; youth waterfowl "C Nov. 14-15" (guide).
- **VERIFIED** Joe Kurz [GAC] .70: "Small game prohibited during deer hunts and quota quail hunts"; deer archery Sep 12-20, Nov 08-15, quota firearms Oct 15-17, Nov 05-07; quota quail Dec 05, Jan 09, Feb 06.
- **VERIFIED** Blanton Creek guide: "No waterfowl scouting or hunting during dove or deer quota hunts" ([GAC] .70 same, "during quota hunt"); quota dove Sept. 5, quota deer Oct. 22-24, Nov. 19-21.
- **VERIFIED** small game [GAC] .70: Little River "Aug 15-Oct 09, Oct 19-Nov 20, Nov 30-Dec 18, Dec 28-Feb 28"; Gaither "Aug 15-Nov 05, Nov 09-Nov 22, Nov 30-Dec 03, Dec 07-Feb 28"; Rum Creek "Aug 15-Oct 21, Oct 25-Nov 11, Nov 15-Feb 28"; River Bend "Aug 15-Oct 01, Oct 05-Feb 28"; McGraw Ford guide "Aug. 15-Sept. 4, Sept. 6-11, Sept. 13-Feb. 28" against rule .70 "Aug 15-Feb 28" (conflict).
- **VERIFIED** Altamaha Waterfowl Management Area [GAC] .70: "Turkey | No turkey season"; small game "Aug. 15-Nov. 15, Feb. 1-Feb.28. No furbearer season"; deer archery Sep 12-Nov 15; youth archery rabbit Butler Refuge Area Jan 23-24; dove Sep 05-07, 12-13, 19-20, 26-27.
- **VERIFIED** per-area turkey and dove dates for every drawn area (guide area listings; rule .70), copied into the site rules of scripts/shooting-hours-states/GA.js. Two conflicts: Clybel hunt-and-learn turkey guide "Apr. 23-27" vs rule "Apr 23-Apr 25"; Blanton Creek dove guide "Nov. 22-29" vs rule "Nov 21-Nov 29". Shorter shown (S1).
- **VERIFIED** Grand Bay small game "Saturdays, Sundays" (guide); every printed 2026-27 deer date is a Saturday-Sunday pair. "No fox squirrel or furbearer hunting" (rule .70).
- **VERIFIED** Oaky Woods and Ocmulgee "No bear hunting"; Redlands "Furbearers may not be hunted during firearms deer hunt"; McDuffie "No small game season"; Paradise "No Small Game hunting allowed outside of specified Dove and Waterfowl dates" (rule .70).
- **VERIFIED** [GAC] .42(2): Lake Sidney Lanier open "(after Labor Day)" (Sept. 8, 2026, section 11).
- **VERIFIED** 50 CFR 32.29 (on disk): (a) Banks Lake alligator only; (b) Blackbeard Island, (e) Harris Neck, (i) Wassaw deer and feral hog; (g) Piedmont quail, squirrel, rabbit, raccoon, opossum (6 p.m.-6 a.m.), deer, turkey, feral hog; (h) Savannah waterfowl, mourning dove, squirrel, rabbit, deer, turkey, alligator, feral hog, coyote; (j) Wolf Island fishing only; (d) Eufaula "Refer to § 32.20(d)" (not on disk).
- **VERIFIED** Piedmont NWR dates, guide p. 56: deer archery Sept. 12-Oct. 4, primitive Q Oct. 29-31, firearms Oct. 17-18 (W, C), Q Nov. 5-7, 12-14; turkey Q Apr. 6-10, 20-24, May 4-8; rabbit/quail/squirrel Nov. 15-Jan. 31; squirrel Aug. 15-Sept. 11, Oct. 5-16, 19-28, Nov. 1-4, 8-11; raccoon and opossum "Fri. & Sat.: Dec. 4-5, 11-12, 18-19, 25-26, Jan. 1-2, 8-9, 15-16, 22-23, 29-30".
- **VERIFIED** USFWS FWSInterest_Simplified_Authoritative layer 0 carries all seven refuges by ORGNAME (Savannah 5, Piedmont 3, Harris Neck 2, Wassaw 2, Banks Lake 1, Blackbeard Island 1, Wolf Island 1 features).
- **VERIFIED (absence)** Okefenokee Suwannee Canal Unit deer dates: the guide p. 57 prints none ("Visit https://www.fws.gov/refuge/okefenokee/visit-us/activities/hunting for a list of hunting opportunities"). Blackbeard Island, Harris Neck, Wassaw and Savannah refuge hunt dates: guide points to each refuge's web page only.
- **VERIFIED (absence)** WRD layer 16 has no polygon for Altamaha's islands, Big Lazer Creek's or Ocmulgee's PFA lake, Fishing Creek's impoundments or West Point's Daniels Pond and Pond 1 (West Point's one "Marsh" polygon is unnamed).

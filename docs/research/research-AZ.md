# Arizona: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page/section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (sun calculations, date formulas) is marked **derived** and is never VERIFIED on its own. A claim that rests only on an Internet Archive copy is tagged **UNVERIFIED-live** (the archive copy was read, the live file was not).

## Sources and how they were read

Every file below is saved in `shooting-hours-sources/AZ/`. PDFs were read with `pdftotext` (plain and `-layout`).

**Access problem.** `www.azgfd.com` (the agency site) and `apps.azsos.gov` (the Secretary of State's Administrative Code) both answered every request with a Cloudflare "Just a moment..." challenge (HTTP 403) on 2026-12-06. I did not try to get around it. The agency's PDFs are served from an Amazon S3 bucket that is not behind the challenge. I found their URLs on an Internet Archive copy of the agency's regulations landing page, then downloaded the PDFs live from S3.

| Key | File | URL | Edition evidence |
|---|---|---|---|
| [HR] | `AZGFD-2026-27-Hunting-Regulations.pdf` | https://azgfd-portal-wordpress-pantheon.s3.us-west-2.amazonaws.com/wp-content/uploads/2026/05/04081122/2026-27-Arizona-Hunting-Regulations.pdf | 120 pp. Every odd page has the footer "2026-2027 ARIZONA HUNTING REGULATIONS". PDF created and modified 2026-04-24; S3 Last-Modified 2026-05-04. The sunrise table is headed "July 1, 2026 — June 30, 2027". **Printed page = PDF page − 2** (checked on PDF 7, 20, 56, 57, 65, 73, 83, 107, 109). Cited "p. 21 (PDF 23)". |
| [WF] | `AZGFD-2026-27-Waterfowl-and-Snipe-Regulations.pdf` | …/uploads/2026/05/04082841/2026-27-Waterfowl-and-Snipe-Regulations_web.pdf | 7 pp. Cover "Waterfowl and Snipe Regulations 2026-2027"; created 2026-05-01; seasons Oct 23, 2026 – Feb 7, 2027. Unnumbered; cited by PDF page. |
| [DV] | `AZGFD-2026-27-Dove-and-Pigeon-Regulations.pdf` | …/uploads/2026/05/04082836/2026-27-Dove-and-Pigeon-Regulations.pdf | 2 pp. "2026-2027 Arizona Dove and Band-tailed Pigeon Regulations"; created 2026-04-20. |
| [TR] | `AZGFD-2026-27-Trapping-Regulations.pdf` | …/uploads/2026/05/04082322/2026-27-Trapping-Regulations.pdf | 2 pp.; created 2026-04-16. |
| [PE] | `AZGFD-2026-Pronghorn-and-Elk-Regulations.pdf` | …/uploads/2025/12/23143704/2026-Pronghorn-and-Elk-Regulations_251223.pdf | 40 pp.; created 2025-12-22. Covers the **2026** elk and pronghorn hunts (Aug–Dec 2026). |
| [SP] | `AZGFD-2026-Spring-Regulations_prev-edition.pdf` | …/uploads/2025/09/05122248/2026-Spring-Regulations_250908.pdf | 32 pp.; created 2025-08-15. **This is the spring 2026 edition, i.e. last year's.** It was read only for hours language. The 2027 spring edition was not found (section 9). |
| [LAND] | `AZGFD-hunting-regulations-page_archive-20260617.html` | archive copy of 2026-06-17 of https://www.azgfd.com/hunting/regulations/ , not the live page | This copy links all five S3 PDFs above. Later archive captures (2026-07-08, 2026-10-29) recorded the 403 challenge. |
| [ARS] | `ARS-17-301.htm`, `ARS-17-101.htm`, `ARS-1-215.htm`, `ARS-1-242.htm` | https://www.azleg.gov/ars/17/00301.htm , …/17/00101.htm , …/1/00215.htm , …/1/00242.htm | Live Legislature pages, fetched 2026-12-06. |
| [AAC] | `AAC-12-04_archive-20250808.pdf` | archive copy of 2025-08-08 of https://apps.azsos.gov/public_services/Title_12/12-04.pdf , not the live file | 160 pp.; "Supp. 25-2" (rules codified through June 30, 2025). The live file returned 403. |
| [LRB] | `AZGFD-Laws-and-Rules-Book-20260209_archive-20260227.pdf` | archive copy of 2026-02-27 of …/uploads/2026/02/09154801/26-0209-Laws-and-Rules-Book.pdf , not the live file | "February 2026 Edition"; 346 pp. It says its rules are from "the Arizona Administrative Code, Supplement 24-01" and that it "does not take the place of the official text". The live S3 file now returns 404 (gone, not blocked). |
| [CFR49] | `eCFR-49-CFR-71_2026-12-01.xml` | https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71 | eCFR point-in-time 2026-12-01. |
| [CFR32] | `eCFR-50-CFR-32.22_2026-12-01.xml` | …/title-50.xml?part=32&section=32.22 | Arizona refuges. Last amended "86 FR 48849, Aug. 31, 2021" (the eCFR versions list shows no later change). |
| [CFR20] | `eCFR-50-CFR-20-subpartK_2026-12-01.xml`, `eCFR-50-CFR-20.23_2026-12-01.xml` | …/title-50.xml?part=20&subpart=K ; …&section=20.23 | Subpart K source "91 FR 55810, Aug. 31, 2026". |
| [FWSGIS] | `FWS-interest-AZ-refuges-query_2026-12-06.json` | https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 | USFWS refuge boundaries. |
| [FWSHU] | `FWS-hunt-units-2025-26-Havasu-Cibola-query_2026-12-06.json` | https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWS_National_Hunt_Units_2025-2026/FeatureServer/0 | USFWS refuge hunt units, 2025-26 edition (no 2026-27 service found in the folder listing). |
| [BIA] | `BIA-AIAN-LAR-Navajo-Hopi-query_2026-12-06.json` | https://biamaps.geoplatform.gov/server/rest/services/DivLTR/BIA_AIAN_National_LAR/FeatureServer/0 | BIA Land Area Representations. |
| [HAV] | `FWS-Havasu-hunting-page_2026-12-06.html` | https://www.fws.gov/refuge/havasu/visit-us/activities/hunting | Live; it mentions the "2026-27 season". |
| [CIB] | `FWS-Cibola-hunting-page_2026-12-06.html`, `FWS-Cibola-hunt-brochure-2024-08.pdf`, `FWS-Cibola-hunt-permit-3-2439-2026.pdf` | https://www.fws.gov/refuge/cibola/visit-us/activities/hunting ; …/sites/default/files/documents/2024-08/cibola-nwr-hunt-brochure.pdf ; …/sites/default/files/2026-11/cibola-hunt-application-permit-3-2439-2026.pdf | The brochure PDF was created 2023-08-03 and is still linked from the live page; that it is the edition in force is **UNVERIFIED**. The permit form was created 2026-08-27 and gives 2026-27 dates. |

The agency's own disclaimer on its legal hierarchy is not in [HR]. I searched for "legal document", "summary", "official" and "complete text" and found no "not a legal document" sentence. The booklet prints the Commission Orders (season tables) and reprints selected statutes and rules ([HR] p. 80 (PDF 82) "Select Legal Information … (see azgfd.gov, azleg.gov and azsos.gov for all statutes and rules)").

---

## 1. How Arizona turns the sun into legal time

**Short answer:**
- The statute says "daylight hours" and nothing in Arizona law defines that phrase.
- The Commission Orders for migratory birds say "one-half hour before sunrise until sunset".
- The booklets print a Phoenix sunrise/sunset table with a loose east/west correction. They call it a chart to consult, not the law.
- Recommended model: **local sun at the hunter's spot**. Migratory birds run 30 min before sunrise to sunset. Everything else that has "daylight hours" is read as **sunrise to sunset**, the stricter reading, pending ruling 1.
- Confidence: high for migratory birds; low for the meaning of "daylight hours".

- **VERIFIED: the statute.** [ARS] A.R.S. § 17-301(A): "A person may take wildlife, except aquatic wildlife, only during daylight hours unless otherwise prescribed by the commission." The same text is reprinted in [HR] p. 81 (PDF 83).
- **VERIFIED (absence, live statute): § 17-101 does not define "daylight".** [ARS] § 17-101 (all 26 subsection-A definitions and 14 subsection-B definitions, read in full): there is no "daylight", "sunrise" or "sunset".
- **VERIFIED: the general-definitions statute defines "daytime" and "nighttime".** [ARS] A.R.S. § 1-215 ("In the statutes and laws of this state, unless the context otherwise requires"):
  - item 9: "'Daytime' means the period between sunrise and sunset."
  - item 26: "'Nighttime' means the period between sunset and sunrise."
  - § 17-301 says "daylight hours", not "daytime". Carrying § 1-215 over to it is my inference (**UNVERIFIED**; ruling 1).
- **UNVERIFIED-live (absence): the Commission rules do not define "daylight hours" either.**
  - I searched [AAC] (archive copy, Supp. 25-2) and [LRB] (archive copy, Feb 2026) for "daylight", "sunrise", "sunset" and "twilight".
  - R12-4-101 defines only "'Day-long' means the 24-hour period from one midnight to the following midnight". The live booklet reprints the same line: [HR] p. 85 (PDF 87).
  - "Daylight hours" appears in the rules only as an undefined term: R12-4-303 "Hold wildlife at bay other than during daylight hours, unless authorized by Commission Order". "Sunrise/sunset" appear only in wildlife-area entry rules (section 6).
  - [HR]'s reprint of R12-4-101 is partial (it starts at "Antlered"; [AAC] starts at "Arizona Conservation Education"), so the live booklet cannot settle this absence alone.
- **VERIFIED: what the booklet tells hunters.** [HR] p. 21 (PDF 23), "SHOOTING HOURS": "Legal shooting time is during daylight hours (see sunrise-sunset chart on page 25) or as prescribed by the Commission (see individual Commission Orders). In general, if you can see well enough to shoot safely, you are legal. Taking wild animals or birds by moonlight or artificial light is illegal, except for raccoons, reptiles and other mammals as prescribed in R12-4-304, page 100. Other time requirements apply for migratory birds (see Migratory Bird Regulations)."
- **VERIFIED: the main booklet's table is Phoenix, with a vague correction.** [HR] p. 25 (PDF 27): "Sunrise and Sunset July 1, 2026 — June 30, 2027 / Times shown are for Phoenix. Figure up to nine minutes earlier for eastern areas, nine minutes later for western areas."
  - It has weekly rows from July 1 to June 30, rise and set only, no offsets; e.g. "Dec. 2 7:15 5:20" and "Jan. 6 7:33 5:35".
  - Source line: "Source: NOAA Solar Calculator (https://gml.noaa.gov/grad/solcalc/)".
- **VERIFIED: the bird booklets print a different, three-column table.** [WF] PDF 4 and [DV] PDF 2: "SUNRISE/SUNSET 2026-2027", columns "EASTERN / CENTRAL / WESTERN". Rows run every 5 days, e.g. "Dec. 1 7:08 5:14 7:14 5:20 7:20 5:26". [WF] runs Oct. 1 – Feb. 5 and [DV] Sept. 1 – Jan. 5.
  - **VERIFIED (absence):** neither booklet says which areas are "Eastern", "Central" or "Western". In [WF] and [DV] the words occur only as the column headings and in the place name "Central Arizona Project".
  - Derived: CENTRAL equals the Phoenix table to the minute on the dates both print (Sept. 30 "6:22 6:14", Nov. 25 "7:09 5:21", Dec. 30 "7:32 5:30"). EASTERN and WESTERN are exactly CENTRAL − 6 and + 6 minutes in all 30 rows of each table (checked by script). So the bird booklets use ±6 minutes where the main booklet says "up to nine minutes".
- **VERIFIED (absence): no document makes either table binding.** None of [HR], [WF], [DV], [SP] or [PE] uses "legal" or "shall" about the tables. The Commission Order hours lines ([WF] PDF 5-6, [DV] PDF 2, [HR] p. 63 (PDF 65)) state sun offsets and do not mention the table. **DISPUTED: see 11.1**
- **VERIFIED (absence): no 30-minute offset appears for non-migratory game.** I searched [HR], [SP] and [PE] for "one-half hour", "1/2 hour", "30 minutes", "sunrise" and "sunset". The only hours text is: **DISPUTED: see 11.2**
  - the p. 21 paragraph above;
  - the sandhill crane line (section 3);
  - the "(DAYLIGHT SHOOTING HOURS)" / "(DAYLONG SHOOTING HOURS)" table headings for lion and predators;
  - [SP] and [PE] contain no hours statement at all.
  - Unlike most states, Arizona never writes "30 minutes before sunrise to 30 minutes after sunset" for big game.
- **Derived (my NOAA-approximation arithmetic, not from any source): table vs local sun.**
  - My computed Phoenix times match [HR]'s table within 1 minute (e.g. Dec. 2: 7:15 / 5:21 vs table 7:15 / 5:20), so the table is standard geometric sunrise/sunset for Phoenix on MST.
  - Local sun differs from Phoenix by far more than "up to nine minutes":
    - Teec Nos Pos (NE corner): sunset about 21 min earlier on Dec. 21 and sunrise 22 min earlier on June 23.
    - Portal/San Simon (SE): sunrise 16 min earlier in December.
    - Beaver Dam (NW): sunrise 17 min later in December.
    - Yuma: 8-12 min later.
  - So a hunter in the northeast using Phoenix + 9 would shoot up to ~12 minutes past local sunset in winter. Latitude (31.3°–37°N) drives much of the error, and the booklet's correction ignores it.
- **Recommended (UNVERIFIED, needs ruling 1): `method: 'local'`.** Support:
  - the statute's bare "daylight hours" and the Commission Orders' bare "sunrise"/"sunset";
  - the table is offered only as a chart to "see";
  - the correction is vague, and the booklets disagree with each other (±9 vs ±6).

## 2. Time zones

- **VERIFIED: all of Arizona is in the Mountain zone in federal law.**
  - [CFR49] § 71.8: "the mountain standard time zone, includes that part of the United States that is west of the boundary line between the central and mountain standard time zones described in § 71.7 and east of the boundary line between the mountain and Pacific standard time zones described in § 71.9."
  - § 71.9(b) runs the Mountain/Pacific line "southerly along the Utah-Nevada boundary, the Nevada-Arizona boundary, and the Arizona-California boundary to the boundary between the United States and Mexico."
  - § 71.7 does not mention Arizona (searched; it names New Mexico only in a railroad-changing-point clause). **DISPUTED: see 11.3**
  - **No Arizona county is on a minority clock, and no county is split.**
- **VERIFIED: Arizona does not observe daylight saving time.**
  - [ARS] A.R.S. § 1-242(A): "The standard time in Arizona shall be the solar time of the one hundred fifth meridian west of Greenwich, commonly known as standard mountain time."
  - § 1-242(C): "the state of Arizona elects to reject such time and elects to continue in force the terms of subsection A".
  - [CFR49] § 71.2(a): the Uniform Time Act "authorizes any State to exempt itself from this requirement."
  - So Arizona's clock is **MST (UTC−7) all year**. During U.S. DST (Mar. 8 – Nov. 1, 2026; Mar. 14 – Nov. 7, 2027, derived from § 71.2's "second Sunday in March … first Sunday in November") Arizona reads the same as Pacific Daylight time and two hours behind Central Daylight time. In winter it reads like the rest of the Mountain zone.
- **UNVERIFIED-live / not read: the Navajo Nation keeps daylight saving time; the Hopi Reservation inside it does not.**
  - The Navajo Nation's own notice (https://opvp.navajo-nsn.gov/260307-daylight-savings-times/) served a JavaScript bot check. Both Internet Archive captures (2026-10-31, 2026-11-08) recorded the same check, so I could not read it (section 9, hand download).
  - The search snippet says the Nation observes DST; under the task rules that is not evidence.
  - Hopi practice: no official source opened.
- **VERIFIED: tribal hunting is outside the state's rules.** [HR] p. 18 (PDF 20): "TRIBAL LANDS comprise 28 percent of Arizona. Individual tribal governments establish hunting and fishing regulations for their reservations." The same page's contact box repeats: "Hunting on Indian Reservations, if allowed, is controlled by each individual tribe."
  - So the Navajo DST question matters only to a hunter on tribal land (tribal rules) or to someone reading a Navajo-time clock near the boundary.
- **VERIFIED: tribal boundary layer.** [BIA] layer 0 "BIA AIAN National LAR" (fields `LARID`, `LARNAME`, `CLASSIFICATION`, `GISACRES`, `REGION`) returns "Navajo" (LAR0052, 23,980,200 GIS acres, spans AZ/NM/UT), "Navajo (Ramah)", "Navajo (Alamo)" and "Hopi" (LAR0261).
- **VERIFIED: rules that name their clock.**
  - [CFR32] § 32.22(e)(1)(v)(E), Havasu NWR: "Waterfowl hunting ends at 2 p.m. MST (Mountain Standard Time). Hunters must be out of the Pintail Slough area by 3 p.m. MST."
  - [CIB] brochure: "Hunter access is permitted 4:30 a.m. MST to one hour after sunset daily"; Hart Mine Marsh "10:00 a.m. to 3:00 p.m. MST".
  - [HR] uses "Arizona time" for draw deadlines (p. 3 (PDF 5) "11:59 p.m. (Arizona time)"). **DISPUTED: see 11.4**
  - Because Arizona never leaves MST, "MST" and local Arizona clock are the same all year.
- **VERIFIED: Colorado River refuges straddle the Pacific zone.** [FWSHU] lists California units of the Arizona-managed refuges: Havasu "Headquarters" (State "CA"), "Lake Havasu - CA", "Topock Gorge - CA", "Havasu Wilderness - CA"; Cibola "Colorado River & Levees - CA", "California Lands".
  - Those units are in California under § 71.9 (Pacific, with DST) and California hunting law. In winter the California bank's clock is one hour behind the Arizona bank's; in summer they match. Not researched further (section 9).

## 3. Per-game shooting hours (statewide)

"Daylight" in this table means § 17-301's undefined "daylight hours" (section 1; recommended reading sunrise to sunset, ruling 1). "CO n" = Commission Order n as printed in the booklet.

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks incl. mergansers, coots, gallinules, white and dark geese incl. brant; scaup | 30 min before sunrise | sunset | **VERIFIED** [WF] PDF 5, CO 21 General Waterfowl: "SHOOTING HOURS: One-half hour before sunrise until sunset." Federal: [CFR20] § 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." |
| Youth-only waterfowl (Feb. 6-7, 2027) | 30 min before sunrise | sunset | **VERIFIED** [WF] PDF 5, CO 21 Youth-Only: "SHOOTING HOURS: One-half hour before sunrise until sunset." |
| Falconry-only waterfowl | 30 min before sunrise | sunset | **VERIFIED** [WF] PDF 6: "HAWKING HOURS: One-half hour before sunrise until sunset." |
| Early teal | no season | | **VERIFIED absence**: CO 21 lists only the Oct. 23 general season and the Nov. 7 scaup season; "teal" occurs 0 times in [WF] and [DV], and once in [HR] (in "stealing"). |
| Geese (separate rule) | same as ducks | | **VERIFIED**: geese are in the same CO 21 rows ([WF] PDF 5). No sunrise-only goose rule. |
| Light goose conservation order | none | | **VERIFIED absence**: "conservation order" and "light goose" occur 0 times in [WF], [DV], [HR]. |
| Common snipe | 30 min before sunrise | sunset | **VERIFIED** [WF] PDF 6, CO 22: "SHOOTING HOURS: One-half hour before sunrise until sunset." |
| Mourning, white-winged, Eurasian collared dove; band-tailed pigeon; falconry dove | 30 min before sunrise | sunset | **VERIFIED** [DV] PDF 2: "Legal shooting and hawking hours are one-half hour before sunrise until sunset." The booklet covers CO 19 (dove, incl. the year-round Eurasian collared-dove season) and CO 20 (pigeon). It also says: "When state law differs from federal law, hunters must follow the more restrictive law." |
| Sandhill crane (permit) | 30 min before sunrise | sunset | **VERIFIED** [HR] p. 63 (PDF 65), CO 24: "Shooting hours: one-half hour before sunrise until sunset." |
| Rails, woodcock | no season | | **VERIFIED absence**: "woodcock" 0 hits in all three booklets; "rail" appears in [WF] only in the HIP species list. |
| Crow | daylight | | **VERIFIED**: CO 14 [HR] p. 56 (PDF 58) lists "Sep 1 – Dec 31, 2026 … Crow" with no hours line; the statute governs. |
| Deer, elk, pronghorn, bighorn sheep, bison, javelina, bear (all weapons) | daylight | daylight | **VERIFIED (by absence + statute)**: the CO 2, 5-9 tables in [HR] and the elk/pronghorn tables in [PE] carry no hours line (searched "hours", "sunrise", "sunset"); § 17-301(A) applies. |
| Mountain lion | daylight | daylight | **VERIFIED** [HR] p. 47 (PDF 49) heading "Mountain Lion: Commission Order 10 / GENERAL (DAYLIGHT SHOOTING HOURS) MOUNTAIN LION". No day-long lion season in 2026-27 (searched "DAYLONG"). |
| Turkey, fall and spring | daylight | daylight | **VERIFIED (absence)**: no hours line in CO 5 ([HR] pp. 34-35 (PDF 36-37)) or anywhere in [SP] (the 2026 spring edition). No noon close. The spring 2027 booklet was not read (section 5). |
| Tree squirrel, cottontail, quail, chukar, dusky grouse, pheasant, jackrabbit, other birds and mammals | daylight | daylight | **VERIFIED (by absence + statute)**: CO 11, 12, 14-18 carry no hours line. |
| Coyote, skunks, bobcat, foxes, ringtail, weasel, badger (general and shotgun-shot seasons) | daylight | daylight | **VERIFIED** [HR] p. 54 (PDF 56): "GENERAL (DAYLIGHT SHOOTING HOURS) PREDATORY & FUR-BEARING MAMMALS"; [HR] p. 55 (PDF 57): "LIMITED WEAPON-SHOTGUN SHOOTING SHOT (DAYLIGHT SHOOTING HOURS)". |
| **Raccoon** (Aug. 1, 2026 – Mar. 31, 2027, statewide except refuges and Units 11M, 25M, 26M, 38M) | **any hour** | | **VERIFIED** [HR] p. 55 (PDF 57): "GENERAL (DAYLONG SHOOTING HOURS) PREDATORY & FUR-BEARING MAMMALS … Aug 1, 2026 – Mar 31, 2027 … Raccoon"; p. 54 (PDF 56) "Daylong means the 24-hour period between midnight and midnight." Note 125, p. 71 (PDF 73): "Raccoon may be taken at night with the aid of artificial light; however the light may not be attached to or operated from a vehicle." |
| **Coyote, night** (Dec. 1, 2026 – May 31, 2027, listed units only) | **any hour** | | **VERIFIED** [HR] p. 55 (PDF 57): "Dec 1, 2026 – May 31, 2027 (3,29,30,32,127,129) 4A, 4B (north of Interstate 40), 5A, 5B, 8, 10, 12A, 12B, 13A, 13B, 15A, 15B, 15C, 15D, 16A, 17A, 17B, 18A, 18B, 19A, 19B, 20A, 31, 32, 42 and 44A … Coyote". Note 127: "coyotes may be taken at night with the aid of artificial light". Elsewhere coyote is daylight only. |
| Raccoon pursuit-only (Jul. 1-31, 2026; Apr. 1 – Jun. 30, 2027) | no take | | **VERIFIED** [HR] p. 55 (PDF 57). No kill, so no hours shown. |
| Falconry, non-migratory quarry (squirrel, cottontail, quail, pheasant) | daylight | | **VERIFIED (absence)**: falconry-only CO rows carry no hours line; only the migratory booklets state "hawking hours". |
| Trapping | day or night | | **VERIFIED** [TR] PDF 2: "wildlife may be trapped day or night." Not a shooting rule. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): no noon or fixed-clock openers, no early closes, no weekday or Sunday closures, and no opening-day late start statewide.** **DISPUTED: see 11.5**
  - "noon" occurs 0 times in [HR], [WF] and [DV]. The only clock times in [HR] are office, draw and check-station hours (e.g. R12-4-308's "8:00 a.m. to 8:00 p.m.", p. 104 (PDF 106)).
  - "Sunday", "Saturday", "Monday" and "weekday" occur only in office hours, event listings and note 145.
  - Hours are the same on every day of every season.
- **VERIFIED: youth days keep adult hours** (CO 21 Youth-Only, quoted in section 3).
- **VERIFIED: the night (day-long) windows are dated and scoped by Game Management Unit, not by county.**
  - Raccoon is day-long Aug. 1 – Mar. 31.
  - Coyote is day-long only Dec. 1, 2026 – May 31, 2027, and only in the 26 listed units (section 3). Units follow roads and rivers ([HR] R12-4-108 unit descriptions, from p. 87 (PDF 89)), so this is a non-county polygon scope.
  - Outside those windows and units, the daylight rule governs.
- **VERIFIED: Robbins Butte Wildlife Area youth dove closure** (a closure, not hours). [HR] note 145, p. 72 (PDF 74) and [DV] PDF 1: "Except for Department-sanctioned hunter event(s), the following area is closed to hunting from September 1 until the Monday morning following the youth-only dove hunt". [DV] PDF 2 gives the Robbins Butte youth-only dove hunt as "Sept. 5, 2026".
- **No zone-scoped hours.** Waterfowl, snipe, dove and pigeon seasons are statewide single zones in 2026-27 ([WF] PDF 5 "Open areas Statewide"; [DV] PDF 1 "Statewide Early Dove Season"). **VERIFIED.**

## 5. 2026-27 season dates

All **VERIFIED** against the cited page unless marked.

| Season | Dates | Source |
|---|---|---|
| Ducks, mergansers, coots, gallinules, geese (statewide) | Oct. 23, 2026 – Jan. 31, 2027 | [WF] PDF 5, CO 21 "Oct 23, 2026 – Jan 31, 2027" |
| Scaup | Nov. 7, 2026 – Jan. 31, 2027 | [WF] PDF 5 |
| Falconry-only waterfowl | Feb. 1-4, 2027 | [WF] PDF 6 "Feb 1 – 4, 2027" |
| Youth-only waterfowl | Feb. 6-7, 2027 | [WF] PDF 5 |
| Common snipe | Oct. 23, 2026 – Jan. 31, 2027 | [WF] PDF 6, CO 22 |
| Dove, early / late | Sept. 1-15, 2026; Nov. 20, 2026 – Jan. 3, 2027 | [DV] PDF 1 "Sept. 1–15, 2026", "Nov. 20, 2026–Jan. 3, 2027" |
| Eurasian collared-dove | Sept. 1, 2026 – Aug. 31, 2027 | [DV] PDF 1 |
| Falconry-only dove | Sept. 16 – Nov. 1, 2026 | [DV] PDF 2 |
| Band-tailed pigeon | Sept. 25 – Oct. 8, 2026 | [DV] PDF 1, CO 20 |
| Sandhill crane (permit hunts) | Nov. 13, 2026 (archery) to Jan. 25, 2027; 3-day hunts | [HR] p. 63 (PDF 65), CO 24, hunts 9001-9018, 9501-9503 **DISPUTED: see 11.6** |
| Quail (Gambel's, scaled, California) / Mearns' | Oct. 16, 2026 – Feb. 7, 2027 / Dec. 4, 2026 – Feb. 7, 2027 | [HR] CO 16, p. 59 |
| Chukar; dusky grouse | Sept. 1, 2026 – Feb. 7, 2027; Sept. 1 – Nov. 8, 2026 | [HR] CO 17, 18 |
| Tree squirrel (general) | Oct. 2, 2026 – Jan. 31, 2027 (Unit 31 all year; Unit 33 Sept. 1 – May 31) | [HR] CO 11, p. 51 |
| Cottontail | Jul. 1, 2026 – Jun. 30, 2027 | [HR] CO 12, p. 53 |
| Crow | Sept. 1 – Dec. 31, 2026 (listed units) | [HR] CO 14, p. 56 |
| Predators (daylight) | coyote and skunks Jul. 1, 2026 – Jun. 30, 2027; bobcat, foxes, ringtail, weasel, badger Aug. 1, 2026 – Mar. 31, 2027 | [HR] CO 13, p. 54 |
| Raccoon day-long / coyote day-long | Aug. 1, 2026 – Mar. 31, 2027 / Dec. 1, 2026 – May 31, 2027 | [HR] CO 13, p. 55 |
| Mountain lion | Aug. 21, 2026 – May 31, 2027 | [HR] CO 10, p. 47 |
| Fall turkey | archery nonpermit Aug. 21 – Sept. 10, 2026; shotgun hunts Oct. 2-8, 2026 (Unit 12A youth to Oct. 12) | [HR] CO 5, pp. 34-35 |
| Deer, javelina, bighorn, bison, bear | many unit hunts, Aug. 21, 2026 – Jan. 31, 2027 (deer), with calendar-year archery and HAM javelina nonpermit seasons through Dec. 31, 2026 | [HR] CO 2, 6-9. Hours do not vary, so the unit tables are not reproduced. |
| Elk and pronghorn 2026 | Aug. – Dec. 2026 unit hunts | [PE] (2026 edition) |
| **Spring 2027 turkey, javelina, bison, bear** | **NOT READ.** [HR] p. 4 (PDF 6) says the spring booklet is "Available in early September" (draw "In October"), so it should exist, but I could not reach it: azgfd.com is blocked and the Internet Archive index of the S3 bucket holds no 2026/08-12 regulation PDF. No spring 2027 season is claimed here. | section 9 |
| **2027 elk and pronghorn** | **Not yet published**: [HR] p. 4 "Pronghorn, elk … Available in early January". | VERIFIED schedule; booklet absent |

Derived from the dates above: the waterfowl, dove and crane seasons fall partly in DST months elsewhere (Sept. 1 – Nov. 1, 2026). Arizona's clock does not change, so the shown hours need no DST step. **DISPUTED: see 11.7**

## 6. Land with its own hours or closures

### 6a. Land with different daily hours (drawn land)

| Site | Rule | Legal cite | County / clock | GIS |
|---|---|---|---|---|
| **Havasu NWR, Pintail Slough Quota Hunt Area** | Waterfowl only **Wed, Sat, Sun**; waterfowl hunting **ends 2 p.m. MST**; out of the area by 3 p.m. MST | **VERIFIED** [CFR32] § 32.22(e)(1)(v)(E): "We allow waterfowl hunting on Wednesdays, Saturdays, and Sundays. Waterfowl hunting ends at 2 p.m. MST (Mountain Standard Time)." [HAV] (live): blind reservations via recreation.gov for 2026-27 in three windows; the youth-only weekend is "the first weekend after the hunt season". | AZ side (layer `State` "AZ"); county not in the layer (Mohave, **UNVERIFIED**). Clock MST, which is local Arizona time. | **VERIFIED** [FWSHU] layer 0, `Hunt_Unit_Name` "Pintail Slough", `Organization_Name` "Havasu National Wildlife Refuge", `State` "AZ", `Huntable` "Special Regulations Apply". Whole refuge: [FWSGIS] `ORGNAME` "HAVASU NATIONAL WILDLIFE REFUGE". |
| **Cibola NWR, Hart Mine Marsh** | Entry only **10 a.m. – 3 p.m. MST, Oct. 1 – Mar. 14** (which caps hunting hours there) | **VERIFIED** [CFR32] § 32.22(d)(1)(iv): "The Hart Mine Marsh area is open to entry from 10 a.m. to 3 p.m. from October 1 through March 14." [CIB] brochure adds "MST". | AZ (`State` "AZ"); county **UNVERIFIED** (La Paz). MST. | **VERIFIED** [FWSHU] "Hart Mine Marsh", Cibola, AZ. |
| **Cibola NWR, Unit 2 goose hunt** | Drawn blinds; access from the 4:30 a.m. MST draw on **Tue, Wed, Sat, Sun**, first Saturday after Thanksgiving to the end of goose season; 2026-27 blocks Nov. 28, 2026 – Jan. 31, 2027, none Dec. 12-13 | [CFR32] § 32.22(d)(1)(ii) "Hunters may only hunt during designated days and times" (**VERIFIED**; the days are not in the CFR). Days: [CIB] brochure (2023 PDF; current edition **UNVERIFIED**) and [CIB] 2026 permit: "Up to four, 2-day reservations blocks (Tuesday/Wednesday or Saturday/Sunday)". | AZ; MST. | **VERIFIED** [FWSHU] "Unit 2", Cibola, AZ. |
| City, county and town parks and preserves opened to hunting | Hunt **only during posted park hours** | **VERIFIED** [HR] p. 105 (PDF 107), R12-4-321(B)(3): "Allow a person to take wildlife in a city, county, or town park or preserve only during the posted park or preserve hours." Opened parks are listed in CO notes (e.g. Maricopa: Lake Pleasant, White Tank Mountains, McDowell Mountain, Estrella Mountain; Pima: A-7 Ranch and others; [WF] notes 14, 18). | various; MST | No official park-hours layer found; the hours are posted, not published. |

Refuge-wide: Bill Williams River, Buenos Aires, Cabeza Prieta, Havasu and Leslie Canyon refuges "prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise the following day" for upland and, at some, big game ([CFR32] § 32.22(a)(2)(v), (b)(2)(ii), (c)(2)(iii), (e)(2)(ii), (h)(2)(ii); **VERIFIED**). This is looser than the recommended sunrise–sunset state reading, so state hours bind on those refuges. Refuges are outside "statewide" ([ARS] § 17-101(A)(19): "'Statewide' means all lands except those areas lying within the boundaries of state and federal refuges, parks and monuments, unless specifically provided differently by commission order"). The Commission Orders open each refuge by name, so the day-long raccoon and coyote rows exclude refuges (section 3). **VERIFIED.**

### 6b. Plain closures and access rules (summary)

**VERIFIED** from [HR] pp. 106-107 (PDF 108-109), R12-4-802, unless noted.
- Several state wildlife areas close by date:
  - Roosevelt Lake WA: "Posted portions closed to hunting and all public entry from November 15 through February 15 annually" (also [WF] note 22).
  - Willcox Playa WA: closed to hunting and entry Oct. 15 – Mar. 15.
  - Whitewater Draw WA: posted portions closed to entry Oct. 15 – Mar. 15.
  - Chevelon Creek WA: posted portions closed to waterfowl Oct. 1 – Feb. 15.
  - Luna Lake WA: posted portions closed to all entry Feb. 15 – Jul. 31.
- Two wildlife areas shut **parking and access areas** "from one hour after sunset to one hour before sunrise": Becker Lake and Fool Hollow Lake. That is an entry rule, not shooting hours. **DISPUTED: see 11.8**
- Camp Navajo is closed to waterfowl, dove and pigeon ([WF] note 27; [DV] PDF 1).
- City of Tucson Water properties are closed to waterfowl ([WF] note 23).
- Military land needs access coordination or permits: Barry M. Goldwater Range and Florence Military Reservation ([WF] notes 8-9); Fort Huachuca is open only to post permit holders ([WF] PDF 2).
- Hopi-owned ranches in Units 4A, 5A and 5B North are open by sign-in or written permission ([WF] note 24).
- None of these changes the daily hours. No state wildlife area has its own shooting hours (searched R12-4-802 as printed in [HR] for "a.m.", "p.m.", "noon", "sunrise", "sunset" and weekday names).

## 7. Validity and publication timing

- **VERIFIED: the documents' own windows.**
  - [HR]'s sunrise table is "July 1, 2026 — June 30, 2027". Its Commission Orders run from "Jul 1, 2026" to "Jun 30, 2027" (cottontail, predators, other birds and mammals) and include calendar-2026 nonpermit seasons.
  - [WF] covers Oct. 23, 2026 – Feb. 7, 2027.
  - [DV] covers Sept. 1, 2026 – Aug. 31, 2027 (the Eurasian collared-dove season).
- **VERIFIED: licences run 365 days from purchase, not a fixed year.** [HR] p. 5 (PDF 7), note 1: "All licenses are valid 365 days from the date of purchase." Statute: [ARS] § 17-101(A)(13) "'License year' means the twelve-month period between January 1 and December 31, inclusive, or a different twelve-month period as prescribed by the commission by rule." Bag limits for big game run per **calendar year** (e.g. [HR] CO 5 turkey "One (1) turkey per calendar year").
- **VERIFIED: publication schedule.** [HR] p. 4 (PDF 6):
  - "Pronghorn, elk … Available in early January"
  - "Deer, fall turkey, fall javelina, bighorn sheep, fall bison, Sandhill crane … Available in early May"
  - "Spring javelina, spring turkey, spring bison, raptor capture … Available in early September"
  - The 2026-27 booklets were uploaded on 2026-05-04 (S3 Last-Modified), matching "early May".
- **Fit to REGS_2026 (Aug. 1, 2026 – Jul. 31, 2027):**
  - The fall booklet ([HR]) and the bird booklets ([WF], [DV]) cover it.
  - Spring 2027 hunts (turkey, javelina, bear, bison) fall inside it but their booklet was not read. Their hours would still be "daylight" unless that booklet says otherwise (the 2026 edition says nothing; [SP]).
  - The 2027 elk and pronghorn booklet (early January 2027) will add 2027 hunts.
- **UNVERIFIED: Commission Order amendments mid-year.** Not checked; the Commission agendas on S3 were seen in the archive index only.

## 8. Official source list (pollable)

1. AZGFD hunting regulations landing page: https://www.azgfd.com/hunting/regulations/ (lists every booklet; **blocked to automated fetch**, poll by hand or via its archive copies).
2. Booklet PDFs (filenames change every year; the S3 path embeds the upload date):
   - https://azgfd-portal-wordpress-pantheon.s3.us-west-2.amazonaws.com/wp-content/uploads/2026/05/04081122/2026-27-Arizona-Hunting-Regulations.pdf
   - …/2026/05/04082841/2026-27-Waterfowl-and-Snipe-Regulations_web.pdf
   - …/2026/05/04082836/2026-27-Dove-and-Pigeon-Regulations.pdf
   - …/2026/05/04082322/2026-27-Trapping-Regulations.pdf
   - …/2025/12/23143704/2026-Pronghorn-and-Elk-Regulations_251223.pdf (watch for the 2027 edition, early January)
   - spring 2027 booklet (URL unknown; the 2026 one was …/2025/09/05122248/2026-Spring-Regulations_250908.pdf)
3. A.R.S. § 17-301 https://www.azleg.gov/ars/17/00301.htm ; § 17-101 …/17/00101.htm ; § 1-215 …/1/00215.htm ; § 1-242 …/1/00242.htm
4. Arizona Administrative Code Title 12, Ch. 4: https://apps.azsos.gov/public_services/Title_12/12-04.pdf (blocked; quarterly supplements)
5. AZGFD hunt guidelines and proposed seasons page (where 2027 spring proposals were posted): https://www.azgfd.com/?p=764 (blocked; not opened)
6. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
7. 50 CFR 32.22 (Arizona refuges): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.22
8. 50 CFR 20 subpart K: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20/subpart-K
9. FWS refuge hunting pages: https://www.fws.gov/refuge/havasu/visit-us/activities/hunting , https://www.fws.gov/refuge/cibola/visit-us/activities/hunting
10. GIS: FWSInterest_Simplified_Authoritative/FeatureServer/0; FWS_National_Hunt_Units_2025-2026/FeatureServer/0 (and its yearly successor); BIA_AIAN_National_LAR/FeatureServer/0

## 9. Open questions / not verified

1. **What does "daylight hours" mean?** It is undefined in § 17-101 and in the rules I could read.
   - § 1-215 defines "daytime" as sunrise to sunset.
   - The booklet says "if you can see well enough to shoot safely, you are legal" and points to a sunrise/sunset chart.
   - No Arizona document gives a 30-minute offset for non-migratory game.
   - Options: (a) sunrise to sunset; (b) 30/30 like most states; (c) civil twilight.
   - **Recommendation: (a) sunrise to sunset**, the stricter reading and the only one with statutory text behind it (§ 1-215), with a note that AZGFD's own wording may be read more loosely. Ask AZGFD in writing.
2. **Phoenix table vs local sun.** The tables are not stated to be binding, and their corrections disagree (±9 in [HR], ±6 in [WF]/[DV]). Real local differences reach ~21 minutes (derived). **Recommendation:** local sun; do not implement the table.
3. **Navajo Nation and Hopi clocks.** Is Navajo DST worth showing at all, given that state rules do not apply on tribal land? **Recommendation:** show Arizona (MST) times statewide, mark tribal land as "tribal rules apply" from the BIA layer, and add a note that the Navajo Nation keeps daylight time (after the hand download confirms it).
4. **California units of Colorado River refuges** (Havasu, Cibola): California law and Pacific time with DST. **Recommendation:** out of scope for AZ; note only.
5. **Cibola Unit 2 days and times**: is the 2023 brochure current? Only the 2026 permit form confirms Tue/Wed and Sat/Sun blocks. **Recommendation:** model as a weekday site rule only after a current brochure is read.
6. **Crane, crow, falconry of non-migratory quarry**: crane and the migratory booklets state 30 min before sunrise; crow (federally a migratory bird) has no hours line and falls to "daylight". **Recommendation:** crow sunrise to sunset under ruling 1.
7. **Spring 2027 booklet not read** (turkey, javelina, bear, bison dates and any hours text).
8. **Live Administrative Code not read.** The absence of a "daylight hours" definition rests on archive copies ([AAC] Supp. 25-2; [LRB] Feb 2026, built from Supp. 24-01). R12-4-101 was amended after them per [HR] ("R12-4-101 — Amended").
9. **Counties of the Havasu and Cibola sub-units** are not in the FWS layers (believed Mohave and La Paz).
10. **Commission Order changes after May 2026** were not checked.

**Needs hand download** (the official site refused automated fetches; nothing was bypassed):
- https://www.azgfd.com/hunting/regulations/ (Cloudflare challenge; to confirm the live booklet links and find the 2027 spring booklet)
- https://apps.azsos.gov/public_services/Title_12/12-04.pdf (Cloudflare challenge; current R12-4-101 and R12-4-802)
- https://opvp.navajo-nsn.gov/260307-daylight-savings-times/ (JavaScript bot check; Navajo Nation DST statement)
- https://www.azgfd.com/?p=764 (hunt guidelines and 2027 spring proposals)

## 10. Engine fit

I read the header comment and helpers (lines 1-90) and the KY and PA entries (lines 664-814) of `ducktyping/public/shooting-hours-states.js`, plus the `siteRules` handling near line 1093. Read-only.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'` (section 1, if ruling 1/2 go as recommended).
- Migratory rule `SR(-30)`→`SS(0)`: waterfowl, snipe, dove, pigeon, crane, falconry waterfowl.
  - Season windows: waterfowl `[D(2026,10,23), D(2027,1,31)]` plus youth `[D(2027,2,6), D(2027,2,7)]`.
  - Dove `[[D(2026,9,1), D(2026,9,15)], [D(2026,11,20), D(2027,1,3)]]`.
- "Daylight" rule for big game, lion, turkey, small game, crow and daylight predators: `SR(0)`→`SS(0)` under ruling 1 (or `SR(-30)`→`SS(30)` if ruled otherwise). One rule, with a note.
- Raccoon (and, outside the coyote units, nothing): `none: true` with a note on the Aug. 1 – Mar. 31 day-long window.
- No `adjust` entries are needed statewide: no openers, early closes or weekday rules (section 4).
- Havasu Pintail Slough and Hart Mine Marsh: `siteRules` with `own: true` text, keyed to [FWSHU] hunt-unit polygons, like KY's `ky-refuge`.
- `regs: REGS_2026`; `sources`/`watch` map onto section 8.

**Needs something new**
1. **`no-dst`.** `TZ_SHIFT` is a fixed offset from the Central clock (`MT: -60`), and the engine's Central clock follows U.S. DST. Arizona is UTC−7 all year: 60 minutes behind Central in winter and 120 in summer. A `tz: 'MST'` (no-DST) zone is needed, or a per-state flag.
2. **`tribal-land`.** About 28% of the state is tribal ([HR] p. 18), where state hours do not apply. The Navajo Nation keeps DST (UNVERIFIED), inside a no-DST state, and the Hopi Reservation inside it does not. Needs a BIA-polygon "tribal rules apply" mask, plus a site clock if Navajo times are ever shown.
3. **`zone-scoped-override`.** The coyote day-long window covers 26 Game Management Units (roads and rivers, not counties), and the raccoon window excludes Units 11M, 25M, 26M and 38M. `counties`/`exceptCounties` cannot express this. It needs GMU polygons, or note text only (as KY's coyote note does).
4. **`weekday-site-closure`.** Pintail Slough waterfowl is Wed/Sat/Sun only and Cibola Unit 2 Tue/Wed/Sat/Sun. `siteRules` support only `weekdays: true` (Mon–Fri) and `except` dates, not a day list.
5. **`site-tz-override`.** The California units of Havasu and Cibola are on Pacific time with DST. Out of scope unless California is added; note only.
6. **Site clock window**: Hart Mine Marsh entry 10 a.m. – 3 p.m. MST is a fixed-clock open *and* close on a site. Expressible as `own: true` text now; a modelled site `open: CLOCK(10)` would be new.
7. **Night-only windows** (`night-only-window`): none in Arizona. The day-long seasons add night hours; they never forbid daytime.

## 11. Verification pass (independent, 2026-12-06)

### What I opened and how

- **Agency booklets.** I sent a HEAD request for each S3 URL in the source table. Each live ETag equals the MD5 of the saved copy, so [HR], [WF], [DV], [TR], [PE] and [SP] are byte-identical to the live files (Last-Modified 2026-05-04 for the four 2026-27 booklets, 2025-12-23 for [PE], 2025-09-05 for [SP]). I read them with `pdftotext` and `-layout`. I checked page by page with a script that splits on form feeds, and I read the footers on PDF 5-109: printed page = PDF page − 2.
- **Landing page.** `www.azgfd.com/hunting/regulations/` and `apps.azsos.gov/.../12-04.pdf` both returned 403 to me as well. The Internet Archive's last 200 captures are 2026-06-17 (landing page) and 2025-08-08 (AAC). Later captures are 403.
- **S3 bucket.** The bucket allows public listing. I listed `wp-content/uploads/2026/05` through `/12` with the standard S3 list request; no access control was involved. That listing turned up a newer Laws and Rules Book (below). It shows no re-upload of any 2026-27 booklet and no spring 2027 booklet. Almost nothing is uploaded after 2026-09-10 (October and December are empty), so the department may now host new files elsewhere.
- **Statutes.** I re-fetched A.R.S. § 17-301, § 17-101, § 1-215 and § 1-242 live from azleg.gov. Each is the same size as the saved copy and the quoted text matches.
- **eCFR.** I re-fetched 49 CFR 71, 50 CFR 32.22 and 50 CFR 20 subpart K at point-in-time 2026-12-03, the latest issue date the API offered. All three are byte-identical to the saved 2026-12-01 copies. I also read 50 CFR 20.133 (crows): it sets no hours.
- **GIS layers.** I re-queried the FWS hunt-units 2025-2026 layer and the BIA LAR layer live. Both match the saved results. The FWS services folder still lists no 2026-27 hunt-unit service.
- **FWS refuge pages.** The Havasu and Cibola pages were fetched live; they now 308-redirect to `/locations/...-national-wildlife-refuge/hunting`. The quoted text is present. The Cibola page still lists the brochure as "August 24, 2023".
- **Sun times.** I recomputed sunrise and sunset with the NOAA spreadsheet algorithm (zenith 90.833°, UTC−7) for Phoenix, Teec Nos Pos, Portal, San Simon, Beaver Dam and Yuma. I also recomputed the DST dates and the weekdays.
- **Not saved.** I also read the agency's 2026-2030 Reptile and Amphibian Regulations (S3, linked from the archived landing page). That copy is in my scratchpad only.

### Disputed claims

1. **§1, "no document makes either table binding. None of [HR], [WF], [DV], [SP] or [PE] uses 'legal' or 'shall' about the tables."**
   - Source: [HR] p. 21 (PDF 23) ties "legal" to the chart: "Legal shooting time is during daylight hours (see sunrise-sunset chart on page 25) or as prescribed by the Commission".
   - Whether this makes the chart binding is a matter of reading. But the "absence of 'legal'" claim is wrong as worded, and it weakens the case in ruling 2 for ignoring the table.
2. **§1, "The only hours text is: [p. 21, crane line, DAYLIGHT/DAYLONG headings]; [SP] and [PE] contain no hours statement at all."** The 30-minute absence itself is confirmed. The list of "only" hours text is not complete:
   - [HR] p. 76 (PDF 78), "Take Wildlife During Closed Season, After Legal Hours or with Aid of Artificial Light": "Hunters cannot use lighted sight pins or other artificial light sources to extend legal shooting hours."
   - [HR] notes 117 and 120, p. 71 (PDF 73); note 137, p. 72 (PDF 74); and the CO 2 special regulation, p. 31 (PDF 33): units or zones "will close … at sundown the Wednesday immediately following".
   - [SP] note 117 (PDF 27) carries the same bear "closed at sundown the Wednesday immediately following" text, so [SP] is not free of hours statements.
3. **§2, "§ 71.7 does not mention Arizona (searched; it names New Mexico only in a railroad-changing-point clause)."**
   - eCFR 49 CFR 71 (2026-12-03): the railroad changing-point clause ("Tucumcari, New Mexico … Sixela, New Mexico … Clovis, New Mexico") is in **§ 71.6**, not § 71.7.
   - § 71.7(e), "Oklahoma-Texas-New Mexico", does name New Mexico as a boundary: "to the southeast corner of the State of New Mexico; thence westerly along the Texas-New Mexico boundary".
   - Arizona appears only in § 71.9(b). The conclusion (all of Arizona is Mountain, no county split) stands.
4. **§2, "[HR] … (p. 3 (PDF 5) '11:59 p.m. (Arizona time)')".**
   - p. 3 (PDF 5) reads "at 11:59 p.m. Arizona time." with no parentheses.
   - The quoted form is on p. 4 (PDF 6): "Deadline 11:59 p.m. (Arizona time)".
   - Citation slip only.
5. **§4, "VERIFIED (absence): no noon or fixed-clock openers, no early closes, no weekday or Sunday closures … Hours are the same on every day of every season."** Three harvest-limit rules end the season early at sundown on a Wednesday, a date not known in advance:
   - [HR] p. 31 (PDF 33), CO 2 archery-only deer nonpermit-tag special regulation, repeated as note 137, p. 72 (PDF 74): "that unit will close to archery deer hunting at sundown the Wednesday immediately following for the remainder of the archery deer hunting season."
   - Note 117, p. 71 (PDF 73), bear: "the unit(s) will be closed at sundown the Wednesday immediately following."
   - Note 120, p. 71 (PDF 73), lion: "that zone will close to take at sundown the Wednesday immediately following".
   - The search terms used ("Sunday", "Saturday", "Monday", "weekday") miss "Wednesday" and "sundown".
   - Effect on the engine: the daily window is unchanged under a sunrise–sunset reading. But a "Wednesday sundown, after the harvest limit is reached" season-end needs at least note text, and a hard stop at sundown if ruling 1 goes 30/30.
6. **§5, sandhill crane row cited to "[HR] p. 63 (PDF 65), CO 24, hunts 9001-9018, 9501-9503".**
   - The CO 24 hunt table (9001-9018, 9501-9503, Nov. 13, 2026 – Jan. 25, 2027) is on p. 64 (PDF 66).
   - p. 63 (PDF 65) holds the legal requirements and the hours line.
   - The dates are correct; the citation is off by one page.
7. **§5 derived, "the waterfowl, dove and crane seasons fall partly in DST months elsewhere (Sept. 1 – Nov. 1, 2026)".**
   - DST ends Nov. 1, 2026 (first Sunday in November, per 49 CFR 71.2(a); recomputed).
   - The first crane hunt opens Nov. 13, 2026 ([HR] p. 64), so crane does not overlap DST.
   - Waterfowl (Oct. 23 – Nov. 1), dove (Sept. 1-15), falconry dove and band-tailed pigeon do overlap.
   - The conclusion (no DST step for Arizona) stands.
8. **§6b, "Two wildlife areas shut parking and access areas 'from one hour after sunset to one hour before sunrise'."** R12-4-802, [HR] p. 106 (PDF 108), is wider than that:
   - Becker Lake: "The Becker Lake boat launch access road and parking areas along with any other posted portions of the wildlife area will be closed to all public entry".
   - Fool Hollow Lake: "The parking area adjacent to Sixteenth Avenue and other posted portions of the wildlife area will be closed to all public entry daily … except for anglers possessing a valid fishing license".
   - It is still an entry rule, not shooting hours. Minor.

Arithmetic I re-ran that held:
- Phoenix Dec. 2: 7:15 / 5:20 against table 7:15 / 5:20.
- Teec Nos Pos sunset −20.5 to −21.2 min in December; sunrise −21.7 min on June 23.
- Portal sunrise −15.6 min and San Simon −14.3 min in December.
- Beaver Dam sunrise +15.9 to +16.6 min in December.
- Yuma +8 to +12 min.
- Bird tables: all 30 rows in [WF] and in [DV] are exactly CENTRAL ± 6 minutes. CENTRAL equals the Phoenix table on Sept. 30, Nov. 25 and Dec. 30.
- DST dates: 2026-03-08 / 2026-11-01 and 2027-03-14 / 2027-11-07.
- The coyote day-long list has 26 units. Cibola Unit 2 blocks start Sat. Nov. 28, 2026, the Saturday after Thanksgiving.

### Claims I could not re-open live (not disputes)

- **[LAND] landing page.** `azgfd.com/hunting/regulations/` returned 403 (Cloudflare challenge). So I could not confirm on the live page that it still links these booklets or that it lists a spring 2027 booklet. The only evidence is the 2026-06-17 archive copy and the S3 identity checks.
- **[AAC] live.** `apps.azsos.gov` Title 12 Ch. 4 returned 403. The newest archive capture with content is 2025-08-08 (Supp. 25-2, the saved copy). A newer Supplement cannot be ruled out.
- **[CIB] brochure.** That the 2023 brochure is current remains open. The live page still links it, but the 2026 permit form describes a mail-in lottery for 2-day blocks rather than the brochure's day-of 4:30 a.m. draw.

### Omissions (hours rules in the official sources that the sheet does not carry)

1. **Wednesday-sundown harvest closures** for archery-only deer (CO 2 and note 137), bear (note 117, also in [SP]) and mountain lion zones (note 120). See 11.5.
2. **[HR] p. 76 (PDF 78):** "Hunters cannot use lighted sight pins or other artificial light sources to extend legal shooting hours", in the "After Legal Hours" paragraph citing A.R.S. 17-309(A)(10) and 17-301(A).
3. **R12-4-208 (guide license).** "Daylight hours" also appears here: "Hold wildlife at bay other than during daylight hours, unless a Commission Order authorizes the take of the species at night". It is in [AAC] and the July 2026 Laws and Rules Book, and in [HR] p. 97 (PDF 99). §1 names only R12-4-303. Like R12-4-303, it gives no definition.
4. **50 CFR 32.22(a)(1)(iv), Bill Williams River NWR:** "Hunters may enter the refuge 1/2 hour before legal sunrise and must leave the refuge no later than 1/2 hour after legal sunset." Paragraphs (a)(2)(i) and (a)(3)(i) apply it to upland and big game hunting by reference. §6 lists this refuge only for the night-hunting ban.
5. **[CIB] brochure, Island Unit:** "During the Arizona 10-day general deer hunting season, hunter access is permitted 4:30 a.m. MST to one hour after sunset." It also says Unit 2 is "closed to hunters the second weekend of December" (youth camp).
6. **[HR] note 28, p. 67 (PDF 69):** "Areas of public or private land within or surrounded by the Navajo Nation are included as part of the open area for this hunt number." So state-rule hunting does happen on non-tribal land inside the Navajo Nation. That cuts against §2's "the Navajo DST question matters only to a hunter on tribal land". Clock notes there may need care.
7. **Reptiles**, 2026-2030 Reptile and Amphibian Regulations (S3 Last-Modified 2026-04-13):
   - "Reptiles may be taken day or night."
   - R12-4-304(F): "Shall not use firearms at night".
   - Probably out of scope for the app, but it is an hours rule the sheet does not mention.
8. **[HAV] live page:** AZGFD holds "a youth hunter education hunt camp at Pintail Slough the first full weekend of January. Blind reservations will not be available for those dates." This is a date closure on a §6a site, not an hours rule.
9. **[HR] note 2, p. 65 (PDF 67):** listed refuges "are open to hunting as permitted by refuge regulations when Commission Order opens a hunt and the hunt occurs in their respective game management units". Refuges are opened by note as well as by name. The day-long raccoon and coyote rows do not carry note 2, so §6's conclusion holds.

Searches of [HR], [WF], [DV], [SP], [PE], [TR], [AAC] and both Laws and Rules Books for "noon", "Sunday", "a.m."/"p.m.", "daylight", "sunrise"/"sunset" and "legal hours"/"hunting hours" turned up nothing else beyond what the sheet already has, apart from the items above. Office, draw, check-station (R12-4-308) and event hours are not hunting hours.

### Edition check per main source

| Key | Live check | In force? |
|---|---|---|
| [HR] | Live S3 ETag = saved MD5; Last-Modified 2026-05-04; footer "2026-2027"; no re-upload in the bucket listing | Yes, as far as can be seen. The landing page is blocked. |
| [WF], [DV], [TR] | Live S3 ETag = saved MD5; Last-Modified 2026-05-04 | Yes, as far as can be seen |
| [PE] | Live S3 ETag = saved MD5; 2026 edition | Yes for the 2026 hunts. The 2027 edition is due early January 2027. |
| [SP] | Live S3 ETag = saved MD5; spring **2026** edition | **No.** It is last year's. The spring 2027 booklet should have been out since early September ([HR] p. 4) but is in neither the S3 listing nor the Internet Archive. |
| [LRB] | Saved Feb 2026 file now 404 | **No, superseded.** The July 2026 edition (`26-0723-Law-and-Rules-Book.pdf`, S3 Last-Modified 2026-07-23, 354 pp., "July 2026 Edition", still "Supplement 24-01") is saved as `AZGFD-Laws-and-Rules-Book-20260723-live.pdf`. Same "daylight" result: no definition; uses in 17-301, R12-4-208 and R12-4-303 only. |
| [AAC] | Live 403; archive Supp. 25-2 (2025-08-08) | **Unconfirmed.** |
| [ARS] | Live pages identical | Yes |
| [CFR49], [CFR32], [CFR20] | eCFR 2026-12-03 identical to the saved 2026-12-01 copies | Yes |
| [FWSHU] | 2025-2026 service still the latest listed | Yes (no successor published) |
| [HAV], [CIB] page | Live, same text | Yes. The [CIB] brochure is dated 2023. |

## 12. Live check from official files (2026-12-07)

**Result:** the current Administrative Code (Supp. 26-2) confirms every Code-based hours claim in the sheet. It has no 30-minute offset, no twilight rule and no definition of "daylight hours", and its hours text matches the archive copy [AAC] word for word apart from item numbering. The landing page confirms the 2026-27 booklets and the 2026 pronghorn/elk booklet as current. It now also lists a **2027 spring booklet**, which this check did not read. Every booklet link points to a different S3 bucket from the one the sheet read.

Files, in `shooting-hours-sources/AZ/`: `hand/aac-12-04.pdf` ("Supp. 26-2", "Rules filed between April 1, 2026 through June 30, 2026 are codified in this Chapter", 163 pp.; printed page = PDF page − 2); `hand/Regulations - Arizona Game & Fish Department.pdf` (print dated 12/7/26 of https://www.azgfd.com/hunting/regulations/; link targets read with `pdfinfo -url`); `hand/Hunt Guidelines Process - Arizona Game & Fish Department.pdf` (print dated 12/7/26 of https://www.azgfd.com/hunting/regulations/hunt-guidelines-process/). Read with `pdftotext`, plain and `-layout`. Code search terms: sunrise, sunset, daylight, shooting/legal/hunting hours, night, a.m., p.m., noon, sundown, one-half hour, 30 minutes, thirty minutes, twilight, day-long, midnight, hours.

| Source | Compared with | Result |
|---|---|---|
| Code R12-4-101, p. 5 (PDF 7) | §1 rules-absence claim (UNVERIFIED-live); §9.8 | **Confirmed.** The only time definition is "“Day-long” means the 24-hour period from one midnight to the following midnight." Daylight, daylight hours, sunrise, sunset, night and nighttime are not defined. Last amended effective June 9, 2025 (Supp. 25-2), so [AAC] already had the current text. |
| Code, whole chapter | §1 "no 30-minute offset"; §9.1 | **Confirmed.** "one-half hour", "30 minutes", "thirty minutes", "twilight", "noon", "sundown", "shooting hours", "legal hours": 0 hits. "daylight" occurs only in R12-4-208 and R12-4-303. |
| Code R12-4-303, p. 54 (PDF 56) | §1 quote | **Confirmed** verbatim: "Hold wildlife at bay other than during daylight hours, unless authorized by Commission Order." |
| Code R12-4-208, p. 44 (PDF 46) | §11 omission 3 | **Confirmed** verbatim. The section was amended effective July 1, 2026 (Supp. 26-1). The at-bay item is now numbered 5 (was 4), with the same wording. |
| Code R12-4-321(B)(3), p. 70 (PDF 72) | §6a park row | **Confirmed** verbatim: "only during the posted park or preserve hours." |
| Code R12-4-802, p. 141 (PDF 143) | §6b; §11.8 | **Confirmed.** Becker Lake: "closed to all public entry from one hour after sunset to one hour before sunrise daily". Fool Hollow Lake: "closed to all public entry daily from one hour after sunset to one hour before sunrise, except for anglers". The section was amended effective April 1, 2026 (Supp. 25-4), and these lines did not change. No other wildlife area has sun or clock hours. |
| Code R12-4-308, p. 62 (PDF 64) | §4; §11 search note | **Confirmed.** "8:00 a.m. to 8:00 p.m." is check-station hours, not shooting hours. |
| Code Supp. 26-2 vs [AAC] Supp. 25-2 | all hours text | **Same.** Both copies have 25 hits for the search terms with identical wording; only the item numbering differs. |
| Landing page | [HR], [WF], [DV], [TR] editions | **Confirmed.** It lists "2026-27 ARIZONA HUNTING REGULATIONS", "2026-27 Arizona Dove and Band-tailed Pigeon Regulations", "2026-27 Arizona Waterfowl and Snipe Regulations" and "2026-27 TRAPPING REGULATIONS", and the linked file names match the saved files. |
| Landing page | [PE] | **Confirmed current.** It lists "2026 PRONGHORN AND ELK HUNT DRAW INFORMATION" (`2026-Pronghorn-and-Elk-Regulations_251223.pdf`). No 2027 pronghorn/elk booklet is posted. |
| Landing page | [SP]; §5 spring row; §11 edition table | **Differs.** It lists "2027 SPRING TURKEY, JAVELINA, BISON, BEAR AND RAPTOR CAPTURE", linked to `…/uploads/2026/09/08084903/2027-Spring-Regulations.pdf`. Not read. |
| Landing page | §7 publication schedule | **Wording differs.** The page says "typically distributed in mid-May", "in mid January" and "in mid September", where [HR] p. 4 says "early". |
| Hunt guidelines page | §8 item 5 | **New address** (above). It has no hours content. |

- **The booklet links moved to a different bucket.** The landing page links `azgfd-live-portal-wordpress-pantheon.s3.us-west-2.amazonaws.com`, e.g. `…/wp-content/uploads/2026/05/20151617/2026-27-Arizona-Hunting-Regulations.pdf`. §8 and the source table use `azgfd-portal-wordpress-pantheon` (`…/2026/05/04081122/…`). This probably explains why the §11 bucket listing found almost nothing after 2026-09-10 and no spring 2027 booklet. The file names are the same. Whether the new-bucket files are byte-identical to the saved copies was not checked, because this pass made no web requests.
- **A spring 2027 booklet is posted** (its path is dated 2026/09/08). Its seasons and any hours text are still unread, so the §5 "NOT READ" row and §9.7 stand.
- **New: R12-4-304(F)(3), nongame mammals and birds:** "Shall not use firearms at night" (p. 58, PDF 60). The sheet does not mention it. In this Code the reptile clause with the same words is R12-4-304(H)(2); §11 omission 7 cites "(F)" for reptiles, taken from the reptile booklet.
- **New in the Code, consistent with the booklet: day-long light rules.** R12-4-304(B)(7)(k), mountain lion: "Artificial light, during seasons with day-long hours" (p. 57, PDF 59). (E)(7) allows the same for coyote "during seasons with day-long hours". (E)(6) allows artificial light for raccoon with no season condition. This matches booklet notes 125 and 127. The lion clause means a Commission Order could open a day-long lion season; the 2026-27 order does not.
- **New, event-scoped:** R12-4-311, introductory hunting events: "The person may hunt small game, fur-bearing, predator, and designated mammals during scheduled event hours, only." (p. 65, PDF 67).
- **Not hunting hours:** R12-4-125(G), in the solicitation-and-event rule: "The Department shall designate the hours of use for Department property". R12-4-517 limits Rose Canyon Lake watercraft to "9:30 a.m. to 4:30 p.m. Mountain Time Zone".
- **Hunt guidelines page:** "Proposed hunt recommendations are available for review for 2027 pronghorn, elk, population management, and 2027-2028 limited entry hunting seasons". It links `AZ-Hunt-Recommendations-Nov-19-2026.pdf`, which was not read.

**Still unread:** the 2027 spring booklet; the new-bucket copies of the 2026-27 and 2026 booklets (identity with the saved files not checked); the Nov. 19, 2026 hunt recommendations; the Navajo Nation DST notice; a current Cibola brochure; Commission Order changes after May 2026; whether any Code supplement newer than 26-2 exists (the file cannot show that).

## 13. Spring 2027 booklet read (2026-12-07, afternoon)

**Result:** the 2027 spring booklet prints no shooting hours of any kind, so spring hunts stay on "daylight hours" like everything else. Section 5's "NOT READ" row and open question 9.7 are closed.

File: `AZ/live/2027-Spring-Regulations.pdf` (32 pp., created 2026-08-14, modified 2026-08-24), from the link on the agency landing page saved in section 12.

- **Hours text: none.** The words sunrise, sunset, daylight, shooting hours, half hour, dawn, dusk and night do not appear anywhere in the booklet. The 2026 edition was the same. **VERIFIED (absence).** No noon close for spring turkey.
- The only time-of-day wording is a bear quota note (note 117): when the female harvest limit for a hunt is reported, "the unit(s) will be closed at sundown the Wednesday immediately following". That closes a season; it is not a daily hours rule.
- **Spring 2027 season envelopes** (unit hunts vary inside these; hours do not):

| Game | Dates printed | Order |
|---|---|---|
| Turkey (bearded) | Apr. 16 – May 27, 2027 overall. Most units: Apr. 23–29 and May 7–20, or Apr. 30 – May 20. Southeastern units run a week later, to May 27. Youth-only: Apr. 16–22 and May 7–20. | CO 5 |
| Javelina | Jan. 1 – Feb. 28, 2027 for the permit hunts (archery Jan. 1–21 or 1–31, HAM Feb. 5–15, general Feb. 19–25). Three nonpermit hunts are listed Jan. 1 – Dec. 31, 2027. | CO 6 |
| Bison | Jan. 8 – Feb. 2, 2027 (four 5-day hunts); Mar. 26 – June 3; June 25 – July 15, 2027 | CO 8 |
| Bear | Mar. 19 – Apr. 22, 2027; some units May 7 – Aug. 13 or Aug. 19, 2027 | CO 9 |

Not checked: the per-unit notes and open areas, which do not affect hours.

## Top-up 2026-12-08

Gap closed: punch row AZ4 (only two refuge sub-units drawn) and the Cibola Unit 2 days. All nine refuges of 50 CFR 32.22 are now drawn whole and carry ruling B12.

- Boundaries: USFWS FWSInterest_Simplified_Authoritative FeatureServer 0, ORGNAME "<name> NATIONAL WILDLIFE REFUGE", INTTYPE1 'O' (fee), 'S' (secondary) and 'R' (lease); easements ('E', private land: 22,025 acres at Leslie Canyon, small pieces at Havasu, Imperial, San Bernardino) and the Kofa and Cabeza Prieta "ADMINISTRATIVE SITE" records left out. Cut to Arizona (Havasu, Cibola, Imperial cross into California, ruling AZ5). 16 polygons. [FWSGIS]
- Hunt units: FWS_National_Hunt_Units_2025-2026 layer 0, Havasu and Cibola, State "AZ": "Huntable" is "No" for Cibola Lake Management Area, Unit 1 North, Colorado River & Levees - AZ, and Havasu's Mesquite Bay. Drawn closed to all hunting. Cibola brochure (2023): "Cibola Lake is closed to all hunting"; its map shades Unit 1 North and Cibola Lake "Closed to Hunting". [FWSHU] [CIB]
- **VERIFIED** [CFR32] (a) Bill Williams River: mourning and white-winged dove; Gambel's quail, Eurasian collared-dove (state dove seasons), cottontail ("from September through February aligning with the beginning of the State dove season and the end of the State quail season"; the earlier end, Feb. 7, is shown, S1), coyote, gray fox, kit fox; desert bighorn sheep and javelina. "Hunters may enter the refuge 1/2 hour before legal sunrise and must leave the refuge no later than 1/2 hour after legal sunset" (looser than state hours; words). No waterfowl, pigeon, turkey, raccoon.
- **VERIFIED** [CFR32] (b) Buenos Aires: goose, duck, coot, merganser, gallinule, snipe, mourning, white-winged and Eurasian collared-dove; black-tailed and antelope jackrabbit, cottontail, badger, bobcat, coati, kit and gray fox, raccoon, ringtail, coyote, four skunks; mule and white-tailed deer, javelina, mountain lion, feral hog. **No quail** listed (words, not a closure: the upland rule's rabbits are open). Night hunting prohibited 1/2 hour after sunset to 1/2 hour before sunrise. No pigeon, turkey.
- **VERIFIED** [CFR32] (c) Cabeza Prieta: mourning dove, "only during the late season dove hunt" (Nov. 20-Jan. 3, [DV]); Gambel's quail, Eurasian collared-dove, desert cottontail, antelope and black-tailed jackrabbit, coyote, bobcat, kit and gray fox; desert bighorn, mule deer, mountain lion. Visitor access permit. No waterfowl, pigeon, turkey, raccoon.
- **VERIFIED** [CFR32] (d) Cibola: as before; now drawn refuge-wide. (d)(1)(ii) "Hunters may only hunt during designated days and times."
- **VERIFIED** [CIB] 2026-27 permit (FWS Form 3-2439, "Valid for Season: Waterfowl Season 2026-2027"): "Day Hunting Authorized – Tues/Wed, Sat/Sun only"; "November 28th 2026 – January 31st 2027 … No reservations will be available during the Youth Waterfowl Camp (December 12-13, 2026)." Drawn on the FWSHU "Unit 2" outline: waterfowl Tue/Wed/Sat/Sun, Nov. 28-Jan. 31, Dec. 12-13 closed; before Nov. 28 statewide hours.
- [CIB] 2023 brochure, Unit 2 (currency **UNVERIFIED**; ruling AZ4): "Unit 2 is only open for dove hunting during the State early dove season"; quail "from the season opening until October 31 and again after the last day of the waterfowl season"; rabbit "Sept. 1 – Oct. 31 and Feb. 1 to end of quail season"; "Unit 2 is closed to deer hunting during the waterfowl season". Words on the Unit 2 line only.
- **VERIFIED** [CFR32] (e) Havasu: as before; now drawn refuge-wide; small game and predators Sept. 1-Mar. 15 (shown closed outside). [HAV]: "Hunting is prohibited in Topock Gorge from Blankenship Bend north to Interstate 40, including those refuge lands within a quarter mile of the waters of the Colorado River"; "Entry into the Topock Marsh closed area is prohibited from October 1 through the last day of the state waterfowl season" (words: the FWSHU layer has a "Topock Gorge - AZ" unit marked "Special Regulations Apply", but no unit named for the Blankenship Bend-to-I-40 stretch or the Topock Marsh closed area).
- **VERIFIED** [CFR32] (f) Imperial: mourning and white-winged dove, duck, coot, gallinule, goose, snipe; Gambel's quail, cottontail (Sept. 1 to the close of the state quail season), coyote and gray fox ("only during the State quail season", Oct. 16-Feb. 7); mule deer, desert bighorn. Martinez and Ferguson Lake posted parts closed to entry Oct. 1-end of February (words).
- **VERIFIED** [CFR32] (g) Kofa: "(1) [Reserved]" (no migratory birds); Gambel's quail, cottontail, coyote, gray fox; coyote, fox and cottontail "during the State quail season only"; mule deer, desert bighorn.
- **VERIFIED** [CFR32] (h) Leslie Canyon: mourning, white-winged, Eurasian collared-dove; Gambel's and scaled quail in state seasons; other upland game, raccoon and black bear only "when a species season dates overlap with a general or archery State deer or javelina hunt season, except for youth-only seasons" (dates go by unit hunt: words); mule and white-tailed deer, javelina, black bear. No waterfowl, pigeon, turkey.
- **VERIFIED** [CFR32] (i) San Bernardino: mourning and white-winged dove; Gambel's, scaled and Mearns' quail, cottontail (Sept. 1 to the last day of the state quail season); shotgun only; "(3)-(4) [Reserved]": no big game, no predators.
- State quail season used for the refuge windows: Gambel's, scaled and California quail Oct. 16-Feb. 7 ([HR] season table, as in the upland note).

## Top-up 2026-12-08 (zone job: game management units, ruling B16)

Gap closed: turkey seasons and youth days that go by game management unit were words only. They are now placed by unit.

- Layer: AZGFD Boundaries_GameMgmtUnits FeatureServer 1 (https://maps.azgfd.com/host/rest/services/SDR_GFAW-GIS-SQL1p/Boundaries_GameMgmtUnits/FeatureServer/1), field GMUNAME: 80 features, 76 named units, one feature each, no overlaps; with the 4 unnamed features they cover the Census Arizona outline to within 0.03% of its area. [zone-layers.md]
- Unnamed features (4): the layer names none of them. Each touches only units whose R12-4-108 text runs along a reservation boundary: Navajo, Hualapai and Havasupai (touches 2A, 2B, 4A, 4B, 7, 9, 10, 12A, 12B, 13A, 13B, 15A, 18A); White Mountain Apache and San Carlos (1, 3B, 3C, 23, 24A, 27, 28, 31); Tohono O'odham (26M, 36C, 37A, 38M, 40A, 40B); San Xavier (36A, 38M). Not drawn as units. [HR] R12-4-108 pp. 87-90.
- Layer checked against R12-4-108 ([HR] from p. 87): Unit 1 ("north along the state line to U.S. Hwy 60") and Unit 27 ("south along the New Mexico state line to AZ Hwy 78") lie on the Census New Mexico line, most vertices within 50 m; Unit 12B ("westerly along the state line to Kanab Creek") on the Utah line within about 150 m; Snowflake, where 3A ends and 3B and 3C begin, is within 1.5 km of all three (Gazetteer point); St. Johns, where 2A and 2C begin and 2B runs, within 0.9 km of all three; Springerville, where 2B begins on U.S. 60 (Unit 1's north line), within 1.1 km of 1, 2B and 2C; Show Low ("U.S. Hwy 60 (AZ Hwy 77) to Showlow"), on the 3B/3C line within 1.3 km.
- **VERIFIED** [HR] CO 5 p. 35, ARCHERY-ONLY NONPERMIT-TAG REQUIRED TURKEY: "Aug 21 - Sep 10, 2026 ... 1, 3B, 3C, 4A, 4B, 5A, 5B, 6A, 6B (except Camp Navajo), 7, 8, 10, 11M, 12A, 23, and 27".
- **VERIFIED** [HR] CO 5 p. 35, YOUTH-ONLY NONPERMIT-TAG REQUIRED (LIMITED WEAPON-SHOTGUN SHOOTING SHOT) TURKEY: "Oct 2 - Oct 8, 2026 ... 1, 4A, 4B, 6A, and 27"; "Oct 2 - Oct 12, 2026 (3) 12A".
- **VERIFIED** [HR] CO 5 p. 34: shotgun hunts 4501-4512, all "Oct 2 - Oct 8, 2026", in 1, 3C, 4A and 4B, 5A, 5B South, 6A, 6B (except Camp Navajo), 7, 8 and 10, 12A, 23, 27 (hunt permit-tag by draw: words). Camp Navajo archery permit-tag Aug 28-Sep 10 (words).
- **VERIFIED** [SP] (AZ/live/2027-Spring-Regulations.pdf) CO 5 p. 10, YOUTH-ONLY NONPERMIT-TAG REQUIRED SPRING TURKEY: "Apr 16 - Apr 22, 2027 and May 7 - May 20, 2027 ... 1, 4A, 4B, 5A, 5B, 6A, 6B, 8, 10, 12A, 23 and 27".
- **VERIFIED** [SP] CO 5 p. 10, ARCHERY-ONLY NONPERMIT-TAG REQUIRED SPRING TURKEY: "May 7 - May 20, 2027 ... 1, 4A, 4B, 6A, 12A, and 27"; "Apr 16 - May 20, 2027 ... 11M".
- **VERIFIED** [SP] CO 5 pp. 8-10: spring shotgun hunts 4001-4065 and archery hunts 4066-4068 by hunt number, Apr. 16-May 27, 2027 (permit-tag by draw: words).
- **VERIFIED** [HR] p. 34: youth-only hunts are for "persons ... up to their 18th birthday"; "No one under age 10 may hunt big game in Arizona."
- Not placed by unit (the rule groups them with game open all year or statewide): tree squirrel (Unit 31 all year, Unit 33 Sept. 1-May 31) and crow (listed units) share the small game rule with cottontail, open all year; big game hunts go by hunt number; the coyote night units are night hunting (words, S2).

## Top-up 2026-12-08 (owner ruling: Cibola Unit 2 limits as closures)

- No newer Cibola brochure on disk (no AZ/dl-20261208 folder on Dec. 8). Source: FWS-Cibola-hunt-brochure-2024-08.pdf, dated on its face "August 2023".
- Brochure p. 2: "Unit 2 is only open for dove hunting during the early dove season. It is closed during the second season." Shown: dove open on Unit 2 Sept. 1-15 only, closed every other day.
- Brochure p. 2: "Quail hunting in Unit 2 is permitted from the season opening until October 31 and again after the last day of the waterfowl season until the close of quail season." and "Rabbit hunting in Unit 2 is permitted Sept. 1 - Oct. 31 and Feb. 1 to end of quail season." Shown: small game closed on Unit 2 Nov. 1-Jan. 31 (state waterfowl Oct. 23-Jan. 31). Whether quail also waits out the Feb. 6-7 youth waterfowl days is words.
- Brochure p. 2: "Unit 2 is closed to deer hunting during the waterfowl season." Shown: deer closed on Unit 2 Oct. 23-Jan. 31 and Feb. 6-7 (youth waterfowl days counted, the stricter reading).
- Boundary: the existing Unit 2 outline from the FWS National Hunt Units 2025-2026 layer (no new request).

## Documents read 2026-12-09

From the facts file `AZ/facts/docs-20261208.jsonl` (documents in `AZ/dl-20261208/`); every fact that changed the app was confirmed on its page. [PS] = Havasu NWR "Pintail Slough Hunting Regulations", dated "July 2026" (havasu-hunt_pintail-slough-2026-2027_web.pdf). [HAVB] = Havasu NWR hunting regulations brochure, dated "December 2024" (havasu-hunt-2025-2026_final.pdf; the newest general tearsheet found). [CIB] = Cibola NWR hunting regulations brochure, "August 2023" (byte-identical to FWS-Cibola-hunt-brochure-2024-08.pdf). [HAV] = the refuge's hunting page saved 2026-12-06. Boundaries: FWS National Hunt Units 2025-2026, cached (no new request).

- **VERIFIED** [HAV]: "Hunting is prohibited in Topock Gorge from Blankenship Bend north to Interstate 40, including those refuge lands within a quarter mile of the waters of the Colorado River." [HAVB] p. 3: Topock Gorge is in no "Open Units" list; p. 4 map shades "Topock Gorge & Mesquite Bay" alike, from I-40 to Blankenship Bend. Drawn: the hunt unit "Topock Gorge - AZ" (34.59-34.72 N), closed to all game every day.
- **VERIFIED** [HAV]: "Entry into the Topock Marsh closed area is prohibited from October 1 through the last day of the state waterfowl season (including the youth-only hunt)." [HAVB] p. 1: "access to this management unit is restricted from October 1st to January 31st"; p. 3: "* Topock Marsh West is closed to all entry during the state of Arizona waterfowl season"; p. 4 legend "Topock Marsh West (Closed During Waterfowl Season)". Drawn: hunt unit "Topock Marsh West", all game closed Oct. 1, 2026-Feb. 7, 2027 (the page's end, through the youth days; the brochure's Jan. 31 is the shorter, S1).
- **VERIFIED** [HAVB] p. 3: waterfowl (duck, geese, coot, gallinule, snipe) "Open Units: Pintail Slough, Topock Marsh East, and Lake Havasu units". Drawn: waterfowl closed every day on Topock Marsh West and "Havasu Wilderness - AZ".
- **VERIFIED** [HAVB] p. 3: desert bighorn sheep "Open Units: Topock Marsh East and Havasu Wilderness units". Drawn: big game closed every day on Topock Marsh West and "Lake Havasu - AZ" (Pintail Slough already).
- **VERIFIED** [HAVB] p. 1: "Hunters may access the refuge from sunrise to sunset. Waterfowl hunters may access the refuge one half-hour before sunrise." Drawn: on the whole refuge, dove opens at sunrise (the only game whose state hours start earlier, other than waterfowl). Pintail Slough included (stricter; [PS] lets quota hunters into blinds a half hour before sunrise).
- **VERIFIED** [HAVB] p. 3: "Eurasian Collared Dove, African Collared Dove | Havasu Game Season (Sept. 1-March 15)"; also 50 CFR 32.22(e)(2)(iii). Drawn: dove joins the refuge's Sept. 1-Mar. 15 small game window (collared-dove was open all year there before).
- [HAVB] p. 2: "Hunting within ¼ mile of any structure and within 50 yards of any public use trail" prohibited. Words on the refuge line (no layer).
- **VERIFIED** [PS] p. 2: "Havasu NWR in partnership with Arizona Game & Fish Dept. will be conducting a youth hunter education hunt/camp the first full weekend of January. Blind reservations will not be available for those dates."; "All hunt locations are reserved the first weekend of January for Youth Hunt." Jan. 1, 2027 is a Friday, so the weekend is **Jan. 2-3, 2027 (calculated, B14)**. Cross-check: [PS] "42 days at 12 blind locations will be available at Pintail Slough this waterfowl season"; the Wednesdays, Saturdays and Sundays of Oct. 23-Jan. 31 number 44, less Jan. 2-3 = 42. Shown as a told day (youth) on the Pintail Slough waterfowl and quota lines, with words saying the date was calculated.
- **VERIFIED** [PS] p. 3: "Areas with one line crossed through them are closed to all hunting"; "Areas with cross hatches are closed to all entry, including hunting, from beginning of the state waterfowl season to the end of the Junior's only waterfowl hunt" (map p. 4; no official layer of these areas: words, B6). Prohibited: "Use of rifle", "Falconry". Words on the Pintail Slough line.
- [PS] p. 1: "Dove: Is permitted on all open refuge areas and any designated dove fields in Pintail Slough in accordance with state regulations." Agrees with 50 CFR 32.22(e)(1)(v)(F); [HAV] still says "the hunting of dove is permitted only by quota hunt permit during the state waterfowl hunt season". Not changed: the stricter reading stays (punch AZ2).
- [PS] p. 2: hunt blinds "on Wednesdays, Saturdays, and Sundays only, from a half hour before sunrise to 2:00pm MST"; "All hunters and equipment must be out of Pintail Slough by 3:00PM MST". As already drawn.
- **VERIFIED** [CIB] p. 2: "Island Unit is closed to dove hunting during the Youth Waterfowl Camp"; [CIB] permit 2026-27: "Youth Waterfowl Camp (December 12-13, 2026)". Drawn: hunt unit "Island Unit", dove closed Dec. 12-13, 2026.
- **VERIFIED** [CIB] p. 2: "Eurasian collared dove may only be hunted on the refuge during the state dove season." (50 CFR 32.22(d) sets no dates: the stricter, S1.) Drawn: dove closed on Cibola outside Sept. 1-15 and Nov. 20-Jan. 3.
- **VERIFIED** [CIB] p. 2: "Mule Deer - Methods of take for Unit 1 South, Unit 2, and Hart Mine Marsh are bow and arrow and crossbow only." Drawn as words (a weapon limit) on the union of the three hunt units.
- [CIB] p. 3: "Hunting is prohibited within 200 yards of any public use facility." Words on the refuge line.
- [CIB] p. 1: access "4:30 a.m. MST to one hour after sunset daily"; Island Unit in the 10-day general deer hunt "4:30 a.m. MST to one hour after sunset". Looser than state hours on every day (30 minutes before sunrise is after 4:30 a.m. MST all year at Cibola): no change. "Unit 2 is closed to hunters the second weekend of December": Dec. 12-13, 2026, already closed to all game there. "Unit 2 Youth Waterfowl Hunt (second weekend in February)": 2023 brochure; Feb. 13-14, 2027 would fall outside the state's Feb. 6-7 youth days, so not a 2026-27 fact.
- **VERIFIED** 50 CFR 32.22 (saved 2026-12-01): (a)(2)(iv) Bill Williams River "Eurasian collared-dove during the State mourning and white-winged dove season"; (f)(1) Imperial "mourning and white-winged dove" only; (h)(1)(v) Leslie Canyon "Eurasian collared-dove hunting only during mourning and white-winged dove seasons"; (i)(1) San Bernardino "mourning and white-winged dove" only. Drawn: dove closed on those four refuges outside Sept. 1-15 and Nov. 20-Jan. 3 (collared-dove, open all year statewide, was showing the dove pick open there all year).

## Owner decisions applied 2026-12-09

Checker pass on the "Documents read 2026-12-09" section, decided by S1, B12, B14 and X41 (no owner question). Each fact below was re-read on its page before the data changed. The sheet has no "FOR A PERSON TO DECIDE" text that these settle.

- **Pintail Slough youth weekend, Jan. 2-3, 2027: now CLOSED, not told.** [PS] p. 2: "All hunt locations are reserved the first weekend of January for Youth Hunt" and "Blind reservations will not be available for those dates". The 42 blind days the refuge counts are the 44 Wednesdays, Saturdays and Sundays of Oct. 23-Jan. 31 less these two. Both site rules (`az-pintail` for waterfowl, `az-pintail-quota` for dove, small game and predators) carry an `adjust` closed entry for Jan. 2-3; the words keep "worked out from the refuge's words; not a published date" (B14). Dove therefore also shows closed Jan. 3 (the last day of the late dove season at the slough).
- **Gambel's quail at Pintail Slough: closed (S1).** [PS] p. 1: Gambel's quail "Permitted daily in all Small Game Hunt Areas during waterfowl season except in the Pintail Slough Permit Area", and the incidental list (Eurasian and African collared-dove, cottontail, black-tailed jackrabbit, bobcat, coyote, gray and kit fox, feral swine) omits quail. 50 CFR 32.22(e)(2)(iv) lists quail; the tearsheet is the stricter and wins. Quail has its own season apart from the other small game (Oct. 16-Feb. 7; Mearns' Dec. 4-Feb. 7, against cottontail all year, chukar Sept. 1-Feb. 7, grouse, squirrel), so the pick was split (X41): new rule `quail` (kind upland, sunrise to sunset, no season claimed), and `upland` keeps cottontail, jackrabbit, chukar, grouse, pheasant and squirrel. Every site rule that named `upland` now also names `quail`, except Buenos Aires: 50 CFR 32.22(b) opens no quail, so quail is closed there on the refuge's closure line (was words only). Pintail Slough's `az-pintail-biggame` line now closes `deer`, `quail` and `crow`; the quota line says cottontail and jackrabbit may be taken incidentally at the blind.
- **Havasu words fixed.** Brochure [HAVB] p. 3: waterfowl on Pintail Slough, Topock Marsh East and Lake Havasu; dove on Pintail Slough, Topock Marsh East, Topock Marsh West, Havasu Wilderness and Lake Havasu; desert bighorn on Topock Marsh East and Havasu Wilderness. The "units only" clause had run across all three; it now attaches to each list.
- **Crow split (X41).** Commission Order 14, [HR] p. 56 (PDF p. 58): crow Sept. 1-Dec. 31, 2026 in Units 1, 2C, 3A, 3B, 3C, 4A, 4B, 5A, 5B, 6A, 6B, 7, 8, 9, 10, 11M, 17A, 17B, 18A, 18B, 19B and 27, "excluding National Wildlife Refuges". The falconry-only table lists the same units. Notes 3, 10, 29, 30 and 32 (pp. 65-74) carry no unit exclusion (they are monument, natural-area and ranch-access notes). New rule `crow` (kind crow, sunrise to sunset under AZ1), `seasonBy` on the `az_gmu` zones of those 22 units, and an `adjust` closed entry on the other 54 units ("no crow season"). No unit read (the reservations): no season claimed, not closed. Crow is closed on every refuge line (az-bwr, buenos, cabeza, cibola, havasu, imperial, kofa, leslie, sanbern closed lines; az-nwr-shut, az-havasu-gorge, az-havasu-tmw; Pintail's closure). The `az_gmu` layer's own `rules` list still reads turkey only (scripts/shooting-hours-land/AZ.py); the hours and the season claim read the unit regardless, but the map overlay of units is drawn for turkey only until that list also names crow.
- **Cibola Unit 2 and weapon words (no data change).** [CIB] p. 2: access "from the time of the drawing to one-hour after sunset on Tuesdays, Wednesday, Saturdays, and Sundays starting the first Saturday after Thanksgiving until the end of goose season" for holders of an approved blind; the brochure names a Unit 2 youth hunt "second weekend in February", so the state's Feb. 6-7 youth days are not confirmed for Unit 2 (stated in the Unit 2 words). Weapons: 50 CFR 32.22(d)(1)(i) Cibola migratory birds "only shotgun and archery"; [CIB] p. 2 shotguns holding no more than three shells for waterfowl and snipe (Unit 2, Hart Mine Marsh, Island Unit) and dove (those and Unit 1 South); 50 CFR 32.22(e)(1)(ii) Havasu "only shotguns, crossbows, and archery equipment" (the brochure lists shotgun and archery; the CFR's wider list is stated, with the brochure's narrower one). All on the refuge lines.
- Check that nothing got looser: a sweep of 2,200 spots (state grid, every drawn site, every unit point) by every day of the regulation year, old small game pick against the new `upland`, `quail` and `crow`, and the other seven statewide rules every third day: no place and day shows open that showed closed before.

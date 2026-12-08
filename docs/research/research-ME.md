# Maine: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Each point is tagged **VERIFIED** or **UNVERIFIED**. VERIFIED means I opened the cited official source myself in this session, and the URL, the section and a short verbatim quote are given. My own arithmetic (date formulas, sun calculations) is marked "derived" and is never VERIFIED on its own.

**Access problem, read first.** Every `www.maine.gov` URL refuses automated fetches. On 2026-12-06 each request got `HTTP/2 403` from CloudFront with the body "Request blocked." That covers MDIFW (`/ifw/...`) and the Secretary of State rules site (`/sos/...`). I did not try to get around it. Every MDIFW page or PDF below is an **Internet Archive copy**. Claims that rest only on an archive copy are tagged **UNVERIFIED-live**, with the capture date. The statutes (legislature.maine.gov), the eCFR and the MDIFW ArcGIS Online layer were all reachable and opened live. The live URLs that need a hand download are listed in section 9.

## Sources and how they were read

All files are saved under `shooting-hours-sources/ME/`. PDFs were read with `pdftotext -layout`, and `.docx` and `.html` files were reduced to plain text.

**Opened live in this session**
- **[T12-901]** `mrs12-ch901.pdf` -> https://legislature.maine.gov/statutes/12/title12ch901.pdf . This is 12 M.R.S. ch. 901 (Definitions), 12 pp. The disclaimer reads: "reflects changes made through the Second Regular Session of the 132nd Maine Legislature and is current through October 1, 2026". I re-downloaded it this session and it is byte-identical to the earlier run's file.
- **[T12-915]** `mrs12-ch915.pdf` -> https://legislature.maine.gov/statutes/12/title12ch915.pdf . This is ch. 915 (Hunting: seasons, requirements and restrictions), 84 pp. It carries the same "current through October 1, 2026" line, and its page footers read "Generated 10.05.2026". Re-downloaded and byte-identical.
- **[T12-913]** `mrs12-ch913.pdf` -> https://legislature.maine.gov/statutes/12/title12ch913.pdf (ch. 913, licenses), fetched this session.
- **[T12-925]** `mrs12-ch925.pdf` -> https://legislature.maine.gov/statutes/12/title12ch925.pdf . Re-downloaded and identical. It was searched only (for "sunrise", "sunset" and "night").
- **[T1-151]** `mrs1-151.html` -> https://legislature.maine.gov/statutes/1/title1sec151.html (1 M.R.S. §151, Standard time). Re-fetched and identical. The page says "Data for this page extracted on 10/05/2026".
- **[T30-6207]** `mrs30-6207.html` -> https://legislature.maine.gov/statutes/30/title30sec6207.html
- **[CFR49]** `ecfr49-71.xml` -> eCFR API, `https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71`
- **[CFR50-20]** `ecfr50-20.xml` -> same API, title 50, part 20, at 2026-12-01.
- **[CFR50-32]** `ecfr50-32.38.xml` -> same API, 50 CFR 32.38 (Maine refuges). The text in force on 2026-12-01 was last amended at "90 FR 41917, Aug. 28, 2025".
- **[GIS-WMA]** MDIFW Wildlife Management Areas layer, queried live: https://services1.arcgis.com/RbMX0mRVOFNTdLzd/arcgis/rest/services/MaineDIFW_WildlifeManagementAreas/FeatureServer/0 . The copyright text is "Maine Department of Inland Fisheries and Wildlife, Department of Agriculture, Conservation and Forestry". No file was saved because these were REST queries.
- Earlier-run downloads `mrs12-10951/10952/11155/11157/11159/11160/11205/11206.html` are single-section copies of the same statute. I cite the chapter PDFs instead.

**Archive copies only (not the live file)**
- **[A-SEAS]** `archive-26-MDIFW-6-Hunting-Season-2026-27.pdf` is the archive copy of 2026-07-15 (`web.archive.org/web/20260715075951id_/`) of https://www.maine.gov/ifw/docs/26-MDIFW-6-Hunting-Season-2026-27.pdf . It has 2 pp., was created 2026-07-09 and modified 2026-07-14, and is headed "2026-27 MAINE HUNTING SEASONS". The footer reads "2026-27 STATE OF MAINE SUMMARY OF LAWS & RULES HUNTING". I re-downloaded it; it is identical to the earlier run's file. A later capture (2026-11-14) is a 403.
- **[A-MIG]** `archive-migratory-gamebirds-20260812.html` is the archive copy of 2026-08-12 of https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/migratory-gamebirds.html . It contains a "2026-2027 Migratory Game Birds Seasons & Bag Limits" table.
- **[A-DATES]** `archive-season-dates-bag-limits-20260929.html` is the archive copy of 2026-09-29 of …/laws-rules/season-dates-bag-limits.html .
- **[A-HOURS]** `archive-legal-hunting-hours-20260810.html` is the archive copy of 2026-08-10 of …/laws-rules/legal-hunting-hours.html .
- **[A-GEN]** `archive-general-laws-20260722.html` (archive copy of 2026-07-22 of …/general-laws.html). **[A-TURK]** `archive-wild-turkey-20260716.html` (2026-07-16). **[A-OTHER]** `archive-other-species-20260509.html` (2026-05-09). **[A-IDX]** `archive-laws-rules-index-20260813.html` (2026-08-13 copy of …/laws-rules/index.html, which lists the 2026-27 PDFs).
- **[A-TBL25]** `archive-Legal-Shooting-Hours-20260214.pdf` is the archive copy of 2026-02-14 of https://www.maine.gov/IFW/docs/Legal%20Shooting%20Hours.pdf . It is titled "2025-26 LEGAL HUNTING HOURS" and was created 2025-07-16. **This is the 2025-26 edition, not 2026-27.**
- **[A-MTBL25]** `archive-migratory-shooting-hours-20260609.pdf` is the archive copy of 2026-06-09 of https://www1.maine.gov/ifw/docs/migratory%20shooting%20hours.pdf , titled "2025-26 MIGRATORY BIRD HUNTER'S LEGAL HUNTING HOURS". **2025-26 edition.**
- **[A-CH16]** `archive-137c016-20250302.docx` is the archive copy of 2025-03-02 of https://www.maine.gov/sos/cec/rules/09/137/137c016.docx (09-137 C.M.R. ch. 16, Hunting). Its amendment history ends at "September 4, 2024". **It predates 2026-27 and is not confirmed to be the text in force.**
- **[A-CH5]** `archive-137c005-20250204.docx` is the archive copy of 2025-02-04 of …/137c005.docx (09-137 C.M.R. ch. 5, State Owned WMAs). Its last amendment is "May 21, 2023". **Not confirmed to be the text in force.**

**Hierarchy.** The statute governs. The commissioner sets seasons and some hours by rule (09-137 C.M.R. ch. 16). MDIFW's pages and lawbook are summaries. I could open neither the 2026-27 lawbook nor the current rules (section 9).

---

## 1. How Maine turns the sun into legal time

**Short answer: by statute, "sunrise" and "sunset" mean Bangor's sunrise and sunset, as computed by the US Naval Observatory and converted to the clock in force that day. Those times apply statewide with no longitude or latitude correction. Every hunter in Maine therefore has the same legal clock times on a given day. Recommended model: Bangor's sun statewide, with high confidence for every game class except migratory birds, where federal law's undefined "sunrise" creates a conflict that needs a ruling (open question 1).**

- **VERIFIED: the statutory definition.** [T12-901] 12 M.R.S. §10001(60): "'Sunrise' means the time computed and established for sunrise for Bangor, Maine, by the Nautical Almanac Office of the United States Naval Observatory, converted to the legal standard of time in force in this State on that day." §10001(61) gives the same wording for "Sunset". Chapter 901 defines terms "As used in this Part" (Part 13, Inland Fisheries and Wildlife), so the definition reaches every hours rule in Title 12 Part 13.
- **VERIFIED: the general hours are set by the night-hunting ban.** [T12-915] §11206(1)(A): "Except as otherwise provided in this Part, a person may not: A. Hunt wild birds or wild animals from 30 minutes after sunset to 30 minutes before sunrise of the following day". The legal day is therefore 30 minutes before Bangor sunrise to 30 minutes after Bangor sunset. §11207 "Twilight hunting" is "(REPEALED)".
- **UNVERIFIED-live (archive copy of 2025-03-02, edition not confirmed in force): the rule restates it.** [A-CH16] §16.03: "In accordance with 12 M.R.S. §11206 legal hunting times for all wild birds and wild animals are from ½ hour before sunrise to ½ hour after sunset." It lists three exceptions: migratory game birds ("½ hour before sunrise to sunset"), coyote (§12001) and raccoon (§11901).
- **UNVERIFIED-live: MDIFW prints a ready-made statewide table.** [A-HOURS] (copy of 2026-08-10): "Legal hunting hours are based on sunrise/sunset in Bangor, Maine (Eastern Standard Time)." The page still linked the **2025-2026** table at that date. [A-TBL25] is headed "This time chart is NOT the sunrise and sunset time table and has already been adjusted to display the actual legal hunting hours". Its footnote reads "*Legal hunting hours are based on sunrise/sunset in Bangor, Maine (Eastern Standard Time) and are to be used statewide. Exceptions: Raccoon, Coyote, and Migratory Bird hunting (see separate legal hunting hours for these species)."
  - The table has one open-close pair per day and **no entries on Sundays**. For example, Sept. 7, 14, 21 and 28 are blank in the 2025 September column.
  - The 2026-27 table exists by filename: [A-IDX] links "2026-2027 Legal Hunting Hours (PDF)" at `/ifw/docs/26-MDIFW-30-Legal-Shooting-Hours-2026-27.pdf`. The Internet Archive holds only a 403 capture of it. **I have not seen the 2026-27 table.**
- **Guide vs. law.** The table is derived from the statutory definition, so the two should agree. One wrinkle: the footnote's "(Eastern Standard Time)" contradicts the statute's "legal standard of time in force in this State on that day". The 2025-26 table itself prints daylight-time values through Nov. 1, 2025, with Sept. 1 opening at 5:28 (derived: Bangor sunrise ≈ 5:56 EDT). So the label is loose wording and the numbers follow the statute. Where a printed table and the statute differ by a minute, the statute binds, and the stricter reading should be shown (standing ruling). **DISPUTED: see 11.1**
- **Derived, UNVERIFIED: the table matches a computed Bangor sun.**
  - Method: my NOAA-approximation script, Bangor at 44.80°N, 68.77°W, −0.833° altitude, compared against five dates of [A-TBL25].
  - Results (calc vs table): Sept. 1, 2025, 5:26-7:44 vs 5:28-7:41; Nov. 3, 5:45-4:52 vs 5:46-4:50; Dec. 22, 6:40-4:27 vs 6:40-4:28; Mar. 9, 2026, 6:31-7:02 vs 6:28-7:03; June 1, 4:23-8:43 vs 4:22-8:44.
  - Agreement is within 3 minutes. USNO's exact Bangor coordinate is not stated anywhere I read (open question 2). **DISPUTED: see 11.2**
- **Derived, UNVERIFIED: how far Bangor's sun is from local sun** (same script; local minus Bangor, in minutes; a positive number means the local event is later).

| Place | Sept. 1 rise / set | Dec. 21 rise / set | June 5 rise / set |
|---|---|---|---|
| Kittery (SW) | +10.0 / +5.7 | +1.8 / +13.9 | +14.0 / +1.7 |
| Coburn Gore (W border) | +8.5 / +10.0 | +11.5 / +7.1 | +7.0 / +11.5 |
| Eastport (E) | −7.3 / −7.0 | −6.7 / −7.5 | −7.5 / −6.7 |
| Fort Kent (N) | −4.1 / +2.6 | +8.8 / −10.2 | −10.4 / +9.0 |
| Madawaska (NE) | −5.3 / +1.6 | +8.2 / −11.7 | −11.9 / +8.4 |

The statewide Bangor clock differs from local sun by up to about 12 minutes at the corners (about 14 at Kittery near the solstices). Under the statute this does not matter, because Bangor is the law. It matters only for migratory birds (open question 1).

## 2. Time zones

- **VERIFIED: all of Maine is Eastern.** [CFR49] §71.3: the Atlantic zone "does not include any part of the State of Maine." §71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30′ W. longitude and east of the boundary line described in § 71.5, and includes all of the State of Maine". No county is on a minority clock, there is no split county, and no Maine place keeps another zone in law (absence: "Maine" appears in part 71 only in §71.3 and §71.4, searched).
- **VERIFIED: Maine observes daylight saving time under federal law, with a dormant year-round-DST clause.** [T1-151] §151(1): "The standard time for the State is the time as determined by 15 United States Code, Sections 260 to 267 except that the standard time year-round for the State is the time commonly known as eastern daylight time … if federal law or regulation permits the year-round observation of daylight time." Under §151(2) the Secretary of State issues a public notice when that condition is met. No such notice was checkable (SOS site blocked); federal law did not permit year-round DST as of this writing (UNVERIFIED, general knowledge). DST dates (derived) are: ends Sunday Nov. 1, 2026; begins Sunday Mar. 14, 2027.
- **VERIFIED: the hours definition names its clock.** §10001(60)-(61) converts Bangor's times "to the legal standard of time in force in this State on that day", so EDT in daylight time and EST otherwise.
- **UNVERIFIED-live: MDIFW's night-hunting cut-offs are clock times.** [A-HOURS]: night coyote and raccoon hunting "shall cease at midnight each Saturday and resume at 12:01 AM on Monday". There is a single clock, so no ambiguity.

## 3. Per-game shooting hours (statewide)

"SR"/"SS" are Bangor sunrise and sunset per §10001(60)-(61). **No hunting of any kind on Sunday** (section 4).

| Game | Open | Close | Status / source |
|---|---|---|---|
| All wild birds and animals unless excepted (deer, moose, bear, turkey spring and fall, upland, small game, furbearers in the day, crow) | SR − 30 | SS + 30 | **VERIFIED** [T12-915] §11206(1)(A) (quoted in section 1). **UNVERIFIED-live** [A-CH16] §16.03. |
| Ducks, mergansers, coots, geese incl. snow geese, brant, sea ducks, woodcock, snipe, rails, gallinules (all zones, youth days, early Canada goose) | SR − 30 | **SS** | **UNVERIFIED-live** [A-MIG]: "Hunting hours on migratory game birds are from 1/2 hour before sunrise to sunset daily." [A-CH16] §16.03 says the same. Federal: **VERIFIED** [CFR50-20] §20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily"; §20.23 "No person may take migratory game birds except during the hours open to shooting … as prescribed in subpart K". The federal "sunrise" is undefined (open question 1). **DISPUTED: see 11.3, 11.4** |
| Early teal | no season | | **UNVERIFIED-live (absence)**: "teal" does not occur in [A-MIG], [A-DATES] or [A-SEAS] (searched). |
| Light-goose conservation order | none | | **UNVERIFIED-live (absence)**: "conservation order" does not occur in [A-MIG], [A-DATES] or [A-SEAS]. Snow geese are a regular season (section 5). |
| Doves | no season | | **UNVERIFIED-live (absence)**: "dove" and "mourning" do not occur in [A-MIG], [A-DATES] or [A-SEAS]. [A-SEAS] note: "Except for migratory game birds, there is no hunting season on any species of bird or animal which is not listed above." |
| Falconry, migratory birds | SR − 30 | SS | **VERIFIED** [CFR50-20] §20.109(b)(4) "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations". Falconry under state seasons follows the general rule; ch. 4 (falconry rule) was not opened. |
| Crow | SR − 30 | SS + 30 (inferred) | **UNVERIFIED**. [A-MIG] footnote: "Crows are neither migratory waterfowl or migratory game birds." [A-CH16] §16.11(1) limits "migratory game birds" to rails, gallinules, woodcock, snipe, geese, brant and ducks, so the §16.03 migratory exception does not reach crows and the general 30/30 rule applies. [CFR50-20] §20.133 (crows) sets no hours (VERIFIED, read in full). Open question 4. |
| Deer (expanded archery, archery, youth, resident day, firearms, muzzleloader) | SR − 30 | SS + 30 | **VERIFIED** by §11206; no deer-specific hours in §§11401-11404 (searched). |
| Moose, bear (incl. bait, dogs, youth days) | SR − 30 | SS + 30 | **VERIFIED** by §11206; no species-specific hours in §§11251, 11301-11305 or 11551-11605 (searched "sunrise", "sunset", "hours"). |
| Turkey, spring and fall, youth days | SR − 30 | SS + 30 | **VERIFIED** for the spring youth day: [T12-915] §11701(3) "a spring youth hunting day for hunting wild turkeys from 30 minutes before sunrise to 30 minutes after sunset". §11701 lets the commissioner "establish legal hunting times"; §11702 "Wild turkey hunting hours (REPEALED)". **UNVERIFIED-live** [A-TURK] (copy of 2026-07-16): "Legal hunting time is from ½ hour before sunrise to ½ hour after sunset." **No noon close.** |
| Ruffed grouse, quail, pheasant, gray squirrel, snowshoe hare, woodchuck, porcupine, red squirrel | SR − 30 | SS + 30 | **VERIFIED** by §11206 (no upland-specific hours in §10954 or §11856, searched). |
| Bobcat, fox, skunk, opossum | SR − 30 | SS + 30 | **VERIFIED** by §11206 (no night exception for them in ch. 915; only raccoon §11901 and coyote §12001 are excepted). |
| Coyote, day | SR − 30 | SS + 30, all year | **UNVERIFIED-live** [A-OTHER]: "Coyote hunting is permitted year-round during daylight hunting hours." |
| Coyote, **night**, Dec. 16 – Aug. 31, by permit | SS + 30 | SR − 30 | **VERIFIED** [T12-915] §12001(1): "there is an open season for hunting coyotes at night in all counties of the State from December 16th to August 31st"; §11160 requires a night permit; §12001(3) requires a predator calling device; §11228(3) "A person may not use a dog to hunt coyotes during the period from 30 minutes after sunset to 30 minutes before sunrise." **Night hunting is allowed.** In season, with permit, coyote is effectively legal around the clock except on Sunday. |
| Raccoon, **night**, during the raccoon season (Oct. 1 – Dec. 31) | SS + 30 | SR − 30 | **VERIFIED** [T12-915] §11901(2): "raccoons may be hunted at night during an open season". **UNVERIFIED-live** [A-CH16] §16.12(7) conditions: with a dog, flashlight only on treed raccoons, .22 rimfire or smaller. |

**Lights.** **VERIFIED** [T12-915] §11214(1)(M): no artificial lights "between 1/2 hour after sunset and 1/2 hour before sunrise the next day to illuminate, jack, locate … wild animals or wild birds from September 1st to December 15th".

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Sunday hunting is banned statewide.** [T12-915] §11205(1): "A person may not: A. Hunt wild animals or wild birds on Sunday". There is no exception in ch. 915; §11111(5) lets licensed dog trackers track wounded game outside hours, which is not hunting. **UNVERIFIED-live**: [A-SEAS], [A-MIG] and [A-DATES] each say "All dates are inclusive except that hunting is prohibited on Sunday". [A-GEN] adds "Possession of hunting equipment in the fields and forests … on Sunday is prima facie evidence of a violation of Sunday hunting law", unless the equipment is cased or taken down.
- **UNVERIFIED-live: night hunts stop at midnight Saturday.** [A-HOURS]: night coyote and raccoon hunting "shall cease at midnight each Saturday and resume at 12:01 AM on Monday". This is consistent with §11205, reading Sunday as midnight to midnight; the reading is mine.
- **VERIFIED: the youth deer days are a Friday and Saturday by statute.** [T12-915] §11401(2)(C): "a 2-day youth deer hunting period, to be held on the Friday and Saturday preceding the Saturday designated as an open day for residents". §11401(1)(B)(3): "The Saturday preceding the first day of open season on deer is an open day for residents of the State" (plus qualifying nonresident landowners, §11401(1)(E)). These change who may hunt, not the hours.
- **VERIFIED (absence) in statute: no noon opener, no fixed-clock opener or close, no early close, no opening-day late start.** I searched [T12-915] for "noon", "a.m.", "p.m.", "sunrise" and "sunset". "noon", "a.m." and "p.m." have no hits at all. The only sun-relative hours are §11206, §11214(1)(M), §11228(3) and §11701(3), quoted above, plus a field-trial clause, §12055(4): members "may not shoot and kill birds, unless it is during the daylight hours". The rule [A-CH16] has no clock-time hours either (searched "noon", "a.m.", "p.m."; the only hits are a moose-bid deadline and fur-agent office hours). **DISPUTED: see 11.5**
- **Zone- or county-scoped differences:** none in hours. Waterfowl zones (North/South/Coastal) and WMDs change **season dates only** (section 5).
- **Night-light window** Sept. 1 – Dec. 15 (§11214(1)(M), above). **Coyote night season** closed Sept. 1 – Dec. 15 (§12001(1)).

## 5. 2026-27 season dates

**All dates below rest on archive copies (UNVERIFIED-live) unless marked.** "Derived" means I checked a date against a statute or rule formula. Every season is closed on Sundays (section 4).

**Zones.** These are UNVERIFIED-live, from [A-MIG] and matching [A-CH16] §16.11(12).
- North/South line: "Maine-New Brunswick border in Baileyville, Maine west along Stony Brook to Route 9 in Baileyville. West along Route 9 to Route 15 in Bangor. West along Route 15 to I-95 in Bangor. Southwest along I-95 to Route 202 (Exit 109A) in Augusta. Southwest along Route 202 to Route 11 in Auburn. Southwest along Route 11 to Route 110 in Newfield. West along Route 110 to Maine-New Hampshire border."
- Coastal: "areas south of a line beginning at the Maine- New Brunswick border in Calais at the Route 1 bridge, South along Route 1 to the Maine- New Hampshire border in Kittery."
- The lines follow roads and cut counties. Hours are identical across zones.

| Season | 2026-27 dates | Source |
|---|---|---|
| Early Canada goose, all zones | Sept. 1–25, 2026 | [A-MIG] |
| Ducks, mergansers, coots — North | Sept. 28 – Dec. 5, 2026 | [A-MIG] |
| Ducks — South | Oct. 1–10 and Oct. 29 – Dec. 26, 2026 | [A-MIG] |
| Ducks — Coastal | Oct. 3–10 and Nov. 5, 2026 – Jan. 5, 2027 | [A-MIG] |
| Regular Canada and white-fronted goose — North | Oct. 1 – Dec. 9, 2026 | [A-MIG] |
| Goose — South | Oct. 1–10 and Oct. 29 – Dec. 26, 2026 | [A-MIG] |
| Goose — Coastal | Oct. 3–10 and Oct. 24, 2026 – Jan. 5, 2027 | [A-MIG] |
| Snow (incl. blue) geese, statewide | Oct. 1, 2026 – Jan. 30, 2027 | [A-MIG] |
| Brant | North Sept. 28 – Oct. 31; South Oct. 1–10 and Oct. 29 – Nov. 21; Coastal Oct. 3–10 and Dec. 10, 2026 – Jan. 5, 2027 | [A-MIG] |
| Youth waterfowl days | North Sept. 19 and Dec. 12; South Sept. 19 and Oct. 17; Coastal Sept. 26 and Oct. 17, 2026 (all Saturdays, derived) | [A-MIG]; the table's footnote names "September 27, October 18, and December 13", which are 2026 Sundays (derived). That text looks carried over from 2025. |
| Falconry ducks/mergansers/coots | North Dec. 15, 2026 – Feb. 4, 2027; South and Coastal Jan. 7 – Feb. 27, 2027 | [A-MIG] |
| Woodcock | Sept. 26 – Nov. 17, 2026 | [A-MIG]; [A-SEAS] |
| Snipe | Sept. 1, 2026 – Jan. 2, 2027 | [A-MIG]; [A-SEAS] |
| Sora, Virginia rail, gallinules | Sept. 1 – Nov. 20, 2026 | [A-MIG]; [A-SEAS] **DISPUTED: see 11.4** |
| Crow, WMDs 1-6 | Aug. 1 – Sept. 19, 2026 and Jan. 30 – Apr. 15, 2027 | [A-MIG]; [A-SEAS] |
| Crow, WMDs 7-29 | Aug. 1 – Sept. 19, 2026 and Jan. 15 – Mar. 31, 2027 | [A-MIG]; [A-SEAS] |
| Deer, expanded archery (designated areas) | Sept. 12 – Dec. 12, 2026 | [A-SEAS] |
| Deer, regular archery | Oct. 3–30, 2026 | [A-SEAS]. Derived: the Saturday 30 days before the Nov. 2 firearms opener, ending the Friday before ([A-CH16] §16.07 formula). |
| Deer, youth | Fri.–Sat. Oct. 23–24, 2026 | [A-SEAS]; matches **VERIFIED** §11401(2)(C) (derived) |
| Deer, resident-only day | Sat. Oct. 31, 2026 | [A-SEAS]; matches **VERIFIED** §11401(1)(B)(3) (derived) |
| Deer, firearms | Nov. 2–28, 2026 | [A-SEAS] |
| Deer, muzzleloader | statewide Nov. 30 – Dec. 5; WMDs 12-18 and 20-29 Dec. 7–12, 2026 | [A-SEAS] |
| Bear | youth bait Aug. 28–29; general Aug. 31 – Nov. 28; bait Aug. 31 – Sept. 26; youth dogs Sept. 12; dogs Sept. 14 – Oct. 30, 2026 | [A-SEAS]; [A-DATES] |
| Moose (permit) | bull Sept. 28 – Oct. 3 and Oct. 12–17; antlerless Oct. 26–31, 2026 (WMD lists in source) | [A-SEAS] |
| Fall turkey | youth Sept. 12; season Sept. 14 – Nov. 7, 2026 (closed in WMDs 1, 2, 4, 5, 9) | [A-SEAS]. Derived: "Monday closest to the 17th of September" ([A-CH16] §16.10(8)) gives Sept. 14. |
| **Spring turkey 2027** | youth **Apr. 30 – May 1, 2027**; all hunters **May 3 – June 5, 2027** | [A-SEAS] prints these 2027 dates (published July 2026). Derived: "Monday closest to May 1st … five consecutive weeks" ([A-CH16] §16.10(2)) gives May 3 – June 5. Note: the **VERIFIED** statute §11701(3) describes one youth "day", "the Saturday prior to the opening"; MDIFW prints two days (Fri.–Sat.). [A-DATES] (Sept. 29 copy) still shows 2026's spring dates; the PDF is newer. |
| Grouse, quail, pheasant | Sept. 26 – Dec. 31, 2026 | [A-SEAS]; matches **VERIFIED** §10954 "must include the last Saturday in September" (Sept. 26, derived) |
| Gray squirrel | Sept. 26, 2026 – Jan. 30, 2027 (falconry to Feb. 27) | [A-SEAS] |
| Snowshoe hare | Sept. 26, 2026 – Mar. 31, 2027 (Vinalhaven to Feb. 27) | [A-SEAS] |
| Bobcat | Dec. 1, 2026 – Feb. 20, 2027 | [A-SEAS] |
| Fox | Oct. 19, 2026 – Feb. 27, 2027 | [A-SEAS]; [A-DATES] still prints 2025-26 dates ("October 20, 2025 – February 28, 2026") |
| Raccoon | Oct. 1 – Dec. 31, 2026 | [A-SEAS] |
| Skunk, opossum | Oct. 19 – Dec. 31, 2026 | [A-SEAS] |
| Coyote | day: no closed season; night: Dec. 16, 2026 – Aug. 31, 2027 | [A-SEAS]; night dates also **VERIFIED** by formula, §12001(1) |
| Woodchuck, porcupine, red squirrel | no closed season | [A-SEAS] |

## 6. Land with its own hours or closures

**No Maine land found with a different shooting-hours rule.** I searched the rules and pages I could reach for "noon", "a.m.", "p.m.", "sunrise" and "sunset". The only property-level time rule found is an access curfew. **DISPUTED: see 11.6**

### 6a. Candidate drawn land: Kennebunk Plains WMA (York County, Eastern)

- **UNVERIFIED-live (archive copy of 2025-02-04; edition in force not confirmed):** [A-CH5] 09-137 C.M.R. ch. 5, §5.01(G)(1): "Kennebunk Plains Wildlife Management Area, Kennebunk, York County. From May 1 through September 30 each year, the following restrictions will apply. a. Public use is prohibited between 9:00 p.m. and 6:00 a.m."
- **Effect, derived:** in that window the statewide open (Bangor sunrise − 30) falls before 6:00 a.m. on most days. Examples: about 4:23 a.m. on June 1, 2026 and about 5:26 a.m. on Sept. 1. So a hunter on the property could not lawfully be there until **6:00 a.m. EDT**. The 9:00 p.m. end never binds, since Bangor sunset + 30 is at most about 8:55 p.m. per [A-TBL25].
- **Affected 2026-27 seasons, derived:** spring turkey May 3 – June 5, 2027; bear Aug. 31 – Sept. 26 bait season and general season to Sept. 30; early goose Sept. 1–25; rails and snipe; crows Aug. 1 – Sept. 19; coyote by day; coyote night season to Aug. 31, which the curfew blocks entirely. **DISPUTED: see 11.7**
- **Whether a "public use" curfew counts as hunting hours is a ruling** (open question 6).
- **GIS, VERIFIED live:** layer `MaineDIFW_WildlifeManagementAreas/FeatureServer/0` (1,343 polygons; `editingInfo.lastEditDate` 1752861100521, i.e. July 2025). Name field **`PROJECT`**, value `'Kennebunk Plains WMA'`; that query returned 11 parcels, including `DESIGNATION` = 'Easement' (247.5 ac) as well as 'State Wildlife Management Area' parcels. The parcel field is `PARCEL_NAME`; `TAX_MAP_TOWN` is mostly null, and there is **no county field**. Clock: Eastern (whole state).

### 6b. Closures and access rules (summary)

- **Statute, VERIFIED** [T12-915]:
  - Perpetually closed season on Unity Utilities District land, Route 139 and Prairie Road, Unity, Waldo County (§11202).
  - No waterfowl hunting on Haley Pond, Rangeley and Dallas Plantation, Franklin County (§11853).
  - Areas closed by ch. 925 subchapter 1 (game sanctuaries; not itemized here).
- **UNVERIFIED-live** [A-MIG]: Merrymeeting Bay Game Sanctuary closed to hunting, with corner waypoints given. Merrymeeting Bay stationary blinds and decoys must be out "between one hour after legal shooting time and one hour before legal shooting time".
- **UNVERIFIED-live** [A-CH5]: Steve Powell WMA (Swan Island), hunting "prohibited above the normal high-water line unless permitted by Department staff"; Coast of Maine WMA islands have seasonal trespass bans.
- **National wildlife refuges, VERIFIED** [CFR50-32] §32.38: none sets its own shooting hours. Rules found:
  - Moosehorn and Sunkhaze Meadows: entry 1 h before and exit 1 h after "legal shooting hours", with night raccoon and coyote hunters excepted.
  - Great Thicket and Rachel Carson: access 1 h before and after "legal hunting hours".
  - Petit Manan: "We prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise".
  - Umbagog: the same night ban, for upland game.
  - Great Thicket: "We prohibit night hunting of coyote."
  - These remove the night coyote and raccoon windows on those refuges. Refuge polygons: the USFWS FWSInterest layer used in other states' sheets (not re-queried for Maine).
- **Tribal land, VERIFIED** [T30-6207] §6207(1): "the Passamaquoddy Tribe and the Penobscot Nation each shall have exclusive authority within their respective Indian territories to enact ordinances regulating: A. Hunting, trapping or other taking of wildlife". Tribal hunting ordinances were not looked for (UNVERIFIED whether any sets different hours).

## 7. Validity and publication timing

- **VERIFIED: licences run by calendar year.** [T12-913] §10759: "All licenses and permits issued under this chapter expire at midnight on December 31st of the calendar year for which the license or permit was issued". [T12-915] §11157(4): "Migratory waterfowl hunting permits expire on December 31st of the year issued."
- **UNVERIFIED-live: the regulation "year" MDIFW publishes runs from early fall to the following summer.**
  - Documents are titled "2026-27" ([A-SEAS] covers Aug. 1, 2026 crow through June 5, 2027 turkey and Aug. 31, 2027 night coyote).
  - The 2026-27 season sheet PDF was created 2026-07-09 and was on line by 2026-07-15.
  - The migratory 2026-27 table was on line by 2026-08-12.
  - The 2026-27 lawbook was linked by 2026-07-22 ([A-GEN]).
  - The 2026-27 general hours table was **not** yet linked on 2026-08-10 ([A-HOURS] still showed 2025-26), but was linked by 2026-08-13 ([A-IDX]).
  - Expected cadence (inference from these dates, UNVERIFIED): the next edition appears July–August 2027.
- **Statute currency, VERIFIED:** the Title 12 chapters read are "current through October 1, 2026".
- **Rules:** the ch. 16 amendment history in [A-CH16] shows migratory seasons (§16.11) amended every spring (e.g. "May 7, 2024 – Section 16.11(9.) (10.) (11.)"), deer and moose most summers, and turkey irregularly. The current ch. 16 was not reachable.
- **App REGS_2026 window (Aug. 1, 2026 – July 31, 2027):** fits. Spring 2027 turkey is already published. Crow and early goose seasons open Aug. 1 / Sept. 1, inside the window. The coyote night season runs past it to Aug. 31, 2027.

## 8. Official source list (pollable)

1. 12 M.R.S. ch. 915 (hours, Sunday, night, seasons): https://legislature.maine.gov/statutes/12/title12ch915.pdf ; section pages e.g. https://legislature.maine.gov/statutes/12/title12sec11206.html , …/title12sec11205.html , …/title12sec12001.html , …/title12sec11701.html
2. 12 M.R.S. ch. 901 (sunrise/sunset = Bangor): https://legislature.maine.gov/statutes/12/title12ch901.pdf ; §10001: https://legislature.maine.gov/statutes/12/title12sec10001.html
3. Title 12 contents: https://legislature.maine.gov/statutes/12/title12ch0sec0.html ; 1 M.R.S. §151: https://legislature.maine.gov/statutes/1/title1sec151.html
4. MDIFW Laws & Rules landing page (stable; links each year's PDFs): https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/index.html (blocked to automated fetch)
5. MDIFW legal hunting hours page: https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/legal-hunting-hours.html (blocked)
6. MDIFW migratory game birds page: https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/migratory-gamebirds.html (blocked)
7. MDIFW season dates page: https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/season-dates-bag-limits.html (blocked)
8. MDIFW wild turkey page: https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/wild-turkey.html ; furbearers: …/other-species.html ; general laws: …/general-laws.html (blocked)
9. IFW rule chapters index (09-137): https://www.maine.gov/sos/cec/rules/09/chaps09.htm (blocked); ch. 16 …/137/137c016.docx , ch. 5 …/137/137c005.docx **DISPUTED: see 11.8**
10. eCFR 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71 ; 50 CFR 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 50 CFR 32.38: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.38
11. GIS: https://services1.arcgis.com/RbMX0mRVOFNTdLzd/arcgis/rest/services/MaineDIFW_WildlifeManagementAreas/FeatureServer/0 ; WMDs: https://services1.arcgis.com/RbMX0mRVOFNTdLzd/arcgis/rest/services/WMD/FeatureServer (found in an ArcGIS Online search, owner a maine.gov account; not queried)
12. Internet Archive CDX for MDIFW docs (a workaround poll): `https://web.archive.org/cdx/search/cdx?url=maine.gov/ifw/docs/26-MDIFW-*`

## 9. Open questions / not verified

1. **Migratory birds: Bangor sun or local sun?** Maine law defines sunrise as Bangor's statewide (§10001(60)) and MDIFW prints a Bangor migratory table. The federal rule (50 CFR 20.117(f), 20.23) says "sunrise" without defining it, and the federal limit is the ceiling. West of Bangor (Kittery, Fryeburg, the western border) local sunrise is 7–14 min later than Bangor's (derived), so a Bangor-based 30-minutes-before open could precede a local-sun reading. **DISPUTED: see 11.9** In the east (Eastport) the reverse holds for the sunset close. **Recommendation:** under the stricter-reading ruling, show the later of the two opens and the earlier of the two closes for migratory birds, and say why. The alternative, which I rate lower, is to follow Maine's printed Bangor table as the agency's settled practice.
2. **Which Bangor point does USNO use?** The statute names the source, not coordinates. My calculation matches the 2025-26 table within 3 minutes. **Recommendation:** model Bangor at about 44.80°N, 68.77°W with standard −0.833°. Once the 2026-27 table is hand-downloaded, either store it verbatim (as ND/PA do) or confirm the match.
3. **2026-27 hours tables unseen.** The general table (`26-MDIFW-30-Legal-Shooting-Hours-2026-27.pdf`) and the migratory table (`26-MDIFW-10-Migratory-Legal-Shooting-Hours_2-2026-27.pdf`) were not archived. **Recommendation:** hand-download both and compare them with computed Bangor times before shipping.
4. **Crow hours.** No explicit crow hours found. Crows are not "migratory game birds" in Maine's rule, so the general SR−30 to SS+30 applies (inference). The 2026-27 lawbook may say otherwise. **Recommendation:** show 30/30 with a note, or the stricter sunset close until the lawbook is read.
5. **Spring youth turkey: one day or two?** The statute (§11701(3)) describes a single Saturday; MDIFW prints Apr. 30 – May 1, 2027 (Fri.–Sat.). Only dates are at stake, not hours. **Recommendation:** show MDIFW's two days and note the statute.
6. **Does Kennebunk Plains' 9 p.m.–6 a.m. public-use curfew (May 1 – Sept. 30) cut hunting hours?** It rests on a 2025 archive copy of ch. 5. **Recommendation:** treat it as drawn land with a 6:00 a.m. open in that window (the stricter reading), after confirming the current ch. 5 text.
7. **Sunday boundaries for night hunts.** MDIFW says night hunting stops at midnight Saturday and resumes 12:01 a.m. Monday. **Recommendation:** describe this in text (night-only windows are not modelled).
8. **Tribal territories** (Passamaquoddy, Penobscot, and others): tribal ordinances not checked. **Recommendation:** note only.
9. **Rules in force not read.** 09-137 ch. 16 and ch. 5 were read from 2025 archive copies; ch. 4 (falconry) was not opened. Turkey hours, migratory hours, crow and Kennebunk Plains all lean on them.
10. **DST trigger.** 1 M.R.S. §151 switches Maine to year-round EDT if federal law ever permits it. **Recommendation:** add §151 to the watch list.

**Needs hand download** (live URLs, all refused automated fetch with CloudFront 403):
- https://www.maine.gov/ifw/docs/26-MDIFW-5-HUNTING-LAWBOOK-2026-27.pdf
- https://www.maine.gov/ifw/docs/26-MDIFW-30-Legal-Shooting-Hours-2026-27.pdf
- https://www.maine.gov/ifw/docs/26-MDIFW-10-Migratory-Legal-Shooting-Hours_2-2026-27.pdf
- https://www.maine.gov/ifw/docs/26-MDIFW-10-Migratory-stand-alone-2026-27.pdf
- https://www.maine.gov/ifw/docs/26-MDIFW-8-Turkey-Standalone-2026-27.pdf
- https://www.maine.gov/ifw/docs/26-MDIFW-6-Hunting-Season-2026-27.pdf (to confirm the archive copy is current)
- https://www.maine.gov/sos/cec/rules/09/137/137c016.docx and …/137c005.docx and …/137c004.docx (current texts)
- https://www.maine.gov/ifw/hunting-trapping/hunting/laws-rules/legal-hunting-hours.html and …/migratory-gamebirds.html (current versions)

**Not done:** ch. 925 game-sanctuary list not itemized; USFWS refuge polygons not re-queried for Maine; Maine state parks and public reserved lands rules not checked; tribal ordinances not checked.

## 10. Engine fit

I read the header comment and helpers of `ducktyping/public/shooting-hours-states.js` (lines 1-90), the KY (664-740) and PA (742-814) entries, the ND entry's opening and the `bismarck`/`meridian` branch (lines 915-945), all read-only.

**Fits existing shapes**
- `tz: 'ET'` with no `tzCounties` and no `tzSplit`: the whole state is Eastern (section 2).
- Sun offsets: general rule `SR(-30)`→`SS(30)` (deer, moose, bear, turkey, upland, small game, day furbearers, coyote by day, crow); migratory `SR(-30)`→`SS(0)`.
- **Sunday closure on every rule:** `adjust: [{ days: [0], closed: true, why: 'Sunday hunting is illegal in Maine (12 M.R.S. §11205).' }]`, as PA does for migratory birds.
- Season windows from section 5 (one or more ranges per rule; zone-dependent waterfowl dates go in the note, as in KY/PA).
- `none: true` is not needed for coyote or raccoon: they keep daytime 30/30 hours, and the night season goes in note text (standing ruling).
- `siteRules` with `own: true` text, or an open of `CLOCK(6)` in a `[D(2027,5,1), D(2027,9,30)]` window for Kennebunk Plains WMA, keyed to the MDIFW WMA layer `PROJECT = 'Kennebunk Plains WMA'` (if ruling 9.6 says so). **DISPUTED: see 11.7** Site rules keyed to NWR polygons that ban night hunting can carry text only.
- `regs: REGS_2026` fits. `sources`/`watch` map onto section 8.

**Needs something new**
1. **`reference-city-no-correction`**: Bangor's sun applied statewide with zero correction. The closest shape is `method: 'bismarck'`, but its correction is hard-coded at 1 minute per 12.5 miles (line 926). Maine needs either a `bismarck`-style method with a configurable or zero correction (`ref: { name: 'Bangor', lat: 44.80, lon: -68.77 }`), or a printed-table method once the 2026-27 table is in hand. Unlike every live state, the displayed minute is identical everywhere in Maine.
2. **`stricter-of-two-sun-models`** (only if ruling 9.1 picks it): for migratory birds, open = the later of (Bangor SR−30, local SR−30) and close = the earlier of (Bangor SS, local SS). No current shape combines two sun models.
3. **`night-only-window`**: coyote night season Dec. 16 – Aug. 31 (permit), raccoon at night Oct. 1 – Dec. 31, both stopping at midnight Saturday. Text only, per standing ruling.
4. **`tribal-land`**: Passamaquoddy and Penobscot territories regulate hunting by their own ordinances (30 M.R.S. §6207). Note only, pending research.
5. **`site-access-curfew`** (new label): a property whose public-use curfew (9 p.m.–6 a.m., May–Sept.) effectively moves the open to a fixed clock time. It is a site-level fixed-clock open that applies only on some dates, and that shape is not visible in the KY/PA entries.

## 11. Verification pass (independent, 2026-12-06)

Checked by a second agent that did not write sections 1-10. Sections 1-4 were checked claim by claim. Sections 5 and 6 were checked on every hours or clock claim and on all of the dated rows in the section 5 table. No claim was taken on the sheet's word.

### What I opened and how

- **Statutes, live.** Re-fetched today from legislature.maine.gov: `title12ch901.pdf`, `title12ch913.pdf`, `title12ch915.pdf`, `title12ch925.pdf`, `title1sec151.html` and `title30sec6207.html`. Each is byte-identical (`cmp`) to the saved copy in `shooting-hours-sources/ME/`. Read with `pdftotext -layout` and grepped for "sunrise", "sunset", "daylight", "noon", "a.m.", "p.m.", "hours", "Sunday" and "night".
- **eCFR, live.** I fetched 49 CFR part 71 and 50 CFR part 20 as of 2026-12-03, and 50 CFR 32.38 (`api/versioner/v1/full/2026-12-03/...`, with `--compressed`). I also pulled each part's `versions` list. All three are byte-identical to the saved 2026-12-01 files.
- **maine.gov.** `www.maine.gov` still returns `403` today for the IFW laws-rules index, the 2026-27 season PDF, the 2026-27 hours PDF and the SOS ch. 16 docx. I did not try to get around this. A single probe of the alias host `www1.maine.gov` returned `200` for the IFW index. I did **not** use it, because switching hosts to dodge the block is a workaround. Whether that host is fair game is the owner's call. Every MDIFW claim below was checked against Internet Archive copies.
- **Internet Archive.** I used CDX listings for each MDIFW page and PDF and for the SOS rules pages. Three new archive copies were downloaded to the scratchpad, not to `shooting-hours-sources/ME`:
  - the SOS "Department of Inland Fisheries and Wildlife Rules" index, capture 2026-07-11 (`web.archive.org/web/20260711212929id_/https://www.maine.gov/sos/rulemaking/agency-rules/department-inland-fisheries-and-wildlife-rules`);
  - **09-137 ch. 16 as amended through filing 2026-130** (`…/web/20260707232806id_/https://www.maine.gov/sos/sites/maine.gov.sos/files/inline-files/137c016-2026-130-AMD.docx`);
  - **ch. 5 "JUL 2025"** (`…/20260707232804id_/…/137c005%20-%20JUL%202025.docx`);
  - **ch. 4 (falconry) "JUL 2025"** (`…/20260707232803id_/…/137c004%20-%20JUL%202025.docx`).
- **MDIFW WMA layer, live.** I queried the layer and service JSON. The count is 1,343. `PROJECT='Kennebunk Plains WMA'` returns 11 parcels, including an `Easement` of 247.51 ac. `lastEditDate` is 1752861100521. The service-level copyright is "Maine Department of Inland Fisheries and Wildlife, Department of Agriculture, Conservation and Forestry". All of this matches section 6a. The layer-level copyright string is a different, longer list, which is harmless.
- **Sun arithmetic.** I wrote my own NOAA solar-position routine (−0.833°, iterated to the event time) and ran it at the sheet's Bangor point, 44.80° N, 68.77° W.

### Disputed claims

**11.1** (section 1, "Guide vs. law"). *Sheet:* the 2025-26 table opens Sept. 1 at 5:28, "(derived: Bangor sunrise ≈ 5:56 EDT)". *Source:* 5:28 is printed as the legal open, which is sunrise − 30, so the table itself implies a **5:58** EDT sunrise. [A-TBL25], row 01, September column: "5:28 - 7:41". My computation at 44.80° N, 68.77° W gives sunrise 5:58 EDT and sunset 7:11 EDT on 2025-09-01. The sheet's 5:56 is two minutes early.

**11.2** (section 1, "Derived … the table matches a computed Bangor sun"). *Sheet:* calc vs table is Sept. 1 5:26-7:44, Mar. 9 6:31-7:02 and so on, with "Agreement … within 3 minutes". *Recomputed:* a standard NOAA calculation at the same coordinates reproduces **all five** [A-TBL25] entries **to the minute**:
- Sept. 1, 2025: 5:28-7:41
- Nov. 3: 5:46-4:50
- Dec. 22: 6:40-4:28
- Mar. 9, 2026: 6:28-7:03
- June 1: 4:22-8:44

The sheet's calc values are themselves off by up to 3 min. The table is not. This strengthens open question 2: 44.80° N, 68.77° W with −0.833° reproduces MDIFW's table exactly on the dates tested.

**11.3** (section 3, migratory row, "Federal: **VERIFIED** [CFR50-20] §20.117(f)"). *Sheet:* it applies §20.117(f) to ducks, mergansers, coots, geese, brant, sea ducks, woodcock, snipe, rails and gallinules. *Source:* §20.117 is headed "**Duck season regulatory alternatives**". Paragraph (f) ("Shooting and hawking hours are from one-half hour before sunrise to sunset daily") sits inside the duck alternatives. Part 20 as of 2026-12-03 contains no other sunrise/sunset hours except §20.109(b)(4) (falconry). The 2026 restructuring moved non-duck limits into "authorization conditions" that are "communicate[d] … in the Migratory Game Bird Hunting Memorandum" (§20.121(a); see also §20.119(a)). That memorandum was not opened. The federal VERIFIED tag therefore supports ducks, mergansers and coots only. Federal hours for geese, brant, woodcock, snipe and rails are not verified. The state rule (SR − 30 to SS) still covers them, and it is the binding Maine text.

**11.4** (section 3 migratory row, and section 5 "Sora, Virginia rail, gallinules | Sept. 1 – Nov. 20, 2026"). *Sheet:* gallinules have a season, with hours SR − 30 to SS. *Source:* **gallinules are closed.** [A-MIG]'s own Exceptions table reads "Harlequin Ducks, Barrow's Goldeneye, Moorhens & Gallinules … Closed Season". 09-137 ch. 16 §16.11 as amended by filing 2026-111 (archive copy of 2026-07-07) lists "Rails (Sora and Virginia) Sept. 1 – Nov. 20, 2026" and then "Gallinules (Common Moorhens) Closed Season". The "(and Gallinules)" in the headings of [A-MIG] and [A-SEAS] contradicts the rule, and the rule governs. Show rails only.

**11.5** (section 4, absence bullet). *Sheet:* the a.m./p.m. hits in [A-CH16] are "a moose-bid deadline and fur-agent office hours". *Source:* the second hit, "Minimum time of operation – 8:00 A.M. to 6:00 P.M.", sits under "Operating Standards for Stations – Big Game Registration Agents", not fur agents. It still sets no hunting hours, so the conclusion stands and only the label is wrong.

**11.6** (section 6 intro, "The only property-level time rule found is an access curfew"). *Source:* ch. 5 also carries a sun-based rule for every state-owned boat launch. This is in both the 2025-02-04 copy the sheet cites ([A-CH5]) and the July 2025 edition, in the boat-launch section after §5.03 (history: "new 5.04", 2019): "**Use sunset to sunrise:** No person shall use a boat launch or related parking area between sunset and sunrise for purposes other than fishing or the launching and retrieving of boats." It does not change shooting hours. It does govern pre-dawn waterfowl access at MDIFW launches (launching is allowed; other use and parking is not), and it is a property-level time rule the sheet missed.

**11.7** (section 6a "Affected 2026-27 seasons", and section 10 `[D(2027,5,1), D(2027,9,30)]`). *Sheet:* the list stops at turkey, bear, early goose, rails/snipe, crow and coyote, says the curfew "blocks entirely" the night coyote season, and the engine window covers 2027 only. *Recomputed:*
- **(a) Missing seasons.** The curfew window (May 1 – Sept. 30 "each year", ch. 5 §5.01(G)(1)) also covers these 2026-27 seasons, per [A-SEAS] and [A-MIG]:
  - youth spring turkey Sat. May 1, 2027 (open ≈ 4:55);
  - youth bear with bait Aug. 28–29;
  - youth bear with dogs Sept. 12, and bear with dogs Sept. 14–30;
  - youth fall turkey Sept. 12, and fall turkey Sept. 14–30 (open outside WMDs 1, 2, 4, 5, 9);
  - expanded archery Sept. 12–30 (designated areas only);
  - grouse, pheasant, woodcock, gray squirrel and hare Sept. 26–30;
  - the South-zone youth waterfowl day Sept. 19.

  Bangor SR − 30 is before 6:00 on every one of these dates except Sept. 29–30 (6:01 and 6:02).
- **(b) "Blocks entirely" is wrong.** The night season starts at SS + 30, which runs 7:44 p.m. (Aug. 31, 2026) to 8:55 p.m. (late June). So **5 to 76 minutes** of night-season coyote time remain each evening before the 9:00 p.m. curfew. The morning part (before SR − 30) is blocked.
- **(c) The engine window misses Aug. 1 – Sept. 30, 2026.** That stretch falls inside REGS_2026 (Aug. 1, 2026 – July 31, 2027). Both pieces are needed: Aug. 1 – Sept. 30, 2026 and May 1 – July 31, 2027.

**11.8** (section 8 item 9, and the section 9 hand-download list for ch. 16, ch. 5 and ch. 4). *Sheet:* the rule texts live at `…/sos/cec/rules/09/137/137c016.docx` and similar. *Source:* those URLs are **obsolete**.
- CDX shows `/sos/cec/rules/09/chaps09.htm` answering `301` from 2026-01 on, pointing to `/sos/rulemaking/agency-rules/department-of-inland-fisheries-and-wildlife-rules`. That target's own captures are `404`.
- The working index is `https://www.maine.gov/sos/rulemaking/agency-rules/department-inland-fisheries-and-wildlife-rules` (200 captures through 2026-07-11).
- That index links the current files as `…/sos/sites/maine.gov.sos/files/inline-files/137c016-2026-130-AMD.docx`, `…/137c005 - JUL 2025.docx` and `…/137c004 - JUL 2025.docx`.
- The last capture of `137c016.docx` at the old path is 2025-03-02.

**11.9** (section 9 item 1, "local sunrise is 7–14 min later than Bangor's" in the west). *Sheet's own table and my recompute:* Kittery's sunrise is only **+1.8 min** later than Bangor's on Dec. 21. Coburn Gore's is +5.9 min on June 5 (sheet: +7.0). The western lag runs about **2 to 14 min** depending on season, not 7 to 14. The recommendation is unaffected, but "7–14" should not drive any fixed offset.

### Claims I could not re-open live (not disputes)

- **Every MDIFW page and PDF.** [A-SEAS], [A-MIG], [A-DATES], [A-HOURS], [A-GEN], [A-TURK], [A-OTHER], [A-IDX], [A-TBL25] and [A-MTBL25] are behind the CloudFront `403` on www.maine.gov. The quotes were checked against the saved archive copies, and every quote cited in sections 1-6 is present as worded. [A-MTBL25] (2025-26 migratory table) was not re-read; the sheet relies on it for nothing specific.
- **The 2026-27 general hours table, the 2026-27 migratory hours table and the 2026-27 lawbook.** The Internet Archive holds only `403` captures (hours table 2026-11-03; lawbook 2026-11-14 and 2026-11-18). No capture at all exists for `26-MDIFW-10-Migratory-Legal-Shooting-Hours_2-2026-27.pdf`. Not seen.
- **Section 2, "federal law did not permit year-round DST".** General knowledge; no official source re-opened.
- **Tribal ordinances.** Not looked for, as in the sheet.

### Omissions (hours rules in the official sources that the sheet does not mention)

1. **Federal Sunday closure for migratory birds.** 50 CFR 20.100(c), in force on 2026-12-03: "In the Atlantic Flyway States of Connecticut, Maine, Maryland, Massachusetts, New Jersey, North Carolina, and Pennsylvania, if Sunday hunting of migratory game birds is prohibited statewide by State law or regulation, all Sundays are closed to the take of all migratory game birds." This matches §11205 and belongs beside it in section 4.
2. **Boat-launch sunset-to-sunrise use rule** (ch. 5, boat-launch section). See 11.6.
3. **The extra 2026-27 youth days are in the rule, which answers open question 5.** Ch. 16 (filing 2026-130 edition) §16.10 reads: "During 2026 and 2027, there shall be an additional youth spring wild turkey hunting day on the Friday preceding the opening day of the spring wild turkey hunting season." The two-day Apr. 30 – May 1, 2027 youth turkey hunt is therefore lawful by rule, alongside the single statutory Saturday. The same rule adds 2026-27 youth bear days: the Friday before the bait opener, and the Saturday before the dog season.
4. **MDIFW's dog rule is broader than the statute quoted.** [A-GEN]: "A person may not use a dog to hunt during the period from ½ hour after sunset to ½ hour before sunrise, except for raccoon". The sheet quotes only the coyote-specific §11228(3).
5. **Refuge rules that affect hours and windows.**
   - Petit Manan NWR big game: "We allow hunters to enter the refuge 1 hour before legal sunrise, and they must exit the refuge no later than 1 hour after legal sunset" (50 CFR 32.38(d)(3)(iii)).
   - Moosehorn and Sunkhaze Meadows allow eastern coyote only "from October 1 to March 31", and Petit Manan only "from November 1 to March 31". That trims the state's Dec. 16 – Aug. 31 night-coyote season on those refuges.
6. **Steve Powell WMA (Swan Island)** is "open to camping and day use from May 1 to October 30 annually"; at other times permission is needed (ch. 5 §5.01(G)(4)). This is an access window, not hours.
7. **Falconry rule.** Ch. 4 (July 2025) sets no hours of its own: "Permittees are subject to all applicable rules and regulations pertaining to hunting seasons and bag limits". This supports the falconry row, which said ch. 4 was not opened.

Checked and found **not** omitted:
- Ch. 915's other "hours" hits: §11111(5) (tracking, cited), §11225 (repealed), §12001(2) "Night; hunting hours" (repealed) and §11702 (repealed).
- Ch. 913: only the §10759 midnight license expiry.
- Ch. 925: no hours text.
- Ch. 901: only the §10001(60)-(61) definitions.
- No "noon", "a.m." or "p.m." anywhere in ch. 915.
- The 2026 ch. 16 has a November moose season clause for WMDs 16, 22, 23, 25 and 26. The 2026 allocation table gives WMD 16 "0 permits" and lists no permits for 22, 23, 25 or 26, so the clause is dormant for 2026.

### Edition check per main source

| Source | Edition seen | In force now? |
|---|---|---|
| [T12-901], [T12-913], [T12-915], [T12-925], [T1-151], [T30-6207] | Re-fetched live 2026-12-06, byte-identical; "current through October 1, 2026" (2nd Reg. Sess., 132nd Leg.) | **Yes** |
| [CFR49] 49 CFR 71 | Live eCFR at 2026-12-03, identical; last change 2016-10-17 | **Yes** |
| [CFR50-20] 50 CFR 20 | Live at 2026-12-03, identical; §20.23 amended 91 FR 55810 (Aug. 31, 2026) | **Yes** |
| [CFR50-32] 50 CFR 32.38 | Live at 2026-12-03, identical; the 2026-09-01 version only removed an editorial note (diffed) | **Yes** |
| [A-CH16] ch. 16 (2025-03-02 copy) | Amendments through Sept. 4, 2024 | **No, superseded.** The SOS index (2026-07-11) links the edition amended through **June 17, 2026 (filing 2026-130)**. §16.03, §16.11(1) and §16.12(7) wording is unchanged. The 2026-27 migratory seasons (filing 2026-111) match [A-MIG], except that gallinules are closed (11.4). |
| [A-CH5] ch. 5 (2025-02-04 copy) | Last amendment May 21, 2023 | **Superseded file, same text.** The July 2025 edition differs only by an added accessibility-check line (diffed); the Kennebunk Plains wording is unchanged. |
| [A-SEAS] season PDF (2026-07-15 copy) | 2026-27 edition | **Not confirmable live** (403). It is the only good capture. Its migratory dates match the 2026 rule. |
| [A-MIG] migratory page (2026-08-12 copy) | 2026-27 table | **Not confirmable live** (403; 2026-11-14 capture is 403). Dates match the 2026 rule. |
| [A-HOURS], [A-TBL25], [A-MTBL25] | **2025-26** | **No**, superseded by the 2026-27 tables, which are unseen. |
| [A-DATES], [A-TURK], [A-OTHER] | Pages still partly showing 2025-26 dates | Partly stale, as the sheet itself notes. |

### Derived arithmetic recomputed

- **Weekdays.**
  - Sundays: Nov. 1, 2026 (DST ends); Mar. 14, 2027 (DST begins); Sept. 27, Oct. 18 and Dec. 13, 2026 (the youth-waterfowl footnote dates).
  - Saturdays: Sept. 19, Sept. 26, Oct. 17 and Dec. 12, 2026; Oct. 31, 2026; May 1, 2027; June 5, 2027.
  - Fridays: Oct. 23, 2026; Apr. 30, 2027.
  - Mondays: Sept. 14, 2026; May 3, 2027.

  All confirmed.
- **Formulas.**
  - Archery: Nov. 2 − 30 days = Sat. Oct. 3, ending Fri. Oct. 30.
  - Youth deer: Oct. 23–24.
  - Fall turkey: the Monday closest to Sept. 17 (a Thursday) is Sept. 14.
  - Spring turkey: the Monday closest to May 1, 2027 (a Saturday) is May 3, and five weeks ends Sat. June 5.
  - Upland: the last Saturday in Sept. 2026 is Sept. 26.
  - Moose: Monday after the bait close is Sept. 28, and the third Monday is Oct. 12. Antlerless: the Monday before the Nov. 2 deer opener is Oct. 26.

  All confirmed.
- **Bangor sun.** See 11.1 and 11.2. Kennebunk opens: June 1, 2026 is 4:22 (sheet "about 4:23") and Sept. 1, 2026 is 5:27 (sheet "about 5:26"). These are within the sheet's "about", and the 8:55 p.m. maximum close is confirmed. The local-minus-Bangor table agrees with my recompute within 0.3 min for Kittery, Eastport, Fort Kent and Madawaska. Coburn Gore is about 1 min lower, which is a matter of which coordinates are used.
- **Quote nit (not a dispute).** The eCFR XML prints the meridian in §71.3 and §71.4 as "67°30″" (a double-prime character). The sheet's "67°30′" is the meaning, not the literal text.

## 12. Live check from official files (2026-12-07)

**Result:** every hours rule in sections 1-4 is confirmed by the 2026-27 official files, and every section 5 date is confirmed. Four things are new: a misprint in the 2026-27 general table (Apr. 23/25, 2027); gaps in what the two printed tables cover; three different North/South waterfowl zone lines; and a brant typo. Read with `pdftotext -layout`, with `-bbox` used to settle column placement. Lawbook page numbers are the printed numbers (PDF page = printed + 2).

| Source (under `shooting-hours-sources/ME/`) | Compared with | Result |
|---|---|---|
| `hand/26-MDIFW-30-Legal-Shooting-Hours-2026-27.pdf` (byte-identical to `live/ME01-…`; the same table is on lawbook p. 33 and in the turkey booklet) | All 313 printed days vs. a NOAA Bangor sun at 44.80° N, 68.77° W, −0.833°; the 2025-26 table [A-TBL25] | Opens 296/313 exact and closes 296/313 exact. Every other value is off by 1 min, and each of those sits within 0.1 min of a half-minute rounding point. No coordinate in a 44.78-44.83° N / 68.74-68.80° W grid reproduces all 626 values (best 616). One misprint (below). |
| `hand/26-MDIFW-10-Migratory-Legal-Shooting-Hours_2-2026-27.pdf` (= `live/ME02-…` = lawbook p. 40) | All 131 days vs. computed sun and vs. the general table | Open = general open, and close = general close − 30 min, on all 131 days. Computed: opens 120/131 and closes 128/131 exact, the rest ±1 min. |
| `hand/26-MDIFW-6-Hunting-Season-2026-27.pdf` (= `live/ME09-…`) | [A-SEAS] | **Byte-identical (SHA-256).** Every [A-SEAS] row in section 5 is now live-confirmed. |
| `hand/26-MDIFW-5-HUNTING-LAWBOOK-2026-27.pdf` (= `…-2.pdf` = `live/ME03-…`; 44 pp., modified 2026-10-13) | Sections 1-6 hours claims; section 5 dates | Hours confirmed (list below). Dates match, except the brant typo and the zone line. |
| `hand/26-MDIFW-10-Migratory-stand-alone-2026-27.pdf`, `hand/26-MDIFW-8-Turkey-Standalone-2026-27.pdf` | [A-MIG], turkey row | Dates and hours match the lawbook. The migratory booklet (modified 2026-07-15) still heads rails "(and Gallinules)". |
| `live/ME10-legal-hunting-hours.html` (+ print PDF in `hand/`) | [A-HOURS] | Text identical except that the links now say "2026-2027". |
| `live/ME11-migratory-gamebirds.html` (+ print PDF in `hand/`) | [A-MIG] | Every date identical. The rails heading drops "(and Gallinules)". The second zone-line definition differs (below). |

**Confirmed, with the new source:**
- The Bangor basis, verbatim under both tables: "*Legal hunting hours are based on sunrise/sunset in Bangor, Maine (Eastern Standard Time) and are to be used statewide. Exceptions: Raccoon, Coyote, and Migratory Bird hunting (see separate legal hunting hours for these species)." Header: "This time chart is NOT the sunrise and sunset time table and has already been adjusted to display the actual legal hunting hours." The lawbook copy (p. 33) adds: "Note: This table is not to be used for migratory birds, see page 40. Blank spaces indicate Sundays when hunting is not legal."
- The clock is now stated outright. Migratory table footer: "All times listed through October 31 are Eastern Daylight Time; after that date, they are Eastern Standard Time (for Bangor)." The general table's values are EDT through Oct. 31, 2026 and again from Mar. 15, 2027 (computed), so "(Eastern Standard Time)" is loose wording, as section 1 said. No file states how minutes are rounded. Nearest-minute rounding of Bangor sunrise and sunset fits the tables.
- General 30/30: p. 11 says "may not be hunted from ½ hour after sunset until ½ hour before sunrise the following day. Exceptions: migratory game bird (see page 40), raccoon and coyote (see page 24)."
- Migratory: p. 38 says "from 1/2 hour before sunrise to sunset"; the live page says the same.
- Turkey: p. 23 says "Legal hunting time is from ½ hour before sunrise to ½ hour after sunset." Spring youth days are "April 30, 2027 May 1, 2027" (p. 5 and the turkey booklet).
- Archery: p. 16 says "It is legal to hunt until ½ hour after sunset during both archery deer seasons."
- Sunday: p. 11 says "SUNDAY HUNTING IS ILLEGAL IN MAINE", and p. 12 has the prima-facie equipment rule.
- Lights: p. 15 says "From September 1 to December 15 … from ½ hour after sunset until ½ hour before sunrise".
- Dogs: p. 13 says "may not use a dog to hunt during the period from 1/2 hour after sunset to 1/2 hour before sunrise, except for raccoon" (11, omission 4).
- Coyote: p. 24 says "permitted year-round during daylight hunting hours"; "“At night” means a 1/2 hour after sunset until 1/2 hour before sunrise"; "The use of dogs to hunt coyote at night is prohibited."
- The night-hunt cutoff, "shall cease at midnight each Saturday and resume at 12:01 AM on Monday", is on the live hours page only. The lawbook does not print it.
- Merrymeeting Bay: p. 38 says "one hour after legal shooting time".
- Crows (open question 4) use the general table. Lawbook p. 40 says "Please see legal hunting time table for all other species on page 33", and p. 24 says crows "are neither migratory waterfowl nor migratory game birds".
- Gallinules are closed (11.4): lawbook p. 36 and the live page head the row "Sora & Virgina Rails".

**Differences and new findings:**
- **Misprint in the 2026-27 general table (stand-alone PDF, lawbook p. 33 and turkey booklet alike).**
  - In the April column, Friday Apr. 23, 2027 is blank. Sunday Apr. 25, 2027 carries "5:04 - 8:03" (x-position confirmed with `-bbox`).
  - Under the lawbook's own note ("Blank spaces indicate Sundays"), the table reads as closing a legal Friday and opening a Sunday.
  - Computed Bangor hours for Apr. 23 are 5:08 - 8:00. Seasons open that day: coyote by day, woodchuck, porcupine and red squirrel.
  - The 2025-26 table has no such fault (all 313 non-Sundays present, no Sunday entries).
- **Coverage gaps in the printed tables.**
  - The general table runs Sept. 1, 2026 – Aug. 31, 2027. Aug. 1-31, 2026 (crow, youth and general bear openers, coyote) is in the 2025-26 table only. Its Aug. 31, 2026 entry is "5:26 - 7:44", which matches 11.7(b).
  - The migratory table runs 9/1/26 – 1/30/27, Monday to Saturday. It prints nothing for the falconry duck seasons after Jan. 30, which run to Feb. 4 (North) and Feb. 27, 2027 (South, Coastal) (p. 37).
- **North/South waterfowl zone line: three versions.**
  - Section 5 and the top of the live page use the line through "Route 15 in Bangor".
  - Lawbook p. 38, and a second definition lower on the live page, read: "Starting at the Maine/New Hampshire border in Gilead, Maine at the North Road (44.394417° N/-71.016260°W) … to Route 2 in Bethel. East along route 2 to Route 7 in Newport. South along Route 7 to I-95 in Newport (Exit 157). Northeast along I-95 to I-395 in Bangor …".
  - The ch. 16 filing 2026-130 archive copy (from 11) reads: "West along Route 9 to Route 9B in Eddington … West along I-395 to I-95 in Bangor. Southwest along I-95 to Route 202 … Route 110 in Newfield."
  - The lawbook line moves the western boundary far north (Gilead–Bethel–Newport instead of Augusta–Auburn–Newfield). That changes which waterfowl dates apply across a large area. Hours are unaffected.
- **Brant typo.** Lawbook p. 36 and the migratory booklet print Coastal brant as "December 10, 2026 January 5, 2026". The live page and [A-MIG] print "January 5, 2027".
- **Youth waterfowl days.**
  - The lawbook p. 37 footnote is corrected to "For the September 19, October 17, and December 12 youth days". The live page still says "September 27, October 18, and December 13".
  - Lawbook p. 37 and the booklet print South/Coastal as "September 19, 2026 - October 17, 2026" (a hyphen, so it reads as a range). The rule copy and the live page give two single days.
- **Land rules the sheet did not have** (dates and access, not hours):
  - p. 29, Bureau of Parks and Lands: "General hunting, except where specifically prohibited, is allowed from the day after Labor Day to May 31", and "no hunting allowed in the restricted zone of the Allagash Wilderness Waterway between May 1 and September 30".
  - p. 30 itemizes the closed sanctuaries (the ch. 925 list that section 9 left unitemized).
  - Kennebunk Plains does not appear in the lawbook.

**Still unread:**
- The current live texts of 09-137 ch. 16, 5 and 4 (Kennebunk Plains curfew, boat-launch rule, the zone line in force).
- The federal hunting memorandum (non-duck federal hours, 11.3).
- Live copies of [A-DATES], [A-TURK], [A-OTHER] and [A-GEN] (the lawbook now covers their hours content).
- Tribal ordinances.
- Any 1 M.R.S. §151 year-round-DST notice.
- Refuge-specific rules (the lawbook lists only contacts).

## 13. Current rule chapters (2026-12-07)

The Secretary of State moved its rule files; the old addresses in section 8 return Not Found. The current copies of 09-137 chapters 4, 5 and 16 were fetched on 2026-12-07 from the agency-rules index on the state's alternate official host (`www1.maine.gov/sos/rulemaking/agency-rules/department-inland-fisheries-and-wildlife-rules`) and saved in `shooting-hours-sources/ME/live/`.

- **Ch. 16** (`137c016-2026-211-AMD.docx`; its history ends "September 30, 2026 – Section 16.07 (8.) (B.) (2.) – filing 2026-211"). This is newer than the 2026-130 copy read in section 11.
  - Hours: "In accordance with 12 M.R.S. §11206 legal hunting times for all wild birds and wild animals are from ½ hour before sunrise to ½ hour after sunset." Exceptions: "Migratory game birds. A person may hunt migratory game birds from ½ hour before sunrise to sunset." Coyote and raccoon night hunting by reference to statute.
  - **North/South waterfowl zone line in force:** "Starting at the Maine-New Brunswick border in Baileyville, Maine west along Stony Brook to Route 9 in Baileyville. West along Route 9 to Route 9B in Eddington. West along Route 9B to Route 178 in Brewer. Southwest along Route 178 to Route 15B in Brewer. South along Route 15B to I-395 in Brewer. West along I-395 to I-95 in Bangor. Southwest along I-95 to Route 202 (Exit 109A) in Augusta. Southwest along Route 202 to Route 11 in Auburn. Southwest along Route 11 to Route 110 in Newfield. West along Route 110 to Maine-New Hampshire border." This is the same line as the 2026-130 copy. The lawbook's Gilead–Bethel–Newport line (section 12) is not in the rule.
  - 2026-27 duck, brant and crow seasons by zone are in the chapter and match section 5 on the rows checked (ducks North Sept. 28–Dec. 5, South Oct. 1–10 and Oct. 29–Dec. 26, Coastal Oct. 3–10 and Nov. 5, 2026–Jan. 5, 2027; Coastal brant to Jan. 5, 2027).
- **Ch. 5** (`137c005 - JUL 2025.docx`): Kennebunk Plains WMA, "From May 1 through September 30 each year ... Public use is prohibited between 9:00 p.m. and 6:00 a.m." Confirms the site rule.
- **Ch. 4** (`137c004 - JUL 2025.docx`): saved; contains no "sunrise" or "sunset" text (searched). Not otherwise compared.

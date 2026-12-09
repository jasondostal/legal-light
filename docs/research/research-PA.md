# Pennsylvania: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-05. Every point is tagged **VERIFIED** (I opened the official source in this session; URL, page and a short quote are given) or **UNVERIFIED**. Calculations I did myself are tagged **DERIVED**: the inputs are verified, the arithmetic is mine, and no official source states the result.

## Sources and how they were read

- **[DIG]** Pennsylvania Game Commission (PGC), *Pennsylvania's Hunting & Trapping Digest 2026-27*. https://www.pa.gov/content/dam/copapwp-pagov/en/pgc/documents/hunttrap/law/pa%20game%20hunttrap%20digest%2026-27.pdf. It is linked from the landing page https://www.pa.gov/agencies/pgc/huntingandtrapping/regulations/hunting-trapping-digest. The file is 64 pages and 38.4 MB. The PDF was created 2026-06-02 and the server's Last-Modified is 2026-06-04. The cover reads "HUNTING & TRAPPING DIGEST 2026-27". Citations give the PDF page and, from PDF p. 6 on, the printed page (printed = PDF − 2), e.g. "PDF 12 (p. 10)".
- **[POCKET]** PGC *2026-27 Pocket Guide* (2 pp., created 2026-06-08): https://www.pa.gov/content/dam/copapwp-pagov/en/pgc/documents/hunttrap/law/26-27%20pocket%20guide.pdf
- **[141]** 58 Pa. Code Chapter 141 (Hunting and Trapping), official PDF https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter141/058_0141.pdf (serial pages "No. 621 Aug. 26"; PDF created 2026-08-04). § 141.4 was also read as HTML at https://www.pacodeandbulletin.gov/Display/pacode?file=/secure/pacode/data/058/chapter141/s141.4.html&d=reduce. That page says it "reflects the Pennsylvania Code changes effective through 56 Pa.B. 6640 (October 3, 2026)". Appendix G is on code pp. 141-37 to 141-42 (PDF pp. 41-46).
- **[139]** 58 Pa. Code Chapter 139 (Seasons and Bag Limits), https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter139/058_0139.pdf. § 139.4 is on pp. 139-3 to 139-14 and is headed "2026-2027 OPEN HUNTING AND FURTAKING SEASONS".
- **[135]** 58 Pa. Code Chapter 135 (Lands and Buildings), https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter135/058_0135.pdf
- **[147]** 58 Pa. Code Chapter 147 (Special Permits), https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter147/058_0147.pdf
- **[PAB]** *Pennsylvania Bulletin* Vol. 56, No. 22 (May 30, 2026), Rules and Regulations, https://www.pacodeandbulletin.gov/secure/pabulletin/data/vol56/56-22/56_22_rr.pdf. It contains the final-form rulemakings for § 135.41 (p. 3118), § 139.4 (56 Pa.B. 3119), § 139.5 (56 Pa.B. 3126) and § 141.4 Appendix G (56 Pa.B. 3128-3129).
- **[T34]** Title 34 Pa.C.S. (Game and Wildlife Code), official PDF from the General Assembly: https://www.palegis.us/statutes/consolidated/view-statute?txtType=PDF&ttl=34 (PDF created 2026-11-24).
- **[REL-SEASONS]** PGC news release "FINAL 2026-27 HUNTING SEASONS APPROVED", April 11, 2026: https://www.pa.gov/agencies/pgc/newsroom/final-2026-27-hunting-seasons-approved
- **[REL-MGB]** PGC news release "2026-27 MIGRATORY GAME BIRD SEASON SET", May 28, 2026: https://www.pa.gov/agencies/pgc/newsroom/2026-27-migratory-game-bird-season-set
- **[SPECIAL]** PGC "Special Hunt Applications" page (Middle Creek and Pymatuning): https://www.pa.gov/agencies/pgc/huntingandtrapping/licenses-and-permits/special-hunt-applications
- **Federal**: 49 CFR 71.4 and 71.5, 50 CFR 32.57 (Pennsylvania refuges) and 50 CFR part 20, all read through the eCFR API at the 2026-12-01 point-in-time text. § 32.57 was last amended at 91 FR 56358 (Sept. 1, 2026).
- **GIS**: PGC ArcGIS servers `pgcmaps.pa.gov` and `pgcportal.pa.gov`, queried directly (section 6).

---

## 1. How Pennsylvania turns the sun into legal time

**Headline: Pennsylvania prints a statewide table, and the table is part of the regulation.** The table gives clock times for Philadelphia's sun in weekly rows. Hunters add 4 minutes per whole meridian west of 75°W, up to +20 minutes. The table carries no latitude correction.

- **VERIFIED: the rule text.** [141] § 141.4: "Except as otherwise provided, wild birds and mammals may be hunted 1/2 hour before sunrise to 1/2 hour after sunset as illustrated in Appendix G (relating to hunting hours)."
- **VERIFIED: Appendix G is regulation text, re-adopted every year.** [141] Appendix G, p. 141-38: "HUNTING HOURS TABLE FOR JULY 1, 2026, THROUGH JUNE 30, 2027" (columns "Dates / Begin A.M. / End P.M."). A second table follows on p. 141-40: "MIGRATORY GAME BIRD HUNTING HOURS TABLE FOR JULY 1, 2026, THROUGH JUNE 30, 2027". [PAB] 56 Pa.B. 3128: the commission "amended § 141.4, Appendix G … to replace the current hunting hours table and migratory bird hunting hours table to accurately reflect the dates and hours of legal hunting for the 2026-2027 hunting/trapping license year." The same page records a floor amendment "to correct the times and listings associated with the start of Daylight Savings Time on both hunting hours tables". Order (c), p. 3129: "The effective dates of this final-form rulemaking are July 1, 2026, to June 30, 2027."
- **VERIFIED: the meridian map is in the Code as well as the digest.**
  - The Code version: [141] p. 141-37 (PDF 41) is a full-page image titled "PENNSYLVANIA MERIDIAN MAP". It draws meridian lines labelled 75° to 80°, and each line is labelled "+0 Min.", "+4 Min.", "+8 Min.", "+12 Min.", "+16 Min." or "+20 Min.".
  - The Code gives no written instruction for the map.
  - The written rule appears only in the digest: [DIG] PDF 12 (p. 10): "MERIDIAN MAP Hunting hours begin and end 4 minutes later for each meridian west of the 75th."
  - [DIG] PDF 44 (p. 42), under the migratory table: "Add the minutes from the Meridian Map to the begin/end times on this table."
- **VERIFIED: how the digest draws the correction.** In [DIG] PDF 12 (p. 10) the labels +20, +16, +12, +8, +4 and +0 sit in the **bands between** the meridian lines:
  - +20 west of 80°W
  - +16 between 80° and 79°
  - and so on east, down to +0 between 76° and 75° (plus the sliver east of 75°)
- **DERIVED: the band reading is a floor.** The correction is 4 × floor(west longitude − 75) minutes, at least 0 and at most 20. A point at 79.5°W is west of four meridians (76, 77, 78, 79), so it gets +16, not +18. The Code map labels the lines, not the bands, so it does not settle the in-between case (open question 2).
- **VERIFIED: PGC publishes the meridian lines as GIS.** In the layer `Hunting Hours Guides` (https://pgcmaps.pa.gov/arcgis/rest/services/PGC/NEW_PUBLIC/FeatureServer/46), all six features are straight lines at exactly −75.0000 to −80.0000 longitude. Their `LABLE` values are "75" to "80". There are no band polygons and no offset attribute.
- **VERIFIED: the digest's headline sentence.** [DIG] PDF 12 (p. 10): "LEGAL HUNTING HOURS for all small and big game are from ONE-HALF HOUR BEFORE SUNRISE TO ONE-HALF HOUR AFTER SUNSET." The table and the map sit beside it.
- **VERIFIED: the digest tables match Appendix G.** I extracted all 53 rows of each table from both documents. Every Begin/End value in the digest equals the Code's, for both the general and the migratory table.
- **VERIFIED: table structure.**
  - There are 53 rows per table.
  - The rows run Sunday to Saturday, with partial rows at the ends: "July 1—4" and "June 27—30".
  - Times are prevailing Eastern clock. DST ends in the "Nov. 1—7 **Ends" row (Begin jumps from 6:59 to 6:07) and starts in the "Mar. 14—20 *Begins" row (5:55 to 6:44).
  - Begin times are the same in both tables.
  - The migratory End is exactly 30 minutes earlier than the general End in every row (e.g. Dec. 6-12: 5:05 general vs 4:35 migratory). So the general table is sunset + 30 and the migratory table is sunset + 0.
- **DERIVED: how the table is built. This is my reconstruction; PGC does not state it.**
  - Reference point: **Philadelphia** (City Hall, 39.952°N, 75.164°W).
  - Sun model: standard sunrise and sunset (NOAA algorithm, −0.833° altitude).
  - Each weekly row takes the **latest sunrise of the row's days − 30 min** and the **earliest sunset of the row's days + 30 min** (+ 0 for the migratory table), rounded to the nearest minute.
  - This reproduces 51 of 53 Begin values and 49 of 53 End values exactly; the rest are off by 1 minute.
  - A 40°N 75°W reference fits worse (15/53 and 27/53 exact). Using the first day, the middle day or the mean of each week fits worse still (mean error 3-4 minutes).
  - So each row is the conservative envelope of its week at Philadelphia, and Philadelphia's own longitude (75.16°W) lands in the +0 band.
- **DERIVED: table + meridian correction vs actual local sun** (my computation for every day from July 1, 2026 to June 30, 2027, against local sunrise − 30 and local sunset + 30). Positive = the table is later than local sun.

| Place | Band | Begin (table − local) | End (table − local) |
|---|---|---|---|
| Philadelphia | +0 | −0.5 to +10.0 | −10.0 to +0.5 |
| Scranton | +0 | **−6.5** (Dec. 12) to +9.3 | −13.3 to +2.6 |
| Wilkes-Barre | +0 | **−6.9** (Dec. 12) to +8.1 | −13.9 to +1.2 |
| Milford (Pike) | +0 | −2.8 to +12.6 | −9.7 to **+5.7** (Dec. 13) |
| Harrisburg | +4 | −3.9 to +7.3 | −13.1 to −1.8 |
| Wellsboro | +8 | −6.2 to +11.3 | −12.5 to **+5.1** |
| Coudersport | +12 | −5.1 to +12.5 | −11.4 to **+6.3** |
| Pittsburgh (80.00°W) | +20 | −0.9 to +10.9 | −9.7 to +2.2 |
| Erie | +20 | **−6.6** (Dec. 26) to +12.8 | −12.4 to **+7.2** (Dec. 13) |
| NW corner (42.0°N, 80.52°W) | +20 | **−7.8** to +10.9 | −13.8 to +5.0 |

  - Most of the time the table is more restrictive than local sun: up to ~14 minutes shorter in late summer and fall, because of the weekly envelope.
  - In early winter the table is **more liberal** in the northern tier and the northeast. It can open up to ~8 minutes before local sunrise − 30 and close up to ~7 minutes after local sunset (+30). The cause is latitude: Philadelphia is near the state's southern edge, and the correction ignores latitude.
  - For migratory birds the same deltas apply to sunset. Following the table at Erie on Dec. 13 means shooting ducks ~7 minutes after actual sunset. Federal hours are "one-half hour before sunrise to sunset" (50 CFR 20.117(f), VERIFIED text, below).
- **UNVERIFIED: which governs, the table or the actual sun.** Nothing I found says "sunrise at your location", and nothing says "the table controls". The evidence points both ways:
  - **Toward the table:** Appendix G is adopted by rulemaking each year with specific clock times, and the digest prints those times. [147] § 147.553(a) makes the ag-deer permit valid "during legal hunting hours as set forth in § 141.4 and Chapter 141, Appendix G" (VERIFIED quote).
  - **Toward the sun:** § 141.4's operative words are "1/2 hour before sunrise to 1/2 hour after sunset", and the table only "illustrate[s]" them.
  - Human ruling needed (open question 1).
- **VERIFIED: no sun definition.** No PGC document defines sunrise (upper limb, refraction and so on). The reconstruction above fits the standard −0.833° sun.

## 2. Time zones

- **VERIFIED: all of Pennsylvania is Eastern.** 49 CFR 71.4: "the eastern standard time zone, includes that part of the United States that is west of 67°30′ W. longitude and east of the boundary line described in § 71.5". § 71.5 runs Michigan-Wisconsin, Indiana-Illinois, Kentucky, Tennessee, Georgia-Alabama and Florida, and names no Pennsylvania county. No `tzCounties` or split counties are needed.
- **VERIFIED: the tables are on prevailing Eastern clock with DST built in.** The DST markers are described in section 1. 2026-27 transitions: DST ends Sunday Nov. 1, 2026 and starts Sunday Mar. 14, 2027.
- **UNVERIFIED: the zone of fixed clock times.** The site and permit times (noon turkey close, Middle Creek 1:30 p.m., Pymatuning 12:30 p.m., 3 p.m.) state no zone. They are presumably prevailing Eastern, since there is only one zone.

## 3. Per-game hours (statewide)

"General table" = Appendix G hunting hours table (sunrise − 30 to sunset + 30, Philadelphia-based, plus meridian minutes). "Migratory table" = Appendix G migratory table (sunrise − 30 to sunset, plus meridian minutes).

| Game | Open | Close | Status / source |
|---|---|---|---|
| Deer: all seasons and weapons (archery, muzzleloader, special firearms, regular firearms, extended, flintlock, ag deer control) | sunrise − 30 | sunset + 30 (general table) | **VERIFIED** [141] § 141.4 general rule; [DIG] PDF 12 (p. 10) "for all small and big game". No deer-specific exception in § 141.43. [147] § 147.553(a) ties ag-deer permits to § 141.4 and Appendix G. |
| Bear (archery, muzzleloader, special, regular, extended firearms) | sunrise − 30 | sunset + 30 | **VERIFIED** (same general rule; no bear-specific hours found in [141] Subchapter C or [DIG]) |
| Elk (archery, three firearms segments, conservation/special-license tags) | sunrise − 30 | sunset + 30 | **VERIFIED** (general rule; none elk-specific found) |
| Spring gobbler: youth hunt Apr. 24-25, 2027 | sunrise − 30 | **12 noon** | **VERIFIED** [DIG] PDF 37 (p. 35): "Hunting hours during the April 24-25 youth hunt, and from May 1 to May 15 of the statewide season begin one-half hour before sunrise and end at noon." The Code gives no hours on the junior row of [139] § 139.4: **UNVERIFIED** legal basis (open question 4). |
| Spring gobbler: May 1-15, 2027 | sunrise − 30 | **12 noon** | **VERIFIED** [139] § 139.4 (p. 139-8): "May 1, 2027 – May 15, 2027 May be hunted 1/2 hour before sunrise to 12 noon". [141] § 141.4(3): "Turkey may be hunted 1/2 hour before sunrise to 12 noon from the opening day of the spring gobbler season through the third Saturday" (May 1, 2027 is a Saturday, so the third Saturday is May 15). |
| Spring gobbler: May 16-31, 2027 | sunrise − 30 | **sunset + 30** | **VERIFIED** [139] § 139.4: "May 16, 2027 – May 31, 2027 May be hunted 1/2 hour before sunrise to 1/2 hour after sunset"; § 141.4(3) "for the remainder of the season from 1/2 hour before sunrise to 1/2 hour after sunset". |
| Spring gobbler: "be out of the woods by 1 p.m." | (request, not law) | | **VERIFIED** wording [DIG] PDF 37 (p. 35): "Hunters are asked to be out of the woods by 1 p.m. during those periods." |
| Fall turkey | sunrise − 30 | sunset + 30 | **VERIFIED** (general rule; § 141.4(3) covers only spring) |
| Squirrel, rabbit, ruffed grouse, pheasant, bobwhite quail, snowshoe hare, woodchuck | sunrise − 30 | sunset + 30 | **VERIFIED** general rule ("all small and big game", [DIG] PDF 12). |
| Porcupine | sunrise − 30 | sunset + 30 | **VERIFIED** [DIG] PDF 49 (p. 47): "Porcupines may not be hunted at night." |
| Ducks, geese, coots, mergansers, brant (regular seasons and youth/veteran days) | sunrise − 30 | **sunset** (migratory table) | **VERIFIED** [141] § 141.4(4): "Migratory birds may only be hunted 1/2 hour before sunrise until sunset, except during the snow goose conservation season and the September resident goose season". [DIG] PDF 12 exception 4. [139] § 139.4 migratory exception "(a) Hunting hours in § 141.4". Federal: 50 CFR 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." |
| September Canada goose (Sept. 1-25, 2026) | sunrise − 30 | **sunset + 30** (general table) | **VERIFIED** § 141.4(4) (quote above); [DIG] PDF 44 (p. 42): "Hunting hours during the September Canada goose season are from one-half hour before sunrise until one-half hour after sunset." |
| Youth waterfowl day Sept. 19, 2026 (falls inside the September goose season) | sunrise − 30 | **sunset**, geese included | **VERIFIED** [DIG] PDF 44 (p. 42): "However, hunting hours for all waterfowl end at sunset on Youth Waterfowl Days." PDF 46 (p. 44): "Hunting hours for all migratory birds, including Canada geese, close at sunset on youth waterfowl days." [REL-MGB]: "Hunting hours to close at sunset." Not in § 141.4's text: **UNVERIFIED** legal basis (likely federal youth-day conditions). |
| Light goose regular season (Nov. 6, 2026-Mar. 10, 2027) | sunrise − 30 | sunset | **VERIFIED** (migratory rule; [DIG] PDF 47 (p. 45)) |
| Snow goose conservation season (if held) | sunrise − 30 | **sunset + 30** | **VERIFIED** § 141.4(4); [147] § 147 Subchapter (snow goose permit) "adjusted hunting hours authorized for the snow goose conservation season provided in § 141.4". 2027 season "To be determined following spring population surveys" ([DIG] PDF 47; [REL-MGB]). |
| Mourning dove (all segments) | sunrise − 30 | sunset | **VERIFIED** [DIG] PDF 12 exception 5: "from one-half hour before sunrise until sunset during every segment of dove season". PDF 44: "Hunting hours for the entire dove season are from one-half hour before sunrise until sunset." **No noon opener.** |
| Woodcock, snipe, Virginia and sora rails, gallinules | sunrise − 30 | sunset | **VERIFIED** [DIG] PDF 12 exception 4: "Waterfowl, doves, woodcock, snipe, rails and gallinules may be hunted from one-half hour before sunrise until sunset". |
| Crow (Aug. 20, 2026-Mar. 21, 2027, Thu/Fri/Sat/Sun only) | sunrise − 30 | **unclear: sunset + 30 or sunset** | **UNVERIFIED** close. The crow is not in the digest's exception-4 list, so the general table (sunset + 30) would apply. But § 141.4(4) covers "Migratory birds", and PGC treats crows as migratory birds ([DIG] PDF 47 (p. 45): "Except for crows, migratory bird hunting is closed on Sundays."). Open question 5. |
| Coyote | **any hour** | any hour | **VERIFIED** § 141.4(2): "Raccoon, fox, skunk, opossum, coyote, bobcat and weasel may be hunted any hour, day or night." [DIG] PDF 49 (p. 47): "There is no closed season for the hunting of coyotes. Coyotes may be hunted on Sundays throughout the year." During any big-game season a coyote hunter needs big-game tags for the game in season (and orange) or a furtaker license; this is a licence condition, not an hours limit. |
| Fox, raccoon, opossum, striped skunk, weasel | any hour, **except Nov. 28-Dec. 13, 2026: night only** (sunset + 30 to next sunrise − 30) | | **VERIFIED** § 141.4(2) (quote above). [139] § 139.4 (pp. 139-12/13): "May be hunted any hour, day or night, from Oct. 24—Nov. 27 and Dec. 14—Feb. 21, 2027. May only be hunted from 1/2 hour after sunset to 1/2 hour before sunrise from Nov. 28—Dec. 13". Opossum/skunk/weasel run July 1-Nov. 27 and Dec. 14-June 30, 2027. [DIG] PDF 50 (p. 48): "hunting only may occur after legal hours for deer have closed." |
| Bobcat (hunting Jan. 9-Feb. 3, 2027, permit) | any hour | any hour | **VERIFIED** § 141.4(2). |
| Falconry (small game Sept. 1, 2026-Mar. 31, 2027) | sunrise − 30 | sunset + 30 | **VERIFIED** dates [139] § 139.4 "FALCONRY". Hours: general rule. No falconry-specific hours found (**UNVERIFIED** that none exist elsewhere). Migratory falconry: 50 CFR 20.109(b)(4) "Hawking hours: One-half hour before sunrise until sunset". |
| Starling, English sparrow | general rule assumed | | **VERIFIED** [139] § 139.4 "No closed season"; [REL-SEASONS] "except during the regular firearms deer season". Hours not stated (**UNVERIFIED**). |
| Regulated hunting grounds (pen-reared birds) | sunrise − 30 | sunset | **VERIFIED** [139] § 139.5(b): "Shooting hours are 1/2 hour before sunrise to sunset." The period is "the first Monday in September through the last Saturday in April". |
| Night lights | | | **VERIFIED** [141] § 141.7(a): "Coyotes are added to the list of animals in section 2310(b) of the act … which may be hunted with a light." [DIG] PDF 19 (p. 17): furbearer hunters on foot "may use a handheld light". Statute [T34] § 2311(a)(3)-(4) bars spotlighting game "between the hours of 11 p.m. and sunrise" and at any time during the antlered and antlerless deer rifle seasons (a spotlighting rule, not hunting hours). |

**VERIFIED: what closes during the regular firearms deer season (Nov. 28-Dec. 13, 2026).** [DIG] PDF 12 (p. 10), exception 1: "During the Regular Firearms Deer Season, it is unlawful to take or attempt to take other wild birds or mammals, except coyotes*, bears, small game, migratory waterfowl, feral swine, wild boars and game birds on regulated hunting grounds." This is a species closure, not an hours rule. I did not find its Code citation (**UNVERIFIED** basis). Read literally, it closes crow during those days, although [139] § 139.4 lists crow Aug. 20-Mar. 21 with no gap (open question 6). New for 2026-27, small game stays open during the deer season ([DIG] PDF 3 "Squirrel, ruffed grouse, rabbit, pheasant, bobwhite quail, and woodchuck seasons will remain open during the regular firearms deer season."; [PAB] 56 Pa.B. 3119 "eliminated the closure period for small game seasons during the overlap with regular firearms deer season").

## 4. Date-dependent exceptions (2026-27)

- **VERIFIED: the spring gobbler noon close** runs from the youth hunt (Apr. 24-25, 2027) through May 15, 2027. From May 16 the close is sunset + 30, not sunset. Sources are in section 3.
  - **Conflict in the documents:** [REL-SEASONS] (April 11, 2026) says "From May 1-16, legal hunting hours are one-half hour before sunrise until noon; from May 17-31 … until one-half hour after sunset." The Code (§ 139.4 "May 1 … May 15" / "May 16 … May 31", and § 141.4(3) "through the third Saturday" = May 15) and [DIG] PDF 37 ("from May 1 to May 15") agree with each other.
  - **The Code is the legal text, and May 15 is the last noon day.** The release is wrong or was superseded.
- **VERIFIED: the September goose season** (Sept. 1-25, 2026) runs to sunset + 30, except Sept. 19 (youth day), when it closes at sunset. After Sept. 25, geese go back to the migratory table.
- **VERIFIED: the snow goose conservation season** (if held in 2027) runs to sunset + 30. No dates yet.
- **VERIFIED: night-only furbearer hunting** for fox, raccoon, opossum, skunk and weasel on Nov. 28-Dec. 13, 2026 (the regular firearms deer season). Coyote and bobcat are not restricted, though bobcat is out of season then anyway.
- **VERIFIED: weekday rules.**
  - Crow is open "Thursday, Friday, Saturday and Sunday only" ([139] § 139.4).
  - Migratory game birds are closed every Sunday (below).
  - Controlled areas have their own day lists (section 6).
- **VERIFIED (absence): no opening-day late start and no noon dove opener** in [DIG] or § 141.4. No other mid-season hours change was found.
- **VERIFIED: Dec. 25, 2026 is closed for small game.** [139] § 139.4: squirrel, rabbit, pheasant, quail and woodchuck run "Dec. 24 and Dec. 26"; ruffed grouse closes Dec. 24. Furbearer, coyote and beaver seasons span Dec. 25.

**Sunday hunting in 2026-27**

- **VERIFIED: the statute.** [T34] "§ 2303. Hunting on Sunday prohibited (Repealed). 2025 Repeal. Section 2303 was repealed July 9, 2025, P.L.122, No.36, effective in 60 days." Also "§ 2315. Hunting on Sunday without written permission (Repealed)" (same act). [PAB] p. 3118: "On September 8, 2025, section 1 of the act of July 9, 2025 (P.L. 122, No. 36) (Act 36) became effective. In relevant part, Act 36 repealed the longstanding general prohibition on hunting on Sunday within this Commonwealth."
  - A stray reference remains: [T34] § 2126(a)(8.1), "Fail to obtain written permission to hunt on a Sunday", in the subchapter on killing game to protect property. It looks like a leftover. **UNVERIFIED** effect.
- **VERIFIED: what the Commission authorised.** [PAB] 56 Pa.B. 3119: "the commission included all Sundays within the framework of all hunting seasons throughout the license year, except for migratory birds. This change also closes most seasons on Sunday rather than Saturday". [139] § 139.4 heading: "OPEN SEASON INCLUDES FIRST AND LAST DATES LISTED". The migratory exception: "(c) Hunting on Sunday not authorized." [DIG] PDF 6 (p. 4): "Nearly all 2026-27 Pennsylvania hunting seasons include all Sundays within the season". [DIG] PDF 43/45/47: "Waterfowl hunting is closed on Sundays." / "Except for crows, migratory bird hunting is closed on Sundays."
- **Which Sundays are open, and for what (VERIFIED from the above):**
  - Every Sunday inside a season's dates is open for deer, bear, elk, turkey (spring 2027 included), small game, furbearers, coyote, porcupine, woodchuck and crow.
  - **No Sunday is open** for ducks, geese, brant, coots, mergansers, doves, woodcock, snipe, rails, gallinules or the snow goose conservation season.
  - The migratory date ranges in [REL-MGB] (e.g. "North Zone … Oct. 10-24, and Nov. 17-Jan. 9") include Sundays that are closed.
- **VERIFIED: state parks in five counties.** [DIG] PDF 6 (p. 4): "Sunday hunting is limited in state parks and state preserves within Bucks, Chester, Delaware, Montgomery and Philadelphia counties. On these properties, Sunday hunting is limited to Nov. 15, Nov. 22 and Nov. 29 in areas designated open to hunting." Those are the three Sundays of 2026 in that range. The DCNR rule behind this is **UNVERIFIED** (not opened).
- **VERIFIED: State Game Lands are open on Sundays.** [PAB] p. 3118: the § 135.41 amendment removes the non-hunting Sunday access exception because Sunday is "a day now open to lawful hunting activities".
- **VERIFIED: private land.** Written permission on private land on Sundays is no longer required, only recommended ([DIG] PDF 6: "The requirement within state law for hunters to carry written permission when hunting private land on Sundays has been lifted.").
- **VERIFIED: the decision is revisited yearly.** [DIG] PDF 6 and [REL-MGB] say PGC "will revisit the decision when setting the 2027-28 seasons". [DIG] PDF 6: "If Pennsylvania opens Sunday hunting for migratory game birds, federal rules prohibit ever going back". The federal rule itself is **UNVERIFIED** (I did not find it in 50 CFR 20).

## 5. 2026-27 season dates

All **VERIFIED** from [139] § 139.4 (the legal text), cross-checked against [DIG] PDF 7-9 (pp. 5-7) and [REL-SEASONS]. The migratory dates are from [REL-MGB] and [DIG] PDF 45-47 (pp. 43-45); § 139.4 adopts the federal migratory regulations by reference. Undated fall entries are 2026.

**Wildlife Management Units.** WMUs 1A-5D (22 units).
- [DIG] PDF 11 (p. 9): "Pennsylvania uses WMUs to manage all game, except elk, waterfowl and other migratory game birds … See pa.gov/pgc for larger WMU maps and turn-by-turn descriptions of their boundaries." The written boundary descriptions were not opened (**UNVERIFIED** text). GIS: section 6 (**VERIFIED**, 22 polygons).
- Seasons that vary by WMU: archery deer, extended firearms deer, archery bear, extended firearms bear, fall turkey, bobcat, fisher, river otter and beaver limits.

**Duck zones (VERIFIED, [DIG] PDF 45 (p. 43)):**
- "Lake Erie Zone: Lake Erie, Presque Isle and the area within 150 yards of the Lake Erie shoreline."
- "Northwest Zone: The area bounded on the north by the Lake Erie Zone and including all of Erie and Crawford counties and all of Mercer and Venango counties north of I-80."
- "North Zone: The area east of the Northwest Zone and north of I-80 to Route 220, north from I-80 to I-180, north and east of I-180 from Route 220 to I-80, north of I-80 from I-180 to the Delaware River."
- "South Zone: All of state not in the Lake Erie, Northwest and North Zones."

**Goose zones (VERIFIED, [DIG] PDF 46 (p. 44); [REL-MGB]):**
- "Atlantic Population Zone: The area east of SR 97 from Maryland State Line to the intersection of SR 194, east of SR 194 to intersection of US Route 30, south of US Route 30 to SR 441, east of SR 441 to SR 743, east of SR 743 to intersection of I-81, east of I-81 to intersection of I-80, south of I-80 to New Jersey state line."
- "Resident Population Zone: All of Pennsylvania except for the Atlantic Population Zone." (The Southern James Bay zone "has been dissolved".)
- Exception areas: western Crawford/NW Mercer (south of SR 198 …) and Lancaster/Lebanon (north of the Turnpike …).

| Season | Dates (2026-27) |
|---|---|
| **Ducks, sea ducks, coots, mergansers (Sundays closed)** | Lake Erie Nov. 2-Jan. 9; Northwest Oct. 10-Nov. 27 and Dec. 21-Jan. 9; North Oct. 10-24 and Nov. 17-Jan. 9; South Oct. 10-17 and Nov. 18-Jan. 18 |
| Youth-only waterfowl day | Sept. 19 (statewide) |
| Youth/veteran/active-military days | Lake Erie Oct. 24; Northwest Sept. 26; North Oct. 31; South Nov. 7 |
| Veteran/active-military days | Jan. 16 (Lake Erie, Northwest, North); Jan. 23 (South) |
| Canada goose (incl. white-fronted), Resident Population Zone | Sept. 1-25; Oct. 24-Nov. 27, Dec. 15-Jan. 18, Jan. 29-Feb. 20. Western Crawford/NW Mercer exception area: Sept. 1-12. Closed to September hunting on SGL 214 and in the SGL 46 exception area. |
| Canada goose, Atlantic Population Zone | Sept. 1-25; Nov. 21-27 and Dec. 4-Jan. 18 |
| Brant | Oct. 10-Nov. 13 |
| Light geese, regular (both zones) | Nov. 6-Mar. 10, 2027 |
| Snow goose conservation season 2027 | **not set** ("To be determined following spring population surveys") |
| Mourning dove | Sept. 1-Nov. 27 and Dec. 18-Jan. 2, 2027 |
| Woodcock; Wilson's snipe | Oct. 17-Dec. 8 |
| Virginia/sora rails; gallinules | Sept. 1-Nov. 20 |
| Crow | Aug. 20-Mar. 21, 2027 (Thu-Sun only) |
| Squirrel | junior Sept. 12-27; Sept. 12-Dec. 24 and Dec. 26-Feb. 28, 2027 |
| Ruffed grouse | Oct. 17-Dec. 24 |
| Rabbit | junior/mentored ≤16 Oct. 3-18; Oct. 17-Dec. 24 and Dec. 26-Feb. 28, 2027 |
| Pheasant | junior/mentored Oct. 10-18; Oct. 24-Dec. 24 and Dec. 26-Feb. 28, 2027 (wild pheasant recovery areas only by executive order) |
| Bobwhite quail | Sept. 1-Dec. 24 and Dec. 26-Mar. 31, 2027 (none in the Letterkenny focus area) |
| Woodchuck | July 1-Dec. 24 and Dec. 26-June 30, 2027 |
| Snowshoe hare | Dec. 26-31 |
| Fall turkey | WMUs 1A, 2G, 3A, 4A, 4B, 4D Oct. 31-Nov. 15; 1B, 3D, 4C, 4E Oct. 31-Nov. 8; 2A, 2F, 3B, 3C Oct. 31-Nov. 15 and Nov. 25-27; 2B, 2C, 2D, 2E Oct. 31-Nov. 20 and Nov. 25-27; 5A, 5B Oct. 31-Nov. 3; 5C, 5D closed |
| Spring gobbler 2027 | junior/mentored ≤16 Apr. 24-25; statewide May 1-31 (noon close through May 15) |
| Deer, archery | WMUs 2B, 5C, 5D Sept. 19-Nov. 27 and Dec. 26-Jan. 24, 2027; all other WMUs Oct. 3-Nov. 20 and Dec. 26-Jan. 24, 2027 |
| Deer, muzzleloader (antlerless) | Oct. 17-25 |
| Deer, special firearms (antlerless; junior, senior, mentored, disabled-permit, active duty) | Oct. 22-25 |
| Deer, regular firearms | Nov. 28-Dec. 13 (statewide) |
| Deer, extended firearms (antlerless) | DMAP properties Dec. 26-Jan. 24, 2027; WMUs 4A, 4C, 4D, 5A Dec. 26-Jan. 18, 2027; WMUs 2B, 5C, 5D Dec. 26-Jan. 24, 2027 |
| Deer, flintlock | Dec. 26-Jan. 24, 2027 |
| Deer, agricultural deer control | Aug. 1, 2026-Apr. 15, 2027 |
| Bear, archery | WMUs 2B, 5C, 5D Sept. 19-Nov. 27; 3C, 3D, 5B Oct. 3-Nov. 20; all other WMUs Oct. 17-25 |
| Bear, muzzleloader and special firearms | Oct. 22-25 |
| Bear, regular firearms | Nov. 21-24 |
| Bear, extended firearms | WMUs 2B, 5B, 5C, 5D Nov. 28-Dec. 13; 3A, 3B, 3C, 3D, 4C, 4E, 5A Nov. 28-Dec. 6 |
| Elk | conservation/special-license tags July 1-Nov. 8; archery Sept. 12-27; firearms Oct. 3-11, Oct. 31-Nov. 8, Jan. 9-17, 2027 |
| Furbearer hunting | coyote no closed season; fox, raccoon Oct. 24-Feb. 21, 2027; opossum, skunk, weasel July 1-June 30, 2027; bobcat (listed WMUs) Jan. 9-Feb. 3, 2027; porcupine Oct. 10-Nov. 27, Dec. 14-24, Dec. 26-Jan. 31, 2027 |
| Furbearer trapping | coyote, fox, raccoon, opossum, skunk, weasel Oct. 24-Feb. 21, 2027 (cable restraints Dec. 26-Feb. 21); mink, muskrat Nov. 21-Jan. 10, 2027; beaver Dec. 19-Mar. 31, 2027; bobcat, fisher Dec. 19-Jan. 10, 2027; river otter Feb. 13-21, 2027 |

## 6. Land with its own hours or closures

**Special Wildlife Management Areas (VERIFIED, [135] § 135.101(c)):**
- "(1) Middle Creek Wildlife Management Area. The area otherwise known as State Game Land No. 46 … Lancaster County and … Lebanon County."
- "(2) Pymatuning Wildlife Management Area. The area otherwise known as State Game Land No. 214 … Crawford County."
- "(3) Poquessing Creek Wildlife Management Area … State Game Land No. 339 … Philadelphia County."

Inside them:
- § 135.102: propagation areas are "generally closed to public access", and public recreation areas are closed to hunting.
- § 135.105: "A person hunting game or wildlife within a controlled hunting area shall comply with the hunting hours provisions set forth in § 141.4 (relating to hunting hours) **or as specified on their access permit**."
- So the controlled-area hours below bind through the access permit.

**Middle Creek WMA (SGL 46), controlled area. VERIFIED, [SPECIAL]:**
- Waterfowl: "Middle Creek hunts take place on Tuesdays, Thursdays, and Saturdays ONLY during the Atlantic Population Goose Season, except for the Youth Waterfowl Hunt day". For 2026-27 that is Nov. 21-27 and Dec. 4, 2026-Jan. 18, 2027 (Sundays closed anyway). "Hunters may arrive for their hunt starting at 5:00 AM. All shooting must end by 1:30 PM."
- Archery deer (Oct. 3-10, Oct. 17-24, Oct. 30-Nov. 6, 2026): "Hunting hours are as stated in the Pennsylvania Hunting and Trapping Digest."
- Late flintlock/archery deer, Wednesday Jan. 6, 2027: "Hunting hours are from legal shooting time on your hunt day until 3:00 PM."
- A controlled dove hunt is mentioned, but no hours are given (**UNVERIFIED**).
- Public hunting areas at Middle Creek follow statewide hours. They have goose bag limits ([DIG] PDF 46). September goose is closed in the controlled areas.

**Pymatuning WMA (SGL 214), controlled area. VERIFIED, [SPECIAL]:**
- Goose blinds: "Hunt Days: Monday, Wednesday, Friday and Saturday". 1st half Oct. 26-Nov. 27; 2nd half Dec. 14-Jan. 16, 2027; youth-only Oct. 24; veterans Nov. 11. "Shooting must end at 12:30 PM".
- Controlled duck areas J and L: "Shooting must end at 12:30 PM". The dates were not captured (**UNVERIFIED**).
- Controlled deer hunt, weeks Oct. 5-10, 12-17, 19-24, 26-31 and Dec. 28-Jan. 2, Jan. 4-9, 2027, marked "NO SUNDAY HUNTING": "Hunting hours begin each day at 12:30 PM and end at the close of legal hunting hours." This is a **fixed clock open**.
- Youth turkey hunt hours were not captured (**UNVERIFIED**).

**Propagation areas elsewhere. VERIFIED, [135] § 135.161:**
- "Entry is prohibited, except as authorized by Commission personnel."
- "The Director may authorize the opening of a propagation area for purposes of hunting". These are closures, not hours.
- **UNVERIFIED:** a statewide list or GIS layer of propagation areas (none found).

**State Game Lands in general:**
- **VERIFIED:** no SGL-specific hours rule in [135] (searched for sunrise, sunset, noon, a.m./p.m.). The only clock times are the shooting ranges: "Rifle and handgun ranges are open from 8 a.m., prevailing time, until sunset Monday through Saturday and from 12 noon to sunset Sunday" (§ 135.181; [DIG] PDF 20 (p. 18)). That is range use, not hunting.
- **VERIFIED:** non-hunters must wear orange on SGLs Oct. 1-Jan. 31 and Apr. 20-May 31 ([DIG] PDF 3).

**National Wildlife Refuges. VERIFIED, 50 CFR 32.57:**
- **Cherry Valley NWR** (Monroe/Northampton):
  - Migratory birds: "Hunters may enter the refuge 2 hours before legal shooting time and must leave no later than 2 hours after legal shooting time."
  - Upland and furbearers: "We prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise the following day."
  - Big game: deer, bear and turkey with a refuge permit.
- **Erie NWR** (Crawford):
  - Migratory and upland hunting and scouting "from September 1 through the end of February".
  - Upland/furbearers: "We prohibit night hunting. Hunters may access the refuge 2 hours before sunrise and must leave no later than 2 hours after sunset."
  - Big game (deer, bear, turkey, feral hog): (b)(3)(ii) imports only (b)(1)(iv) (dogs). The night ban sits under upland, (b)(2)(iv). **UNVERIFIED** whether the night ban reaches big game; read literally, it does not.
- **John Heinz NWR at Tinicum**: archery-only deer with a refuge permit. No migratory or upland hunting.
- **Ohio River Islands NWR**: "Refer to § 32.67(b)". Not opened (**UNVERIFIED**).

**Other federal and military land:**
- Letterkenny Army Depot, New Cumberland Army Depot and Fort Detrick Raven Rock: deer "on days established by the United States Department of the Army" ([139] § 139.4, **VERIFIED**).
- Fort Indiantown Gap, Allegheny National Forest and Corps lakes: not researched (**UNVERIFIED**).

**State parks:**
- Sunday limits in the five southeast counties are covered in section 4 (**VERIFIED** digest text).
- No other park hours were found (**UNVERIFIED**).

**GIS layers. All VERIFIED to exist and answer queries on 2026-12-05:**

| What | Service / layer | Notes |
|---|---|---|
| Meridian lines (75-80°W) | https://pgcmaps.pa.gov/arcgis/rest/services/PGC/NEW_PUBLIC/FeatureServer/46 `Hunting Hours Guides` | 6 polylines; field `LABLE` "75" to "80". Lines only; the bands must be derived. |
| State Game Lands polygons | https://pgcportal.pa.gov/arcgis/rest/services/GIS/Lookup/MapServer/300 `PGC State Game Lands` | 397 features; fields `SGL`, `NAME`, `ACRES`, `last_edited_date` (latest edit 2026-07-10). SGL 46 = 5,914.6 ac, SGL 214 = 9,660.9 ac, SGL 339 = 17.9 ac. Whole game lands only; no controlled, propagation or public-hunting subdivisions. (The `NEW_PUBLIC` layers 17/18 "SGL Boundaries" return 0 features to anonymous queries.) |
| Wildlife Management Units | `GIS/Lookup/MapServer/302` (also `NEW_PUBLIC/FeatureServer/23`, field `WMU_ID`) | 22 polygons |
| Duck zones | `GIS/Lookup/MapServer/312` (also `NEW_PUBLIC/FeatureServer/35`) | 4: Lake Erie, Northwest, North, South |
| Goose zones | `GIS/Lookup/MapServer/313` (also `NEW_PUBLIC/FeatureServer/38`) | RP, AP |
| "Controlled Goose Areas" | `GIS/Lookup/MapServer/314` (also `NEW_PUBLIC/FeatureServer/37`) | 2 features, "Western CrawfordCnty" and "Lancaster/Lebanon": these are the goose **exception areas**, NOT the Middle Creek/Pymatuning controlled hunting areas. Restriction text "Refer to the Hunting Digest". |
| Special Regulations Areas | `GIS/Lookup/MapServer/308` | 6 counties (Allegheny + SE); device rules, no hours |
| Elk Hunt Zones | `GIS/Lookup/MapServer/310` | reconfigured for 2026-27 ([REL-SEASONS]) |
| USFWS refuges | https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 | returns ERIE NWR (`LIT` ERE) and JOHN HEINZ NWR (`LIT` TCM) |
| Middle Creek / Pymatuning controlled, propagation and public areas | **none found** | PDF maps only, e.g. the 2025 Middle Creek blind map linked from [SPECIAL] |

## 7. Validity and publication timing

- **VERIFIED: the license year runs July 1 to June 30.**
  - Appendix G's title: "FOR JULY 1, 2026, THROUGH JUNE 30, 2027".
  - [PAB] Appendix G order (c): "effective dates … July 1, 2026, to June 30, 2027". § 141.4's and § 139.4's source notes give the same window ("effective July 1, 2026, to June 30, 2027").
  - Woodchuck and opossum seasons run "July 1 … June 30, 2027".
  - **This does not match the app's Aug. 1, 2026-July 31, 2027 window.** July 2027 belongs to the 2027-28 license year, whose Appendix G table and § 139.4 are not yet adopted.
- **VERIFIED: the 2026-27 adoption timeline.**
  - Final seasons were approved at the April 11, 2026 board meeting ([REL-SEASONS]; [PAB]).
  - The Appendix G proposal was published at "56 Pa.B. 1831 (April 4, 2026)". The final rule was published May 30, 2026 (56 Pa.B. 3128) and took effect July 1, 2026.
  - Migratory seasons were announced May 28, 2026 ([REL-MGB]).
  - The digest PDF was created June 2, 2026 (Last-Modified June 4). Licenses went on sale "8 a.m. on June 22" ([REL-SEASONS]).
- **UNVERIFIED: preliminary seasons are approved in January.** A search hit titled "PRELIMINARY 2026-27 HUNTING SEASONS AND BAG LIMITS APPROVED" was not opened. Expect 2027-28 preliminary seasons around January 2027, final around April 2027, and the Appendix G table in the Pa. Bulletin in late May 2027.
- **VERIFIED: Appendix G is a one-year regulation.** Its source note lists a new amendment every year, each "effective July 1 … to June 30" of the next year. The table is recomputed each license year, so it cannot be carried forward.
- **VERIFIED: the fallback rule if no seasons are set.** [T34] § 2102(b)(2): if the commission fails to set seasons, last year's apply, and "all seasons shall open and close one calendar day earlier than the previous license year". This is about seasons; it says nothing about the hours table.
- **VERIFIED: pending migratory decisions.** The snow goose conservation season decision is pending ("will be made after spring 2026 population surveys", [REL-MGB]). The 2027 season is "To be determined" ([DIG] PDF 47).
- **UNVERIFIED: mid-season changes.** No emergency or mid-season hours changes were found. I did not check executive orders, for example on wild pheasant recovery areas.

## 8. Official source list (pollable)

1. Digest landing page (stable): https://www.pa.gov/agencies/pgc/huntingandtrapping/regulations/hunting-trapping-digest. The PDF filename changes every year (2025-26 was `2025-26%20hunttrap%20digest%206-4%20lr%20webmobile%20updated.pdf`; 2026-27 is `pa%20game%20hunttrap%20digest%2026-27.pdf`), so poll the landing page for the `.pdf` link.
2. Pocket guide: https://www.pa.gov/content/dam/copapwp-pagov/en/pgc/documents/hunttrap/law/26-27%20pocket%20guide.pdf
3. 58 Pa. Code § 141.4 (HTML): https://www.pacodeandbulletin.gov/Display/pacode?file=/secure/pacode/data/058/chapter141/s141.4.html&d=reduce. Appendix G is only in the chapter PDF: https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter141/058_0141.pdf
4. 58 Pa. Code § 139.4 (chapter PDF): https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter139/058_0139.pdf
5. 58 Pa. Code Ch. 135 (lands; special WMAs): https://www.pacodeandbulletin.gov/secure/pacode/data/058/chapter135/058_0135.pdf
6. Pennsylvania Bulletin issues: https://www.pacodeandbulletin.gov/secure/pabulletin/data/vol{V}/{V}-{N}/{V}_{N}_rr.pdf (rules) and the proposed-rulemaking sections. Watch for the Game Commission's Appendix G proposal around April and final around late May.
7. PGC newsroom: https://www.pa.gov/agencies/pgc/newsroom (season approvals, migratory seasons, snow goose decision)
8. PGC seasons page: https://www.pa.gov/agencies/pgc/huntingandtrapping/regulations/seasons-and-bag-limits (linked, not opened)
9. Special hunts (Middle Creek, Pymatuning): https://www.pa.gov/agencies/pgc/huntingandtrapping/licenses-and-permits/special-hunt-applications
10. Title 34 Pa.C.S. PDF: https://www.palegis.us/statutes/consolidated/view-statute?txtType=PDF&ttl=34
11. 50 CFR 32.57: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.57
12. 49 CFR 71.4: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.4
13. GIS: https://pgcmaps.pa.gov/arcgis/rest/services/PGC/NEW_PUBLIC/FeatureServer (layers 23, 35, 37, 38, 46) and https://pgcportal.pa.gov/arcgis/rest/services/GIS/Lookup/MapServer (layers 300, 302, 308, 310, 312, 313, 314)

## 9. Open questions / not verified

1. **Table or sun: which binds?** § 141.4 says "sunrise … sunset as illustrated in Appendix G". Appendix G prints Philadelphia-based weekly clock times, and the meridian minutes come from the digest's text plus a Code map image. I found no statement either way. Table + correction is mostly more restrictive than local sun. But in December in the northern tier and northeast it opens up to ~8 minutes earlier and closes up to ~7 minutes later than local sun (section 1 table). For migratory birds that late close may exceed the federal "sunset". Ruling needed: show the table time, the local-sun time, or the stricter of the two?
2. **Meridian correction between the lines.** The digest's bands imply floor (+0 for 75.0-75.99°W, +4 for 76.0-76.99, and so on). The Code map labels only the lines, and the digest's text ("for each meridian west of the 75th") also fits floor. Interpolation (+2 at 75.5°W) is not supported by any text, but it is not excluded either. Points east of 75°W: +0 (digest band), not negative. Points exactly on a line (Pittsburgh is ~80.00°W) jump by 4 minutes.
3. **Is the reconstruction exact?** Philadelphia, weekly envelope, nearest-minute rounding reproduces 100 of 106 values exactly; the other 6 are within 1 minute. For the app this does not matter if the printed rows are used verbatim. It matters only for computing 2027-28 before PGC publishes, which should not be done.
4. **Youth spring gobbler hours basis.** The noon close on Apr. 24-25, 2027 is in the digest but not on the § 139.4 junior row. Read literally, § 141.4(3) ("from the opening day of the spring gobbler season through the third Saturday") would move the third Saturday to May 8 if the youth day counted as opening day. § 139.4's explicit May 1-15 row controls the statewide season. The PGC release's "May 1-16" conflicts with both and is treated as an error.
5. **Crow close: sunset or sunset + 30?** § 141.4(4) puts migratory birds on sunset, and PGC groups crows with migratory birds for the Sunday rule. But the digest's exception 4, which lists the migratory species that stop at sunset, omits crow.
6. **Crow (and other non-small-game wildlife) during the regular firearms deer season.** Digest exception 1 closes them; § 139.4 shows no gap. The Code basis for exception 1 was not found.
7. **Youth waterfowl day sunset close for geese** inside the September goose season: stated by PGC, but not in § 141.4. The likely federal basis was not checked.
8. **Snow goose conservation season 2027**: not decided.
9. **Pymatuning duck-area dates, youth turkey hours, and Middle Creek dove hunt hours**: not captured. The controlled-area boundaries have no public GIS.
10. **Erie NWR night ban** for big game: wording ambiguous. Ohio River Islands NWR (§ 32.67(b)) not read.
11. **DCNR rule** behind the five-county state park Sunday limit: not opened. Other state-park hours: not researched.
12. **WMU written boundary descriptions**: not opened (GIS verified).
13. **Zone of fixed clock times** (noon, 12:30, 1:30, 3 p.m.): presumably prevailing Eastern; not stated.
14. **July 2027**: the 2027-28 license year; no table or seasons exist yet.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: lines 329-512 (IA, SD, IN, OH drafts), plus the WI (78-115) and MI (255-319) entries and the `miHours`/`adjustFor`/`boundMin` helpers (544-661).

**Fits existing shapes**

- **Time zone:** `tz: 'ET'` with no `tzCounties` and no `tzSplit`, like Ohio. MI already shows how an Eastern printed table maps onto engine Central minutes (`row + zmin - 60`).
- **A printed table with begin/end already offset:** this is the MI `mitable` model. `tables: { general: { start, am, pm }, migratory: { start, am, pm } }`, one value per day.
  - PA's 53 weekly rows unroll mechanically to 365 daily values for July 1, 2026 to June 30, 2027 (every day in a row gets that row's times).
  - The app needs Aug. 1, 2026 to June 30, 2027.
  - Rules then pick a table: deer, bear, elk, fall turkey, small game, porcupine and September goose → `general`; ducks, geese, doves, woodcock, snipe, rails and regulated hunting grounds → `migratory`.
- **Zone minutes added to the printed time:** MI's `zoneMin` concept, with values 0/4/8/12/16/20.
- **Spring gobbler:** `season: [D(2027,4,24), D(2027,5,31)]`; noon close from Apr. 24 to May 15 as `adjust: [{ from: D(2027,4,24), to: D(2027,5,15), close: CLOCK(12), why: … }]`; otherwise the general table close (sunset + 30). Like Ohio's spring turkey, minus the county scoping. **But see the misfit below about `adjust` in table mode.**
- **No-hours rule:** `{ id: 'nohours', none: true }` for coyote and bobcat, and for fox, raccoon, opossum, skunk and weasel outside Nov. 28-Dec. 13. The night-only window can go in the note, as WI/MN/OH do for their exceptions.
- **Season windows with gaps:** the Dec. 25 small-game gap and two-segment seasons use the existing `season: [[…],[…]]` lists.
- **Zone layers:** 4 duck zones, 2 goose zones and 22 WMUs, all with official PGC polygons (section 6), the same as the ND units and the IN waterfowl zones.
- **Sites:**
  - Middle Creek waterfowl (1:30 p.m. close, Tue/Thu/Sat, AP goose season windows) and Pymatuning goose (12:30 p.m. close, Mon/Wed/Fri/Sat, two windows) fit `siteRules` `{ rules, windows, close: CLOCK(…) , text }`. `weekdays: true` exists for WI.
  - The polygon would be all of SGL 46 / SGL 214 from `GIS/Lookup/300`, so these must stay warnings: the controlled areas are a fraction of each game land.
  - Federal refuges (Erie, Cherry Valley: no night hunting) are notes, as in IA/OH.
- **Fidelity:** `fidelity: 'table'` with text along the lines of "the Game Commission's 2026-27 Appendix G table (Philadelphia's sun, weekly) plus 4 minutes per meridian west of 75°".

**Needs something new**

1. **Zone by longitude, not county.** The meridians cut counties (on the map: Erie and Allegheny at 80°, Luzerne and Columbia at 76°, Pike and Bucks at 75°). MI's `miZone` looks up the county, so it cannot be reused. Needed: `zoneMinutes = 4 * clamp(floor(-lon - 75), 0, 5)`, applied before or after the table lookup, plus a "near a meridian" warning like MI's `miLineKm`. The PGC meridian layer is the source of truth for the lines.
2. **`adjust` is ignored in the `mitable` path.** `miHours` returns `why: null` and never calls `adjustFor`. PA needs dated overrides on table-based rules:
   - the turkey noon close
   - the Sept. 19 youth-day goose close at sunset, i.e. switching that day from the general table to the migratory table, or a dated `tableOff: [0, -30]`
   - the September goose → migratory switch after Sept. 25
   
   Either teach `miHours` to apply `adjust` (clock bounds and dated table or offset switches) or add a PA method.
3. **Weekday closures.** "Closed on Sundays" for every migratory rule and "Thursday-Sunday only" for crow. `adjust.days` can only change open/close bounds; it cannot say "closed today". `season` has no weekday filter. Needed: something like `closedDays: [0]` (or `openDays: [4,5,6,0]`) that makes the season read closed, with a reason.
4. **The inverted night window.** Fox, raccoon, opossum, skunk and weasel on Nov. 28-Dec. 13 may be hunted only from sunset + 30 to the next sunrise − 30, which is the complement of the general table. No existing rule shape opens at night. A note will do unless the page should compute it.
5. **WMU-scoped seasons.** Fall turkey, archery deer and bear, and extended firearms seasons differ by WMU. `adjust` supports `counties`/`exceptCounties`, but WMUs are not counties. Needed: zone-scoped season windows, keyed to the WMU polygon, or leave them in notes.
6. **The regulation window.** `REGS_2026` (Aug. 1, 2026-July 31, 2027) runs a month past PA's license year (ends June 30, 2027). There is **no 2027-28 table or season list for July 2027**, and the table is one-year law that changes every year. PA needs `regs.through = D(2027, 6, 30)` with July 2027 handled like any out-of-window date (general rule only; and decide whether that means local sun, since there is no table). Or the shared window has to become per-state.
7. **The table-vs-sun ruling (open question 1) may need a dual display.** The engine's `local` field already carries local sun alongside table results. If the ruling is "stricter of the two", the open would be max(table, local) and the close min(table, local): a new combinator.
8. **A site rule with a clock open.** The Pymatuning controlled deer hunt opens at 12:30 p.m. and closes at the end of legal hours, Mon-Sat only. Existing `siteRules` examples carry only `close`. Needed: `open` support, or text only.
9. **Fixed clock caps tied to permits** (Middle Creek Jan. 6 flintlock until 3 p.m.; controlled areas "as specified on their access permit"). These are one-day, permit-holder-only rules. Notes, not headline times.

## Zones 2026-12-08

Zone job, ruling B16. The duck zone layer is drawn, and the youth, veterans and military waterfowl days are placed by it.

- **Layer**: PGC `PGC_Hunting_Boundaries` FeatureServer 304, https://services1.arcgis.com/k8yxvICm95iIFicb/arcgis/rest/services/PGC_Hunting_Boundaries/FeatureServer/304 ("PGC Duck Zones", data edited 2026-11-19). It has 4 features, `name` = Lake Erie Zone, Northwest Zone, North Zone and South Zone. The generator added it as `pa_duck` and asks only for `name`. The layer has no description or caveat.
- **Proof (VERIFIED)** against the [DIG] p. 43 zone text in section 5, using Census 2023 county shapes and Gazetteer place points:
  - Northwest holds 100% of Crawford, 98.5% of Erie (the other 1.4% is the Lake Erie Zone: Presque Isle and the shore strip), 97% of Venango and 80.5% of Mercer. The rest of those two counties is South, cut by I-80.
  - North holds 100% of Warren, Forest, Potter, Wayne and Pike. Lawrence, Butler, Union and Snyder are 100% South.
  - The Northwest/North line follows the Crawford-Warren and Venango-Forest county lines: a point 0.6 km each side of the Crawford-Warren line reads Northwest and North.
  - On the North/South line: Stroudsburg is 0.19 km and White Haven 0.31 km from it (I-80); Delaware Water Gap is 1.07 km (I-80 to the Delaware River); Mill Hall is 0.58 km (I-80 to US 220); Jersey Shore is 0.77 km and Williamsport 0.94 km (US 220 to I-180).
  - Union County, between US 220 and I-180 south of I-180, is all South, as the text's "north and east of I-180" requires.
  - **Possible coarseness**: near Montoursville (1.44 km) and Muncy (1.57 km) the layer's line runs north of the town points, both of which read South. From memory, not a source on disk, I-180 runs along the south edge of Montoursville, which would put the town in North. A road layer would settle it. The layer is fairly coarse: 895 vertices for the whole North Zone.
- **Season**: rule `waterfowl` covers ducks, geese, brant, coots, mergansers, doves, woodcock, snipe, rails and gallinules. Doves and rails from Sept. 1 and light geese Nov. 6-Mar. 10 run statewide and cover every duck zone's dates. The rule's season is therefore one window, Sept. 1, 2026-Mar. 10, 2027, the same in every zone, and is not split by zone. Sundays stay closed by the existing `adjust`.
- **Told days** (section 5, [REL-MGB], [DIG] pp. 43-45): youth, veterans and active military days Northwest Sept. 26, Lake Erie Oct. 24, North Oct. 31 and South Nov. 7; veterans and active military days Jan. 16 (Lake Erie, Northwest, North) and Jan. 23 (South). All of them fall on Saturdays. The statewide youth-only day Sept. 19 stays as it was.
- **Caveat in the state note**: the Lake Erie Zone reaches only 150 yards inland, which is finer than the generalized map (simplified to about 500 m) can show.
- **Checks** are in scripts/shooting-hours-checks/PA.mjs.

## Season audit fixes 2026-12-09

- September goose, western Crawford / NW Mercer exception area (Sept. 1-12, section 5 table): new question `goosearea` (first answer: the exception area, the stricter). Only Crawford and Mercer act on it: in the exception area Sept. 13-25 shows closed (the Sept. 19 youth day too, the stricter); anywhere else the season runs to Sept. 25. The Lancaster/Lebanon exception area: the sheet gives the area, not its September dates (and says SGL 46 area is closed to September hunting); left in words in the note, not changed. The page was not re-read (no digest on disk, no web); the dates are the sheet's VERIFIED row.
- Fall turkey by WMU (section 5 table): no WMU layer is drawn, so a question `turkeywmu` with six WMU groups; first answer WMU 5C/5D (no fall season), the strictest, then 5A/5B (Oct. 31-Nov. 3), 1B/3D/4C/4E (to Nov. 8), 1A/2G/3A/4A/4B/4D (to Nov. 15), 2A/2F/3B/3C (to Nov. 15 and Nov. 25-27), 2B-2E (to Nov. 20 and Nov. 25-27). Each answer closes the days the group's dates leave out inside the widest window. The nesting is a property of the sheet's dates, checked by the standing stricter-first audit. Spring gobbler is not touched. Also added `_spots` for the choices audit.

## Group picks by state (X41) 2026-12-09

Owner's decision X41: game the state treats as its own hunt with its own season gets its own pick. The `waterfowl` pick (one span Sept. 1-Mar. 10) carried dove, woodcock, snipe, rails and gallinules, so those birds showed in season on days the law closes them. Changed in the LIVE block of public/shooting-hours-states.js:

- **`waterfowl`** keeps ducks, coots, mergansers, geese and brant. Season is the union of their dates only (section 5): the youth day Sept. 19 (statewide), the Northwest youth, veterans and military day Sept. 26, then Oct. 10 (Northwest ducks, brant) to Mar. 10 (light geese). Brant Oct. 10-Nov. 13 and light geese Nov. 6-Mar. 10 run in every zone, so the span is the same everywhere and is not split by zone. Sundays stay closed. The Sept. 19 told-day sentence no longer says "Doves and rails are open to everyone".
- **`dove`** (kind dove): Sept. 1-Nov. 27 and Dec. 18-Jan. 2, 2027. Same hours, no noon opener, Sundays closed.
- **`woodcock`** ("Woodcock / snipe", kind waterfowl): Oct. 17-Dec. 8. The digest prints woodcock and Wilson's snipe in one row, so one pick; a saved snipe pick from another state has no id match here and lands on `waterfowl`.
- **`rails`** ("Rails / gallinules", kind waterfowl): Sept. 1-Nov. 20. Printed as one row.
- Saved picks: `waterfowl` matches by id and stays on waterfowl (now ducks and geese only); `dove`, `woodcock` and `rails` picks from other states land on the new picks by id.
- Not changed (out of X41 scope): duck zone dates (Type Z) still not split; the union is across zones.

Recheck, 2026-12-09: added a PA `snipe` pick (Oct. 17-Dec. 8, woodcock's dates, hours and Sunday closure). `takes` cannot do this: it matches the carried pick's kind (`as`, else `kind`), and a snipe pick from another state has kind plain `waterfowl`, so `takes: ['waterfowl']` on woodcock would capture every other unknown waterfowl-kind pick. A saved snipe pick now lands on `snipe` by id; waterfowl and woodcock picks stay put. The Woodcock / snipe pick remains the one the digest prints.

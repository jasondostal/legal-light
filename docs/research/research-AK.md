# Alaska: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-07. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short quote given) or **UNVERIFIED**. My own arithmetic (sun calculations, date reasoning) is marked **derived** and is never VERIFIED on its own. No earlier draft of this sheet existed when I started, and the source folder was empty.

## Sources and how they were read

All files are saved in `shooting-hours-sources/AK/`. PDFs were read with `pdftotext -layout`. In the three ADF&G booklets the printed page number equals the PDF page number (checked on several pages), so one page number is given.

| Key | File | URL | Edition check |
|---|---|---|---|
| [WF] | `adfg_waterfowl.pdf` (+ `.txt`) | https://www.adfg.alaska.gov/static/applications/web/nocache/regulations/wildliferegulations/pdfs/waterfowl.pdfD77F74C300466BB4351620EC22A444400D33A06F5838137808E472C0EB1BF96D/waterfowl.pdf | 36 pp; PDF Title "2026-2027 Alaska Migratory Game Bird Hunting Regulations"; created 2026-06-02, modified 2026-06-29; cover "2026 - 2027"; the table text names "November 1, 2026". This URL (with the hash) is the "Waterfowl/Migratory Bird Hunting Regulations" link on [REGPAGE]. |
| [HR] | `adfg_regulations_complete.pdf` (+ `.txt`) | https://www.adfg.alaska.gov/static/applications/web/nocache/regulations/wildliferegulations/pdfs/regulations_complete.pdfF4FABFEA04F84DC3012883459CAC68B5536D84B54ADFAC1BE626F863AC94BC83/regulations_complete.pdf | 144 pp; Title "2026-2027 Alaska Hunting Regulations"; created 2026-07-09; cover "Effective July 1, 2026 - June 30, 2027". |
| [SG] | `adfg_smgame.pdf` (+ `.txt`) | https://www.adfg.alaska.gov/static/applications/web/nocache/regulations/wildliferegulations/pdfs/smgame.pdf23FF411AB228D6550E71992CF3B076F65986260E8A9DD33B1CC3DB98D1F97F21/smgame.pdf | 3 pp; Title "2026-2027 Alaska Hunting Regulations - Fur Animals, Small Game, Unclassified Game, and Deleterious Exotic Wildlife"; created 2026-06-29. |
| [REGPAGE] | `adfg_hunting_regs_page.html` | https://www.adfg.alaska.gov/index.cfm?adfg=wildliferegulations.hunting | ADF&G hunting regulations landing page, fetched 2026-12-07; links all three PDFs above. |
| [WFPAGE] | `adfg_waterfowlhunting_main.html` | https://www.adfg.alaska.gov/index.cfm?adfg=waterfowlhunting.main | ADF&G waterfowl landing page, fetched 2026-12-07. |
| [AAC92] | `aac_5_92.html` (+ `.txt`) | https://www.akleg.gov/basis/aac.asp?media=print&secStart=5.92.001&secEnd=5.92.999 | 5 AAC 92 (statewide provisions), official Legislature print view, fetched 2026-12-07. **The page carries no "current through" date and no history notes**, so currency is not provable from the file (see section 9). |
| [AAC85] | `aac_5_85.html` (+ `.txt`) | same pattern, `secStart=5.85.001&secEnd=5.85.999` | 5 AAC 85 (seasons and bag limits). Same caveat. |
| [AAC95] | `aac_5_95.html` (+ `.txt`) | same pattern, `secStart=5.95.001&secEnd=5.95.999` | 5 AAC 95 (state game refuges, critical habitat areas). Same caveat. |
| [CFR49] | `ecfr_49_71.xml` | https://www.ecfr.gov/api/versioner/v1/full/2026-12-02/title-49.xml?part=71 | eCFR point-in-time 2026-12-02 (`ecfr_titles.json`: title 49 "up_to_date_as_of 2026-12-03"). |
| [CFR50] | `ecfr_50_20.23.xml`, `ecfr_50_20.11.xml`, `ecfr_50_20.109.xml`, `ecfr_50_20.119.xml`, `ecfr_50_20.121.xml`, `ecfr_50_20.127.xml`, `ecfr_50_20.132.xml`, `ecfr_50_20.133.xml`, `ecfr_50_32.21.xml`, `ecfr_50_36.32.xml`, `ecfr_50_92.20.xml`, `ecfr_50_92.31.xml` | https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=NN&section=NN.NN | eCFR point-in-time 2026-12-03 (title 50 "up_to_date_as_of 2026-12-03"). |
| [CFR36] | `ecfr_36_242.26.xml` (+ `.txt`) | https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-36.xml?part=242&section=242.26 | Federal subsistence wildlife rules; last amended "91 FR 67505, Oct. 27, 2026". |
| [MEMO] | `fws_mgbh_memo_2026_authorization_conditions.pdf` (+ `.txt`) | https://www.fws.gov/sites/default/files/documents/2026-08/mgbh-memorandum-2026-authorization-conditions.pdf | Interior "MGBHM–2026–01, August 27, 2026", 60 pp: "These conditions apply beginning with the 2026–27 fall-winter hunting season unless replaced by a revision." |
| [MEMO-S] | `fws_mgbh_memo_2026_seasons_0.pdf` (+ `.txt`) | https://www.fws.gov/sites/default/files/documents/2026-09/mgbh-memorandum-2026-seasons_0.pdf | "MGBHM–2026–02, August 27, 2026", seasons for listed states (PDF modified 2026-09-11). Alaska is not one of them. |
| [SUBS] | `fws_ak_subsistence_springsummer_2026.pdf` (+ `.txt`) | https://www.fws.gov/sites/default/files/documents/2026-03/regulations-for-the-2026-alaska-subsistence-spring-summer-migratory-bird-harvest_508.pdf | FWS booklet "Effective April 2 - August 31, 2026" (spring/summer **2026**; the 2027 edition does not exist yet). |
| [GIS] | `gis_gmusubunits_featureserver.json`, `gis_gmusubunits_layer4.json`, `gis_gmusubunits_layer4_query.json` | https://gis.adfg.alaska.gov/mapping/rest/services/wc_public/GMUSubunits/FeatureServer | ADF&G Division of Wildlife Conservation service, queried 2026-12-07. |

Legal hierarchy. **VERIFIED**: [HR] p. 2 (inside cover) says "This publication is an interpretive summary of the Alaska Hunting Regulations … It is not a legal document and it is not quoted verbatim from state law." [WF] makes no such statement and gives no legal status (searched "legal", "5 AAC", "summary"). The legal texts are 5 AAC (state) and, for migratory birds, 50 CFR 20 plus the federal authorization conditions in [MEMO]. 50 CFR 20.127(a) (**VERIFIED**): "Any individual hunting must comply with the regulations in this part, Federal authorization conditions, and any applicable State or Tribal hunting regulations."

---

## 1. How Alaska turns the sun into legal time

**Short answer: only migratory birds have shooting hours in Alaska, and the legal texts say bare "sunrise" and "sunset". The ADF&G waterfowl booklet prints sunrise−30/sunset tables for 15 towns, plus a longitude-only correction (4 minutes per degree) from the nearest town. In the north in winter, the correction can be off by about an hour. **DISPUTED: see 11.8** Recommended model: local sun at the hunter's spot. I am fairly sure of this (the law has no table, and the booklet itself says times "differ by latitude and longitude"), but the near-polar cases need a ruling.**

- **VERIFIED: state rule, waterfowl only.** [AAC92] 5 AAC 92.100(c): "No person may take waterfowl during the period from sunset to one-half hour before sunrise." The section heading is "Unlawful methods of hunting waterfowl, snipe, and cranes", but (c) says only "waterfowl". "Waterfowl" is not defined in 5 AAC 92.990 (**VERIFIED absence**: searched the definitions for "waterfowl"; it appears only inside (74) "'small game' means all species of grouse, hare, … ptarmigan, waterfowl, crane, and snipe").
- **VERIFIED: federal rule, all migratory game birds.** 50 CFR 20.23 ([CFR50], "[91 FR 55810, Aug. 31, 2026]"): "No person may take migratory game birds except during the hours open to shooting, which includes hawking (taking by falconry), as prescribed in subpart K of this part". Under the restructured subpart K the hours sit in [MEMO], p. 9, "General Information and Definitions": "Shooting and Hawking (taking by falconry) Hours: Unless otherwise specified, from one-half hour before sunrise to sunset daily." The Alaska section ([MEMO] pp. 25-26, "Alaska / Duck, Goose, Sandhill Crane, and Snipe Seasons" and "Tundra Swan Seasons") specifies no other hours (**VERIFIED absence**: read the whole Alaska section). 50 CFR 20.11(a) makes cranes (Gruidae), snipe (Scolopacidae) and swans (Anatidae) "migratory game birds". So cranes and snipe have hours through federal law even though 5 AAC 92.100(c) names only waterfowl.
- **VERIFIED: the booklet's tables and correction.** [WF] p. 10, "SHOOTING HOURS": "Migratory bird hunting is permitted from one-half hour before sunrise until sunset. The tables included in this book are based on National Oceanic and Atmospheric Administration (NOAA) data … The times are exact shooting times, starting on Alaska Daylight Time and changing to Alaska Standard Time on the first Sunday in November (November 1, 2026). Shooting times differ by latitude and longitude, and change daily. If you are not at one of the listed locations, you may estimate times by adding 4 minutes for each degree of longitude west, or subtract 4 minutes for each degree of longitude east of the nearest listed location. Example: if you are in Kotzebue, you are 3 degrees east of the nearest location, Nome. Your shooting will begin and end 12 minutes (3 degrees x 4 minutes) before the times listed for Nome."
- **VERIFIED: the 15 table towns** ([WF] pp. 13-35, daily Start/End columns for each day of the zone's season): Juneau, Sitka, Petersburg, Ketchikan (Southeast); Cordova, Anchorage, King Salmon, Cold Bay (Gulf Coast); Adak, St. Paul (Pribilof/Aleutian); Kodiak; Fairbanks, Northway, Bethel, Nome (Northern). Every table page ends "SEE PAGE 10 FOR ADJUSTMENTS TO SHOOTING TIMES/HOURS".
- **VERIFIED (absence): no table is in law.** 5 AAC 92, 85 and 95 contain no table, reference town, correction or definition of sunrise (searched "sunrise", "sunset", "daylight", "twilight", "hour"). The only hours text in all three chapters is 92.100(c). I found no clause incorporating the booklet by reference (searched "incorporated by reference" in 5 AAC 92 and 85; the one hit is a falconry delegation clause in 5 AAC 92.037(d)).
- **Derived, UNVERIFIED: the tables are local sunrise−30 / sunset at each town.** With my own NOAA approximation, Juneau Dec. 16 = 8:11/3:06 (table 8:11/3:06), Fairbanks Dec. 16 = 10:23/2:40 (table 10:24/2:39), St. Paul Dec. 1 on AKST = 10:05/5:46 (table 10:06/5:45). Early-September rows differ by 2-4 minutes, which I put down to my approximation, not to ADF&G.
- **Derived, UNVERIFIED: the longitude-only correction drifts badly with latitude.** It is my computation, comparing "nearest town + 4 min/degree" with local sunrise−30 and sunset:
  - Kotzebue (66.9°N), from Nome:
    - Dec. 16: the table method gives 11:16 a.m.–3:46 p.m.; local sun gives 12:19–2:43 p.m.
    - So the table method opens **63 minutes early** and closes **63 minutes late**.
    - On Dec. 1 the gap is about 42 minutes.
  - Ketchikan, from Juneau: the error runs the other way. On Dec. 16 the table method gives 7:59–2:55 against local 7:38–3:16, so it is **about 20 minutes stricter** than local sun. **DISPUTED: see 11.6**
  - Unalaska from Cold Bay: within about 8 minutes.
  - Utqiaġvik: see the next point.
  - The booklet's own Kotzebue example is therefore unsafe in December. This is not a conflict between guide and law: the guide calls it an estimate ("you may estimate").
- **Derived, UNVERIFIED: polar night inside the season.** The Northern zone (Units 11-13, 17-26) is open Sept. 1–Dec. 16, 2026 (section 5). By my approximation the sun does not rise at all on these dates (actual dates may differ by a day or two):
  - Utqiaġvik (Unit 26A): from about Nov. 20, 2026.
  - Prudhoe Bay: from about Nov. 25.
  - Kaktovik: from about Nov. 26.
  - Point Hope (Unit 23): from about Dec. 7.
  - Anaktuvuk Pass: from about Dec. 9.

  On those days "sunset to one-half hour before sunrise" has no defined end. The nearest-town method would still print times taken from Fairbanks or Nome, about 10:20 a.m.–3:40 p.m. No source addresses this (**VERIFIED absence** in [WF], [AAC92], [MEMO]; searched "polar", "no sunrise", "darkness"). Ruling needed (section 9, Q2).
- **Recommended model (UNVERIFIED inference):** `local` sun at the hunter's position for migratory birds. Reasons: both legal texts say bare "sunrise"/"sunset"; the booklet says its tables are exact only at the listed towns and that times "differ by latitude and longitude"; and local sun is stricter than the table method wherever the method errs widely in the hunter's favour (the north in winter). The owner's stricter-reading rule does not force the table: the table is not a competing legal reading but a self-described estimate. If a human prefers to honour it, the strictest combination is "later of the two opens, earlier of the two closes" (open question 1).

## 2. Time zones

- **VERIFIED: two federal zones.** [CFR49] § 71.11: "The sixth zone, the Alaska standard time zone, includes the entire State of Alaska, except as provided in § 71.12 of this title." § 71.12: "The seventh zone, the Hawaii-Aleutian standard time zone, includes the entire State of Hawaii and, in the State of Alaska, that part of the Aleutian Islands that is west of 169 degrees 30 minutes west longitude." § 71.10 (Pacific): "does not include any part of the State of Alaska."
- **Minority clock**: the Aleutian Islands west of 169°30′W, which is the western part of GMU 10. On the derived reading this takes in Umnak's western tip westward, Atka, Adak and Attu; Unalaska, at about 166.5°W, is on Alaska time. **DISPUTED: see 11.7** The line is a **meridian, not a borough or county line**: the Aleutians West Census Area straddles it (derived).
- **Derived, UNVERIFIED: the Pribilofs.** St. Paul (about 170.3°W) and St. George (about 169.5°W) lie west of the meridian, but they are not "Aleutian Islands", so § 71.12 does not reach them and they are Alaska time. ADF&G's St. Paul table is on Alaska time: Dec. 1 matches AKST (10:05/5:46 computed, 10:06/5:45 printed) and Oct. 8 matches AKDT. A pure longitude test would put the Pribilofs in the wrong zone.
- **VERIFIED: DST is observed**, at least on the Alaska clock: [WF] p. 10 "starting on Alaska Daylight Time and changing to Alaska Standard Time on the first Sunday in November (November 1, 2026)". 49 CFR 71.2(a) (**VERIFIED**) lets a state exempt itself; I did not open any Alaska statute and found no exemption (UNVERIFIED as to statute). DST 2027 begins Mar. 14, 2027 (derived from 71.2(a), "second Sunday in March"); no migratory season is open then.
- **Derived, UNVERIFIED: the Adak table is on Hawaii-Aleutian time with DST, contrary to the booklet's AKDT/AKST sentence.**
  - Oct. 8 printed 8:30/8:07; computed for UTC−9 (HDT) 8:28/8:09.
  - Oct. 31 printed 9:10/7:20; computed for UTC−9 9:08/7:22.
  - Nov. 1 printed 8:12/6:18; computed for UTC−10 (HST) 8:10/6:20.
  - Dec. 1 printed 9:02/5:39; computed for UTC−10 9:02/5:40.

  AKDT (UTC−8) would put every row an hour later. So the table is right for Adak's own clock, and the Aleutians appear to keep DST. The booklet's p. 10 sentence ("starting on Alaska Daylight Time…") is wrong for Adak. A hunter on Adak who read it literally would be an hour off.
- **VERIFIED: no hours rule names a zone.** The only clock-time rules touching hunting, "3:00 a.m." in 5 AAC 92.085(8) and 92.080(7)(I) (section 4), name no zone. The one explicit zone in [HR] is an application deadline: "due by 5 p.m. (AKST) on December 15, 2026" (p. 4, drawing permits; not hours). Since the hours are sun-based, the zone changes only the displayed clock.
- **Not researched (UNVERIFIED):** whether Metlakatla (Annette Island Reserve) or any community keeps a clock other than the federal zone. § 71.11 puts the whole state, other than the western Aleutians, on Alaska time.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, sea ducks, mergansers, geese, brant, tundra swan (permit) | 30 min before sunrise | sunset | **VERIFIED** 5 AAC 92.100(c); [MEMO] p. 9; [WF] p. 10. |
| Sandhill crane, Wilson's snipe | 30 min before sunrise | sunset | **VERIFIED** federally ([MEMO] p. 9 + 50 CFR 20.23, 20.11(a)); [WF] p. 10 says "Migratory bird hunting" and its definitions (p. 10) list "waterfowl (ducks, geese, swans), sandhill cranes, and snipe" as migratory game birds. The state rule 92.100(c) says only "waterfowl" (see section 1). |
| Early teal | **no season** | | **VERIFIED absence**: "teal" appears nowhere in [WF], [AAC85] or [HR]. |
| Light-goose conservation order | **none** | | **VERIFIED absence**: "conservation order" appears nowhere in [WF], [AAC85] or [MEMO]'s Alaska section. |
| Doves | **no game season**: Eurasian collared dove and rock dove are deleterious exotic wildlife, "no closed season", no hours | | **VERIFIED** [SG] p. 3: "English Sparrow, Eurasian Collared Dove, … Rockdove (pigeon) … Units 1–26: No limit … no closed season". No hours stated (searched). |
| Migratory birds by falconry | same as gun hours | | **VERIFIED** 50 CFR 20.109(a) "General hunting regulations, including seasons and shooting hours, apply to falconry" and (b)(4) "Hawking hours: One-half hour before sunrise until sunset"; [MEMO] p. 27. |
| Spring/summer subsistence migratory bird harvest (eligible residents of included areas only, Apr. 2–Aug. 31) | **24 hours** | | **VERIFIED for 2026 only**: [SUBS] p. 8 "Shooting Hours / The harvest is open 24-hours per day." 50 CFR 92.20 (methods) sets no hours (**VERIFIED absence**). The 2027 booklet is not published. |
| Crow (Units 1-9 and 15 only) | no hours | | **VERIFIED** 5 AAC 85.070(a)(4): "Units 1-9 and 15 Mar. 1 - Apr. 15 … Sept. 1 - Nov. 17 … 5 per day"; [SG] p. 3 same; no hours in either (searched). 50 CFR 20.133 sets none. |
| Cormorant (subsistence only), snowy owl | no hours | | **VERIFIED** 50 CFR 20.132: "take, possess, and transport, in any manner, from September 1 through April 1, snowy owls and cormorants"; 5 AAC 85.070(a)(3). |
| Big game: moose, caribou, deer, elk, Dall sheep, goat, muskox, bison, black and brown bear, wolf, wolverine | **no shooting hours** | | **VERIFIED absence**: searched 5 AAC 92 and 85 and all 144 pp. of [HR] for "sunrise", "sunset", "daylight", "twilight", "hour"; no hours rule. Night hunting is not banned as such; **artificial light** is (5 AAC 92.080(7)(C), see below). [HR] p. 18: "You MAY NOT take any game by: … Using artificial light, EXCEPT…". |
| Turkey | **no season in Alaska** | | **VERIFIED absence**: no turkey entry in 5 AAC 85 (section list read) or [SG]. **DISPUTED: see 11.1** |
| Upland/small game: grouse, ptarmigan, hares | no hours | | **VERIFIED absence** 5 AAC 85.065(a)(1)-(3) (seasons and limits only); [SG]. |
| Fur animals by hunting licence (beaver, coyote, arctic and red fox, lynx, squirrels) | no hours | | **VERIFIED absence** 5 AAC 85.060; [SG]. |
| Furbearers under a trapping licence | no hours; **night vision and FLIR allowed**; artificial light allowed Nov. 1–Mar. 31 in Units 7 and 9-26 | | **VERIFIED** 5 AAC 92.080(7)(C)(i) "for the purpose of taking furbearers under a trapping license during an open season November 1 - March 31 in Units 7 and 9 - 26"; (7)(E) "electronically enhanced night vision may be used for taking furbearers"; (7)(F) same for forward-looking infrared. |
| Falconry, non-migratory game | no hours | | **VERIFIED absence** 5 AAC 92.037 (no hours text). |

**Shape of the answer**: one sun rule (SR−30 to SS) for migratory game birds in the fall-winter season, and "no shooting hours" for everything else. **VERIFIED absence** of any game-specific variation (no sunrise-only teal, no 30-minutes-after-sunset goose or light-goose rule, no noon close) in [WF], [AAC92] and [MEMO]'s Alaska section.

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): nothing changes the migratory hours by date or weekday.** No opening-day late start, no noon or fixed-clock opener, no early close, no weekday closure and no youth-day hours. I searched [WF] for "a.m.", "p.m.", "noon", "opening day", "youth", "Sunday" and "weekday". The only youth item is access, not hours: Mendenhall Wetlands SGR, "September 1-2 (first two days of season): Youth-only hunt" ([WF] p. 12). **DISPUTED: see 11.5**
- **VERIFIED: the Southeast zone is closed Dec. 1-15** ([WF] p. 12, "Season closed Dec. 1-15"; 5 AAC 85.065(a)(4)(A) "Sept. 1 - Nov. 30 Dec. 16 - Dec. 31"). This is a season gap, not an hours change.
- **VERIFIED: the clock change falls inside the season.** DST ends Nov. 1, 2026 ([WF] p. 10). Hours are sun-based, so only the display jumps.
- **Derived, UNVERIFIED: polar-night days in the Northern zone** (section 1). From about Nov. 20 (Utqiaġvik) or Dec. 7-9 (Point Hope, Anaktuvuk Pass) to the Dec. 16 close there is no sunrise, so the SR−30–SS rule yields no window. It is a date- and place-dependent hole that the law does not address.
- **VERIFIED: "same day airborne", a clock rule that is not shooting hours.** 5 AAC 92.085(8): "a person who has been airborne may not take or assist in taking a big game animal … until after 3:00 a.m. following the day in which the flying occurred". The exceptions in [HR] p. 19 include deer if 300 ft from the plane, and some bear-bait stations. Fur animals under a hunting licence: 5 AAC 92.090(3) (3:00 a.m., unless 300 ft from the airplane); wolf and wolverine by firearm under a trapping licence: 5 AAC 92.095(a)(8). Wireless communication used to take a specific animal: same 3:00 a.m. bar, 5 AAC 92.080(7)(I). **DISPUTED: see 11.2** The federal subsistence rule matches: 36 CFR 242.26 "before 3 a.m. following the day in which airborne travel occurred". **No zone is named.** These are personal "not yet" times that depend on the hunter's own travel; note text only.
- **VERIFIED: the spring/summer subsistence harvest** (Apr. 2–Aug. 31 in the 2026 rules, region-specific closures in 50 CFR 92.31) is "open 24-hours per day" for eligible persons ([SUBS] p. 8). It does not overlap the fall-winter season (bracket Sept. 1 onward). Eligibility depends on the person and village, not on the place alone.
- **VERIFIED (absence): no zone- or county-scoped hours.** The five waterfowl zones differ only in dates and bags ([WF] pp. 12, 17, 25, 28, 30).

## 5. 2026-27 season dates

Only migratory game birds have hours, so only their seasons are given in full. All are **VERIFIED** in [WF] (2026-27 edition) and match the year-less table in 5 AAC 85.065(a)(4) [AAC85]. Zones: [MEMO] p. 60 "North Zone: State Game Management Units 11–13 and 17–26. Gulf Coast Zone: State Game Management Units 5–7, 9, 14–16, and 10 (Unimak Island only). Southeast Zone: State Game Management Units 1–4. Pribilof and Aleutian Islands Zone: State Game Management Unit 10 (except Unimak Island). Kodiak Zone: State Game Management Unit 8."

| Zone (GMUs) | Ducks, geese, cranes, snipe | Brant | Other | Source |
|---|---|---|---|---|
| Southeast (1-4) | Sept. 1–Nov. 30 and Dec. 16–31, 2026 | Sept. 1–Oct. 21 | | [WF] p. 12 |
| Gulf Coast (5-7, 9, 10 Unimak only, 14-16) | Sept. 1–Dec. 16, 2026 | Oct. 1–Nov. 20 | Canada/cackling geese in Units 5 and 6: Sept. 28–Dec. 16; Middleton Is. (6D) by permit Sept. 28–Dec. 16 | [WF] pp. 11, 17 |
| Pribilof/Aleutian (10 except Unimak) | Oct. 8, 2026–Jan. 22, 2027 | Oct. 8–Nov. 27 | | [WF] p. 25 |
| Kodiak (8) | Oct. 8, 2026–Jan. 22, 2027 | Oct. 8–Nov. 27 | | [WF] p. 28 |
| Northern (11-13, 17-26) | Sept. 1–Dec. 16, 2026 | Sept. 1–Oct. 21 | Tundra swan by registration permit, Units 17, 18, 22, 23: Sept. 1–Oct. 31 | [WF] pp. 11, 30 |

- Emperor goose, Steller's and spectacled eider and trumpeter swan: closed (**VERIFIED** [WF] pp. 11-12; [MEMO] p. 25).
- Falconry migratory seasons: no separate extended season listed in [WF] or 5 AAC 85.065 (searched); falconry follows the gun seasons, with a 3 per day / 9 in possession limit (5 AAC 85.065 note 1). **VERIFIED absence.**
- Crow (no hours): Units 1-9 and 15, Sept. 1–Nov. 17, 2026 and Mar. 1–Apr. 15, 2027 (5 AAC 85.070; [SG] p. 3, valid through June 30, 2027).
- **Spring/summer 2027 subsistence harvest: not published.** [SUBS] is the 2026 booklet. 50 CFR 92.31 holds year-less dates (last amended "91 FR 37340, June 23, 2026"), so 2027 will follow them unless amended. **Carried, UNVERIFIED for 2027.**
- Big game, small game and fur seasons are not listed because they carry no hours.

## 6. Land with its own hours or closures

**VERIFIED (absence): I found no land in Alaska with different daily hours.** I searched 5 AAC 92 (incl. the management-area sections 92.510-92.550), 5 AAC 95 (state game refuges and critical habitat areas), [HR] (144 pp.) and [WF] for "sunrise", "sunset", "a.m.", "p.m.", "noon", "hour". The only clock times are the same-day-airborne 3:00 a.m. rule; "12:01 a.m., September 11", an aircraft-use rule in a Unit 6 moose area (5 AAC 92.540) **DISPUTED: see 11.3**; and "visiting hour restrictions" for the Stan Price State Wildlife Sanctuary (5 AAC 92.064(d)(5), a viewing site). **DISPUTED: see 11.4** So there is **no drawn land** for Alaska under the owner's definition, and no site-hours GIS layer is needed.

**Closures and access rules (summary, all VERIFIED in [WF] pp. 12, 18-20, 31 unless noted):**
- Permits are required for migratory birds on Mendenhall Wetlands SGR (WU001; youth-only Sept. 1-2) and the Anchorage Coastal Wildlife Refuge (WU002; shotgun, archery, crossbow and falconry only; Potter Marsh closed).
- The Anchorage Management Area is falconry-only, and the Eklutna Lake MA is archery or falconry only.
- Finger Lake: flu-flu archery or falconry. Fairbanks MA, Badger Slough: falconry or flu-flu archery.
- Creamer's Field Migratory Waterfowl Refuge: "open to hunting and trapping only by advance registration".
- Healy-Lignite MA: bow, shotgun or falconry. The Dalton Highway Corridor MA is "closed to hunting, except that big game, small game, and fur animals may be taken by bow and arrow" (plus falconry for small game).
- Closed to waterfowl: Moose River Closed Area and Auke Lake. Portage Glacier area: no discharge of firearms near facilities.
- Izembek, Susitna Flats, Palmer Hay Flats, Goose Bay and Trading Bay refuges restrict vehicles, boats and aircraft only.
- On National Wildlife Refuges, 50 CFR 36.32(a) adopts state law ("authorized in accordance with applicable State and Federal law and such laws are hereby adopted"). The Refuge Manager "may designate areas where, and establish periods when, no taking … shall be permitted". 50 CFR 32.21 points to part 36.
- Refuge-specific rules in 50 CFR 36.39 and National Park Service rules (36 CFR 13) were **not opened**: eCFR returned 503 repeatedly (section 9).

**GIS that the zone seasons need (not hours):** ADF&G `GMUSubunits` FeatureServer, https://gis.adfg.alaska.gov/mapping/rest/services/wc_public/GMUSubunits/FeatureServer.
- **VERIFIED**:
  - layers 0-4, with "Game Management Subunits (< 1:4m)" = layer **4** (polygons);
  - fields `UnitSub` (e.g. "01A", "10Z", "26C"), `SubLabel`, `Region`;
  - 73 features, spatial reference 3338 (Alaska Albers).
- The service description says: "Boundaries are not surveyed, ground truthed or to GPS quality. NOT TO BE USE WITH GPS TO DETERMINE BOUNDARY LOCATION ON THE GROUND. For reference purposes only."
- **Unit 10 is one polygon ("10Z")**, so Unimak Island (Gulf Coast zone) is not split from the rest of Unit 10 (Pribilof/Aleutian zone). It must be cut out by hand.

## 7. Validity and publication timing

- **VERIFIED: the regulatory year is July 1–June 30.** 5 AAC 92.990(a)(68): "'regulatory year' means July 1 - June 30". [HR] cover: "Effective July 1, 2026 - June 30, 2027"; page footers "effective July 1, 2026 through June 30, 2027".
- **VERIFIED: licences are calendar-year.** [HR] p. 9: "Hunting licenses and big game locking-tags are only valid for the calendar year printed on the license or locking-tag."
- **VERIFIED: publication.** [SG] p. 3: "Waterfowl and trapping regulations are published in separate documents. They are printed annually and are available in mid-August". The 2026-27 [WF] PDF was created 2026-06-02 (modified 2026-06-29). [HR] was created 2026-07-09 and [SG] 2026-06-29. Expect the 2027-28 booklets around June-August 2027 (**UNVERIFIED** inference from these dates).
- **VERIFIED: the federal conditions last for multiple years.** [MEMO] p. 1: the conditions "apply beginning with the 2026–27 fall-winter hunting season unless replaced by a revision". 50 CFR 20.121(b): updates "no later than February 28 of each calendar year. If the Service does not issue a new memorandum … by February 28, then the authorization conditions in the most recent memorandum will remain in effect."
- **VERIFIED: emergency orders can change seasons mid-year.** [HR] p. 7: "Emergency orders are as legally binding as regulations adopted by the Board of Game … posted at ADF&G offices and at: hunt.alaska.gov". None is known to touch hours (not searched; section 9).
- **Fit to the app's REGS_2026 (Aug. 1, 2026–July 31, 2027):** all migratory seasons (Sept. 1, 2026–Jan. 22, 2027) fall inside it. Alaska's own year is July 1–June 30, like Pennsylvania's custom `regs`. July 2027 falls under the 2027-28 Alaska regulations, but no hours-bearing season is open in July.

## 8. Official source list (pollable)

1. ADF&G hunting regulations landing page (links the current booklets; PDF URLs carry a content hash that changes): https://www.adfg.alaska.gov/index.cfm?adfg=wildliferegulations.hunting
2. ADF&G waterfowl landing page: https://www.adfg.alaska.gov/index.cfm?adfg=waterfowlhunting.main
3. hunt.alaska.gov (named in [HR] as the place for "the most up-to-date regulation information" and emergency orders; not opened)
4. 5 AAC 92 / 85 / 95 print views: https://www.akleg.gov/basis/aac.asp?media=print&secStart=5.92.001&secEnd=5.92.999 (and 5.85, 5.95)
5. FWS migratory game bird memoranda (Aug. 2026 files): https://www.fws.gov/sites/default/files/documents/2026-08/mgbh-memorandum-2026-authorization-conditions.pdf ; FWS Federal Register page for authorization conditions (from search, not opened): https://www.fws.gov/federal-register-publication/authorization-conditions-and-state-seasons-seasonal-migratory-game
6. FWS Alaska spring/summer subsistence harvest (watch for the 2027 booklet): https://www.fws.gov/office/alaska-migratory-birds/ (named on the [SUBS] cover; not opened)
7. eCFR: 49 CFR 71 https://www.ecfr.gov/current/title-49/subtitle-A/part-71 ; 50 CFR 20 https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 50 CFR 36 and 92; 36 CFR 242.26
8. GIS: https://gis.adfg.alaska.gov/mapping/rest/services/wc_public/GMUSubunits/FeatureServer/4

## 9. Open questions / not verified

1. **Local sun or ADF&G tables?** Law says bare sunrise/sunset; the booklet gives 15 town tables plus a longitude-only estimate that is up to about an hour too generous in the north in December (Kotzebue, derived) **DISPUTED: see 11.8** and about 20 minutes too strict in southern Southeast. **DISPUTED: see 11.6** *Recommendation:* local sun; mention the tables as ADF&G's aid. If the tables must be honoured, use "later open, earlier close" of the two.
2. **Polar night.** From about Nov. 20 (Utqiaġvik) to the Dec. 16 close there is no sunrise in the far north. Is migratory bird hunting impossible on those days (no window), or does some twilight reading apply? *Recommendation:* show "no legal shooting time today: the sun does not rise here", the strict reading of 92.100(c) and the federal rule. Flag it for the engine (sun returns null).
3. **Cranes and snipe under state law.** 92.100(c) names only "waterfowl"; the federal rule covers cranes and snipe. *Recommendation:* apply SR−30–SS to all migratory game birds (federal law binds anyway).
4. **Adak table clock.** The booklet text says AKDT/AKST, but the Adak table matches HDT/HST (derived). *Recommendation:* use the federal zone (Hawaii-Aleutian west of 169°30′W in the Aleutians, DST observed), and keep the Pribilofs on Alaska time. A human should confirm that the Aleutians observe DST against a statute or ADF&G; I found no statute.
5. **Night hunting of big game and fur animals.** There are no hours, only an artificial-light ban (with trapping and den-site exceptions). *Recommendation:* `none: true` with that note.
6. **Same-day-airborne 3:00 a.m.** It depends on the hunter's travel, so it cannot be a headline. *Recommendation:* note text on the "no hours" rule.
7. **Subsistence spring/summer harvest (24 h)** applies only to eligible residents of included areas; the 2027 rules are unpublished. *Recommendation:* note only; do not model.

**Not done / could not open:**
- 50 CFR 36.39 (Alaska refuge-specific rules) and 50 CFR 20.100/20.107: eCFR API returned 503 on repeated tries.
- 36 CFR 13 (NPS Alaska) was not attempted.
- Federal subsistence hunting seasons on federal land: only 36 CFR 242.26 (methods) was read, with no hours found.
- The Alaska DST statute was not located.
- AAC currency: the Legislature print view shows no "current through" date or history notes, so I cannot prove the 5 AAC text is the version in force. It agrees with the 2026-27 booklets on every point compared.
- ADF&G emergency orders for 2026-27 were not searched.
- Board of Game proposals that could change hours for 2027-28 were not searched.
- Metlakatla / Annette Island Reserve (the state's only reservation) was not researched.

**Needs hand download:** none (no official site refused a fetch; eCFR 503s were server errors, not bot blocks).

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: the header comment and helpers (lines 1-89), the KY entry (664-740) and the PA entry (742-814). Note: `TZ_SHIFT` is `{ CT: 0, ET: 60, MT: -60 }` only. Also looked at `shooting-hours-engine.js` line 177: the sun returns `null` when `cosH` is out of range.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'` (if ruling 9.1 goes that way).
- One rule `{ id: 'waterfowl', open: SR(-30), close: SS(0) }` covering ducks, geese, brant, swans, cranes and snipe, and falconry, with `season` windows per zone.
- `none: true` rule for big game, small game, fur animals, crow and deleterious exotics, with notes on artificial light, night vision for furbearers, and same-day airborne.
- `regs: { label: '2026-27', from: D(2026, 7, 1), through: D(2027, 6, 30) }`, a custom window like PA's.
- `sources` / `watch` from section 8.
- No `adjust`, `closed`, `choice` or `siteRules` entries are needed for hours. The Southeast Dec. 1-15 gap is just a two-part `season`.

**Needs something new**
1. **`site-tz-override`** (here: zones outside CT/ET/MT). Alaska needs `AKT` (Central − 3 h) and `HAT` (Central − 4 h) in `TZ_SHIFT`, both with US DST (derived for HAT).
2. **`zone-scoped-override`** (time zone by non-county polygon). The Alaska/Hawaii-Aleutian line is the 169°30′W meridian within the Aleutians, with the Pribilofs excepted. `tzCounties` cannot express it, because Alaska has boroughs and census areas, and the line splits the Aleutians West Census Area. It needs a longitude test plus a Pribilof carve-out, or a polygon.
3. **`zone-scoped-override`** (seasons by GMU). The five waterfowl zones are GMU sets, and Unimak Island is carved out of Unit 10; the GMU layer has Unit 10 as one polygon. Only season open/closed status depends on it, not the hours. The region file (`gen-shooting-hours-region.py`) would need GMUs instead of counties.
4. **`polar-night`** (new label). These are days inside an open season with no sunrise (and at higher latitudes in summer, no sunset). The engine returns `null`; the rulebook needs an explicit outcome ("no legal time today") and the page needs wording. This is not covered by any existing shape.
5. **`multi-reference-table`** (new label, only if ruling 9.1 picks the tables). The method would be the nearest of 15 printed towns plus 4 min per degree of longitude. It resembles `bismarck`, but with many reference points and a nearest-town choice, and the Adak table on its own clock.
6. **Personal-travel clock rule** (same-day airborne 3:00 a.m.) and **eligibility-scoped 24-hour subsistence harvest**: text only, per the owner's rule for things the page cannot know.
7. **`tribal-land`**: Annette Island Reserve (Metlakatla) not researched; listed for completeness.

## 11. Verification pass (independent, 2026-12-06)

Checker: a second agent, working only from official sources. Fetches ran in this session (the machine clock read 2026-12-07 local). Nothing above this section was changed except the appended " **DISPUTED: see 11.n**" markers.

### 11.0 What was opened and how

- **Live landing pages:** ADF&G hunting regulations page and waterfowl page (curl). Both were byte-identical to the saved `adfg_hunting_regs_page.html` and `adfg_waterfowlhunting_main.html`. The regulations page still links the same hashed URLs for `waterfowl.pdf`, `regulations_complete.pdf` and `smgame.pdf`.
- **PDFs re-downloaded from those live links** (curl `--limit-rate 1M`): [WF], [HR], [SG]. All three were byte-identical (`cmp`) to the saved copies, so no `-live` copies were needed. I re-ran `pdftotext -layout` myself and read pages by form feed: [WF] pp. 5, 10-35; [HR] pp. 1-2, 4, 7, 9, 18-19, 55, 86, 98, 142; [SG] pp. 1-3.
- **[MEMO], [MEMO-S], [SUBS]:** re-downloaded from the FWS URLs, byte-identical. Read [MEMO] pp. 1, 5, 8, 9, 25-27 and 60; [MEMO-S] p. 1 and a search for "Alaska"; [SUBS] pp. 1 and 8.
- **5 AAC 92, 85 and 95:** re-fetched from the akleg.gov print view, byte-identical. I converted them to text myself and read 92.037, 92.064-.066, 92.080-.100, 92.540 and 92.990; 85.060-.085; and 95.515.
- **eCFR (versioner API, 2026-12-03, which needs `--compressed`):** 49 CFR 71; 50 CFR 20.11, 20.23, 20.100, 20.107, 20.109, 20.121, 20.127, 20.132, 20.133, 32.21, 36.32, 36.39, 92.20 and 92.31; 36 CFR 242.26. Every file the researcher saved was byte-identical to the current one. 20.11 and 92.31 returned 503 once and then succeeded. **50 CFR 20.100, 20.107 and 36.39, which the researcher could not open, are now read:** 36.39 (Alaska refuge public use) has no hunting hours, only campground quiet hours ("11:00 p.m. until 7:00 a.m.") and firearm-discharge setbacks. 20.100(c) closes Sundays only in seven named Atlantic Flyway states, not Alaska. 20.107 says authorization conditions "specify the … shooting hours".
- **Federal Register API:** searched FWS "migratory game bird" documents published since 2026-06-01. The latest authorization-conditions notice is 2026-17732 (Aug. 31, 2026), with no revision through 2026-10-28. FWS publication page fetched as well.
- **ADF&G GIS:** live `GMUSubunits` FeatureServer and layer 4. Also pulled the Unit 10 ("10Z") geometry in EPSG:4326 to test the 169°30′W line (11.7).
- **ADF&G wildlife news/EO page** (`index.cfm?adfg=wcnews.main`) and two releases, NR-26-3476 and NR-26-3442 (see 11.D).
- **Sun arithmetic:** my own NOAA solar-position code (scratch only; refraction 0.833°, iterated). As a calibration it reproduces the [WF] tables to the minute: Juneau Sept. 1 and Dec. 16; Fairbanks Sept. 1 and Dec. 16; St. Paul Oct. 8 (AKDT) and Dec. 1 (AKST); Adak Oct. 8, Oct. 31, Nov. 1 and Dec. 1 on HDT/HST.

### 11.A Disputed claims

1. **Section 3, Turkey row.** The sheet says "no season in Alaska", "VERIFIED absence: no turkey entry in 5 AAC 85 … or [SG]". The sources say otherwise. [SG] p. 3 (= [HR] p. 142): "Feral non-native game birds (Chukar, Partridge, Pheasant, Quail, and Wild Turkey) … Units 1–26: No limit … no closed season". 5 AAC 85.070(a)(9): "Feral nonindigenous gallinaceous birds / Units 1-26 / No closed season. No closed season. No limit." Feral turkey (and chukar, partridge, pheasant and quail) can be taken year-round with no limit. No hours apply either, so the engine result is still "no shooting hours", but the row and its "absence" tag are wrong.
2. **Section 4, wireless communication.** The sheet says it carries the "same 3:00 a.m. bar" as same-day airborne. 5 AAC 92.080(7)(I) reads: "wireless communication to take a specific animal by a person until 3:00 a.m. following the day after the use of the device". [HR] p. 18: "until after 3:00 a.m. following the day after the use of the device". The bar runs to 3:00 a.m. on the **second** day after use, one day later than the airborne rule ("following the day in which the flying occurred", 92.085(8)).
3. **Section 6, "12:01 a.m., September 11".** The sheet calls it "an aircraft-use rule in a Unit 6 moose area". The rule is 5 AAC 92.540(4)(A)(ii), the **Kenai Controlled Use Area, Unit 15(A)** north of the Sterling Highway: "closed to use of aircraft for hunting moose … however, this provision does not apply after 12:01 a.m., September 11". [HR] p. 86 prints it under Unit 15A.
4. **Section 6, "The only clock times are …".** The list is incomplete. 5 AAC 92 also contains:
   - (a) 5 AAC 92.540(11)(B), Unit 6(B) Controlled Use Area: "Moose may not be taken until after 3:00 a.m. on the day following the day which any motorized vehicle … is used for transportation, from September 5 through October 31". [HR] p. 55: "Moose may not be taken until after 3:00 a.m. following the day on which any motorized vehicle is used for transportation from Sept 5-Oct 31."
   - (b) 5 AAC 92.080(7)(I), the wireless 3:00 a.m. rule (11.2).
   - (c) 5 AAC 92.066(2)(H), Walrus Islands SGS (Round Island): a permit "becomes invalid if the permittee fails to contact Round Island staff … before 9:00 a.m. on the morning of the permittee's scheduled arrival".
   - (d) 5 AAC 95.515 (Little Susitna public use facility, (4)(N)): staff may post rules limiting "hours of activity".

   None is a sun-based shooting-hours rule, so the conclusion "no drawn land" still holds. But (a) is a place-scoped personal "not yet" clock rule of the same kind as same-day airborne, and it is missing from section 4.
5. **Section 4, "The only youth item is access, not hours: Mendenhall Wetlands SGR".** [WF] p. 20 has a second youth item. In the Skilak Loop Management Area, "Youth hunters 17 years old and younger may hunt small game with .22 caliber rimfire firearms or shotguns only from August 10 through March 31, only in the western portion of the area". It concerns methods and area, not hours, so the no-youth-hours conclusion stands.
6. **Section 1, "Ketchikan, from Juneau … about 20 minutes stricter", and 9.1, "about 20 minutes too strict in southern Southeast".** Ketchikan is itself one of the 15 table towns ([WF] p. 16; Dec. 16 "7:39 3:16"). The booklet's method ("nearest listed location") never sends a Ketchikan hunter to Juneau. Recomputed: local sun at Ketchikan on Dec. 16 is 7:39/3:16, equal to its table. For untabled spots in southern Southeast, the nearest-town method is within 1-2 minutes of local sun (Hydaburg from Ketchikan, Dec. 16: 7:44–3:21 against local 7:43–3:22; Metlakatla 7:39–3:16 against 7:37–3:17). There is no ~20-minute strict bias in southern Southeast. The "Southeast" leg of the ruling argument in 1 and 9.1 should be dropped.
7. **Section 2, minority clock "takes in Umnak's western tip westward" (derived).** In the ADF&G Unit 10 polygon (layer 4, EPSG:4326), the ring that holds Umnak (it also holds Nikolski, and in this generalised layer it is merged with Unalaska) has its westernmost vertex at **169.374°W** (52.76°N). That is east of 169°30′W. The first ring wholly west of the line is the Islands of Four Mountains / Chuginadak ring (169.58–170.27°W). On this evidence no part of Umnak is in the Hawaii-Aleutian zone. Caveat: the layer is generalised ("not … to GPS quality"), so a human should confirm against a survey-grade coastline. Side note, not a dispute: St. George Island's ring spans 169.38–169.88°W, so it straddles the meridian. It is still on Alaska time, because the Pribilofs are not "Aleutian Islands".
8. **Section 1 short answer and 9.1, "off by about an hour" / "up to about an hour too generous in the north in December".** This understates the error. Point Hope (Unit 23, Northern zone, nearest listed town Nome, 432 km away), Dec. 1, 2026: the nearest-town method gives 11:02 a.m.–4:21 p.m. (Nome 10:56/4:15 plus 1.4° × 4 min). Local sun gives 12:31–2:52 p.m. So the method opens **89 minutes early** and closes **89 minutes late**. Kotzebue on Dec. 16 is about 64-65 minutes, consistent with the sheet. Further north, in Unit 26A, the window does not exist at all (polar night).

### 11.B Derived arithmetic recomputed (not disputes unless listed above)

| Item | Sheet | Recomputed |
|---|---|---|
| Juneau Dec. 16 (SR−30/SS) | 8:11/3:06 | 8:11/3:06; table 8:11/3:06 |
| Fairbanks Dec. 16 | 10:23/2:40 (own approx.) | 10:24/2:39 = table |
| St. Paul Dec. 1 (AKST) | 10:05/5:46 | 10:06/5:45 = table; Oct. 8 AKDT 9:10/8:36 = table |
| Adak on HDT/HST | matches | Oct. 8 8:30/8:07, Oct. 31 9:10/7:20, Nov. 1 8:12/6:18, Dec. 1 9:02/5:39: all equal to the table to the minute. AKDT/AKST would be one hour later. The table really is on Hawaii-Aleutian time with DST. |
| Kotzebue Dec. 16 | table method 11:16–3:46; local 12:19–2:43; 63/63 min | table method 11:16–3:44 (Nome 11:28/3:56 − 12 min); local 12:21–2:41; 65/63 min. Minor, not material. |
| Kotzebue Dec. 1 | about 42 min | 43/43 min |
| Unalaska from Cold Bay Dec. 16 | within about 8 min | method 9:57–5:36 against local 9:49–5:45: 8-9 min stricter |
| Utqiaġvik nearest-town times | about 10:20–3:40 | nearest town is Fairbanks (808 km): Dec. 1 10:26–3:36, Dec. 16 11:00–3:15 |
| First day without sunrise, inside the season | Utqiaġvik ~Nov. 20; Prudhoe ~Nov. 25; Kaktovik ~Nov. 26; Point Hope ~Dec. 7; Anaktuvuk Pass ~Dec. 9 | Nov. 19; Nov. 24 (Deadhorse); Nov. 25; Dec. 6; Dec. 8. Every date is one day earlier, within the sheet's "a day or two". Others: Wainwright Nov. 22, Atqasuk Nov. 23, Nuiqsut Nov. 24, Point Lay Nov. 27, Arctic Village Dec. 8, Kivalina Dec. 12, Noatak Dec. 15; Kotzebue has sunrise on every season day. |
| DST dates | ends Nov. 1, 2026; begins Mar. 14, 2027 | correct (first Sunday in Nov. 2026 = Nov. 1; second Sunday in Mar. 2027 = Mar. 14) |

### 11.C Claims I could not re-open

None. Every VERIFIED claim in sections 1-6 was re-opened at its cited source, and the hours and clock claims in sections 5-7 were all checked. One caveat is not a dispute: 5 AAC currency still cannot be proved from akleg.gov, which shows no "current through" date. The print view carries repeal markers up to 2025 only. See 11.D.

### 11.D Edition check per main source

- **[WF], [HR], [SG]: current.** The live ADF&G page links the same hashed files, and the live bytes equal the saved copies. Titles read "2026-2027"; [HR] says "Effective July 1, 2026 - June 30, 2027".
  - Caveat: ADF&G advisory NR-26-3476 (June 30, 2026) said that Board of Game changes from the winter 2026 Southeast and Southcentral meetings "are not yet in effect. Hunters and trappers should continue to use 2025-2026 regulations until the department announces the new regulations have been finalized."
  - I found no follow-up "finalized" notice on the current news/EO listing. The 2026-27 [HR] was created later (July 9, 2026), but its effective status for those regional changes is not proved.
  - None of this touches 5 AAC 92.100(c) or the migratory-bird hours, which come from the federal memo.
  - NR-26-3442 (March 2026) agrees with the [WF] brant dates and the Unit 18 white-front change.
- **[REGPAGE], [WFPAGE]:** live pages are identical to the saved copies.
- **[AAC92/85/95]:** live print view is identical to the saved copies. Currency is not provable (see 11.C). The text agrees with the 2026-27 booklets on every season and hours point checked.
- **[CFR49]:** current. eCFR title 49 is "up_to_date_as_of 2026-12-03" (latest amendment 2026-12-02), and the 2026-12-03 point-in-time part 71 is identical to the saved file. §§ 71.10, 71.11, 71.12 and 71.2(a) quotes confirmed. § 71.13 (Samoa) expressly "does not include any part of the States of Hawaii and Alaska", so it cannot capture the Pribilofs.
- **[CFR50], [CFR36]:** current (2026-12-03) and identical to the saved files.
- **[MEMO], [MEMO-S]:** current. MGBHM–2026–01 and –02 (Aug. 27, 2026) are noticed at FR 2026-17732 (Aug. 31, 2026), with no later revision in the FR search. Under 50 CFR 20.121(b), they remain in effect unless replaced.
- **[SUBS]:** the 2026 booklet is still the latest. The FWS co-management page lists "Regulations for the 2026 Alaska Subsistence Spring/Summer Migratory Bird Harvest", and no 2027 rule appears in the FR search.
- **[GIS]:** live. Layers 0-4, layer 4 "Game Management Subunits (< 1:4m)", 73 features, wkid 102006 / latestWkid 3338, Unit 10 = "10Z".

### 11.E Omissions found by term search

I searched for "sunrise", "sunset", "shooting hours", "legal hours", "hunting hours", "daylight", "a.m.", "p.m.", "noon", "Sunday" and "hour" in [WF], [HR], [SG], 5 AAC 92/85/95, [MEMO]'s Alaska pages, [SUBS], 36 CFR 242.26 and 50 CFR 36.39. No additional sun-based hours rule exists. The hours-relevant gaps are:

1. **Unit 6(B) motorized-vehicle moose bar.** 5 AAC 92.540(11)(B) ([HR] p. 55): no moose take until after 3:00 a.m. on the day after any motorized-vehicle transport, Sept. 5-Oct. 31. It is a place-scoped "not yet" clock rule and belongs with same-day airborne in section 4 and in the note text.
2. **Wireless-communication bar runs one day longer than stated** (11.2).
3. **Feral non-native game birds**, including wild turkey, chukar, pheasant, quail and partridge: 5 AAC 85.070(a)(9) and [SG] p. 3. No closed season, no hours. Missing from the section 3 table (11.1).
4. **Federal subsistence furbearer bar.** 36 CFR 242.26 also has "Taking or assisting in the taking of furbearers by firearm before 3:00 a.m. on the day following the day on which airborne travel occurred". The sheet quotes only the ungulate/bear/wolf/wolverine version. Note text only.
5. **Season nuance, not hours.** 5 AAC 85.065(a)(4)(C) gives Canada and cackling geese "Unit 8 (Semidi Islands) No open season". The Kodiak row in section 5 lists geese Oct. 8–Jan. 22 without this carve-out.
6. **Clock items that are not hunting hours** (for completeness): the Round Island "9:00 a.m." permit check-in (5 AAC 92.066), the Little Susitna PUF "hours of activity" (5 AAC 95.515), permit pickup times such as "8 a.m." at ADF&G Bethel ([HR] p. 98), and Kenai NWR campground quiet hours (50 CFR 36.39).
7. **Confirmed absences.** There is no Sunday rule for Alaska (50 CFR 20.100(c) lists seven Atlantic Flyway states only). Alaska selected no extended falconry season, even though [MEMO] p. 27 allows one (Sept. 1–Mar. 10); "General hunting regulations, including seasons and hunting hours, apply to falconry". No ADF&G emergency order touching migratory hours appears on the current wildlife EO listing (listing scanned, individual EOs not opened).


## Season audit fixes 2026-12-09

- `waterfowl` Unimak: finding wrong on the page. The Unit 10 entry is keyed on Aleutians West only, so Unimak (Aleutians East) claims no season and the note gives its Gulf Coast dates; Aleutians East spots have a check (no season claimed). No change. Open limit: Akutan and Akun, also Aleutians East, claim none either.

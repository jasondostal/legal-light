# Wyoming: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, weekday lookups, sun geometry) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

Every document below is saved in `shooting-hours-sources/WY/` (filename -> URL). PDFs were read with `pdftotext -layout`; metadata from `pdfinfo`. Commission chapters are cited by their printed page numbers ("p. 14-9"); brochures by PDF page. No official site refused a fetch.

**Legal text: Wyoming Game and Fish Commission regulations** (all linked from the WGFD landing page https://wgfd.wyo.gov/regulations, saved as `wgfd-regulations-page.html`). Each is a signed Commission copy ("WYOMING GAME AND FISH COMMISSION ... By: Mark E. Jolovich, President").
- **[CH2]** Ch. 2, *General Hunting Regulation*. `ch2-general-hunting.pdf` -> https://wgfd.wyo.gov/media/33692/download?inline . 11 pp; PDF Title "CH 2 04.22.2026.4 Final"; created 2026-04-28; signed "Dated: April 22, 2026". Standing rule, no season years.
- **[CH14]** Ch. 14, *Migratory Game Bird Hunting Seasons and Light Goose Conservation Order*. `migratory-seasons-lgco.pdf` -> https://wgfd.wyo.gov/media/33699/download?inline . 12 pp; created 2026-04-28; signed "Dated: April 22, 2026". The PDF Title metadata reads "CH 14 04.22.2025.5 Final" (a stale filename); the text itself fixes the year: "September 19-20, 2026" (p. 14-6) and "From November 14, 2026 through February 14, 2027" (p. 14-10). Its tables give month/day only.
- **[CH11]** Ch. 11, *Upland Game Bird and Small Game Hunting Seasons*. `upland-small-game-seasons.pdf` -> https://wgfd.wyo.gov/media/33698/download?inline . 9 pp; created 2026-04-28; "Dated: April 22, 2026". Tables give month/day only; the 2026 flyers below confirm the year.
- **[CH20]** Ch. 20, *Wild Turkey Hunting Seasons*. `wild-turkey-seasons.pdf` -> https://wgfd.wyo.gov/media/33701/download?inline . 2 pp; created 2026-04-28; "Dated: April 22, 2026"; headings "(g) 2026 Fall Season" and "(h) 2027 Spring Season".
- **[CH5] [CH6] [CH7]** Antelope, deer and elk seasons. `antelope-seasons.pdf` (media/33693), `deer-seasons.pdf` (media/33694), `elk-seasons.pdf` (media/33695), all `https://wgfd.wyo.gov/media/<id>/download?inline`; created 2026-04-27; each "Dated: April 22, 2026".
- **[CH3]** Ch. 3, black bear. `black-bear-seasons.pdf` -> https://wgfd.wyo.gov/media/33353/download?inline ; "Dated: January 13, 2026". **[CH42]** Ch. 42, mountain lion. `mountain-lion-seasons.pdf` -> https://wgfd.wyo.gov/media/32904/download?inline ; "Dated: July 16, 2025" (its season dates carry no year, e.g. "Sep. 1 - Mar. 31"). **[CH47]** Ch. 47, gray wolf. `gray-wolf-seasons.pdf` -> https://wgfd.wyo.gov/media/34011/download?inline ; "Dated: July 14, 2026". **[CH15]** Ch. 15, wild bison. `bison-seasons.pdf` -> https://wgfd.wyo.gov/media/33700/download?inline ; "Date: April 22, 2026".
- **[CH52]** Ch. 52, *Take of Nongame Wildlife from within Wyoming* (crow season). `ch52-nongame.pdf` -> https://wgfd.wyo.gov/media/33031/download?inline ; "Dated: September 10, 2025".
- **[CH23]** Ch. 23, *Lands and Waters Acquired or Administered by the Commission*. `commission-lands.pdf` -> https://wgfd.wyo.gov/media/30032/download?inline ; "Dated: March 12, 2024".
- **[CH25]** Ch. 25, falconry. `falconry.pdf` -> https://wgfd.wyo.gov/media/29263/download?inline ; "Dated: July 18, 2019".

**Agency brochures (summaries, not legal text).** Each opens with the same "DISCLAIMER: The following sections are a condensed summary of applicable wildlife laws ... This summary is in no way intended to alter the content or statutory intent of those laws."
- **[BIRDS]** *2026 Upland Game Bird and Small Game, Migratory Game Bird and Wild Turkey Hunting Brochure*. `brochure-upland-migratory-turkey-2026.pdf` -> https://wgfd.wyo.gov/media/33960/download?inline . 32 pp; created 2026-07-02; cover "2026 REGULATIONS". Reprints Ch. 11, 14, 20.
- **[BG]** *2026 Regulation brochure for antelope, deer and elk*. `brochure-antelope-deer-elk-2026.pdf` -> https://wgfd.wyo.gov/media/33850/download?inline . 64 pp, 29 MB; created 2026-06-15.
- **[FUR]** *2026-27 Furbearing Animal Hunting or Trapping Seasons Brochure*. `furbearer-brochure-2026-27.pdf` -> https://wgfd.wyo.gov/media/34090/download?inline ; cover "2026/27 REGULATIONS"; created 2026-08-11. Reprints Ch. 4 (the Ch. 4 regulation itself was not downloaded).
- **[WOLFB]** gray wolf brochure, `gray-wolf-brochure.pdf` -> https://wgfd.wyo.gov/media/34091/download?inline (2026-08-11). **[BEARB]** black bear brochure, `black-bear-brochure.pdf` -> https://wgfd.wyo.gov/media/33578/download?inline (2026-03-25). **[LIONB]** mountain lion brochure, `mountain-lion-brochure.pdf` -> https://wgfd.wyo.gov/media/34092/download?inline (cover "2026"; downloaded, used only as a cross-check).
- **[GLENDO]** *2026 Glendo Pheasant* flyer. `glendo-pheasant-2026.pdf` -> https://wgfd.wyo.gov/sites/default/files/2026-11/2026-Glendo-Pheasant-Hunt-Regulations.pdf (1 p., created 2026-09-03).
- **[SPRINGER]** *2026 Springer Permit* pheasant flyer. `springer-pheasant-flyer-2026.pdf` -> https://wgfd.wyo.gov/media/34154/download?inline (2 pp.).
- **[ASK]** WGFD "Ask Game and Fish" answer on shooting hours (published 2017-09-14, answered by a game warden). `ask-gf-sunrise.html` -> https://wgfd.wyo.gov/Ask-Game-and-Fish/span-id-docs-internal-guid-3c07782b-80e5-9476-ca .

**Statute.**
- **[WS23]** Wyoming Statutes Title 23 (Game and Fish), Legislative Service Office compilation. `ws-title23.pdf` -> https://wyoleg.gov/statutes/compress/title23.pdf (138 pp; created 2026-05-08).
- **[WS8]** Title 8. `ws-title8.pdf` -> https://wyoleg.gov/statutes/compress/title08.pdf (created 2026-05-08).
- **[HB44]** 2020 Enrolled Act No. 87 (HB0044), which created W.S. 8-4-115. `ws-2020-HB0044-enrolled.pdf` -> https://www.wyoleg.gov/2020/Enroll/HB0044.pdf .
- **[USC]** 15 U.S.C. 260a, U.S. Code 2024 edition (GPO). `usc-15-260a.html` -> https://www.govinfo.gov/link/uscode/15/260a?link-type=html .

**Federal regulations** (eCFR API, point-in-time 2026-12-03).
- **[CFR49]** 49 CFR part 71. `ecfr-49cfr71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71
- **[CFR32]** 50 CFR 32.69 (Wyoming refuges; last amended "91 FR 56365, Sept. 1, 2026"). `ecfr-50cfr32-69.xml` -> …/title-50.xml?part=32&section=32.69
- **[CFR20]** 50 CFR 20.11 and 20.133. `ecfr-50cfr20-11.xml`, `ecfr-50cfr20-133.xml` -> …/title-50.xml?part=20&section=20.11 (and 20.133)

**GIS** (WGFD's ArcGIS Online organisation; see 6c). `gis-services-index.json`, `gis-pheasant-hunt-areas-layer.json`, `gis-pheasant-hunt-areas-attrs.json`, `gis-whma-boundaries-service.json`, `gis-whma-boundaries-layer.json`, `gis-whma-boundaries-attrs.json`, `gis-waterfowl-zones-layer.json` -> https://services6.arcgis.com/cWzdqIyxbijuhPLw/ArcGIS/rest/services (`?f=json` on each layer; attribute queries with `returnGeometry=false`).

Legal hierarchy: the Commission chapters and Title 23 are the law. The brochures disclaim legal force (quoted above). Where I compared them (Ch. 2 §5, Ch. 11 pheasant table, Ch. 14 §4 and §8), the brochure text matches the chapter word for word.

---

## 1. How Wyoming turns the sun into legal time

**Short answer: bare "sunrise" and "sunset", with no definition, table, reference city or zone correction anywhere in the law or the brochures. WGFD's own guidance points hunters to the sun at their own location. Recommended model: local sun at the hunter's position (`method: 'local'`). Confidence: high on "no table", moderate-high on "local" (it rests on the plain words plus one agency web answer, not a legal definition).**

- **VERIFIED: the rules use bare sunrise/sunset.** [CH2] §5, p. 2-6: "(a) Big game, trophy game and small game animals may only be taken from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset. (b) Except as otherwise provided, upland game birds and wild turkey may only be taken from one-half (1/2) hour before sunrise to sunset." [CH14] §4(a), p. 14-9: "shooting hours for hunting all migratory game birds shall be from one-half (1/2) hour before sunrise until sunset."
- **VERIFIED (absence): no definition of sunrise, sunset or daylight.** Searched the [CH2] §2 definitions (a)-(eee) and [WS23] §23-1-101 for "sunrise", "sunset", "daylight": none. The only "night" in [WS23] is §23-3-305(e) (night hunting on private land, section 3).
- **VERIFIED (absence): no sunrise/sunset table.** Searched [BIRDS] (9 "sunrise" hits, all rule text or the pheasant hours table), [BG] (1 hit, the hours rule, PDF p. 11), [FUR], [WOLFB], [BEARB] and every chapter listed above. No table, no reference city, no correction per mile or per zone.
- **VERIFIED: the agency points to local sun.** [ASK]: "There are several ways to determine actual sunrise and sunset times at a specific location. The best way is to use a GPS device. The device will give a readout of the exact sunrise/sunset time at the location where it is being used. If you do not own a GPS, look up sunrise and sunset times for the town nearest your hunting location." It links NOAA's solar calculator. This is a 2017 web answer, not regulation text.
- **UNVERIFIED (inference): local sun at the hunter's spot is the legal measure.** Support: bare words in the law, no aid of any kind, and [ASK]. The "town nearest" fallback in [ASK] is a convenience, not a rule.
- **Derived, UNVERIFIED: why it matters.** Wyoming spans about 104.05°W to 111.05°W on one clock (section 2), so at equal latitude sunrise at the Idaho line comes about 28 minutes after sunrise at the Nebraska line (4 min per degree × 7°). A single reference-city reading would be badly wrong; Wyoming does not use one.
- **Guide vs law:** no conflict found on the sun model. The brochures repeat the chapter wording.

## 2. Time zones

- **VERIFIED: all of Wyoming is Mountain time.** [CFR49] §71.8: "The fourth zone, the mountain standard time zone, includes that part of the United States that is west of the boundary line between the central and mountain standard time zones described in § 71.7 and east of the boundary line between the mountain and Pacific standard time zones described in § 71.9." §71.7 runs through North Dakota, South Dakota, Nebraska, Kansas, Oklahoma and Texas; §71.9 runs along the Idaho-Montana line, the Salmon River, the Idaho-Oregon and Idaho-Nevada lines and the Utah-Nevada line. Wyoming lies wholly between the two. "Wyoming" appears nowhere in part 71 (searched). No county is on a minority clock; no county is split.
- **VERIFIED (absence): no place legally in one zone but keeping another.** Nothing in part 71 or in any WGFD chapter assigns a Wyoming area to another zone (searched for "Central", "Pacific", "Mountain Standard", "Mountain Daylight").
- **VERIFIED: Wyoming observes DST today.** 15 U.S.C. 260a(a) ([USC], 2024 ed.) advances standard time from the second Sunday in March to the first Sunday in November unless a state exempts itself by law. Wyoming has not exempted itself; it has instead passed a **contingent** permanent-DST law:
  - [WS8] §8-4-115: "(a) The year-round observed time of the entire state of Wyoming and all of the state's political subdivisions is mountain daylight time." Heading note: "{Note: Contingently effective, see effective date note.}"
  - [HB44] Section 2(a): "This act is effective on the first Sunday of November following the day on which both of the following have occurred: (i) Legislation enacted by the United States congress goes into effect to amend 15 U.S.C. § 260a to authorize states to observe daylight saving time year-round; and (ii) Not fewer than four (4) western states, including Wyoming, pass legislation to place all or a portion of those states on year-round daylight time".
  - [USC] (2024 ed.) still allows only exemption to standard time; its history line ends "Pub. L. 109–58 ... Aug. 8, 2005". So condition (i) was not met as of that edition. **UNVERIFIED** that no federal amendment has taken effect since the 2024 edition (not checked against later public laws). Section 7 puts this on the watch list.
- **VERIFIED: no hours rule names its clock.** Every fixed time in the hours rules is a bare clock time: "1:00 p.m." ([CH14] §4(b)); "8:00 a.m.", "2:00 p.m.", "11:00 a.m.", "4:00 p.m.", "3:00 p.m." ([CH11] §3(g)). The only zone-named time found is a bobcat registration deadline, "until 5:00 p.m. Mountain Standard Time" ([FUR] Ch. 4 §10), which is not an hours rule. Since the whole state is on one clock, bare times read on the local Mountain clock (MDT before 2026-11-01, MST after, MDT again from 2027-03-14; derived).

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, coots, geese (all zones, both flyways, early Canada goose) | 30 min before sunrise | sunset | **VERIFIED** [CH14] §4(a), p. 14-9 (quoted §1). Exception: Goshen County dark geese, 1 p.m. on set weekdays (section 4). |
| Teal | 30 min before sunrise | sunset | **VERIFIED (absence)**: Wyoming has no separate teal season. Teal fall under the duck rows; [CH14] §2(i) p. 14-6 gives only a bonus "two (2) blue-winged teal" Oct. 3-11 (C1, C1A) and Sept. 26-Oct. 4 (C2). No sunrise-only teal rule (searched "teal", "sunrise"). |
| Youth / veteran / active-military waterfowl days | 30 min before sunrise | sunset | **VERIFIED** [CH14] §2(j)(iv), p. 14-7: "shooting hours and other regulations that apply to the regular duck and goose seasons ... shall apply during the special hunting days". |
| Light goose conservation order (Central Flyway, Feb. 15-Apr. 30, 2027) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [CH14] §8, p. 14-12: "Shooting hours for taking light geese during the light goose conservation order shall be from one-half (1/2) hour before sunrise until one-half (1/2) hour after sunset." |
| Mourning dove, sora and Virginia rail, snipe, sandhill crane | 30 min before sunrise | sunset | **VERIFIED** [CH14] §4(a) ("all migratory game birds"). **No noon opener** for dove: VERIFIED absence, [CH14] has no clock time except §4(b) (searched "a.m.", "p.m.", "noon"). |
| Falconry, migratory birds (regular and extended seasons) | 30 min before sunrise | sunset | **VERIFIED** [CH14] §5, p. 14-9: falconry seasons are "in accordance with the limitations in this Section, Section 2, Section 3 and Section 4". |
| Crow (Nov. 1-Feb. 28) | **no hours stated** | | **VERIFIED absence**: [CH52] §8(b), p. 52-4 sets only dates, methods and limits ("open hunting seasons for the taking of American Crow ... annually from January 1 through February 28 and from November 1 through December 31"); searched [CH52] for "sunrise", "sunset", "hours". Crows are not "migratory game birds" ([CFR20] 20.11 limits that term to Anatidae, Columbidae, Gruidae, Rallidae, Scolopacidae) and not "game birds" ([WS23] §23-1-101(a)(iv)), so neither [CH14] §4 nor [CH2] §5 reaches them. 20.133 sets no hours (VERIFIED, read in full). |
| Eurasian collared-dove | **no hours stated** | | **VERIFIED** [CH52] §8(c): may be "taken for commercial or personal use without a permit". Not a game bird season; no hours. |
| Antelope, deer, elk, moose, bighorn sheep, mountain goat (all seasons and weapons, archery included) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CH2] §5(a) ("Big game"; big game defined in [WS23] §23-1-101(a)(i) as "antelope, bighorn sheep, deer, elk, moose or mountain goat"). [BG] PDF p. 11: "Big game and trophy game animals may only be taken from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." [CH5]/[CH6]/[CH7] contain no other hours (searched). |
| Wild bison | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CH15] §10(a), p. 15-3: "Shooting hours for the hunting of wild bison shall be from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." |
| Black bear, mountain lion (trophy game) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CH2] §5(a); trophy game defined [WS23] §23-1-101(a)(xii)(A) "Black bear, grizzly bear or mountain lion". [BEARB] PDF p. 7 same. Lion with dogs only "during open hours for the lawful taking of mountain lions" ([CH42] §3(b), p. 42-1); dog-training pursuit season also "from one-half (1/2) hour before sunrise until one-half (1/2) hour after sunset" ([CH42] §5(b), p. 42-4). |
| Gray wolf, trophy game areas | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CH47] §4(c), p. 47-2: "Gray wolves may only be taken from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." [WOLFB] PDF p. 12 same. |
| Gray wolf outside trophy areas; coyote, jackrabbit, porcupine, raccoon, red fox, skunk, stray cat (predatory animals) | **any time** | | **VERIFIED** [WS23] §23-3-103(a): "Predatory animals and predacious birds may be taken without a license in any manner and at any time except as provided by ..." (the listed exceptions are methods and trespass, not hours). Predatory animal defined §23-1-101(a)(viii). Night limits: see "Night hunting" below. **DISPUTED: see 11.3** |
| Fall and spring wild turkey | 30 min before sunrise | sunset | **VERIFIED** [CH2] §5(b) (quoted §1). [CH20] sets no other hours (searched). |
| Sage, blue (dusky), ruffed and sharp-tailed grouse; chukar and gray partridge | 30 min before sunrise | sunset | **VERIFIED** [CH2] §5(b); "Upland Game Birds" defined [CH2] §2(ccc). [CH11] §3(a)-(f) set no hours (searched). |
| Pheasant, Areas 1, 2 (Dec.), 7 (outside Table Mountain), 11 | 30 min before sunrise | sunset | **VERIFIED** [CH11] §3(g) table, p. 11-4/11-5. Areas 1 and 11 cover all of the state outside the special areas. Area 7 is "All of Goshen County excluding Hunt Area 8". **DISPUTED: see 11.5** |
| Pheasant, special areas | **fixed clock times** | | **VERIFIED** [CH11] §3(g); listed in section 6 (Areas 2, 5, 8, 9 and Table Mountain WHMA). |
| Cottontail, snowshoe hare, red/grey/fox squirrel | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [CH2] §5(a) ("small game animals"; defined [WS23] §23-1-101(a)(xi)). [BIRDS] PDF p. 8: "Small game animals may only be taken from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." Note small game closes 30 min *later* than upland birds. |
| Furbearers by hunting (badger, beaver, bobcat, marten, mink, muskrat, weasel) | **no hours stated** | | **VERIFIED absence**: [CH2] §5 names only big, trophy and small game, upland birds and turkey; the [FUR] reprint of Ch. 4 has no "sunrise", "sunset" or hunting-hours text (only trap-check intervals). [FUR] PDF p. 4: "Artificial light and IR technologies are NOT legal for taking furbearing animals." Reading "no hours" is inference (open question 3). **DISPUTED: see 11.4** |
| Falconry, upland birds and small game | as the quarry's rule | | **VERIFIED by structure**: [CH25] §11 lets falconers take game birds and small game "in accordance with existing Wyoming Game and Fish Commission regulations"; [CH25] sets no hours (searched); [CH11] §10 sets seasons only, including cottontail/hare/squirrel Mar. 2-Aug. 31. Interpretation, not one sentence. |

**Night hunting** (described in text, not modelled, per standing ruling):
- **VERIFIED:** night hunting on private land needs written permission: [WS23] §23-3-305(e) "No person shall hunt at night upon privately owned or leased lands except with written permission of the landowner or lessee." "Night" is undefined.
- **VERIFIED:** artificial light is banned for all wildlife except predatory animals (landowner/permittee on own land; public officers; on public or state land subject to Commission limits) and raccoon on foot with a hound and handlight ([WS23] §23-3-306(b), (d)).
- **VERIFIED:** [CH2] §21(c), p. 2-11: "Hunting of predatory animals at night with artificial light or lighting devices, thermal or infrared imaging or other light imaging on public land shall be closed from September 1 through December 31." §21(b): an activated IR strobe beacon is required when using lights or thermal on public land.

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Goshen County dark-goose 1 p.m. close on four weekdays.** [CH14] §4(b), p. 14-9: "From November 14 through the close of the dark goose season, daily shooting hours for dark geese shall end at 1:00 p.m. on Mondays, Tuesdays, Thursdays and Fridays within the following areas: Goshen County north of Wyoming Highway 313 on the west side of U.S. Highway 85, and north of County Road 32 on the east side of U.S. Highway 85." Goshen is in Zone C1A ([CH14] §2(i)(ii)(B) "ZONE C1A shall include Goshen and Platte counties"), whose dark goose season runs Nov. 14-Feb. 14 ([CH14] p. 14-6). So the rule runs **Mon/Tue/Thu/Fri, Nov. 16, 2026 to Feb. 12, 2027** (derived: Nov. 14, 2026 is a Saturday, Feb. 14, 2027 a Sunday). The area is a **highway-bounded part of one county**, not a whole county. Wednesdays and weekends keep the sunset close. Light geese are not "dark geese" ([CH2] §2(q), (bb)).
- **VERIFIED: light goose conservation order Feb. 15-Apr. 30, 2027 closes 30 min after sunset** ([CH14] §8 and §7 table, p. 14-12). Central Flyway only ([CH14] §7(b)(v)).
- **VERIFIED: pheasant weekday/holiday hours on two areas** ([CH11] §3(g), p. 11-4): Area 2 weekdays 8 a.m.-2 p.m. vs weekends 8 a.m.-sunset (Nov. 1-30); Area 5 weekdays 11 a.m.-sunset vs weekends, Veterans Day, Thanksgiving and Christmas 30 min before sunrise-sunset. Both are site-scoped (section 6).
- **VERIFIED: predator night lights and thermal on public land closed Sept. 1-Dec. 31** ([CH2] §21(c)); so open Jan. 1-Aug. 31 (derived).
- **VERIFIED (absence): nothing else changes the hours by date or weekday.** Searched [CH2], [CH14], [CH11], [CH20], [CH5]-[CH7], [CH3], [CH42], [CH47], [CH15] for "a.m.", "p.m.", "noon", "Sunday", "Monday", "opening day": no opening-day late start, no noon opener for dove or waterfowl, no statewide Sunday or weekday closure, no early teal sunrise start, no spring turkey noon close. Youth days (waterfowl, Springer and Glendo pheasant) change who may hunt, not the hours (section 6 for the pheasant youth days on clock-hour areas). **DISPUTED: see 11.1**

## 5. 2026-27 season dates

All **VERIFIED** against the cited chapter unless marked. Chapter tables give month/day; the year comes from the dated text quoted in Sources. Hours for big and trophy game do not change with season, so their hunt-area dates are not tabulated here.

**Waterfowl zones** — **VERIFIED** [CH14] §2(i)(ii), p. 14-5: "ZONE C1 shall include Big Horn, Converse, Hot Springs, Natrona, Park and Washakie counties, and Fremont County excluding those portions south or west of the Continental Divide. ZONE C1A shall include Goshen and Platte counties. ZONE C2 shall include Albany, Campbell, Crook, Johnson, Laramie, Niobrara, Sheridan and Weston counties; and that portion of Carbon County east of the Continental Divide." Pacific Flyway: [CH2] §2(ll) "the portion of Wyoming west of the Continental Divide, including the Great Divide Basin." Fremont and Carbon counties are split by the Divide.

| Season | Dates | Source |
|---|---|---|
| Dove | Sept. 1-Nov. 29, 2026 | [CH14] §2(g) p. 14-2 |
| Sora and Virginia rail | Sept. 1-Nov. 9, 2026 | same |
| Snipe | Sept. 1-Dec. 16, 2026 | same |
| Sandhill crane | limited quota Areas 1-6, 8 between Sept. 1 and Oct. 18; general Area 7 Sept. 12-Nov. 8, 2026 | [CH14] §2(h) p. 14-3 |
| Youth/veteran/military days | Pacific Flyway and C2: Sept. 19-20, 2026; C1 and C1A: Sept. 26-27, 2026 | [CH14] §2(j) |
| Pacific Flyway ducks, mergansers, coots | Sept. 26, 2026-Jan. 8, 2027 | [CH14] §2(i)(i) p. 14-4 |
| Pacific Flyway geese | early Canada Sept. 1-8; dark and light Sept. 26-Dec. 31, 2026 | same |
| C1 ducks, coots | Oct. 3-20 and Nov. 14, 2026-Jan. 31, 2027 | [CH14] p. 14-5 |
| C1 dark geese | Oct. 3-20 and Nov. 20, 2026-Feb. 14, 2027 | same |
| C1A ducks, coots | Oct. 3-20 and Nov. 14, 2026-Jan. 31, 2027 | [CH14] p. 14-6 |
| C1A dark geese | Oct. 3-14 and Nov. 14, 2026-Feb. 14, 2027 | same |
| C2 ducks, coots, dark geese | Sept. 26-Nov. 29 and Dec. 12, 2026-Jan. 12, 2027; early Canada goose Sept. 1-8 | same |
| Central Flyway light geese | Oct. 3-Dec. 30, 2026 and Jan. 30-Feb. 14, 2027 | [CH14] p. 14-5 |
| Light goose conservation order | Feb. 15-Apr. 30, 2027 | [CH14] §7 p. 14-12 |
| Extended falconry | dove Nov. 30-Dec. 16; rails Nov. 10-Dec. 16; C1/C1A ducks Oct. 21-28; C2 ducks Sept. 21-25 and Nov. 30-Dec. 2, 2026 | [CH14] §5 p. 14-9/14-10 |
| Crow | Nov. 1-Dec. 31, 2026 and Jan. 1-Feb. 28, 2027 | [CH52] §8(b) ("annually") |
| Sage grouse (Area 1 only; 2-4 closed) | Sept. 19-30, 2026 | [CH11] §3(a) p. 11-1 |
| Blue (dusky), ruffed, sharp-tailed grouse | Sept. 1-Dec. 31, 2026 | [CH11] §3(c), (d), (f) |
| Chukar, gray partridge | Sept. 15, 2026-Jan. 31, 2027 | [CH11] §3(e) |
| Pheasant | Areas 1, 5, 7, 9, 11: Nov. 1-Dec. 31; Area 2: Nov. 1-Dec. 31 (any pheasant to Nov. 30); Area 8: Springer permit Oct. 15-31, then Nov. 1-30, 2026 | [CH11] §3(g); year from [GLENDO] "November 1 – December 31, 2026" and [SPRINGER] "October 15 – October 31, 2026" |
| Pheasant youth-only days | Springer Oct. 17, 25, 31; Glendo Sundays Nov. 8, 15, 22, 29; Bud Love and Area 2 Sat. Nov. 14; Yellowtail Nov. 13-15, 2026 | [CH11] §5(c), §6, §7 |
| Cottontail, snowshoe hare, squirrels | Sept. 1, 2026-Mar. 31, 2027 | [CH11] §8 p. 11-8 |
| Fall turkey (Area 1, statewide) | archery only Sept. 1-30; any weapon Oct. 1, 2026-Jan. 31, 2027 | [CH20] §2(g) "2026 Fall Season" |
| **Spring turkey 2027 (published)** | general Apr. 20-May 31, 2027; Type 3 Apr. 1-May 31, 2027 (Converse, Natrona, Campbell, Johnson, Sheridan counties) | [CH20] §2(h) "2027 Spring Season" |
| Black bear | spring seasons from Apr. 15 or May 1 to June 15; fall from Aug. 1/15 or Sept. 1 to Oct. 31 or Nov. 15, by hunt area | [CH3] §9 p. 3-7 (recurring dates, no year; dated Jan. 13, 2026) |
| Mountain lion | Sept. 1-Mar. 31 (most areas), to Apr. 30 or Aug. 31 in some | [CH42] §3(i) (recurring, no year) **DISPUTED: see 11.2** |
| Antelope, deer, elk, moose, sheep, goat, bison, trophy-area wolf | by hunt area and licence type | [CH5]-[CH7], [CH15], [CH47]; not tabulated (hours constant) |
| Predatory animals | all year | [WS23] §23-3-103(a) |

## 6. Land with its own hours or closures

### 6a. Land with different daily hours (the drawn set) — all pheasant only

All **VERIFIED** from [CH11] §3(g), p. 11-4/11-5 (area descriptions p. 11-5; counties from [CH11] §4(a) where stated). These hours apply to **pheasant**; other species on the same land keep the statewide rules (no other hours found in [CH11]). All clocks are Mountain.

| Land | Legal cite | County | Hours | Window (2026) |
|---|---|---|---|---|
| Pheasant Area 2: Ocean Lake WHMA, Mile High Ranch Access Area, Killebrew Ranches Access Area, Sand Mesa WHMA east of Bass Lake Road | [CH11] §3(g), §3(g)(i) "Area 2" | Fremont ([CH11] §4(a)(iii), (vii)) | Nov. 1-30: **weekdays 8:00 a.m.-2:00 p.m.; weekend days 8:00 a.m.-sunset**. Dec. 1-31: 30 min before sunrise-sunset | Nov. 1-Dec. 31 |
| Pheasant Area 5: Yellowtail WHMA north of U.S. 14A | [CH11] §3(g) "Area 5" | Big Horn ([CH11] §4(a)(vi)) | **Weekdays 11:00 a.m.-sunset**; weekend days, "Veterans Day (State Observed Holiday), Thanksgiving Day, Christmas Day": 30 min before sunrise-sunset | Nov. 1-Dec. 31 |
| Table Mountain WHMA (inside Area 7) | [CH11] §3(g) "Table Mountain WHMA 8:00 a.m. 4:00 p.m." | Goshen ([CH11] §4(a)(v)) | **8:00 a.m.-4:00 p.m.** daily; Pond No. 1 closed after Nov. 13 (§3(g)(ii)(D)) | Nov. 1-Dec. 31 |
| Pheasant Area 8: Springer/Bump-Sullivan WHMA | [CH11] §3(g) "Area 8", §5 | Goshen ([CH11] §4(a)(iv)) | **8:00 a.m.-4:00 p.m.** (Springer permit days: check in by 8 a.m., check out by 4:30 p.m., §5(b), (d)); land south of CR 42 and west of CR 37 closed to pheasant after Nov. 13 (§3(g)(ii)(C)) | Oct. 15-31 (permit), Nov. 1-30 |
| Pheasant Area 9: Glendo (Bureau of Reclamation withdrawal lands bordering and including Glendo State Park, plus the adjoining Access Yes walk-in area) | [CH11] §3(g) "Area 9" | Platte ([CH11] §4(a)(ii)) | **8:00 a.m.-3:00 p.m.** ([GLENDO]: "Shooting Hours 8:00 AM – 3:00 PM") | Nov. 1-Dec. 31 |

Derived weekday notes for Area 5: Veterans Day Nov. 11, 2026 is a Wednesday, Thanksgiving Nov. 26 a Thursday, Christmas Dec. 25 a Friday, so all three are weekdays that get the early start (state observance of Veterans Day on Nov. 11 itself is **UNVERIFIED**).

### 6b. Closures and other land rules (summary)

**VERIFIED** unless noted. Migratory-bird closed areas by species and date: Hawk Springs, Springer, Table Mountain Pond No. 1, Miller Lake and a North Platte River reach (Goshen); Festo Lake, Wheatland Reservoir No. 1 (Platte); Ocean Lake aeration area Nov. 15-Mar. 10 (Fremont); Eden Reservoir (Sweetwater); Palisades Reservoir (Lincoln); South Park WHMA northwest reservoirs (Teton) ([CH14] §3, p. 14-7/14-9). Several of these are closed on the youth days ([CH14] §2(j)(vi)). Bump-Sullivan Managed Goose Hunt Area: from Nov. 14, 2026 through Feb. 14, 2027 dark-goose hunting only from the 19 numbered pits/blinds or within 50 yards ([CH14] §6) — a method rule, not hours. Pheasant closures at Ocean Lake (Dec. 15-31), Downar Bird Farm, Springer HQ, Sheridan Bird Farm ([CH11] §3(g)(ii)). Commission lands: [CH23] §5(a), p. 23-4: "Department publications or signs shall designate any exceptions to this regulation", and hunting is allowed "on areas as designated by Commission regulation, Department publication or sign" — so posted signs and per-area web pages can add rules the chapters do not show. Access Yes walk-in areas likewise ([BIRDS] PDF p. 5: "Department publications or signs shall serve as official regulations of the Commission"). **National wildlife refuges** ([CFR32] 50 CFR 32.69): Bamforth, Cokeville Meadows, Hutton Lake, National Elk Refuge, Pathfinder and Seedskadee set **no daily shooting hours of their own**; only access times (Cokeville: "Hunters may only access the refuge 1 hour before legal sunrise until 1 hour after legal sunset"; Bamforth and Seedskadee: enter "1 hour before legal shooting hours") and season or species limits (Hutton Lake youth waterfowl days only, upland Nov. 1-Mar. 1; National Elk Refuge permits). Grand Teton National Park elk (Hunt Area 75): [CH7] §8 sets permits, closures and weapons but no hours (searched); park permit conditions not checked (**UNVERIFIED**). Wind River Reservation: state seasons reach only "non-Indian owned fee title lands within the exterior boundaries of the Wind River Reservation" where they say so ([CH14] §2(h)(iii) Area 4; [CH5] Area 117); tribal hunting rules not researched (**UNVERIFIED**).

### 6c. GIS layers

All in WGFD's ArcGIS Online organisation `services6.arcgis.com/cWzdqIyxbijuhPLw`. **VERIFIED** ownership: the `WildlifeHabitatManagementAreaBoundaries` and `Waterfowl_Zones` services in the same organisation carry copyright "Wyoming Game and Fish Department, State of Wyoming", and `WHMA_Boundaries` features link to wgfd.wyo.gov area pages. All queried 2026-12-06.
- **Pheasant hunt areas (the right layer for 6a)**: https://services6.arcgis.com/cWzdqIyxbijuhPLw/ArcGIS/rest/services/Pheasant_Hunt_Areas/FeatureServer/0 . Polygons; name field **`HUNTAREA`** (integer); 15 features: areas 1, 2, 5, 7, 8, 9, 11 (VERIFIED). Extents (derived from `returnExtentOnly`): Area 2 43.14-43.34°N, 108.65-108.20°W (Ocean Lake/Riverton area); Area 5 44.86-44.94°N, 108.34-108.19°W (Yellowtail); Area 8 41.85-41.89°N, 104.33-104.27°W (Springer); Area 9 42.46-42.63°N, 105.13-104.93°W (Glendo). **Caveat, VERIFIED:** its layer description reads "This data set represents the 2014 pheasant hunt area boundaries for Wyoming" (last edit 2026-10-14). Whether Area 2's polygons include the Mile High Ranch and Killebrew Ranches access areas named in 2026 is **UNVERIFIED** (open question 6). No hours attribute.
- **WHMA boundaries (for Table Mountain)**: https://services6.arcgis.com/cWzdqIyxbijuhPLw/ArcGIS/rest/services/WildlifeHabitatManagementAreaBoundaries/FeatureServer/0 . Polygons, 115 features; name field **`WHMA_Name`** (e.g. "Table Mountain" 2 features, "Springer/Bump Sullivan" 9, "Yellowtail" 6, "Ocean Lake" 7, "Sand Mesa", "Bud Love", "North Glendo"); description "2024 Wildlife Habitat Management Area boundaries"; last edit 2025-07-14. A second copy, `WHMA_Boundaries/FeatureServer/4` (109 features; fields `WHMA_Name`, `MoreInfoLink`, `DateUpdated`; last edit 2026-11-23), carries the per-area web link. No hours attribute in either.
- **Waterfowl zones**: https://services6.arcgis.com/cWzdqIyxbijuhPLw/ArcGIS/rest/services/Waterfowl_Zones/FeatureServer/0 . Field `Zone` ("C1", "C1A", "C2", "Pac Flyway"); description "the 2013 waterfowl hunt area boundaries"; last edit 2021-11-29. Zones match whole counties except the Continental Divide split of Fremont and Carbon, which matches [CH14] text (not compared geometrically; **UNVERIFIED**).
- **Not found:** any polygon for the Goshen County 1 p.m. dark-goose area ([CH14] §4(b)); searched the service list for "goose", "waterfowl", "goshen" (only the zones layer, a 2015 waterfowl management areas layer with fields `MGMTAREA`/`SQMILES`, and a label-point layer).
- USFWS refuge boundaries (no Wyoming refuge has own hours, so not needed): not re-queried this session.

## 7. Validity and publication timing

- **VERIFIED: the 2026-27 chapters were adopted together on April 22, 2026** ([CH2], [CH5]-[CH7], [CH11], [CH14], [CH15], [CH20] all "Dated: April 22, 2026"; PDFs created April 27-28, 2026). They reach into 2027: [CH14] to Apr. 30, 2027 (LGCO); [CH20] "2027 Spring Season" to May 31, 2027. Spring 2027 bear seasons (to June 15) come from [CH3]'s recurring dates.
- **VERIFIED: no single licence or regulation year is stated in the chapters.** [CH14] §2(c): "HIP permits expire on June 30 each year." [BIRDS] PDF p. 8: "Game bird and small game licenses expire on the date indicated on the license." [CH52] crow dates and [CH42] lion dates recur "annually" with no year.
- **VERIFIED: brochure timing in 2026**: [BG] created 2026-06-15; [BIRDS] 2026-07-02; [FUR], [WOLFB], [LIONB] 2026-08-11; [GLENDO] 2026-09-03.
- **UNVERIFIED (inference from the 2026 files): cadence.** The Commission appears to adopt the next year's season chapters in April and WGFD posts brochures June-August. No official schedule was found. The 2027-28 chapters (fall 2027, spring 2028) are not published.
- **VERIFIED: Commission may close big game seasons on 48 hours' notice and trophy game immediately** ([CH2] §8); bear, lion and wolf areas close on quotas ([CH3], [CH42], [CH47]). These end seasons, not daily hours.
- **Watch item, VERIFIED**: W.S. 8-4-115 would move Wyoming to year-round MDT on the first Sunday of November after federal authorisation plus four western states (section 2).
- **Fit to REGS_2026 (Aug. 1, 2026-July 31, 2027)**: everything above falls inside it; the April 2026 chapters cover it end to end.

## 8. Official source list (pollable)

1. WGFD regulations landing page (lists every chapter and brochure; the `/media/<id>/download` ids change when a document is replaced): https://wgfd.wyo.gov/regulations
2. Chapter 2, general hunting (hours rule): https://wgfd.wyo.gov/media/33692/download?inline
3. Chapter 14, migratory birds and LGCO: https://wgfd.wyo.gov/media/33699/download?inline
4. Chapter 11, upland and small game (pheasant hours): https://wgfd.wyo.gov/media/33698/download?inline
5. Chapter 20, wild turkey: https://wgfd.wyo.gov/media/33701/download?inline
6. Chapter 52, nongame (crow): https://wgfd.wyo.gov/media/33031/download?inline
7. Brochures: birds https://wgfd.wyo.gov/media/33960/download?inline ; antelope/deer/elk https://wgfd.wyo.gov/media/33850/download?inline ; furbearer https://wgfd.wyo.gov/media/34090/download?inline
8. Wyoming Secretary of State rules system (official filed rules; ASP.NET search, not scripted this session): https://rules.wyo.gov
9. Title 23: https://wyoleg.gov/statutes/compress/title23.pdf ; Title 8 (DST): https://wyoleg.gov/statutes/compress/title08.pdf
10. 50 CFR 32.69: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.69 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
11. GIS: `Pheasant_Hunt_Areas/FeatureServer/0`, `WildlifeHabitatManagementAreaBoundaries/FeatureServer/0`, `WHMA_Boundaries/FeatureServer/4`, `Waterfowl_Zones/FeatureServer/0` under https://services6.arcgis.com/cWzdqIyxbijuhPLw/ArcGIS/rest/services
12. Per-WHMA pages (signed exceptions under [CH23]), e.g. https://wgfd.wyo.gov/Public-Access/WHMA/WHMA/Yellowtail (from the `MoreInfoLink` field; not opened)

## 9. Open questions / not verified

1. **Sun model.** No definition of sunrise in Wyoming law. Recommend local sun at the hunter's spot (USNO/NOAA standard, upper limb with refraction), as [ASK] describes. Low risk: there is no table to conflict with.
2. **Goshen County 1 p.m. dark-goose area has no polygon.** It is the part of Goshen north of WY 313 (west of US 85) and north of CR 32 (east of US 85). Options: (a) a rule choice "Are you north of WY 313 / CR 32 in Goshen County?" scoped to Goshen, yes (1 p.m.) assumed first; (b) apply 1 p.m. county-wide in Goshen on those weekdays; (c) hand-digitise the line. Recommend (a), falling back to (b) if the engine cannot scope a choice to a county; both are the stricter reading. Also undecided: whether Springer/Bump-Sullivan lies inside the area (not checked).
3. **Furbearer hunting hours**: none stated anywhere ([CH2] §5 omits furbearers; Ch. 4 reprint has none). Recommend `none: true` with a note that lights and thermal are illegal for furbearers. The Ch. 4 regulation itself was not downloaded; only the brochure reprint.
4. **Crow**: no hours in [CH52] or federal law. Recommend `none: true`, dates in the note.
5. **"Night"** in W.S. 23-3-305(e) (written permission on private land) is undefined. Text only.
6. **Pheasant layer age.** The `Pheasant_Hunt_Areas` description says 2014 boundaries. Confirm that Area 2 covers the Mile High Ranch and Killebrew Ranches access areas and Sand Mesa east of Bass Lake Road as the 2026 text says, before drawing it. Table Mountain comes from the WHMA layer.
7. **Area 5 holiday dates.** "Veterans Day (State Observed Holiday)" assumed Nov. 11, 2026 (a Wednesday); the state observance date was not checked.
8. **Signs and per-area pages** can add WHMA and walk-in rules ([CH23] §5(a)). Not pollable; show a note on drawn land.
9. **Grand Teton NP elk (Area 75) and National Elk Refuge** permit conditions not opened; neither CFR nor [CH7] sets hours there.
10. **Wind River Reservation** tribal hunting codes not researched; recommend the app says state hours do not govern tribal members on tribal land.
11. **Federal DST status after the 2024 U.S. Code edition** not checked; and rules.wyo.gov filing and effective dates for the April 22, 2026 chapters not confirmed (the signed WGFD copies were used).
12. **Big game, bear, lion, wolf season dates** were not tabulated per hunt area (hours are the same in every one).
13. **Chapter 4 legal text**, the Ch. 42 2026 brochure and the black bear brochure were only cross-checked, not read in full.

Needs hand download: none (no official site refused a fetch).

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: header comment and helpers (lines 1-89: `D`, `REGS_2026`, `SR`/`SS`, `CLOCK`, `CLOCK_IN`, `TZ_SHIFT = { CT: 0, ET: 60, MT: -60 }`, `zoneOf`, `looseZones`), the Kentucky entry (lines 665-740) and the Pennsylvania entry (lines 742-814).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, **`tz: 'MT'`**, no `tzCounties`, no `tzSplit` (whole state one zone; `MT` already exists in `TZ_SHIFT`). `regs: REGS_2026` covers every 2026-27 rule.
- `waterfowl`: `SR(-30)`-`SS(0)` (ducks, geese, coots, mergansers, dove, rail, snipe, crane, youth days, falconry).
- `lightgoose`: `SR(-30)`-`SS(30)`, `season: [D(2027,2,15), D(2027,4,30)]`, note "Central Flyway only".
- `deer` (big game, bison, bear, lion, trophy-area wolf, **small game**): `SR(-30)`-`SS(30)`.
- `upland` (grouse, partridge, pheasant outside special areas) and `turkey`: `SR(-30)`-`SS(0)`; turkey `season` Sept. 1, 2026-Jan. 31, 2027 and Apr. 1/20-May 31, 2027 (published).
- `nohours` `none: true`: predatory animals (coyote, red fox, raccoon, skunk, jackrabbit, porcupine, wolf outside trophy areas), crow, collared-dove, furbearers (pending ruling 3). Night rules (private-land written permission; public-land lights closed Sept. 1-Dec. 31) go in the note, per the standing ruling.
- Goshen dark-goose close: an `adjust` `{ from: D(2026,11,14), to: D(2027,2,14), days: [1,2,4,5], close: CLOCK(13), counties: ['Goshen'], why }` on a separate dark-goose rule, if it is acceptable to apply it county-wide (stricter). Bare `CLOCK(13)` is right because the state has one clock.
- Pheasant special areas: `siteRules` with `own: true` text per site (as KY's `'ky-waterfowl'`), keyed to `Pheasant_Hunt_Areas` `HUNTAREA` in (2, 5, 8, 9) and `WHMA_Name = 'Table Mountain'`, with fixed clocks 8 a.m.-4 p.m. (Table Mountain, Area 8) and 8 a.m.-3 p.m. (Area 9) and windows Nov. 1-Dec. 31 (Area 8 Oct. 15-Nov. 30). Needs a `pheasant` rule separate from `upland` so the site rule does not touch grouse.
- `sources`/`watch` map onto section 8.

**Needs something new**
1. **`zone-scoped-override`** — the Goshen 1 p.m. close covers only the part of Goshen north of WY 313 / CR 32, a highway-bounded polygon with no official layer. Exact modelling needs a hand-built polygon or a county-scoped `choice` (whether `adjust` accepts `counties` and `when` together was not visible in the lines read).
2. **`weekday-site-hours`** (new label) — site rules whose hours differ by weekday and named holiday: Area 2 weekdays 8 a.m.-2 p.m. vs weekends 8 a.m.-sunset (Nov. 1-30 only, then sun hours); Area 5 weekdays 11 a.m.-sunset vs weekends, Veterans Day, Thanksgiving and Christmas from 30 min before sunrise. `adjust.days` exists for statewide rules; per-site day splits (and a holiday list) are not visible in the KY/PA entries. Related to `weekday-site-closure`, but the day is open with different hours rather than closed.
3. **`tribal-land`** — Wind River Reservation: state rules reach only non-Indian fee land inside it. A note or a mask, not hours.
- Not needed now: `no-dst` (Wyoming observes DST); but W.S. 8-4-115 (permanent MDT, contingent) belongs on the `watch` list. `civil-twilight`, `night-only-window`, `site-tz-override`, `weekday-site-closure` do not arise.

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** Every saved PDF in `shooting-hours-sources/WY/` was re-extracted with `pdftotext -layout` (brochures page by page with `-f/-l` so PDF page cites could be checked). I read Ch. 2, Ch. 14, Ch. 11 and Ch. 20 in full, and the cited sections of Ch. 3, 15, 23, 25, 42, 47 and 52, W.S. 23-1-101, 23-3-103, 23-3-304, 23-3-305, 23-3-306, 23-3-307, 8-4-101 and 8-4-115, HB0044, the [USC] page, [ASK], and the eCFR XML for 49 CFR 71 and 50 CFR 20.11, 20.133 and 32.69. Live checks: I fetched https://wgfd.wyo.gov/regulations again and listed its links; re-downloaded every chapter and both pheasant flyers from the live `/media/<id>` and `/sites/default/files` URLs; sent HEAD requests for the six large brochures; re-downloaded Title 23, Title 8, HB0044, the govinfo 15 U.S.C. 260a page and [ASK]; pulled 49 CFR 71 and the three 50 CFR sections from the eCFR API (point-in-time 2026-12-03, which the eCFR titles endpoint reports as "up_to_date_as_of 2026-12-03" for titles 49 and 50); and queried the four ArcGIS layers again (layer JSON, feature counts, `HUNTAREA` and `WHMA_Name` tallies, extents). To hunt for omissions I also fetched four chapters the sheet did not use: Ch. 4 (https://wgfd.wyo.gov/sites/default/files/content/PDF/Regulations/CH-4_SOS.pdf), Ch. 8 moose (media/33696), Ch. 9 bighorn sheep and mountain goat (media/33697) and Ch. 34 (CH-34-Final-Clean_Signed.pdf). I searched all of them for sunrise, sunset, shooting/legal/hunting/open hours, daylight, night, a.m., p.m., noon and Sunday. Weekday, holiday and day-count arithmetic was recomputed in Python. Downloads went to the scratchpad. Because no live file differed from its saved copy, no `-live` file was written next to the originals.

**Result.** 86 VERIFIED claims in sections 1-6 checked: every one in sections 1-4, and in sections 5-6 every hours or clock claim plus every date row, the 6b closure and refuge claims, and the 6c GIS claims. 81 confirmed and 5 disputed. One of the disputes matters for hours (11.1). The other four are cite, date-range or wording errors that do not change an hours window. Every quote I checked appears at the cited section and page, apart from the page cite in 11.4. All derived weekday arithmetic is correct: Nov. 14, 2026 is a Saturday and Feb. 14, 2027 a Sunday, so the Goshen 1 p.m. rule runs Mon. Nov. 16, 2026 to Fri. Feb. 12, 2027 (52 affected days). Veterans Day Nov. 11, 2026 is a Wednesday, Thanksgiving Nov. 26 a Thursday and Christmas Dec. 25 a Friday. The Glendo youth days Nov. 8, 15, 22 and 29 are all Sundays. DST ends Nov. 1, 2026 and resumes Mar. 14, 2027. The 7° longitude span gives 28 minutes. Crow seasons total 120 days, inside the 124-day federal cap in 50 CFR 20.133(b)(2).

### Disputed claims

1. **Section 4, "VERIFIED (absence): nothing else changes the hours by date or weekday."** The wolf rules do change by date. In Wolf Hunt Area 12 (the Seasonal Wolf Trophy Game Management Area), whether a wolf may be taken, and under which hours, depends on the date. [CH47] §4(j), p. 47-3: "Gray wolves located in Hunt Area 12 are designated as trophy game animals from October 15 through the last day of February in the subsequent year, but the hunting season shall end on December 31 or when the mortality limit has been reached ... Gray wolves located in Hunt Area 12 are designated as predatory animals from March 1 through October 14 and during this time period may be taken without a license." Statute: [WS23] §23-1-101(a)(xii)(B)(II), "any gray wolf located, from October 15 through the last day of February in the subsequent year, within the following described area". The result in Area 12 is three regimes. Mar. 1-Oct. 14: predatory, no hours (§23-3-103(a)). Oct. 15-Dec. 31: trophy, 30 min before sunrise to 30 min after sunset ([CH47] §4(c)). Jan. 1-end of Feb.: trophy but the season is closed, so no take at all. The search terms the researcher used (a.m., p.m., noon, weekday names) could not find this rule. Sections 3 and 10 model wolves only as "trophy areas" vs "outside trophy areas", so the date switch is missing everywhere.
2. **Section 5, Mountain lion row: "Sept. 1-Mar. 31 (most areas), to Apr. 30 or Aug. 31 in some".** [CH42] §3(i), p. 42-3 table: "24  Sep. 1 - May 31  Unlimited". Area 24 runs to **May 31**, a close date the sheet does not list. Area 5 also has a separate segment, "Apr. 1 - Apr. 30* ... Valid off national forest*". The 2026 lion brochure [LIONB] prints the same Area 24 dates. Hours are unaffected.
3. **Section 3, predatory-animal row: "the listed exceptions are methods and trespass, not hours".** One of the exceptions that [WS23] §23-3-103(a) preserves is §23-3-305. That section includes (e): "No person shall hunt at night upon privately owned or leased lands except with written permission of the landowner or lessee." That is a time-of-day limit on predator hunting, not a method or trespass rule. The sheet does record this rule under "Night hunting", so only the parenthetical is wrong.
4. **Section 3, furbearer row: "[FUR] PDF p. 4: 'Artificial light and IR technologies are NOT legal for taking furbearing animals.'"** The quote is on **PDF p. 5** of `furbearer-brochure-2026-27.pdf`, in the boxed note under the predator-light bullets. PDF p. 4 holds only the general "Artificial Light for Hunting Prohibited; Exception" text. The quote is correct; the page cite is wrong.
5. **Section 3, pheasant row: "Areas 1 and 11 cover all of the state outside the special areas."** [CH11] §3(g)(i), p. 11-5: Area 1 is Fremont (less Area 2), Sheridan, Johnson, Park, Washakie, Hot Springs and Big Horn (less Area 5). Area 11 is "The entire State of Wyoming excluding the lands described in Areas 1, 2, 5, 7, 8 and 9." So Area 7 (Goshen outside Area 8) is also outside the special areas and in neither 1 nor 11. All three areas share the same hours, so the effect is wording only.

### Could not re-open
- **Current 15 U.S.C. 260a beyond the 2024 edition.** On 2026-12-06 uscode.house.gov served only a shell page ("website features and functionality are temporarily unavailable"). Its banner read "current through Public Law 119-149 (November 23, 2026)", but the section text and the download page were not served. The govinfo 2024-edition page is byte-identical to [USC]. So the sheet's UNVERIFIED point stands: whether any federal permanent-DST amendment has taken effect since the 2024 edition. Every VERIFIED claim in sections 1-6 was re-opened.
- **Six large brochures** ([BG], [BIRDS], [FUR], [WOLFB], [BEARB], [LIONB]) were checked against the live URLs by HEAD only. Content-Length matches the saved file to the byte, and Last-Modified matches the creation dates (2026-06-15, 07-02, 08-11, 08-11, 03-25, 08-11). They were not re-downloaded and byte-compared.
- rules.wyo.gov (official filed copies and effective dates) was not scripted. This is the sheet's own open question 11.

### Omissions found
1. **Wolf Hunt Area 12's seasonal status switch** (see 11.1). It is missing from sections 3, 4, 5 and 10. The trophy-area wolf season windows (Sep. 15-Dec. 31; Area 12 Oct. 15-Dec. 31; [CH47] §4(h), p. 47-3) are not tabulated either, and outside those windows trophy-area wolves may not be taken at all.
2. **Where wolves are not predatory.** [CH47] §4(a), p. 47-1, makes wolves predatory "except for: (i) Those areas where gray wolves are designated as trophy game animals; and, (ii) Yellowstone National Park; and, (iii) The Wind River Reservation, except on non-Indian owned fee titled lands." The "any time" row in section 3 should exclude Yellowstone and the Wind River Reservation, not only the trophy areas.
3. **Upland and small-game falconry season dates.** [CH11] §10(b), p. 11-9: "Except for sage grouse, the falconry season shall open September 1 and close March 1 ... The sage grouse falconry season shall open September 1 and close January 31 in sage grouse hunt area 1." §10(f) adds cottontail, hare and squirrel falconry Sep. 1-Mar. 1 and Mar. 2-Aug. 31. In these extended windows the [CH2] §5 hours still apply, but section 5 lists only the extended migratory-bird falconry dates. §10(c) also closes pheasant Areas 8 and 9 to falconry.
4. **Sharp-tailed grouse range.** [CH11] §3(f)(i): "Area 1. That portion of Wyoming east of the Continental Divide." Section 5 lists the Sep. 1-Dec. 31 season as if it were statewide.
5. **Refuge limits on predators and furbearer-like species.** [CFR32] 32.69(b)(2)(iii) (Cokeville Meadows) and (f)(2)(ii) (Seedskadee) allow red fox, raccoon, skunk and, at Seedskadee, coyote only "from September 1 until the end of the last open big game, upland bird, or small game season". Cokeville's access rule, "1 hour before legal sunrise until 1 hour after legal sunset", applies to all hunting there, so it also caps predator hunting. Section 6b mentions the access times, but not that they override the statewide "any time" predator rule on those refuges.
6. **Yellowtail youth pheasant days.** Nov. 13-15, 2026 ([CH11] §7(b)) fall Fri., Sat., Sun. In Area 5 the Friday is a weekday with an 11:00 a.m. start, and the weekend days start 30 min before sunrise. Section 4 says section 6 covers youth days on clock-hour areas, but 6a does not discuss them.
7. **Checked, nothing missing:** Ch. 8 (moose) and Ch. 9 (sheep and goat), both "Dated: April 22, 2026", have no hours rule; their only clock times are horn-registration office hours, "8:00 a.m. – 5:00 p.m.", in Ch. 9. The Ch. 4 legal text has no hunting hours, which supports the "no hours" reading for furbearers. Ch. 34 has no hours. No other sunrise, sunset, clock or Sunday rule turned up in the main texts beyond what the sheet lists.
8. **Resolves open question 7 / the 6a UNVERIFIED note:** [WS8] §8-4-101(a)(vii) "Veterans Day, November 11" is a Wyoming legal holiday. Under (b) it moves to Monday only if it falls on a Sunday. Nov. 11, 2026 is a Wednesday, so Area 5's holiday early start is on Nov. 11.

### Edition check per main source
- **WGFD landing page** https://wgfd.wyo.gov/regulations (live, 2026-12-06): every chapter, brochure and flyer id the sheet cites is still the one linked, and no newer version is listed.
- **Byte-identical to the live file:** [CH2] media/33692, [CH14] 33699, [CH11] 33698, [CH20] 33701, [CH5] 33693, [CH6] 33694, [CH7] 33695, [CH3] 33353, [CH42] 32904, [CH47] 34011, [CH15] 33700, [CH52] 33031, [CH23] 30032, [CH25] 29263, [GLENDO], [SPRINGER]. All are in force as linked. The 2026-27 season chapters are "Dated: April 22, 2026". The standing chapters are older but still the linked editions: Ch. 3 Jan. 13, 2026; Ch. 42 July 16, 2025, with lion dates matching the Aug. 2026 [LIONB]; Ch. 47 July 14, 2026; Ch. 52 Sept. 10, 2025; Ch. 23 Mar. 12, 2024; Ch. 25 July 18, 2019. The Ch. 14 PDF title "CH 14 04.22.2025.5" is a stale filename; the text fixes 2026-27, as the sheet says.
- **Brochures** [BG], [BIRDS], [FUR], [WOLFB], [BEARB], [LIONB]: same size and Last-Modified as the live files (HEAD); covers say 2026 or 2026/27. These are current.
- **[WS23], [WS8], [HB44], [USC] (2024 edition), [ASK]:** byte-identical to live.
- **eCFR [CFR49], [CFR32], [CFR20]:** byte-identical to a fresh 2026-12-03 pull, which is the current eCFR date. The latest version of 32.69 is 2026-09-01. Part 71's last change is 2016-10-17, and "Wyoming" does not appear in it. 71.7 runs (a) Montana-North Dakota, (b) South Dakota, (c) Nebraska, (d) Kansas-Colorado, (e) Oklahoma-Texas-New Mexico. 71.9 runs from the Idaho-Montana line via the Salmon River, the Idaho-Oregon and Idaho-Nevada lines, and the Utah-Nevada-Arizona-California lines. So all of Wyoming is in the mountain zone (§71.8), as the sheet says.
- **GIS:** live layers match the sheet: `HUNTAREA`, 15 features in areas {1, 2, 5, 7, 8, 9, 11}, "2014" description, last edit 2026-10-14; WHMA layer 115 features with Table Mountain 2, Springer/Bump Sullivan 9, Yellowtail 6, Ocean Lake 7; `WHMA_Boundaries/4` 109 features; Waterfowl_Zones 2013, last edit 2021-11-29. Extents agree to within 0.01°. The service list is identical to the saved index. A `WHMA_BoundaryExceptions` layer exists in the same organisation and was not examined; it may matter for open question 8.
- **Flag, not a dispute:** the landing page's "Furbearing Animal Hunting or Trapping Seasons" link (CH-4_SOS.pdf) serves a Ch. 4 "Dated: July 14, 2021". Its season table matches the 2026-27 [FUR] reprint, but I could not confirm from WGFD alone that no later Ch. 4 was filed. The landing page also still links a superseded "2025 Bump-Sullivan Managed Goose Hunt Flyer" (media/32929, Nov. 15, 2025-Feb. 15, 2026). It has no hours rule, and Ch. 14 §6 governs 2026-27.

## 12. Live check from hand downloads (2026-12-07)

The owner saved the filed copies of five Game and Fish chapters from rules.wyo.gov on 2026-12-07. Files are in `shooting-hours-sources/WY/hand/`.

**Result: nothing differs.** Every hours claim that cites these chapters is confirmed against the filed text.

| Chapter | Filed copy | Compared with | Result |
|---|---|---|---|
| Ch. 2, General Hunting Regulation | effective 06/10/2026 to current (ref. 040.0001.2.06102026) | `ch2-general-hunting.pdf` | Word-for-word identical. §5(a) and (b) as quoted in section 3. |
| Ch. 14, Migratory Game Bird Seasons and Light Goose Conservation Order | effective 06/10/2026 to current | `migratory-seasons-lgco.pdf` | Identical apart from table header order in the text extraction. |
| Ch. 23, Commission lands | effective 05/15/2024 to current | `commission-lands.pdf` | Identical. |
| Ch. 52, Nongame | effective 10/23/2025 to current | `ch52-nongame.pdf` | Word-for-word identical. |
| Ch. 4, Furbearing Animal Hunting or Trapping Seasons | effective 09/03/2021 to current | not previously downloaded (only the brochure reprint) | The regulation contains no "sunrise", "sunset" or hunting-hours text. This confirms the "no hours stated" reading for furbearers (open question 3). |

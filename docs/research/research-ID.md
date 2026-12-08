# Idaho: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations, table fits) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

All files are saved in `~/working/shooting-hours-sources/ID/`. An earlier, unfinished run had already downloaded most of them; for each one I kept, I re-downloaded the live file in this session and compared SHA-1 hashes (all identical), or replaced it. PDFs were read with `pdftotext` (with and without `-layout`).

- **[MIG]** IDFG, *Idaho Migratory Game Bird 2026–2027 Seasons & Rules*. https://idfg.idaho.gov/sites/default/files/seasons-rules-migratory-2026-27.pdf → `seasons-rules-migratory-2026-27.pdf`. 37 pp. PDF created 2026-11-20, modified 2026-11-20. PDF page 2 is a "Seasons and Rules Corrections" page, "UPDATED: NOVEMBER 2026". **Printed page = PDF page − 1.** Linked from https://idfg.idaho.gov/rules/migratory, which says "Last updated 11-20-2026" (saved as `idfg-rules-migratory-2026-12-06.html`).
- **[UPL]** IDFG, *Idaho Upland Game, Turkey & Furbearer 2026 & 2027 Seasons & Rules*. https://idfg.idaho.gov/sites/default/files/seasons-rules-upland-game-2026-2027_0.pdf → `seasons-rules-upland-game-2026-2027_0.pdf`. 55 pp. Created 2026-10-28. PDF page 2 is the corrections page, "UPDATED: OCTOBER 2026". **Printed page = PDF page − 1.** This is the file linked from https://idfg.idaho.gov/rules/upland ("Last updated 11-20-2026"; saved as `idfg-rules-upland-2026-12-06.html`). The earlier run had saved the February 2026 print edition (`2026-2027_uplandgame_web.pdf`, created 2026-02-02, still linked from https://idfg.idaho.gov/rules). It is superseded, and I cite nothing from it.
- **[BG]** IDFG, *Idaho Big Game 2026 Seasons & Rules*. https://idfg.idaho.gov/sites/default/files/seasons-rules-big-game-2026.pdf → `seasons-rules-big-game-2026.pdf`. 125 pp. Created 2026-04-07, modified 2026-09-03. Corrections page "UPDATED: JULY 2026". Cover: "Black Bear Seasons: August 2026 - July 2027 / Mountain Lion, Gray Wolf Seasons: July 2026 - June 2027". **Printed page = PDF page − 1.** Landing page https://idfg.idaho.gov/rules/big-game (saved as `idfg-rules-big-game-2026-12-06.html`).
- **Legal status of the three brochures, VERIFIED:** [MIG] p.4 (PDF 5) and [UPL] p.4 (PDF 5) both say: "Information in this brochure summarizes rules and is an official proclamation of the Idaho Fish and Game Commission for the taking of wildlife. The official rules are available at adminrules.idaho.gov/rules/current". [BG] p.4 (PDF 5) carries the same sentence. IDAPA 13.01.07.100 says the Commission "sets ... hunting ... seasons ... by proclamation". **So in Idaho the brochures are themselves Commission proclamations, not mere summaries.**
- **[IDAPA]** Idaho Administrative Code, IDAPA 13 (Fish and Game), current compiled chapters from https://adminrules.idaho.gov/rules/current/13/<n>.pdf. That URL 301-redirects to `https://files.dfm.idaho.gov/dfm-admin-website/rules/current/13/<n>.pdf`. Read: 13.01.06 (classification), 13.01.07 (taking of wildlife), 13.01.08 (big game), 13.01.09 (game birds), 13.01.16 (furbearers) → `idapa-1301NN.pdf` (+ `.txt`). PDFs created 2026-06-11 / 2026-06-24. 13.01.08 carries "(7-1-26)" amendment stamps, so these are the post-2026-session compilations.
- **[CODE]** Idaho Code §36-1101, §36-201, §36-202. https://legislature.idaho.gov/statutesrules/idstat/Title36/T36CH11/SECT36-1101/ (and …/T36CH2/SECT36-201/, …/SECT36-202/) → `idaho-code-SECT36-1101.html`, `idaho-code-SECT36-201.html`, `idaho-code-SECT36-202.html`.
- **[CFR49]** 49 CFR part 71, eCFR API point-in-time 2026-12-01 (`https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71`) → `ecfr-49cfr71-2026-12-01.xml`. Part 71's latest version date is 2016-10-17.
- **[CFR50]** 50 CFR 32.31 (Idaho refuges), eCFR API 2026-12-01 → `ecfr-50cfr32.31-2026-12-01.xml`. Last amended "91 FR 56317, Sept. 1, 2026".
- **[GIS]** IDFG ArcGIS Online services (owner `idahofishandgame`): Pheasant_Stocking and Administrative_Regions (section 6). Saved: `gis-pheasant-stocking-layer0-2026-12-06.json`, `gis-pheasant-stocking-query-geom-2026-12-06.json`, `gis-idfg-admin-regions-layer0.json`.
- **[RULES]** IDFG "Seasons and Rules" landing page, https://idfg.idaho.gov/rules → `idfg-rules-page-2026-12-06.html`.

---

## 1. How Idaho turns the sun into legal time

**Short answer: two models, depending on the game.**
- Migratory game birds except crow: the [MIG] proclamation prints four daily tables of clock times, one per group of counties, and says "No further adjustments are necessary."
- Everything else (big game, turkey, upland birds and animals, crow): the law says only "sunrise"/"sunset", with no table and no definition, so the model is local sun at the hunter's spot.
- The administrative rule behind both says bare "sunrise". So the table and the rule can disagree, and they do: by up to ~8 minutes at the open and ~14 minutes at the close (derived).
- Recommendation, per the standing ruling: for migratory birds use the **stricter of the table and local sun** (later open, earlier close). Confidence that the table is meant to bind: high. Confidence that local sun also binds alongside it: medium (open question 1).

- **VERIFIED: the rule text.** [IDAPA] 13.01.07.400, p.18: "No person may shoot at game birds, American crow, or game animals outside of official shooting hours." 400.01: "Official shooting hours for migratory game birds and wild turkey are from one-half (1/2) hour before sunrise until sunset." 400.02: "Official shooting hours for big game animals, upland game animals, upland game birds except for wild turkey, and American crow are from one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset. In locations requiring possession of an Upland Game Bird permit, the Commission may designate alternate official shooting hours by proclamation." Both subsections are stamped (3-31-22).
- **VERIFIED (absence): IDAPA defines neither sunrise nor sunset and prints no table.** I searched every saved chapter (13.01.01, .02, .04, .06, .07, .08, .09, .10, .11, .15, .16) for "sunrise", "sunset", "shooting hours", "daylight" and "night". The only hits were 13.01.07.400, 13.01.08.413 (wolf, section 3) and the 13.01.09 scope line.
- **VERIFIED: the migratory proclamation prints the table.** [MIG] p.15 (PDF 16): "Official Shooting Hours for the 2026-2027 Migratory Game Bird Seasons (EXCEPT CROWS) / Official shooting hours are from 1/2 hour before sunrise until sunset. Beginning and ending times are shown in the tables below. No further adjustments are necessary."
  - The table has four columns of "Begin AM / End PM", one row per day, Sept. 1, 2026 to March 10, 2027, on pp.15–17 (PDF 16–18). The column headings (verbatim, abbreviated):
    1. "Benewah, Bonner, Boundary, Clearwater, Kootenai, Latah, Lewis, Nez Perce and Shoshone counties and that portion of Idaho Co. north of the Salmon River (Pacific Time)"
    2. "Ada, Adams, Boise, Canyon, Elmore, Gem, Owyhee, Payette, Valley and Washington counties and that portion of Idaho Co. south of the Salmon River (Mountain Time)"
    3. "Blaine, Butte, Camas, Cassia, Custer, Gooding, Jerome, Lemhi, Lincoln, Minidoka and Twin Falls counties (Mountain Time)"
    4. "Bannock, Bear Lake, Bingham, Bonneville, Caribou, Clark, Franklin, Fremont, Jefferson, Madison, Oneida, Power and Teton counties (Mountain Time)"
  - These are 43 named counties plus Idaho County split two ways, i.e. all 44.
  - The Pacific column is blank from Feb. 16 (the northern seasons have closed by then). **DISPUTED: see 11.2**
- **VERIFIED: table defects in the printed edition.**
  - (a) A "29" row is printed under FEBRUARY (PDF 18), but February 2027 has 28 days.
  - (b) Column 3 End reads "5:27" on Feb. 28 and "5:30" on Mar. 2, between 6:2x and 6:3x neighbours. These look like one-hour typos, and the literal reading would close those days an hour early.
  - The corrections page (PDF 2) lists no table correction.
- **VERIFIED: no other brochure prints a table.** [UPL] and [BG] only restate the rule: [UPL] p.13 "Upland game birds: From one-half hour before sunrise to one-half hour after sunset"; p.20 (turkey) "Shooting hours are from one-half hour before sunrise to sunset"; [BG] p.95 (PDF 96) "Big game animals may be hunted only from one-half hour before sunrise to one-half hour after sunset." I searched both texts for "Begin AM" and "No further adjustments": no hits.
- **Derived, UNVERIFIED: what the table is.** I parsed all 191 real rows and fitted a single point per column (NOAA sunrise/sunset, −0.833°, Begin = sunrise − 30, End = sunset, standard time + DST until Nov. 1). The best fits, each with a mean absolute error of 0.9–1.4 min:
  - col. 1 ≈ 46.4°N 117.1°W (Lewiston)
  - col. 2 ≈ 43.6°N 116.2°W (Boise)
  - col. 3 ≈ 43.0°N 114.3°W (between Shoshone and Twin Falls)
  - col. 4 ≈ 43.0°N 112.6°W (Pocatello–Blackfoot)
  - So each column is one reference town's sun, not an envelope of its zone.
  - In March, the col. 2 and col. 4 Begin times run 4–5 min earlier than the fitted point predicts, and the reason is unknown.
- **Derived, UNVERIFIED: table vs local sun** (table minus local, over every table day; + = table later):

| Spot (column) | Begin, table − local | End, table − local |
|---|---|---|
| Bonners Ferry (1) | −7.0 to +7.3 | +1.9 to **+13.6** (Dec. 23) |
| Lewiston (1) | −1.5 to +3.2 | −2.4 to +2.3 |
| Elk City (1) | +6.2 to +9.6 | +2.7 to +9.4 |
| Weiser (2) | **−8.2** (Mar. 2) to −1.2 | −5.3 to +0.8 |
| Riggins (2) | −7.4 to +2.8 | −4.0 to +7.4 |
| Stanley (3) | **−8.0** (Dec. 31) to −0.3 | −4.6 to +4.2 |
| Salmon (3) | −7.2 to +4.7 | −1.6 to +10.8 |
| Driggs (4) | +0.7 to +8.0 | +3.4 to +10.2 |
| Island Park (4) | −1.0 to +7.9 | +1.5 to +11.4 |

  A negative Begin means the table lets a hunter start before local sunrise − 30. A positive End means the table runs past local sunset.
- **VERIFIED: where the table wins under the rule's own words.** 13.01.07.400.02 expressly lets the Commission set "alternate official shooting hours by proclamation" only for Upland Game Bird permit areas. 400.01 (migratory) contains no such clause. Whether a proclamation table can override the rule's "sunrise" for migratory birds is a legal question (open question 1).

## 2. Time zones

- **VERIFIED: the Mountain–Pacific line crosses Idaho.** [CFR49] §71.9(a): "From the junction of the Idaho-Montana boundary with the boundary between the United States and Canada southerly along the Idaho-Montana boundary to the boundary line between Idaho County, Idaho, and Lemhi County, Idaho; thence southwesterly along the boundary line between those two counties to the main channel of the Salmon River; thence westerly along the main channel of the Salmon River to the Idaho-Oregon boundary". §71.9(d): "All municipalities located upon the zone boundary line described in this section are in the mountain standard time zone."
- **Derived from the §71.9(a) text, UNVERIFIED as a list: Pacific counties.** Benewah, Bonner, Boundary, Clearwater, Kootenai, Latah, Lewis, Nez Perce, Shoshone, and **Idaho County north of the Salmon River**. Everything else is Mountain, including Idaho County south of the river and all of Lemhi.
  - The list agrees with [MIG]'s column headings (VERIFIED, section 1) and with [MIG] p.4: "Offices in the Panhandle and Clearwater regions are in the Pacific Time Zone; all others are in the Mountain Time Zone."
- **VERIFIED: one county is split, by a river, not a county line.** Idaho County. The split follows "the main channel of the Salmon River", and [MIG] keys its table columns to the same line.
  - UNVERIFIED: which clock towns on the river keep (e.g. Riggins, which sits on the Salmon). §71.9(d) puts boundary municipalities in Mountain time. No Idaho source checked.
- **VERIFIED: Idaho observes DST (implied by the official table).** [MIG] col. 2 Begin is 7:49 on Oct. 31 and 6:50 on Nov. 1; col. 1 is 6:58 → 5:59. The table ends Mar. 10, 2027, before DST resumes (Mar. 14). The state DST statute was not opened.
- **VERIFIED: rules that name a clock.** None of the hours rules does.
  - The release-area "10:00am" / "8:00am" opens ([UPL] p.13) name no zone; the Clearwater and Panhandle release areas are on Pacific time, the rest on Mountain, so these read as local clock (UNVERIFIED as to IDFG intent).
  - The only explicit zone wording found is administrative: [UPL] p.9 "Sage-grouse tags will be available for purchase at 10:00am Mountain Time (MDT)".
  - Hours that hang off the sun need no zone.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, coots, geese (all species), snipe, swans; youth/veteran weekend | 30 min before sunrise, **as printed in the [MIG] table** | sunset, as printed | **VERIFIED** [IDAPA] 13.01.07.400.01; [MIG] p.15 table header (quoted section 1). Youth weekend: [MIG] p.7 "All other state rules and federal regulations pertaining to take of migratory game birds are in effect for this hunt." |
| Early teal | no season | | **VERIFIED absence**: "teal" appears in [MIG] only on the bird-identification pages (text lines 1281–2167); no teal season is listed on pp.6–8. |
| Light geese, Feb.–Mar. 10, 2027 segments (Areas 3 and 4) | table | table (sunset) | **VERIFIED** [MIG] p.11: these are regular light goose seasons. Only the methods are relaxed: "recorded or electronically amplified bird calls ... and unplugged shotguns ... may be used to hunt light geese. These hunting methods apply to the light goose seasons in Area 3 and Area 4 from February 16 to March 10, 2027." **No conservation-order hours**: there is no LGCO, and no "after sunset" close appears in [MIG] (searched "conservation order", "after sunset"). |
| Mourning and white-winged dove (incl. Eurasian collared) | table | table | **VERIFIED** 13.01.07.400.01; [MIG] p.13. **No noon opener**: searched [MIG] for "noon", "a.m.", "p.m."; the only hits are office hours. **DISPUTED: see 11.1** |
| Sandhill crane (permit, eastern Idaho) | table | table | **VERIFIED** 400.01; [MIG] p.14 carries no separate hours. |
| American crow | 30 min before sunrise (local sun) | **30 min after sunset** | **VERIFIED** 13.01.07.400.02 (quoted section 1); [MIG] p.13: "No person shall take American crows: From one-half hour after sunset to one-half hour before sunrise." The table header excludes crows ("EXCEPT CROWS"). |
| Wild turkey, spring and fall (general, youth, controlled) | 30 min before sunrise | **sunset** | **VERIFIED** 13.01.07.400.01; [UPL] p.20 (PDF 21): "Shooting hours are from one-half hour before sunrise to sunset." |
| Upland game birds (pheasant, quail, chukar, gray partridge, forest grouse, sharp-tailed grouse, sage-grouse) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 13.01.07.400.02; [UPL] p.13 (PDF 14). |
| Upland game birds **on Upland Game Bird Permit Release Areas during the pheasant season** | **10:00 a.m.**; **8:00 a.m.** in the Clearwater Region | 30 min after sunset | **VERIFIED** [UPL] p.13 (PDF 14): "Upland game birds on Upland Game Bird Permit Release Areas where pheasants are stocked: From 10:00am to one-half hour after sunset, during the pheasant season, except for those areas in the Clearwater Region where shooting hours are 8:00am to one-half hour after sunset." Authority: 400.02, last sentence. Drawn land, section 6. |
| Upland game animals (cottontail, pygmy rabbit, snowshoe hare) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 400.02; [UPL] p.17 (PDF 18): "No person may take upland game animals: From one-half hour after sunset to one-half hour before sunrise." |
| Deer, elk, pronghorn, moose, bighorn sheep, mountain goat, black bear, mountain lion | 30 min before sunrise | 30 min after sunset | **VERIFIED** 400.02; [BG] p.95 (PDF 96) (quoted section 1). The moose/sheep/goat brochure was not opened; the rule covers all "big game animals" (13.01.06.100). |
| Gray wolf | 30 min before sunrise | 30 min after sunset; **outside hours with a landowner's written permission (private land) or an IDFG permit (public land)** | **VERIFIED** [BG] p.77 (PDF 78): "Hunting Hours: Hunting hours are from one-half hour before sunrise to one-half hour after sunset." p.78 (PDF 79): "A hunter may take wolves outside of hunting hours, only if: • On private land, the hunter is the landowner or has written permission from the landowner ... • On public land (government-owned land), the hunter has obtained a permit from IDFG". [IDAPA] 13.01.08.413.03 (7-1-26) is the same in rule form; 413.01: "A lawfully trapped gray wolf may be dispatched at any hour". |
| Predatory wildlife (coyote, jackrabbit, skunk, weasel, starling, **raccoon**, rattlesnake) and unprotected wildlife | **no hours** | | **VERIFIED** [CODE] §36-201 (the list). [IDAPA] 13.01.06.300.03, p.8: these "may be taken in any amount, at any time, and in any manner, by holders of the appropriate valid Idaho hunting ... license". **Lights**: §36-1101(b)6 bans hunting "any animal or bird except raccoon by the aid of a spotlight, flashlight or artificial light", except for unprotected or predatory wildlife by landowners or their written designees on their land, and on public land "after obtaining a permit to do so from the director". **DISPUTED: see 11.3** [UPL] p.36 (PDF 37) adds: "It is lawful to hunt raccoons on public lands without a permit". p.38: "No person hunting raccoon at night shall: • Hunt on private land without obtaining written permission". |
| Furbearers that may be hunted (badger, bobcat, red fox) | **no hours stated** | | **VERIFIED absence**: no hours in 13.01.16 (searched "hour", "sunrise", "light", "night"). Furbearers are not named in 13.01.07.400, which lists "game birds, American crow, or game animals". [UPL] p.37 (PDF 38): "No person may hunt any furbearing animal with or by the aid of artificial light." Whether 400.02 reaches furbearers: open question 4. |
| Falconry | hours of the quarry | | **VERIFIED by structure**: 13.01.07.400 is written by quarry ("game birds ... game animals"), not by method. **DISPUTED: see 11.4** [UPL] p.30 (falconry) states no hours (searched). Extended falconry seasons run outside firearm seasons; for migratory birds, [MIG] p.13 gives dove falconry Jan. 23–Mar. 10, 2027. Whether the printed table governs falconry after Mar. 10 is moot, because the table and the season both end Mar. 10. |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED (absence): no statewide date- or weekday-dependent hours.**
  - Searched: [MIG], [UPL] and [BG], each for "noon", "a.m.", "p.m.", "opening day", "Sunday" and "weekday"; and [IDAPA] 13.01.07 and 13.01.09.
  - Found: none in [IDAPA] 13.01.07 or 13.01.09 beyond the site rules below.
  - Found: no noon or late openers for waterfowl, dove or big game; no youth-day hour change; no early closes.
- **VERIFIED: the only date-scoped hours rule is site-bound.** The release-area 10 a.m. / 8 a.m. open holds "during the pheasant season" ([UPL] p.13). **DISPUTED: see 11.5** The pheasant season is resident Oct. 15–Dec. 31, 2026 and nonresident Oct. 20–Dec. 31, 2026 ([UPL] p.11–12).
  - Whether the **youth pheasant season Oct. 8–14** counts as "the pheasant season" for the 10 a.m. rule is unstated. [UPL] p.11 says it is "open statewide for all licensed hunters 17 years of age or younger, including any location where Idaho Fish and Game releases pheasants". Open question 5.
- **VERIFIED: the migratory table changes each day by itself.** Hours do not vary by zone beyond the table, and the table's own DST shift on Nov. 1 is built in.
- **VERIFIED: weekday closures exist only on specific land** (Roswell Marsh, Kootenai NWR; section 6).
- **Night windows, described in text per the standing ruling:**
  - wolf outside hours, by permit or landowner permission;
  - predatory and unprotected wildlife at any hour, with lights only under the §36-1101(b)6 conditions;
  - raccoon at night (written permission needed on private land).
  - None of these is date-bound.

## 5. 2026-27 season dates

These matter for section 3 only as "is the season open"; Idaho's hours do not change with the date. All are **VERIFIED** against the page cited.

| Season | Dates | Source |
|---|---|---|
| Youth / veterans-active military waterfowl | Sept. 26–27, 2026 | [MIG] p.7 |
| Ducks, mergansers, coots, snipe | Area 1 Oct. 19, 2026–Jan. 31, 2027; Area 2 Oct. 3, 2026–Jan. 15, 2027; Area 3 (Benewah, Bonner, Boundary, Kootenai, Shoshone) Oct. 10, 2026–Jan. 22, 2027; scaup shorter | [MIG] p.8 |
| Canada goose | Area 1 Oct. 19–Jan. 31; Area 2 Oct. 3–Jan. 15; Area 3 Nov. 3–Feb. 15, 2027; Area 4 Sept. 1–15 and Oct. 3–Dec. 31, 2026 | [MIG] p.9 |
| White-fronted goose | Area 1 Oct. 3–Jan. 15; Area 2 Oct. 19–Jan. 31; Area 3 Nov. 3–Feb. 15; Area 4 Oct. 10–Jan. 22 | [MIG] p.10 |
| Light goose | Area 1 Oct. 3–Jan. 15; Area 2 Oct. 19–Jan. 31; Area 3 Oct. 19–Dec. 24, 2026 and Feb. 1–Mar. 10, 2027; Area 4 Oct. 3–Dec. 23, 2026 and Feb. 16–Mar. 10, 2027; Area 5 Oct. 10–Jan. 22 | [MIG] p.11. The Area 3 closure note misprints its year: "February 1 – March 10, 2026" (the white-fronted page says 2027). |
| Mourning dove | Sept. 1–Oct. 30, 2026; extended falconry Jan. 23–Mar. 10, 2027 | [MIG] p.13 |
| American crow | Oct. 27, 2026–Feb. 28, 2027 | [MIG] p.13; [UPL] p.30 |
| Sandhill crane (tag) | Sept. 1–Oct. 30, 2026 by area | [MIG] p.14 |
| Pheasant | resident Oct. 15–Dec. 31, 2026; nonresident Oct. 20–Dec. 31, 2026; youth Oct. 8–14, 2026 (2027: same days) | [UPL] p.11–12 |
| Quail; chukar and gray partridge | Sept. 15, 2026–Jan. 31, 2027 | [UPL] p.7 (quail), p.8 (chukar, partridge) |
| Sharp-tailed grouse (Area 1 only) | Oct. 1–Nov. 8, 2026 | [UPL] p.10 |
| Spring turkey 2027 (general) | youth Apr. 8–14 (most units) or Apr. 8–May 25 (listed units); general **Apr. 15–May 25, 2027**; Farragut archery Apr. 15–30 | [UPL] p.22 (PDF 23), headed "2026 & 2027 Spring Turkey - General Seasons". **Published for 2027**; the brochure is a two-year proclamation. |
| Fall turkey | Aug. 30–Jan. 31 / Dec. 31 / Oct. 9 by unit | [UPL] p.22 |
| Furbearers hunted | badger and (most regions) red fox year-round; Panhandle and Clearwater fox Oct. 10–Mar. 31; bobcat Dec. 14–Feb. 16 | [UPL] p.31–32 |
| Black bear spring 2027; mountain lion and wolf | spring bear in the [BG] "Fall 2026 and Spring 2027" tables (not transcribed); lion and wolf "July 2026 - June 2027" | [BG] cover; bear tables pp.69–72 (PDF 70–73) |

Deer and elk unit-by-unit dates were not transcribed: hours are uniform.

## 6. Land with its own hours or closures

### 6a. Upland Game Bird Permit Release Areas: the one set of drawn land

- **VERIFIED, the hours:** 10:00 a.m. to 30 min after sunset for upland game birds during the pheasant season, 8:00 a.m. in the Clearwater Region ([UPL] p.13, quoted section 3). Legal hook: 13.01.07.400.02, "the Commission may designate alternate official shooting hours by proclamation" where an Upland Game Bird permit is required.
- **VERIFIED, the rule list of permit areas:** [IDAPA] 13.01.09.152.01, p.4: "Fort Boise, C.J. Strike, Montour, Payette River, Sterling, Market Lake, Mud Lake, Cartier, or Niagara Springs Wildlife Management Areas, or at other locations where the Department stocks pheasants, as identified by Commission proclamation".
- **VERIFIED, the proclamation list:** [UPL] p.12 (PDF 13), 24 areas in three groups:
  - "Panhandle & Clearwater Regions: Stocked through December": Boundary-Smith Creek WMA, Coeur d'Alene River WMA, Craig Mountain WMA - Redbird, Genesee Release Area, Palouse Youth-only Area, Petersen Loop Release Area.
  - "Southwest & Magic Valley Regions: Stocked through December": BOR Tract F27, BOR Tract F28, C.J. Strike WMA, Fort Boise WMA, Montour WMA, Niagara Springs WMA, Payette River WMA - Birding Island, Roswell Marsh WHA.
  - "Southeast, Upper Snake, & Salmon Regions: Stocked through November": BLM Lewisville Knolls, Cartier Slough WMA, Kirtley Creek Access Yes!, Market Lake WMA, Mud Lake WMA, Pahsimeroi River Access Area, Portneuf WMA, Pratt Creek Release Area, Sterling WMA, Zollinger Access Yes!.
- **VERIFIED, the GIS layer:** https://services.arcgis.com/FjJI5xHF2dUPVrgK/arcgis/rest/services/Pheasant_Stocking/FeatureServer/0 . It is a polygon layer, owner `idahofishandgame`, described as "areas stocked with pheasant in the fall by Idaho Department of Fish and Game with public access". Fields: `Name`, `Link` (an IDFG page per area, e.g. https://idfg.idaho.gov/opp/upland-game-release-area-fort-boise-wma). It has 25 features; Market Lake WMA has two.
  - **All 24 brochure areas are present by name** (spelling differs, e.g. "CJ Strike WMA", "Redbird - Craig Mountain WMA", "Strobel and Lane Marsh - Coeur d'Alene River WMA", "Palouse River Upland Game Area - Access Yes!").
  - A mirror MapServer exists at https://gisportal-idfg.idaho.gov/hosting/rest/services/Wildlife/Pheasant_Stocking/MapServer/0 with the same 25 features.
  - **Caveat, VERIFIED:** `editingInfo.lastEditDate` = 1696609983870 (2023-10-06). The layer is three years old and has no region, clock or hours attribute.
- **Clearwater vs Panhandle (which open at 8 vs 10):**
  - VERIFIED: [UPL] p.31: "Clearwater Region: Clearwater, Idaho, Latah, Lewis, and Nez Perce counties". IDFG's region layer: https://services.arcgis.com/FjJI5xHF2dUPVrgK/arcgis/rest/services/Administrative_Regions/FeatureServer/0 (field `NAME`, e.g. "Clearwater Region").
  - **Derived (point-in-polygon of each area's vertex mean against that layer), UNVERIFIED:**
    - Clearwater, 8:00 a.m.: Palouse River/Youth-only (≈46.91, −117.01), Petersen Loop (≈46.65, −116.84), Genesee (≈46.58, −116.82), Redbird–Craig Mountain (≈46.23, −116.92). All are in Pacific time, Latah/Nez Perce counties.
    - Panhandle, 10:00 a.m. Pacific: Boundary-Smith Creek (Boundary Co.), Coeur d'Alene River WMA (Kootenai Co.).
    - All 18 southern areas: 10:00 a.m. Mountain.
- Rule-list cross-check: every WMA named in 13.01.09.152.01 is in both the proclamation list and the layer.

### 6b. Plain closures and access rules (summary, not drawn land)

- **VERIFIED:** Roswell Marsh WHA (Canyon Co., Mountain) is closed to all game-bird hunting "on Sundays, Mondays, Tuesdays and Wednesdays from September 15 through the end of the waterfowl hunting season in the area south of Highway 18 and west of Pebble Lane" ([IDAPA] 13.01.09.400.01, pp.6–7; [MIG] p.27).
- **VERIFIED:** Kootenai NWR (Boundary Co., Pacific): "We allow hunting only on Tuesdays, Thursdays, Saturdays, and Sundays" for goose, duck, coot and snipe ([CFR50] §32.31(e)(1)(i)). The refuge is in the FWS interest layer https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (`ORGNAME` "KOOTENAI NATIONAL WILDLIFE REFUGE", queried 2026-12-06).
- **VERIFIED:** the other Idaho refuges in §32.31 (Bear Lake, Camas, Deer Flat, Grays Lake, Minidoka) set only entry and exit times around shooting hours, e.g. Deer Flat "Hunters may enter the Lake Lowell Unit no earlier than 2 hours before official shooting hours (1/2 hour before legal sunrise)". None sets different shooting hours (searched §32.31 for "sunrise", "sunset", "noon", "a.m.", "p.m.").
- **VERIFIED:** Fort Boise and Payette River WMAs, south Roswell Marsh and Deer Flat's Snake River Islands Unit are closed to white-fronted and light geese Feb. 1–Mar. 10, 2027 ([MIG] pp.10–11).
- **VERIFIED:** statewide closed areas: all state parks except listed ones, Harriman SP refuge, Mann's Lake, Boise-area strip, Lewiston and Springfield preserves, the Hagerman WMA migratory closure, goose closures in Canyon, Gooding/Twin Falls, Minidoka/Cassia ([MIG] pp.27–28; 13.01.07.300).
- **VERIFIED:** WMA decoys may be placed no earlier than two hours before official shooting hours and must be removed within two hours after ([MIG] p.28). This is an access rule, not hours.
- **VERIFIED:** "Indian-owned Reservation Lands: Federal law prohibits unauthorized trespass" ([MIG] p.28). Tribal hunting codes were not researched.

## 7. Validity and publication timing

- **VERIFIED, windows each document claims:**
  - [MIG] "2026–2027", table Sept. 1, 2026–Mar. 10, 2027.
  - [UPL] "2026 & 2027", a **two-year proclamation** with seasons listed for both 2026 and 2027, through Jan. 31, 2028 for some.
  - [BG] "2026": deer/elk/pronghorn Aug. 2026–Feb. 2027, black bear Aug. 2026–July 2027, lion and wolf July 2026–June 2027.
  - All three fit the app's REGS_2026 window (Aug. 1, 2026–July 31, 2027). Spring 2027 turkey and bear are published.
- **VERIFIED: licences and tags are by calendar year.** [UPL] p.22 note 2: "Turkey tags expire on December 31 the year of purchase ... Hunting licenses and tags go on sale December 1 for the upcoming year." So January hunting (turkey Jan. 1–31, late waterfowl) needs a 2027 licence. This does not affect hours.
- **VERIFIED: IDFG revises the brochures in place.** Each landing page says "the online version will be updated for significant changes, corrections, or updates to seasons and rules when deemed appropriate". PDF page 2 of each brochure is a dated corrections list (none touches hours). Landing-page "Last updated": migratory 11-20-2026, upland 11-20-2026, big game 11-09-2026.
- **VERIFIED (metadata), UNVERIFIED cadence:**
  - [BG] 2026 was created 2026-04-07, so the 2027 edition is expected around April 2027.
  - [MIG] in hand was created 2026-11-20 (a corrected re-issue). The first-issue date was not found; it is normally after the federal frameworks, around August (UNVERIFIED).
  - [UPL] is biennial; the next edition is expected for 2028 (UNVERIFIED).
- **VERIFIED: IDAPA 13.01.07.400 has been unchanged since (3-31-22)**, per its section stamp.

## 8. Official source list (pollable)

1. IDFG Seasons and Rules index: https://idfg.idaho.gov/rules
2. Migratory landing page (shows "Last updated"): https://idfg.idaho.gov/rules/migratory ; current PDF https://idfg.idaho.gov/sites/default/files/seasons-rules-migratory-2026-27.pdf (filename changes yearly)
3. Upland/turkey/furbearer landing page: https://idfg.idaho.gov/rules/upland ; current PDF https://idfg.idaho.gov/sites/default/files/seasons-rules-upland-game-2026-2027_0.pdf (note the `_0` suffix; the index page still links the older `2026-2027_uplandgame_web.pdf`)
4. Big game landing page: https://idfg.idaho.gov/rules/big-game ; PDF https://idfg.idaho.gov/sites/default/files/seasons-rules-big-game-2026.pdf
5. Pheasant stocking / release areas: https://idfg.idaho.gov/hunt/pheasant/stocking (named in [UPL] p.13)
6. IDAPA 13 current rules: https://adminrules.idaho.gov/rules/current/13/130107.pdf , …/130109.pdf , …/130108.pdf , …/130106.pdf , …/130116.pdf (redirect to files.dfm.idaho.gov); index https://adminrules.idaho.gov/current-rules/
7. Idaho Code §36-1101: https://legislature.idaho.gov/statutesrules/idstat/Title36/T36CH11/SECT36-1101/ ; §36-201: …/Title36/T36CH2/SECT36-201/
8. 49 CFR 71.9: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.9
9. 50 CFR 32.31: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.31
10. GIS: Pheasant_Stocking FeatureServer/0 and Administrative_Regions FeatureServer/0 (section 6a); FWS FWSInterest_Simplified_Authoritative FeatureServer/0

## 9. Open questions / not verified

1. **Does the [MIG] table bind, the rule's "sunrise", or both?** The rule (13.01.07.400.01) says sunrise. The proclamation prints town tables and says "No further adjustments are necessary". The proclamation clause in 400.02 covers only permit areas. **Recommendation (standing ruling): show the stricter of table and local sun for migratory birds except crow**, and say why. The gap reaches ~8 min at the open (Weiser, Stanley) and ~14 min at the close (Bonners Ferry), derived.
2. **Table defects:** the Feb. 29 row, and col. 3 End "5:27" (Feb. 28) and "5:30" (Mar. 2). Recommendation: drop Feb. 29 and treat the two as typos for 6:27/6:30. Under the stricter-of ruling, local sun governs those days anyway. Optionally ask IDFG to correct.
3. **Idaho County river split:** which clock and table column apply to towns on the Salmon River (Riggins). Recommendation: the CFR rule, boundary municipalities = Mountain, plus `tzSplit` so the hunter can pick.
4. **Furbearer hunting hours (badger, bobcat, red fox):** 13.01.07.400 names "game animals" but no definition reaching furbearers was found (§36-202 checked: no "game animal" definition). Recommendation: show "no hours stated; no artificial light" as a note, not a clock.
5. **Youth pheasant week (Oct. 8–14) on release areas:** does the 10 a.m. / 8 a.m. open apply? Recommendation: apply it (stricter), with a note.
6. **Do the release-area opens bind non-pheasant upland birds** (quail, partridge) on those areas? The brochure says "upland game birds", so recommend yes.
7. **Release-area layer is from 2023:** boundaries may be stale. Its name-level match with the 2026–27 list is complete. Recommendation: use it, and re-check each season.
8. **Region assignment of the six northern release areas** is my derivation, not an IDFG statement. Recommendation: accept it (the brochure's Clearwater county list agrees), or ask IDFG.
9. **Not opened:** the "Public Use of Department Lands and Access Areas" brochure (WMA-specific rules, [MIG] p.28); the sage-grouse brochure; the moose/sheep/goat brochure; tribal codes (Fort Hall, Nez Perce, Coeur d'Alene, Duck Valley); the state DST statute; the [BG] spring 2027 bear dates in detail.
10. **Needs hand download:** none. Every official site served automated requests.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: the header comment and helpers (lines 1–89), and the KY and PA entries (lines 664–814). Note `TZ_SHIFT = { CT: 0, ET: 60, MT: -60 }`.

**Fits existing shapes**
- `tz: 'MT'` + `tzCounties: { PT: [Benewah, Bonner, Boundary, Clearwater, Kootenai, Latah, Lewis, Nez Perce, Shoshone] }`, with Idaho County in `tzSplit` (north of the Salmon = PT). But PT needs adding to TZ_SHIFT: see below.
- Local-sun rules (`method: 'local'`):
  - big game `SR(-30)`–`SS(30)`;
  - upland birds and animals `SR(-30)`–`SS(30)`;
  - crow `SR(-30)`–`SS(30)` with `season: [D(2026,10,27), D(2027,2,28)]`;
  - turkey `SR(-30)`–`SS(0)`.
- `none: true` for predatory and unprotected wildlife and furbearers. The note carries wolf/predator lights-by-permit and raccoon at night (night windows described in text, per the ruling).
- Release areas: `siteRules` keyed to the Pheasant_Stocking polygons with `own: true` text and an `open: CLOCK(10)` / `CLOCK(8)` per site on the site's own clock (Pacific for the six northern areas), window Oct. 8 (or 15)–Dec. 31, 2026, applying to the upland rule only. This is the KY `own: true` pattern.
- `regs: REGS_2026`; sources/watch as in section 8.

**Needs something new**
1. `zone-daily-table`: a new method. There are four printed **daily** tables (not weekly, no longitude correction: "No further adjustments are necessary"), each tied to a county group, and one county is cut by a river. This is close to WI/MI in spirit but needs its own data: 4 × 191 rows (186 for the Pacific column), with the Feb. 29 row dropped and the two typos fixed.
2. `per-rule-method`: the table applies to migratory birds except crow; every other rule uses local sun. The current schema has one `method` per state.
3. `stricter-of-table-and-sun`: if ruling 9.1 adopts the stricter reading, migratory open = max(table Begin, local SR − 30) and close = min(table End, local SS), evaluated per day.
4. `pacific-zone`: `TZ_SHIFT` has no 'PT' (−120). The Pacific column of the table is printed on Pacific clock time, so the table lookup must also know the zone.
5. `zone-scoped-override` (reused label): the table column follows the time-zone polygon inside Idaho County (Salmon River), not a county list. Elsewhere the columns are whole counties.
6. `weekday-site-closure` (reused): Roswell Marsh (closed Sun–Wed, Sept. 15–end of waterfowl season, all game birds) and Kootenai NWR (waterfowl Tue/Thu/Sat/Sun only).
7. `tribal-land` (reused): reservations where state rules may not apply to tribal members and non-members need permission. Note only.

## 11. Verification pass (independent, 2026-12-06)

### 11.0 What I opened and how

- **Live landing pages** fetched with curl on 2026-12-06: https://idfg.idaho.gov/rules , /rules/migratory , /rules/upland , /rules/big-game . The migratory, upland and big-game pages are byte-identical to the researcher's `-2026-12-06.html` copies; /rules differs only in Drupal view-ID strings. PDF links and "Last updated" dates are as the sheet states (11-20-2026, 11-20-2026, 11-09-2026).
- **Brochure PDFs** re-downloaded from the links on those pages (rate-limited, into my scratchpad, not into the sources folder). The SHA-1 of each live file equals the saved copy, so no `-live` files were needed. Read with `pdftotext` (layout and raw), searched page by page, with printed page = PDF page − 1 confirmed from the footers.
- **IDAPA** 13.01.06, .07, .08, .09 and .16 re-fetched from adminrules.idaho.gov/rules/current/13/ (301 to files.dfm.idaho.gov). Hashes are identical to the saved copies. All eleven saved chapters were searched with pdftotext.
- **Idaho Code** §36-1101, §36-201 and §36-202 re-fetched from legislature.idaho.gov. The stripped text is identical to the saved copies.
- **49 CFR part 71** from the eCFR versioner API, point-in-time 2026-12-03 (title 49 "up to date as of 2026-12-03"). The text is identical to the saved 2026-12-01 XML, and §71.9 and §71.10 were read in full. **50 CFR 32.31** fetched the same way (2026-12-03) is identical to the saved copy.
- **GIS**: Pheasant_Stocking FeatureServer/0 (layer JSON plus an attribute query), Administrative_Regions FeatureServer/0 (names), and a count query on the FWS interest layer for Kootenai NWR (2 features).
- **Sun arithmetic**: my own NOAA fractional-year implementation (zenith 90.833°, iterated to the event time, US DST rules). It reproduces Boise on Dec. 21 at 8:14/17:10 MST. I parsed the [MIG] table (192 printed rows, 191 real) and refit each column. I also recomputed the section 1 "table − local" grid for all nine spots.
- **Coverage**: every VERIFIED claim in sections 1–4 (including the sources-section legal-status claim); all hours/clock claims in sections 5–6; 11 of the 15 rows in section 5; 12 of the 14 VERIFIED claims in section 6. 57 claims checked: 52 confirmed, 5 disputed.

### 11.1–11.5 Disputed claims

1. **Section 3, dove row: "Mourning and white-winged dove (incl. Eurasian collared) | table | table".**
   - What the source says: Eurasian-collared doves have no hours at all. [MIG] p.13 (PDF 14): "Eurasian-collared doves may be taken in any amounts and at any time by holders of the appropriate valid Idaho hunting or combination hunting license, provided such taking is not in violation of state, county, or city laws, ordinances, or regulations."
   - The rules agree. The species is named in none of the 13.01.06 classifications, so 13.01.06.250 makes it unprotected wildlife ("all wildlife not classified in the preceding categories"). 13.01.06.300.03 then lets unprotected wildlife be taken "at any time".
   - Fix: take Eurasian-collared dove out of the table rule and put it with unprotected wildlife ("no hours"). One NWR (50 CFR 32.31) sets its own Eurasian-collared-dove season.
2. **Section 1: "The Pacific column is blank from Feb. 16 (the northern seasons have closed by then)."**
   - The blank column is confirmed (PDF 18, rows Feb. 16–Mar. 10 carry six values), but the reason given is wrong. [MIG] p.13 (PDF 14) prints a statewide dove "Extended Falconry Season • January 23, 2027 – March 10, 2027", and [UPL] p.30 says migratory falconry is "Open statewide."
   - So a migratory season is open in the Pacific counties from Feb. 16 to Mar. 10 with no table row. The engine needs a fallback there (local sun, SR−30 to SS), and the table data must not be assumed to cover every open migratory day.
3. **Section 3, predatory row: §36-1101(b)6 lights exception "by landowners or their written designees on their land".**
   - The statute has more conditions than the sheet gives: "nothing in this subsection shall prevent the hunting of unprotected or predatory wildlife with the aid of artificial light **when such hunting is for the purpose of protecting property or livestock**, is done by landowners or persons authorized in writing by them to do so and is done on property they **own, lease or control**".
   - The sheet drops the purpose condition and narrows "own, lease or control" to "their land". The brochure summaries ([UPL] p.43 (PDF 44); [BG] p.96 (PDF 97)) also drop the purpose clause, but the statute governs. The night-window note text should carry it.
4. **Section 3, falconry row: "VERIFIED by structure: 13.01.07.400 is written by quarry ... not by method."**
   - 400's operative sentence is about a method: "No person may **shoot at** game birds, American crow, or game animals outside of official shooting hours." On its own words it does not reach falconry, which involves no shooting.
   - The conclusion (falconry follows the quarry's hours) can still stand, but on different text: the brochures phrase hours as limits on *take*. [MIG] p.25 (PDF 26): "It is against the law to take migratory game birds: ... • Outside legal shooting hours." [UPL] p.13: "No person may take upland game birds: • Outside of legal shooting hours." [UPL] p.17: "No person may take upland game animals: • From one-half hour after sunset ..." [MIG] p.13: "No person shall take American crows: • From one-half hour after sunset ...".
   - Turkey and big game are phrased as "Shooting hours are ..." and "may be hunted only from ...". Verdict: the basis is wrong, and the conclusion is supported only by brochure "take" wording. Re-tag it as an inference.
5. **Section 4: "the only date-scoped hours rule ... The release-area 10 a.m. / 8 a.m. open holds 'during the pheasant season' ([UPL] p.13)."**
   - The quoted bullet exists, but the same page prints a second, unconditioned version in the boxed note under the permit-validation panel, [UPL] p.13 (PDF 14): "Shooting hours for upland game birds on Upland Game Bird Permit Release Areas are 10:00am to one-half hour after sunset, except for those areas in the Clearwater Region where shooting hours are 8:00am to one-half hour after sunset." It has no date limit.
   - [UPL] p.12 points the reader to it: "For shooting hours on Upland Game Bird Permit Release areas, see page 13."
   - The brochure is internally inconsistent. The date scoping is one reading, not a verified fact. Under the unconditioned reading, the 10 a.m./8 a.m. open would also apply on release areas outside pheasant season (quail/chukar/partridge from Sept. 15, forest grouse, and the January quail/partridge days). This bears directly on open questions 5 and 6 and on the section 10 window "Oct. 8 (or 15)–Dec. 31".

### 11.6 Claims I could not re-open

- None of the sheet's VERIFIED claims was unreachable. Every official site served curl, so no Internet Archive copies were used.
- The adminrules.idaho.gov **current-rules index** (https://adminrules.idaho.gov/current-rules/) shows "We're experiencing a temporary technical issue affecting document search and listings", both live today and in the researcher's saved copy. The chapter PDFs still serve, but I could not use the index to check for pending or temporary amendments to 13.01.07/.09 published in the 2026 bulletins. This is not a sheet claim; it is noted for the edition check.
- Not re-checked (non-hours, section 5 and 6 remainder): sharp-tailed grouse, chukar/partridge, fall turkey and furbearer dates; the section 6a point-in-polygon region assignment (labelled derived/UNVERIFIED by the researcher).

### 11.7 Omissions found

1. **Unconditioned release-area hours statement** on [UPL] p.13 (PDF 14), quoted in 11.5. It changes the date window of the 10 a.m./8 a.m. rule.
2. **Eurasian-collared dove: no hours** ([MIG] p.13; 13.01.06.250 + 300.03), quoted in 11.1.
3. **Dove extended falconry statewide Jan. 23–Mar. 10, 2027** ([MIG] p.13) falls in the Pacific column's blank rows (11.2). Also missing from section 5: the **upland extended falconry seasons**, [UPL] p.30: forest grouse, quail, chukar, partridge, sage- and sharp-tailed grouse and pheasant "August 15, 2026 - March 15, 2027"; cottontail and snowshoe hare "April 1, 2026 - August 29, 2026" and "April 1, 2027 - August 29, 2027". The upland part of the Aug. 15–Mar. 15 window runs past the table's Mar. 10 end, but it uses local sun, so it does not depend on the table.
4. **Red squirrel is an upland game animal** (13.01.06.101.04 "North American red squirrel"), with season "August 30, 2026 through March 31, 2027" ([UPL] p.17, PDF 18). The section 3 upland-animal row and section 5 omit it. Its hours are the same (400.02, and [UPL] p.17's "No person may take upland game animals ...").
5. **Take-based hours wording in [MIG]**: p.25 (PDF 26) "It is against the law to take migratory game birds: ... • Outside legal shooting hours." It is not quoted anywhere, though it is the brochure's own prohibition (see 11.4).
6. **Blood-trailing dog limited to hunting hours**: [BG] p.96 (PDF 97) and p.100 (PDF 101), "The use of one blood-trailing dog controlled by leash during lawful hunting hours and within 72 hours of hitting a big game animal is allowed". This is an hours-bound activity rule, not a shooting rule. Note text at most.
7. **More [MIG] table irregularities (derived from my parse)**, beyond the Feb. 29 row and the two col. 3 End typos (both confirmed):
   - (a) col. 4 End jumps 4 min from Feb. 18 (6:03) to Feb. 19 (6:07), where neighbouring days step by about 1. Against the fitted point, residuals change from −1.4 to +1.2 there.
   - (b) col. 4 Begin Mar. 10 = 6:21, after 6:20 on Mar. 9, where the times should be falling.
   - (c) The March rows look about one day ahead of February. The col. 2 Begin residual is about −2.5 min in late Feb. and about −4.4 in March, and shifting the March rows by +1 day brings them back to about −2.7. A plausible reading is that the generator inserted a Feb. 29 and every later row is one day off. This would explain part of the "4–5 min earlier in March" the sheet calls unknown. It also means "drop the Feb. 29 row" (open question 2) may not be enough on its own. Under the stricter-of ruling, local sun covers all three.
8. **More explicit-zone wording, all administrative**: [MIG] p.14 "Tags will be available for purchase at 10am Mountain time"; [UPL] pp.18–19, 24–25, 46 "10:00am MDT"; [BG] pp.7, 43, 108, 110 "10 a.m. Mountain Time" and p.95 phone hours "7:00 a.m. and 10:30 p.m. MST". Section 2 cites only [UPL] p.9. No hours rule names a zone, so the substance of section 2 stands.
9. **Refuge access times not mentioned**: 50 CFR 32.31 Kootenai, "Hunters may access the waterfowl hunt area no earlier than 3 a.m. and must leave no later than 1 hour after legal sunset". This is access, not shooting hours; it was a hit for the sheet's own "a.m." search.
10. **Release-area polygon names vs proclamation scope**: the layer has a polygon named "Payette River WMA", while the proclamation scopes the release area to "Payette River WMA - Birding Island". The polygon's extent was not checked and may cover more than the release area. Check this before the 10 a.m. site rule is keyed to it. The other names match, with "Palouse Youth-only Area" ≈ "Palouse River Upland Game Area - Access Yes!".
11. Minor accuracy notes, not disputes:
    - 13.01.11 (fishing) has an "overnight" hit for the sheet's "night" search, and 13.01.09.400.01 has "Sundays" (Roswell). Neither is an hours rule.
    - "teal" in [MIG] also appears on the harvest-log page (PDF 36, raw text line 2167), not only on the bird-ID pages. There is still no teal season.
    - Weiser's −8.2 min Begin extreme ties between Mar. 2 (−8.18) and Mar. 10 (−8.22). My recomputed grid otherwise matches the sheet to within 0.1 min, apart from Island Park (−1.1/+8.1/+11.8 against −1.0/+7.9/+11.4, which depends on the coordinate used for "Island Park"). My column fits match too (46.40/−117.10, 43.55/−116.25, 43.00/−114.35, 43.00/−112.55; MAE 0.89–1.06 min).

### 11.8 Edition check per main source

| Source | Live landing / check | Result |
|---|---|---|
| [MIG] seasons-rules-migratory-2026-27.pdf | /rules/migratory links this file; "Last updated 11-20-2026". Live SHA-1 03fc0256fb70d0fdfd71462efe0fbb9d5b842f05 = saved. PDF created and modified 2026-11-20; corrections "UPDATED: NOVEMBER 2026" (telephone sales only). | In force |
| [UPL] seasons-rules-upland-game-2026-2027_0.pdf | /rules/upland links this file; "Last updated 11-20-2026". Live SHA-1 476645ff08259249a3ac2aa01db4c952612104d4 = saved. Created 2026-10-28; corrections "UPDATED: OCTOBER 2026" (none touch hours). The /rules index still links the superseded Feb. 2026 `2026-2027_uplandgame_web.pdf`, as the sheet says. | In force |
| [BG] seasons-rules-big-game-2026.pdf | /rules/big-game links this file; "Last updated 11-09-2026". Live SHA-1 ecb8abe7ee0eb9b46351bfe9007d4c677d36cab0 = saved. Corrections "UPDATED: JULY 2026" ends "Continue to next page", but PDF 3 is not a corrections page (a continuation may be missing from the PDF; nothing visible touches hours). The page also lists the 2025 brochure as a resource and the 2027 nonresident supplement (saved copy hash-identical). | In force |
| [IDAPA] 13.01.06/.07/.08/.09/.16 | Live current PDFs are hash-identical to the saved copies (e.g. 130107 f95e34f0…, 130109 fe2a727d…). 13.01.07.400 is stamped (3-31-22); 13.01.08.413 is stamped (7-1-26). The pending-rule index could not be checked (11.6). | In force (current compilation) |
| [CODE] §36-1101, §36-201, §36-202 | Live text is identical to the saved copies. | In force |
| [CFR49] 49 CFR 71 | eCFR point-in-time 2026-12-03 text is identical to the saved 2026-12-01. Part 71 section versions are dated 2016-10-17. | In force |
| [CFR50] 50 CFR 32.31 | eCFR 2026-12-03 is identical to the saved copy; last amendment "91 FR 56317, Sept. 1, 2026". | In force |
| [GIS] Pheasant_Stocking/0 | Live: 25 polygon features, same field list, lastEditDate 1696609983870 (2023-10-06), all 24 proclamation areas present by name. | Current service, but stale (2023) as the sheet says |

## 12. Live check from hand downloads (2026-12-07)

The owner downloaded the current IDAPA 13.01.07 and 13.01.09 chapter PDFs from the state rules site on 2026-12-07 (`shooting-hours-sources/ID/hand/`). Both are **byte-identical** to the copies this sheet used (`idapa-130107.pdf`, `idapa-130109.pdf`; PDF modified 2026-06-11). Every quote from those two chapters, including 13.01.07.400 (shooting hours) and 13.01.09.152 (permit areas), is therefore current as of that date.

Not checked: the rules site's list of pending and temporary rules, which was the original reason for this item. The current chapters show no change since June 2026; a temporary rule adopted since then would not appear in them.

## 13. Pending and temporary rules checked (2026-12-07)

**Result:** no pending or temporary rule touches shooting hours. This closes the item section 12 left open.

- `ID/live/idaho-index-of-active-rulemaking_2026-12-07.pdf` (the state's cumulative rulemaking index, created 2026-12-02). Under IDAPA 13 it lists two active dockets, 13-0109-2601 (13.01.09, game birds and upland game) and 13-0110-2601 (13.01.10, wildlife importation and possession), both proposed in Bulletin Vol. 26-10. **No temporary rule** is listed for the Fish and Game Commission, and nothing for 13.01.07 or 13.01.08.
- `ID/live/idaho-bulletin-26-10.pdf` (Oct. 7, 2026), p. 119: docket 13-0109-2601 amends only section 100, game bird tags, "to explore the opportunity for expanding electronic tagging (e-tagging) options to certain game birds." No hours text is in the proposed changes. VERIFIED.
- The index also lists six proclamation notices for calendar year 2026, the latest in Bulletin Vol. 26-12. Those are the season proclamations the sheet already reads from the agency; the December notice itself was not opened.
- The rules site's current-rules listing still shows its "temporary technical issue" message; the index and bulletin files serve normally.

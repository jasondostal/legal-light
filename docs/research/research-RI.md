# Rhode Island: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations) is marked "derived" and is never VERIFIED on its own.

**Access warning.** Every page on the agency's own site, dem.ri.gov, answered 403 with a Cloudflare bot challenge ("Just a moment...", `cf-mitigated: challenge`). I did not try to get around it. The Internet Archive's CDX index lists snapshots of some DEM pages, but the snapshot fetches then failed (connection refused), so no archive copy is used anywhere below. Nothing in this sheet rests on dem.ri.gov. The legal text comes from the Secretary of State's code site, and the guide comes from the agency's contracted publisher. The DEM pages to fetch by hand are listed in section 9.

## Sources and how they were read

Every file is saved under `shooting-hours-sources/RI/`. PDFs were read with `pdftotext -layout`.

- **[REG]** 250-RICR-60-00-9, *Hunting and Trapping Regulations*, the official Final Regulation PDF from the RI Department of State: https://risos-apa-production-public.s3.amazonaws.com/DEM/REG_13477_20260708094201690.pdf → `RICR-250-60-00-9-hunting-trapping.pdf`. Its landing page is https://rules.sos.ri.gov/regulations/part/250-60-00-9 → `RICR-250-60-00-9-page.html`.
  - 53 pp; PDF created 2026-07-08.
  - The signature page (PDF p. 53) reads "Type of Filing: Amendment … 07/28/2026 Regulation Effective Date", and the landing page reads "ACTIVE RULE … Effective 07/28/2026".
  - This is the edition in force for 2026-27: §§ 9.7(E) and 9.12(E)(8) print "2026-2027 Open Season" dates.
  - Cited by section number.
- **[GUIDE]** *Rhode Island Hunting & Trapping 2026–2027 Regulation Guide*, https://www.eregulations.com/assets/docs/guides/26RIHD_LR2.pdf → `eregs-26RIHD_LR2.pdf`.
  - 36 pp, 21 MB; created 2026-08-20.
  - Cited as "PDF n (p. m)". The printed page is the PDF page − 2, checked on PDF 12/13/22/29/33/34 against their footers.
  - **It is the agency's guide, hosted by its contracted publisher.** PDF 4 (p. 2): "This high-quality reference guide is brought to you by the Rhode Island Division of Fish and Wildlife through a partnership with Kalkomey". PDF 3 carries the DEM director's welcome letter. **DISPUTED: see 11.1**
  - The publisher's landing page, https://www.eregulations.com/rhodeisland/hunting (→ `eregs-rhodeisland-hunting-landing.html`), says "eRegulations partners directly with the Rhode Island Department of Environmental Management to publish current regulations."
  - **UNVERIFIED-live:** that dem.ri.gov itself links to this file (blocked).
- **[BIND]** *2026–2027 Seasons and Bag Limits Summary* bind-in, https://www.eregulations.com/assets/docs/resources/RI/Rhode-Island-Hunting-Trapping-Seasons-2026-2027-Bind-in.pdf → `eregs-RI-seasons-2026-2027-bind-in.pdf` (2 pp; created 2026-08-17). Its dates agree with [GUIDE] PDF 33 (checked).
- **[CMA]** 250-RICR-100-00-9, *Conservation Management Areas*, https://risos-apa-production-public.s3.amazonaws.com/DEM/REG_13150_20240531092748056.pdf → `RICR-250-100-00-9.pdf`. The landing page reads "Effective 05/22/2024" (→ `RICR-250-100-00-9-page.html`).
- **[FALC]** 250-RICR-60-00-7, *RI Falconry Regulations*, https://risos-apa-production-public.s3.amazonaws.com/DEM/REG_13133_20240719103336595.pdf → `RICR-250-60-00-7.pdf` (effective 08/08/2024).
- **[FUR]** 250-RICR-60-00-13, *Furbearing Animals*, https://risos-apa-production-public.s3.amazonaws.com/DEM/REG_13479_20260708094119534.pdf → `RICR-250-60-00-13.pdf` (effective 07/28/2026).
- **[PARKS]** Two parks rules, read only for hours clauses:
  - 250-RICR-100-00-7 (effective 05/12/2025) → `RICR-250-100-00-7.pdf`
  - 250-RICR-100-00-8 (effective 05/12/2025) → `RICR-250-100-00-8.pdf`
- **[RIGL]** RI General Laws, from the legislature's statute server (https://webserver.rilegislature.gov/Statutes/TITLE20/…):
  - § 20-15-1 → `RIGL-20-15-1.htm`
  - § 20-15-6 → `RIGL-20-15-6.htm`
  - § 20-16-4 → `RIGL-20-16-4.htm`
  - § 20-1-13 → `RIGL-20-1-13.htm`
  - § 20-13-13 → `RIGL-20-13-13.htm`
  - § 20-18-3 → `RIGL-20-18-3.htm`
  - Title 11 index, https://webserver.rilegislature.gov/Statutes/TITLE11/INDEX.HTM → `RIGL-Title11-index.htm`
- **[CFR49]** 49 CFR part 71, eCFR API, point-in-time 2026-12-03 → `eCFR-49-71-2026-12-03.xml`.
- **[CFR50]** 50 CFR 32.58 (Rhode Island refuges), eCFR API 2026-12-03 → `eCFR-50-32.58-2026-12-03.xml`. Its history line reads "[85 FR 54138, Aug. 31, 2020, as amended at 87 FR 57132, Sept. 16, 2022]".
- **[FWS]** USFWS 2026–2027 refuge hunt brochures, https://www.fws.gov/sites/default/files/documents/2026-08/… → `FWS-*.pdf`. Six files:
  - Chafee waterfowl
  - Chafee big game
  - Block Island waterfowl
  - Block Island big game
  - Ninigret big game
  - Trustom Pond hunt program
- **[GIS]** RIDEM Outdoor Recreation Map v4, https://risegis.ri.gov/hosting/rest/services/RIDEM/Outdoor_Recreation_Map_v4/FeatureServer. The layer JSON and attribute queries are saved as `GIS-RIDEM-*.json`.

Legal hierarchy:
- **VERIFIED:** the guide calls itself a summary. [GUIDE] PDF 4 (p. 2): "This hunting abstract is a summary of the rules, regulations, seasons and bag limits for the 2026–2027 Rhode Island hunting and trapping seasons. … A complete copy of the Hunting and Trapping Regulations … can be viewed online".
- **VERIFIED:** [REG] is adopted under RIGL § 20-1-12 ([REG] § 9.2).
- So [REG] binds wherever the two differ. Where they differ below, both are recorded.

---

## 1. How Rhode Island turns the sun into legal time

**Short answer:**
- The law says bare "sunrise"/"sunset" and defines neither.
- The guide prints a Providence sunrise/sunset table with no instruction to correct it for location.
- Recommended model: **local sun at the hunter's spot** (`method: 'local'`). Confidence: high that the Providence table is not the legal measure, medium that local sun is what DEM intends.
- The choice moves times by at most ~3 minutes anywhere in the state (derived).

- **VERIFIED: bare sunrise/sunset in the regulation and statute.**
  - [REG] § 9.7(F): "Legal shooting hours for hunting deer are one half (1/2) hour before sunrise to one half (1/2) hour after sunset."
  - [REG] § 9.11(P): "Shooting hours for all waterfowl species are one half (1/2) hour before sunrise to sunset daily, unless otherwise specified."
  - [REG] § 9.12(A): "Legal shooting hours for game species in this Section will be sunrise until sunset".
  - RIGL § 20-15-1(2) (deer): "Hunting shall only be permitted from one half (½) hour before sunrise to one half (½) hour after sunset".
- **VERIFIED (absence): no definition, no table and no twilight in the regulation.** I searched the [REG] text for these and found:
  - "twilight" (0 hits)
  - "table" (2 hits, both irrelevant: "nets, tarps" and "attributable")
  - "standard time" (0 hits)
  - the definitions, § 9.6(A)(1)-(40): no sunrise, sunset or daylight term. The only "daylight" term there is "Daylight fluorescent orange".
- **VERIFIED: the guide prints a reference-city table.**
  - [GUIDE] PDF 34 (p. 32) has the heading "Sunrise / Sunset Table at Providence, RI". It runs August through May with daily Rise/Set columns and the note "Darker cells indicates Daylight Savings Time".
  - The page gives no correction for distance from Providence and does not say the table is legal time. I searched the whole guide: "Providence, RI" appears only on PDF 3 (table of contents) and PDF 16 (map).
- **VERIFIED: the guide's own hours table sits beside the sun table.** [GUIDE] PDF 34 (p. 32), "Legal Shooting Hours", e.g. "Small Game & Pheasant … Sunrise until Sunset". Its rows match [REG] (section 3).
- **Derived, UNVERIFIED: the table is ordinary geometric sun at Providence.** My NOAA-algorithm sun for Providence City Hall (41.824°N, 71.413°W, −0.833°) matches the printed rows within 2 minutes (7 dates checked). Examples:
  - Dec. 21: printed 7:10/4:18, computed 7:10/4:18.
  - Mar. 14, 2027: printed 6:59/6:51, computed 7:01/6:50.
- **Derived, UNVERIFIED: local sun differs from Providence by about ±3 minutes at most** (computed for every day Aug. 1, 2026 – July 31, 2027; positive = later than Providence):

  | Place | Sunrise | Sunset |
  |---|---|---|
  | Westerly | +0.2 to +3.2 | +0.1 to +3.1 |
  | Block Island | −1.4 to +2.9 | −1.6 to +2.8 |
  | Burrillville | +1.0 to +2.0 | |
  | Little Compton | −2.0 to +0.1 | −2.1 to 0.0 |
- **Recommendation (UNVERIFIED inference):** compute local sun at the hunter's position.
  - The binding text says only "sunrise"/"sunset".
  - The table sits in a document that calls itself a summary, and it gives no rule for other places.
  - The standing ruling (guide vs legal text: stricter reading) does not bite here, because the table is not a conflicting rule, only an aid. Open question 1.

## 2. Time zones

- **VERIFIED: all of Rhode Island is Eastern.**
  - [CFR49] § 71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5".
  - The § 71.5 Eastern/Central boundary is described state by state; its lettered paragraphs are (a) Minnesota, (b) Indiana, (c) Kentucky, (d) Tennessee, (e) Georgia and (f) Florida. "Rhode Island" has 0 hits anywhere in part 71 (searched). So Rhode Island lies wholly east of the boundary and inside the § 71.4 Eastern zone.
  - No county or town split; no minority clock.
- **VERIFIED: no place in RI legally keeps another clock.** No RI rule I read (in [REG], [CMA], [CFR50] or [FWS]) pins a property to a different zone.
- **VERIFIED: Rhode Island observes DST.**
  - [GUIDE] PDF 34 (p. 32) shades DST cells. Its rows jump at the changeovers: Oct. 31 7:17 → Nov. 1 6:18 rise, and Mar. 13 6:01 → Mar. 14 6:59 rise.
  - [REG] § 9.13(G)(1) names "Eastern Daylight Time" (below).
  - [CFR49] § 71.2(a): DST runs "from 2 a.m. on the second Sunday in March … ending at 2 a.m. on the first Sunday in November". **DISPUTED: see 11.2**
  - That gives **Nov. 1, 2026** and **Mar. 14, 2027** (derived).
  - I found no RI statute exempting the state (not searched exhaustively: UNVERIFIED absence).
- **VERIFIED: one rule names its clock.** [REG] § 9.13(G)(1): "Spring season shooting hours are one half (1/2) hour before sunrise to 1:00 P.M. Eastern Daylight Time."
  - Every spring turkey date (Apr. 19 – May 23, 2027) falls in EDT, so this is 1:00 p.m. on the local clock (derived).
  - The other fixed times name no zone: raccoon "6:00 P.M. October 1", coyote "midnight", the stocking closure "noon". In a one-zone state they read on the local clock.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, sea ducks, mergansers, coots, geese (regular and late Canada), snow/blue goose, brant; youth waterfowl days; active-military/veteran days | 30 min before sunrise | sunset | **VERIFIED** [REG] § 9.11(P) (quoted §1); [GUIDE] PDF 34 (p. 32) "Waterfowl … 1⁄2 hour before Sunrise until Sunset". The youth (§ 9.11(I)) and military (§ 9.11(J)) days set no own hours, so (P) governs. |
| Canada goose, September season (Sept. 1-30) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [REG] § 9.11(B)(1)(c): "Shooting hours are one half (1/2) hour before sunrise to one half (1/2) hour after sunset for September Canada goose hunting only." [GUIDE] PDF 24 (p. 22) and PDF 34 same. |
| Early teal | no season | | **VERIFIED absence**: "teal" has 0 hits in [REG]; the duck season (§ 9.11(D)(1)) opens Oct. 9. |
| Light-goose conservation order | none | | **VERIFIED absence**: "conservation order" has 0 hits in [REG] and [GUIDE]. Snow goose is a regular season with waterfowl hours (§ 9.11(C)). |
| Mourning and Eurasian collared dove | 30 min before sunrise | sunset | **VERIFIED** [REG] § 9.10(B)(2) "Shooting hours are half (1/2) hour before sunrise until sunset." No noon opener (see §4). |
| Rails (king, clapper, sora, Virginia), snipe, woodcock | 30 min before sunrise | sunset | **VERIFIED** [REG] § 9.10(C)(3), (D)(3), (E)(3); [GUIDE] PDF 34 "Woodcock, Snipe & Rails". |
| Crow | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [REG] § 9.10(F)(4): "Shooting hours for crow are one half (1/2) hour before sunrise to one half (1/2) hour after sunset." [GUIDE] PDF 34 same. Fri/Sat/Sun only in two segments (§4). |
| Deer, all zones, seasons and weapons (archery, youth, muzzleloader, shotgun, Block Island, disabled-hunter season) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [REG] § 9.7(F); RIGL § 20-15-1(2) (quoted §1); [GUIDE] PDF 34. |
| Elk, moose, black bear | no season | | **VERIFIED** [REG] § 9.17(B): "Taking of moose (Alces alces), black bear (Ursus americanus), bobcat (Lynx rufus), or any other species for which there is no promulgated season by any method is prohibited". "elk" appears once in [REG], in the cervid-urine rule. |
| Spring turkey: statewide, youth and paraplegic seasons | 30 min before sunrise | **1:00 p.m. EDT** | **VERIFIED** [REG] § 9.13(G)(1) (quoted §2). [GUIDE] PDF 14 (p. 12): "Shooting hours are one half (1/2) hour before sunrise to 1:00PM for Spring, Youth and Paraplegic seasons." |
| Fall archery turkey (Oct. 1-31) | 30 min before sunrise | sunset | **VERIFIED** [REG] § 9.13(G)(2): "Fall season shooting hours are one half (1/2) hour before sunrise until sunset." |
| Small game and upland birds: pheasant (incl. youth pheasant and Block Island days), bobwhite quail, gray/red squirrel, cottontail, woodchuck, red/gray fox | **sunrise** | sunset | **VERIFIED** [REG] § 9.12(A): "Legal shooting hours for game species in this Section will be sunrise until sunset, except for coyote and raccoon as otherwise provided for." Fox, squirrel, rabbit and woodchuck sit in § 9.12(I)-(L). [GUIDE] PDF 34: "Small Game & Pheasant … Sunrise until Sunset". **No 30-minute early start** for any small game. Ruffed grouse closed (§ 9.12(E)(6)). |
| Coyote, **state land** (Sept. 15 – Feb. 28, plus the spring turkey season) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [REG] § 9.12(M)(1): "The legal shooting hours for coyote on state land is one half (1/2) hour before sunrise to one half (1/2) hour after sunset." |
| Coyote, **private land** (no closed season) | 30 min before sunrise | **midnight** | **VERIFIED** [REG] § 9.12(M)(1): "Shooting hours for coyotes on private lands is one half (1/2) hour before sunrise until midnight. Hunters attempting to take coyotes after dark must possess a predator call." [GUIDE] PDF 5 (p. 3) lists it as new: "Coyote shooting hours on private land extended to ½ hour before sunrise until midnight." So hunting continues into the night. "State land" is undefined (open question 2). |
| Raccoon (Oct. 1 – Feb. 28) | season opens **6:00 p.m. Oct. 1**; no daily hours | | **VERIFIED** [REG] § 9.12(N): "The open season for raccoon … hunting is from 6:00 P.M. October 1 through the last day in February". It is excluded from § 9.12(A)'s sunrise–sunset rule. [GUIDE] PDF 34: "6:00 PM October 1 until 11:59 PM of the last day of February". **Night hunting allowed**: RIGL § 20-16-4 and [REG] § 9.12(N)(2) limit night methods ("No person shall hunt raccoons at night by the use of a rifle larger than a .22 caliber rim fire … or by the use of a light other than a kerosene lantern … or a flashlight with more than six (6) cells"). Archers with a deer archery permit may take raccoon "during legal deer shooting hours" Oct. 1 – Jan. 31 (§ 9.12(N)(1)). |
| Bobcat, otter | no season | | **VERIFIED** [REG] § 9.14(J). Fisher, beaver, mink, muskrat and similar are trapping only (§ 9.14); trap-setting may not start "prior to sunrise on opening day" (§ 9.14(C)(1), (D)(3)). |
| Falconry | the quarry's hours | | **VERIFIED** [FALC] § 7.11.16(A): "Licenses and permits are subject to all Rules and Regulations pertaining to hunting seasons, bag limits, and hours, except as may otherwise be provided". [REG] § 9.12(D) and (H)(7) list falconry as a method for upland birds and small mammals, so § 9.12(A) sunrise–sunset applies to them. |
| Monk parakeet, rock dove, house sparrow, starling | no closed season; no hours stated | | **VERIFIED** [REG] § 9.17(F). |

Night-related rules (all **VERIFIED**):
- § 9.17(M) bans "laser sights …, infrared or night vision equipment".
- § 9.7.2(F) bans "casting rays of artificial lights at any time … for the purpose of illuminating any wild animal" from Sept. 15 through February. That text sits in the deer section; how it squares with the raccoon light allowance is open question 7.
- § 9.17(K): "Provided the hunter is stationary, his/her firearm or archery equipment may be loaded no more than fifteen (15) minutes before the start of legal shooting hours."
- Statewide night hunting exists only for raccoon and private-land coyote (to midnight).

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: September Canada goose runs to sunset + 30, Sept. 1-30 only** ([REG] § 9.11(B)(1)(c)). From the Oct. 24-25 youth days on, geese close at sunset. No other waterfowl season is open in September, so there is no overlap.
- **VERIFIED: crow is Fri/Sat/Sun only in two segments** ([REG] § 9.10(F)(1), (3): "Fridays, Saturdays and Sundays only"). For 2026-27 that is Aug. 14 – Oct. 4 and Dec. 18, 2026 – Apr. 3, 2027 ([GUIDE] PDF 33). The middle segment, Oct. 17 – Dec. 7, is open every day.
- **VERIFIED: raccoon season starts at a fixed clock time, 6:00 p.m. Oct. 1** ([REG] § 9.12(N)).
- **VERIFIED: coyote on state land is in season only Sept. 15 – Feb. 28 and "during the open spring turkey hunting season"** ([REG] § 9.12(M)). The 2027 spring window is Apr. 29 – May 23 ([GUIDE] PDF 29, p. 27). Note that state-land coyote hours run to sunset + 30 during spring turkey season, while turkey stops at 1 p.m.
- **VERIFIED: spring turkey closes at 1:00 p.m. EDT in all three spring seasons** (youth Apr. 19-25, paraplegic Apr. 24-25, statewide Apr. 29 – May 23, 2027). Fall archery runs to sunset.
- **VERIFIED: discretionary pheasant-stocking closures on management areas.** [REG] § 9.16(D)(1): "At the discretion of the Division of Fish and Wildlife, management areas may be closed to pheasant hunting for pheasant stocking at noon until sunset on Tuesdays and Fridays from the Friday prior to the third (3rd) Saturday in October through the Friday prior to Thanksgiving Day; the Wednesday before Thanksgiving Day; and Fridays in December."
  - For 2026 the possible days are (derived): Tuesdays and Fridays Oct. 16 – Nov. 20, Wed. Nov. 25, and Fri. Dec. 4, 11, 18 and 25.
  - [GUIDE] PDF 29 (p. 27) says pheasants are "stocked prior to opening day, then twice weekly, at most locations, until December … once per week in December". It names the stocked areas (section 6) but does not repeat the noon closure (searched "noon": 0 hits in [GUIDE]).
  - Whether DEM actually closes them is posted on dem.ri.gov/pheasant (blocked).
- **VERIFIED (absence): no dove noon opener, no opening-day late start, no statewide early close other than spring turkey.** I searched [REG] for "noon", "a.m." and "p.m." (case-insensitive). The only hits were turkey "1:00 P.M.", raccoon "6:00 P.M.", coyote "midnight" and the § 9.16(D)(1) stocking "noon".
- **VERIFIED (absence): no statewide Sunday closure.**
  - Searched [REG] for "Sunday": 17 hits. All are season-date wording, plus two grants: § 9.16(I) "Sunday hunting is permitted within Sapowet Marsh and Eight Rod Farm Management Areas" and § 9.16(R) Simmons Mill Pond "Sunday hunting is permitted".
  - RIGL Title 11 index lists "Chapter 11-40 Sunday Laws [Repealed.]".
- **VERIFIED (guide only): town Sunday closures on private land.** [GUIDE] PDF 12 (p. 10): "Towns closed to Sunday hunting on private lands include Portsmouth, Little Compton, Middletown, and Barrington. … For local and Sunday hunting regulations, check with the town police department or town clerk." The source of law is town ordinance, not opened (**UNVERIFIED** as law).
  - RIGL § 20-15-6 lets a town council "prohibit hunting, possessing, or taking deer within the boundaries of the city or town by ordinance".
  - [GUIDE] PDF 12: "Local municipalities may not prevent hunting on State-owned land." No statute cite is given for this (UNVERIFIED).
  - The § 9.16(I)/(R) Sunday grants fall in Tiverton and Little Compton.
- **VERIFIED: town-scoped seasons (dates only; hours unchanged):**
  - deer zones by town list ([REG] § 9.7(B))
  - Block Island deer on listed days only (§ 9.7(E)(1))
  - Block Island pheasant only Nov. 18 and 25, Dec. 2 and 16, 2026 and Jan. 6, 2027 (§ 9.12(E)(8)(a))
  - Prudence/Patience raccoon Jan. 1 – Feb. 28 only (§ 9.12(N)(1)(a))
  - the late Canada goose season only north and west of a road-and-water line (§ 9.11(B)(3)(d)-(e))
- **VERIFIED: youth seasons keep the regular hours.** No youth rule ([REG] §§ 9.8(A), 9.11(I), 9.12(F), 9.13(F)) sets its own hours.

## 5. 2026-27 season dates

The dates in the table are **VERIFIED** as printed in [GUIDE] PDF 33 (p. 31) and [BIND]. "✓" marks a date I also derived from the [REG] formula (in force through spring 2027, see section 7) and found to match (derived).

| Season | 2026-27 dates | Formula ([REG]) |
|---|---|---|
| Dove | Sept. 1-30; Oct. 17 – Dec. 15 ✓ | § 9.10(B)(1) |
| Rails, snipe | Sept. 1 – Nov. 9 | § 9.10(C)-(D) |
| Woodcock | Oct. 17 – Nov. 30 ✓ | § 9.10(E) |
| Crow | Aug. 14 – Oct. 4 (F/Sa/Su); Oct. 17 – Dec. 7; Dec. 18 – Apr. 3, 2027 (F/Sa/Su) ✓ | § 9.10(F) |
| Canada goose, September | Sept. 1-30 | § 9.11(B)(1) |
| Canada goose, regular | Nov. 21-29; Dec. 5, 2026 – Jan. 24, 2027 ✓ | § 9.11(B)(2) |
| Canada goose, late (zone) | Jan. 30 – Feb. 13, 2027 ✓ | § 9.11(B)(3) |
| Snow/blue goose | Oct. 14, 2026 – Jan. 24, 2027 (guide); see note | § 9.11(C) |
| Ducks, sea ducks, mergansers, coots | Oct. 9-12; Nov. 25-29; Dec. 5, 2026 – Jan. 24, 2027 ✓ | § 9.11(D)(1) |
| Brant | Dec. 26, 2026 – Jan. 24, 2027 (guide); see note | § 9.11(E) |
| Youth waterfowl | Oct. 24-25 ✓ | § 9.11(I) |
| Active military / veteran waterfowl | Nov. 10-11 | § 9.11(J) |
| Deer archery, Zones 1-2 | youth Sept. 12-13; Sept. 15, 2026 – Jan. 31, 2027 ✓ | §§ 9.7(C)(1), 9.8(A)(7) |
| Deer muzzleloader, Zones 1-2 | youth Oct. 31 – Nov. 1; Nov. 7 – Dec. 4 ✓ | §§ 9.7(C)(2), 9.8(A)(8) |
| Deer shotgun, Zones 1-2 | Dec. 5-31 ✓ | § 9.7(C)(3) |
| Deer, Zone 3 (Prudence/Patience) | youth Oct. 17-18; archery Oct. 19 – Jan. 31; disabled Oct. 13-16 ✓ | § 9.7(D), § 9.8(A)(7)(b) |
| Deer, Zone 4 (Block Island) | listed days Oct. 15, 2026 – Feb. 12, 2027 | § 9.7(E)(1) (dates printed in the rule) |
| Fall archery turkey | Oct. 1-31 | § 9.13(A)(4) |
| Spring turkey 2027 | youth Apr. 19-25; paraplegic Apr. 24-25; statewide Apr. 29 – May 23 ✓ | § 9.13(A)(1)-(3) |
| Pheasant, quail | youth pheasant Oct. 10-12; Oct. 17, 2026 – Feb. 28, 2027 ✓ | § 9.12(E)(1)-(4) |
| Squirrel | Sept. 12, 2026 – Feb. 28, 2027 ✓ | § 9.12(K) |
| Rabbit | Oct. 1, 2026 – Feb. 28, 2027 | § 9.12(L) |
| Fox | Nov. 7 – Dec. 31 ✓ | § 9.12(J) |
| Woodchuck | state land Oct. 17 – Feb. 28; private land no closed season | § 9.12(I) |
| Coyote | state land Sept. 15 – Feb. 28 and Apr. 29 – May 23, 2027; private land no closed season | § 9.12(M) |
| Raccoon | 6:00 p.m. Oct. 1, 2026 – Feb. 28, 2027 | § 9.12(N) |

Notes:
- Spring 2027 dates are **published**: they come from the rule now in force and are printed in the 2026-27 guide. Nothing is carried over from 2026.
- **Count conflict (derived, UNVERIFIED).** The duck/goose wording "the fourth (4th) Sunday in January and the fifty (50) days preceding, inclusive of the 4th Sunday" gives Dec. 5 only if counted as 51 days. The guide's Dec. 5 implies that reading, and its 40-day first scaup split (Oct. 9-12, Nov. 25-29, Dec. 5 – Jan. 4) confirms it.
  - Read the same way, the snow goose rule ("the one hundred three (103) days preceding the final day, inclusive of the final day") gives **Oct. 13**, and brant ("thirty (30) days preceding … inclusive of the final day") gives **Dec. 25**.
  - The guide prints **Oct. 14** and **Dec. 26**. These are season-open questions only; hours are the same. Open question 5.

## 6. Land with its own hours or closures

Rhode Island has **no wildlife area or refuge with its own daily shooting hours in the regulation**. The only property-scoped change to daily hours is the discretionary stocking closure in 6a. Coyote's state-land vs private-land split is a land-type question, not a site (section 10).

### 6a. Management areas: pheasant-stocking closure (noon to sunset)

Legal cite: [REG] § 9.16(D)(1) (quoted §4). The rule text says "management areas", not a list. [GUIDE] PDF 29 (p. 27) names the stocked ones: "Stocked management areas are: Arcadia, Black Hut, Big River, Buck Hill, Carolina, Durfee Hill, Eight Rod Farm, Great Swamp, Nicholas Farm, Sapowet Marsh, and Simmons Mill Pond."

Towns:
- From [GUIDE] PDF 20-21 (pp. 18-19) table: Arcadia (Richmond, West Greenwich ...), Black Hut and Buck Hill (Burrillville), Carolina (Richmond), Durfee Hill (Glocester), Nicholas Farm (Coventry), Sapowet Marsh (Tiverton), Simmons Mill (Little Compton).
- From [REG] § 9.12(F)(7): Great Swamp (West Kingston) and Eight Rod Farm (Tiverton/Little Compton).
- Big River's town did not extract cleanly from the table (**UNVERIFIED**).

All are on Eastern time. The counties are from general knowledge (**UNVERIFIED**): Providence, Kent, Washington and Newport.

**GIS (VERIFIED to exist and answer queries, 2026-12-06):**
- **State Hunting Land**: https://risegis.ri.gov/hosting/rest/services/RIDEM/Outdoor_Recreation_Map_v4/FeatureServer/19
  - Polygons, 122 features; name field `DEM_AREA`; also `Acres`.
  - All eleven stocked areas are present by name: "Arcadia Management Area", "Big River Management Area", "Black Hut Management Area", "Buck Hill Management Area" (plus a second feature "Buck Hill"), "Carolina Management Area", "Durfee Hill Management Area", "Eight Rod Farm Management Area", "Great Swamp Management Area", "Nicholas Farm Management Area", "Seapowet Marsh Management Area" (spelled so) and "Simmons Mill Management Area".
  - No attribute carries hours or stocking status. The layer reports `Query,Create,Update,Delete` capabilities; it is a live editing service, not a frozen release.
- **Pheasant Stocking Location**: layer 8 of the same service (points, 43 features; `Name`, e.g. "Great Swamp - Large Fields").
- **Special Hunting Area**: layer 20 (61 polygons; `Name`, `Type` ∈ DEM, DEM/TNC, Muni, PWSB, TNC, USFW). It covers the cooperatives, the South Shore Management Area fields and the refuge units.
- **Late Season Goose**: layer 10 (3 polygons; `Status` "Open"/"Closed"), the § 9.11(B)(3) area.
- **Deer Management Zone**: layer 11 (town polygons; `TWNCODE`, `DeerMU`).

### 6b. National wildlife refuges: no own hours

- **VERIFIED:** [CFR50] § 32.58 (Block Island, John H. Chafee, Ninigret, Sachuest Point, Trustom Pond NWRs) contains no shooting-hours provision. Searched "sunrise", "sunset", "noon", "a.m.", "p.m." and "hour": the only hit is a fishing rule, "Anglers may night-fish after legal sunset".
- **VERIFIED:** the 2026-27 [FWS] brochures defer to the state.
  - Chafee big game: "White-tailed deer, wild turkey (fall only), coyote, and fox hunting dates and times are posted in the Rhode Island Hunting and Trapping Abstract."
  - The Block Island and Chafee waterfowl brochures say the same for waterfowl.
  - Three big-game brochures (Block Island, Chafee, Ninigret) say "Night hunting is prohibited." That matters only for coyote and fox, which refuges allow only incidentally during the refuge deer season.
  - Chafee: "Spring turkey season is closed."

### 6c. Plain closures and access rules (summary)

These are all **VERIFIED** unless noted.

**Night closure of management areas.** [CMA] § 9.7(A): "All Management Areas are closed from one half (1/2) hour after sunset to one half (1/2) hour before sunrise, except for fishing, hunting, launching and/or mooring of boats". Hunting is exempt, so this does not shorten hunting hours.

**Areas closed or restricted** (towns, sections and dates are in [REG] §§ 9.11(G)-(H) and 9.16, and [GUIDE] PDF 20-22):
- Hillsdale is closed to hunting.
- Dutch Island is closed. Gould Island is temporarily closed. Dyer, Hope and Gould Islands are closed to entry Apr. 1 – Aug. 15.
- Patience Island is closed to small game except coyote and raccoon.
- Prudence Heritage property is closed during the archery-only deer season. ([GUIDE] PDF 5 says it is "now open during the entire Zone 3 archery deer season", which conflicts with [REG] §§ 9.10(F)(5) and 9.12(C).)
- Sachuest Point shoreline is closed. The [GUIDE] table also lists the refuge as "Closed to All Hunting".
- Coastal coves closed to waterfowl hunting: Seekonk River, Brush Neck, Mill and Buttonwoods Coves, Wickford Mill and Fishing Coves, Watchaug Pond, and the Tiverton Ruecker estuary.
- The Barrington River is partly closed. Belleville Pond waterfowl is allowed only after Nov. 15.

**Areas limited by method or species:**
- Beavertail is archery deer only, Nov. 1 – Jan. 31.
- The TNC, Bristol and Veterans Home cooperatives are deer-only and archery-only. **DISPUTED: see 11.3**
- Burlingame North Camp is deer and turkey only.
- J. L. Curran is closed to dove.
- At the South Shore Management Area, small game is barred during the regular Canada goose season.

## 7. Validity and publication timing

- **VERIFIED: the regulation's own life is at most one year.**
  - RIGL § 20-1-13: "These regulations shall remain in effect not longer than one year following the date of their effectiveness."
  - The current [REG] took effect **07/28/2026**, so it lapses by about **July 28, 2027** (derived). That covers spring turkey 2027 and all 2026-27 dates.
- **VERIFIED: annual summer amendments.** The [REG] landing page's history lists "Amendment - effective from" 07/28/2026, 07/14/2025, 03/25/2025, 08/08/2024, 08/02/2023, 06/28/2023, 07/31/2022 (and earlier). The 2026 rulemaking files on that page include a public notice dated 2026-04-13 (`PBN_13477_20260413…`) and the final filed 2026-07-08.
  - So the next edition normally takes effect in **late July**, after an April notice (pattern inferred from the history: UNVERIFIED as a schedule).
  - A mid-year amendment can happen (03/25/2025).
- **VERIFIED: the guide.** Its cover says "2026–2027 Regulation Guide"; the PDF was created 2026-08-20.
  - [GUIDE] PDF 6 (p. 4): "License year: March 1, 2026 – February 28, 2027".
  - The guide's sunrise table runs August 2026 – May 2027.
  - [REG] § 9.19(F) has guide permits valid "March 1st through midnight of the last day of February".
- **Fit to REGS_2026 (Aug. 1, 2026 – July 31, 2027).** Everything fits except July 28-31, 2027, which falls after the one-year limit (derived). The 2027-28 amendment would normally be in force by then.
- [REG] already prints **2027-28** Block Island deer and pheasant dates (§§ 9.7(E)(2), 9.12(E)(8)(b)).

## 8. Official source list (pollable)

1. RI Code of Regulations, Hunting and Trapping (stable landing page with version history; the PDF name changes on each amendment): https://rules.sos.ri.gov/regulations/part/250-60-00-9
2. Falconry, https://rules.sos.ri.gov/regulations/part/250-60-00-7 ; furbearers, …/250-60-00-13 ; conservation management areas, …/250-100-00-9 ; chapter index https://rules.sos.ri.gov/Organizations/SubChapter/250-60-00
3. Guide landing page (publisher, stable): https://www.eregulations.com/rhodeisland/hunting . This year's PDF: https://www.eregulations.com/assets/docs/guides/26RIHD_LR2.pdf (the name changes yearly); bind-in: …/resources/RI/Rhode-Island-Hunting-Trapping-Seasons-2026-2027-Bind-in.pdf
4. DEM pages (blocked to automated fetch; poll by hand): https://dem.ri.gov/natural-resources-bureau/fish-wildlife/hunting-and-trapping , https://dem.ri.gov/pheasant , http://www.dem.ri.gov/documents/regulations/index.php
5. RIGL Title 20 chapter indexes: https://webserver.rilegislature.gov/Statutes/TITLE20/20-15/INDEX.htm (and 20-1, 20-13, 20-14, 20-16, 20-18)
6. 50 CFR 32.58: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.58 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
7. USFWS refuge hunting pages: https://www.fws.gov/refuge/ninigret (cited by [GUIDE] PDF 12) and https://www.fws.gov/locations/john-h-chafee-national-wildlife-refuge/hunting (not opened)
8. GIS: https://risegis.ri.gov/hosting/rest/services/RIDEM/Outdoor_Recreation_Map_v4/FeatureServer (layers 8, 10, 11, 19, 20)

## 9. Open questions / not verified

1. **Providence table vs local sun.** The guide prints a Providence table with no correction; the regulation says only "sunrise". Recommend **local sun**. The gap is at most about ±3 min (derived).
2. **Coyote: what is "state land"?** The 30-min-after-sunset close applies on "state land", and the midnight close on "private lands". Is federal refuge land, town land, land-trust land or a cooperative property "state land", private, or neither? Recommend: ask the hunter (state/public vs private), assume the stricter public answer, and treat every non-private parcel as state land. NWRs also ban night hunting outright.
3. **Pheasant-stocking closure.** It is discretionary ("may be closed") and its wording reaches only "pheasant hunting". Recommend a site rule on the 11 stocked areas: a noon close on the listed Tuesdays and Fridays, Nov. 25 and the December Fridays, applied to the small-game/pheasant rule only, with the text saying DEM may not close every listed day. The stricter reading assumes the closure happens.
4. **Town Sunday closures** (Portsmouth, Little Compton, Middletown, Barrington, private land) come from the guide; the ordinances were not read, and the list says "include". Recommend a note only, not a modelled closure, until the ordinances are read.
5. **Snow goose and brant opening days.** Oct. 13 vs Oct. 14, and Dec. 25 vs Dec. 26 (§5 note). Recommend the guide's later dates (shorter season, stricter) and a check of the 2026-27 federal selections (Federal Register, not opened).
6. **Prudence Heritage property.** The guide says it is newly open all archery season; [REG] §§ 9.10(F)(5) and 9.12(C) still close it during the archery-only deer season. Recommend the [REG] closure (stricter, and it is the legal text).
7. **Lights at night.** § 9.7.2(F) bans illuminating any wild animal Sept. 15 – Feb. 28; § 9.12(N)(2) and RIGL § 20-16-4 allow a lantern or flashlight for raccoon. This is a method question, not hours; recommend no model change.
8. **Federal frameworks** (50 CFR part 20 and the 2026-27 Federal Register selections) were not opened. RIGL § 20-14-4 makes state seasons "no less restrictive" than federal; the hours in [REG] match the standard federal pattern (UNVERIFIED).
9. **DST statute.** No RI exemption found, but the search was not exhaustive (§2).
10. **Big River MA town and all area counties** not verified (§6a).

**Needs hand download** (live site refused automated fetch with a Cloudflare challenge; no archive copy obtained):
- https://dem.ri.gov/natural-resources-bureau/fish-wildlife/hunting-and-trapping (confirm it links the eRegulations guide)
- https://dem.ri.gov/pheasant (stocking schedule and closures)
- http://www.dem.ri.gov/documents/regulations/index.php
- https://dem.ri.gov/sites/g/files/xkgbur861/files/2026-05/2025-26%20Pheasant%20Program%20Report.pdf (optional)

## 10. Engine fit

I read the header and helpers (lines 1-90) of `ducktyping/public/shooting-hours-states.js` (read-only), and the KY (665-740) and PA (742-814) entries.

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`, no `tzCounties`/`tzSplit` (§§1-2). `regs: REGS_2026` fits (§7).
- `waterfowl` SR(-30)→SS(0), covering ducks, geese (regular and late), snow goose, brant, youth and military days, plus dove, rails, snipe and woodcock (the same hours).
- `earlygoose` SR(-30)→SS(30) with `season: [D(2026,9,1), D(2026,9,30)]` (PA's pattern).
- `deer` SR(-30)→SS(30), all zones. No elk or bear rule.
- `turkey` SR(-30)→SS(0), with `adjust` `{from: D(2027,4,19), to: D(2027,5,23), close: CLOCK(13)}` for the three spring seasons (the whole state is ET, so `CLOCK(13)` = `CLOCK_IN('ET',13)`).
- `crow` SR(-30)→SS(30), with `adjust` `{days: [1,2,3,4], closed: true}` limited by `from`/`to` to Aug. 14 – Oct. 4 and Dec. 18 – Apr. 3 (PA's crow pattern). Season windows come from §5.
- `upland` / small game **SR(0)→SS(0)** for pheasant, quail, squirrel, rabbit, woodchuck and fox.
- `coyote` with `choice: 'land'` (options: state land first, private second). State land is SR(-30)→SS(30); `adjust` with `when: 'private'` closes at midnight.
- `nohours` `none: true` for raccoon (note: opens 6 p.m. Oct. 1, night hunting allowed, archers during deer hours).
- `sources`/`watch` map onto §8.

**Needs something new**
1. **midnight-close**: coyote on private land closes at midnight. `CLOCK(24)` may not be valid in the engine (and `CLOCK(23,59)` is a minute short); confirm the engine can close at 24:00 on the same day.
2. **weekday-site-closure**: the stocking closure on stocked management areas closes pheasant hunting at noon on set Tuesdays and Fridays, plus Nov. 25 and the December Fridays. It needs `siteRules` that accept `days` and dated `on`/`from`/`to` with `close: CLOCK(12)`, keyed to GIS layer 19 `DEM_AREA`. It is also discretionary, so its text must say "may be closed".
3. **zone-scoped-override**: RI scopes rules by **town**, not county. Examples: deer zones (towns), Block Island (New Shoreham), Prudence/Patience, the late-goose road line, and the town Sunday closures. Hours do not change, but season-open status does. The region file would need town polygons (GIS layer 11 has them) or the late-goose polygon (layer 10).
4. **municipal-ordinance**: the Sunday closure on private land in four towns comes from town ordinance, outside the state rulebook. It needs town-scoped `closed: true` on `days: [0]` combined with a land choice, or a note.

## 11. Verification pass (independent, 2026-12-06)

**Bottom line.** Every shooting-hours and clock claim in sections 1-4 checks out against the sources. All 26 season-date rows in section 5 match the guide, the bind-in and my own run of the [REG] formulas. Three claims are wrong (11.1-11.3), and none of them changes an hour. The bigger gaps are omissions: a state-parks rule that closes parks from sunset to sunrise, and a statute that allows centerfire rifles only in daylight hours (11.6). The guide the sheet used has since been replaced by a newer edition (11.7). The changes do not touch any hours claim.

### What I opened and how

- **[REG] 250-RICR-60-00-9.**
  - I fetched the live rules.sos.ri.gov landing page; it is byte-identical to the saved copy. I also downloaded the live "Download Regulation" PDF (REG_13477_20260708094201690.pdf); it is byte-identical to `RICR-250-60-00-9-hunting-trapping.pdf`.
  - I read the full text with `pdftotext -layout`, all 2,426 lines, and checked every cited section against it.
  - I searched it for: sunrise, sunset, shooting hours, legal hours, hunting hours, daylight, a.m., p.m., noon, midnight, Sunday, night, after dark, twilight, standard time and table.
- **[GUIDE].**
  - The live eRegulations landing page links two files:
    - `guides/26RIHD_LR4.pdf` (11.35 MB, Last-Modified 2026-10-02, PDF created 2026-10-02)
    - a resources copy of LR2, labelled "2026-2027 Rhode Island Hunting & Trapping Guide PDF"
  - LR4 is the later edition. I downloaded it as `eregs-26RIHD_LR4-live.pdf`.
  - I split both editions into pages and diffed them page by page. Only PDF 16, 29 and 31 differ (11.7).
  - Every guide citation was checked on the LR4 page with the same number. The page numbering is unchanged between editions.
- **[BIND].** The live file is byte-identical to the saved copy. I read it in full.
- **[CMA], [FALC], [FUR], [PARKS] (100-00-7 and 100-00-8).** Each live landing page shows ACTIVE. Each live download is byte-identical to the saved PDF. I read all of them for hours clauses.
- **[RIGL] §§ 20-15-1, 20-15-6, 20-16-4, 20-1-13, 20-13-13, 20-18-3 and the Title 11 index.** I re-fetched all of them from webserver.rilegislature.gov; each is byte-identical to the saved copy.
- **[CFR49] and [CFR50].** I fetched both from the eCFR versioner API at 2026-12-03, which is eCFR's "up to date as of" date for titles 49 and 50. Both are byte-identical to the saved copies. The part 71 version history shows no change since 2016-10-17; 32.58 was last amended 2022-09-16.
- **[FWS].** I opened the live fws.gov hunting page of each refuge (Chafee, Ninigret, Block Island, Trustom Pond) and downloaded the linked files.
  - Five brochures are byte-identical to the saved copies.
  - The Trustom Pond program differs (11.7); I saved it as `FWS-trustom-pond-nwr-hunt-program-2026-27-live.pdf`.
  - Ninigret also links `2027_ninigret_spring_turkey_hunting_brochure.pdf`, which the sheet did not use (11.6 item 6). I read it from scratch and did not save it.
- **[GIS].** I re-queried layers 8, 10, 11, 19 and 20 live. The names, feature counts (43, 3, 47, 122, 61), fields, the eleven stocked area names in `DEM_AREA` (spelled "Seapowet") and the `Type` values all match.
  - The layer titles carry a "Hunting - " prefix on 8, 10 and 11.
- **dem.ri.gov.** It still returns 403 with the Cloudflare challenge; I did not try to get around it. The Wayback CDX has no 2026 snapshot of the hunting page or of /pheasant; the newest /pheasant capture, 2025-02-09, is a 301 redirect.
- **Sun arithmetic.** I wrote my own NOAA-algorithm script (−0.833°, Providence City Hall 41.824 N, 71.413 W) and ran it over every day from Aug. 1, 2026 to July 31, 2027. Date formulas were recomputed by hand from the [REG] wording.

### Claim tally

125 claims checked. 122 confirmed, 3 disputed.

| Part | Checked |
|---|---|
| Sources / legal hierarchy | 6 |
| §1 | 12 |
| §2 | 9 |
| §3 (20 table rows + 4 night bullets) | 24 |
| §4 | 16 |
| §5 (26 rows + count-conflict arithmetic) | 27 |
| §6 (6a 7, 6b 5, 6c 14) | 26 |
| §7 | 5 |

Sections 1-5 were checked without sampling. In section 6, every hours claim and every other claim was checked.

### Disputed claims

1. **Sources, [GUIDE]: "PDF 3 carries the DEM director's welcome letter."**
   - The letter is on PDF 4 (printed p. 2): "Welcome Letter / On behalf of Governor Dan McKee, I'm pleased to share the 12th annual Rhode Island Hunting and Trapping Regulation Guide … Terrence Gray, PE / Director".
   - PDF 3 is the masthead (staff list) and the table of contents, which lists "2. ........ Director's Welcome".
   - Also, the PDF 3 "Providence, RI" hit cited in §1 is the Division of Law Enforcement address in the masthead, not the table of contents.
   - No hours impact.
2. **§2: [CFR49] § 71.2(a) quoted as DST running "from 2 a.m. on the second Sunday in March … ending at 2 a.m. on the first Sunday in November".**
   - The source reads: "shall be advanced 1 hour beginning at 2 a.m. on the second Sunday in March of each year and ending at 2 a.m. on the first Sunday in November."
   - The quotation is not verbatim. The substance and the derived dates (Nov. 1, 2026; Mar. 14, 2027) are correct.
3. **§6c: "The TNC, Bristol and Veterans Home cooperatives are deer-only and archery-only."** Wrong for TNC. [REG] § 9.9.1:
   - (F) How-Davey Preserve: "Archery or muzzleloader permitted."
   - (G) Cuttyhunk Brook Preserve North, Grass Pond Preserve and Canonchet Preserve: "Archery, muzzleloader or shotgun permitted."
   - (H) Harrington Preserve: "All Big River Wildlife Management Area regulations apply" (so not deer-only either).
   - Only the § 9.9.1(E) preserves are "Deer hunting only … Archery only permitted."
   - [GUIDE] PDF 5 agrees: "Canonchet Preserve (TNC) now allows muzzleloaders and shotguns for deer hunting" and "Harrington Preserve (TNC) now allows all hunting."
   - The Bristol (§ 9.9.4(D)-(E)) and Veterans Home (§ 9.9.5(D)-(E)) parts are correct.

### Claims I could not re-open

No VERIFIED claim was blocked. Two items the sheet already tags UNVERIFIED still cannot be checked live:

- **That dem.ri.gov links the eRegulations guide.** The site returns 403 with a Cloudflare challenge, and the Wayback Machine has no 2026 capture of the hunting-and-trapping page.
  - Indirect support: the guide itself (PDF 4) says it is brought to you "by the Rhode Island Division of Fish and Wildlife", and all four FWS refuge pages link https://www.eregulations.com/rhodeisland/hunting.
- **Whether DEM actually ordered any § 9.16(D)(1) stocking closures in 2026** (dem.ri.gov/pheasant). It returns 403, and the newest Wayback capture is a 2025 redirect.

### Recomputed arithmetic

- **Season dates.** All the "✓" formula dates in §5 are right, for example:
  - dove second segment Oct. 17 + 59 = Dec. 15
  - crow third segment Dec. 18 + 106 = Apr. 3
  - turkey: last Thursday of April 2027 = Apr. 29, + 24 = May 23
  - youth muzzleloader Oct. 31 – Nov. 1
  - Zone 3 paraplegic Oct. 13-16
- **Count conflict.** It is real: Dec. 5 = Jan. 24 − 50, so the guide counts 51 days. That gives 60 duck days and a 40-day first scaup split ending Jan. 4, which the bind-in prints. Under the same reading, snow goose and brant give Oct. 13 and Dec. 25; the guide prints Oct. 14 and Dec. 26.
- **Stocking-closure days.** The list in §4 is right: Tuesdays and Fridays Oct. 16 – Nov. 20, Wed. Nov. 25, and Fridays Dec. 4, 11, 18 and 25.
- **DST and spring turkey.** DST is Nov. 1, 2026 and Mar. 14, 2027, and all of spring turkey falls in EDT.
- **Providence table.** My computation reproduces the printed table to the minute on 9 of 10 test dates; May 23 is 1 minute off. On Mar. 14, 2027 I get 6:59/6:51, which is the printed value. The sheet's own "computed 7:01/6:50" is slightly off, but its "within 2 minutes" conclusion stands.
- **Local vs Providence spread.** It is a little wider than "±3 minutes at most anywhere in the state":
  - Watch Hill (41.31 N, 71.858 W): sunrise +0.1 to +3.6 min, sunset 0.0 to +3.4
  - Block Island south tip: −1.6 to +2.9
  - Sakonnet Point: −2.2 to +0.4
  - Burrillville at Pascoag (my point): +0.7 to +1.6 for both sunrise and sunset. The sheet left Burrillville's sunset blank.
  - Call it about ±4 minutes. That does not change the `method: 'local'` recommendation.

### Omissions (hours rules in the official sources that the sheet does not mention)

1. **State parks close from sunset to sunrise.**
   - [PARKS] 250-RICR-100-00-8 § 8.1(A): "No person or vehicle shall be allowed withing the limits of a State Park or Beach area between the hours of sunset and sunrise the following day except by official written permission or unless an area is designated otherwise by written regulation." Unlike [CMA] § 9.7(A), it has no hunting exception. § 8.8 only says hunting follows Part 60-00-9.
   - [REG] opens several state parks to hunting: Beavertail (§ 9.9.2), Burlingame North Camp (§ 9.16(O)), George Washington Grove, Snake Den, Cocumcussoc, John L. Curran and Ninigret Conservation Area/East Beach (§ 9.16(J)-(Q)).
   - In those parks the deer, crow and state-land coyote hours start 30 min before sunrise and run to 30 min after sunset, which falls inside the closed period.
   - Whether the hunting regulation counts as "designated otherwise by written regulation" is unresolved. The sheet's §6 line "no wildlife area or refuge with its own daily shooting hours" is true only of [REG], and the [PARKS] read reported nothing. This needs an open question and probably a site rule or note.
2. **Centerfire rifles: daylight hours only.**
   - RIGL § 20-13-13: "from April 1 to September 30, both dates inclusive, no center fire rifles larger than .229 caliber may be used during daylight hours". The guide's PDF 8 restates it: "centerfire rifles no larger than .229 caliber may be used during daylight hours".
   - [REG] § 9.12(M)(3) allows such rifles for private-land coyote Apr. 1 – Sept. 30, and private-land coyote runs to midnight. So the statute is a time-of-day limit on a method during the night window. The sheet cites § 20-13-13 only for firearms in general.
3. **Loaded-firearm and unload rule, partly quoted.** [REG] § 9.17(K) also says:
   - "It is unlawful to carry or have in a vehicle or conveyance a loaded firearm, or archery equipment with a nocked arrow, outside legal shooting hours"
   - "Firearms and archery equipment must be unloaded immediately at the end of legal shooting hours."
   - §3 quotes only the 15-minute early-loading sentence.
4. **Dog-training hours.** [REG] § 9.16(T)(1)(b): "Training hours shall be sunrise to sunset." This covers the designated areas (Black Farm, Nicholas Farm north of the Trestle Trail, Arcadia Midway) from Jan. 1 to Sept. 30. § 9.17(P) allows blank guns there in the same window. It is not game shooting hours, but it is a sunrise/sunset rule on management areas.
5. **Prudence Island archery raccoon: guide vs regulation.**
   - [GUIDE] PDF 22 (p. 20): bow hunters "may take raccoon on Prudence Island during legal deer hunting hours beginning on the first day of November and ending on the last day of January."
   - [REG] § 9.12(N)(1)(a) says "during the Zone 3 archery deer season legal deer shooting hours", and that season runs Oct. 19 – Jan. 31 (§ 9.7(D)(1)).
   - So the two differ on the start date. The hours are the same.
6. **Ninigret NWR spring turkey.** The live 2027 Ninigret spring-turkey brochure (Aug. 2026):
   - "Valid Hunting Dates: April 29 – May 23, 2027", so not the youth or paraplegic days
   - "Wild turkey hunting dates and times are posted in the Rhode Island Hunting and Trapping Abstract. No night hunting."
   - Salt Pond and Kettle Pond Units are closed to it.
   - §6b mentions only Chafee's spring closure. No hours impact; it is a date and unit scope for one refuge.
7. **Not hours rules, reviewed and left out on purpose:**
   - deer check-station operating hours ([GUIDE] PDF 13)
   - harvest-report phone hours ([GUIDE] PDF 13, 15 and 25)
   - guide-permit validity "through midnight of the last day of February" ([REG] § 9.19(F))
   - CMA motorcycle and special-event clock times
   - park camping and snowmobile hours ([PARKS] 100-00-7 § 7.22(M) gives snowmobile hours, not hunting hours)

Also noted, not disputed:
- §4's "From the Oct. 24-25 youth days on, geese close at sunset" skips snow goose, which opens Oct. 14 (guide) with the same sunset close.
- §2's list of the § 71.5 paragraphs is abbreviated. They are (a) Minnesota-Michigan-Wisconsin, (b) Indiana-Illinois, (c) Kentucky, (d) Tennessee, (e) Georgia-Alabama, (f) Florida, (g) [Reserved] and (h) Municipalities. "Rhode Island" still has 0 hits, and § 71.4 (west of 67°30′ W) puts the whole state in Eastern.
- Open question 10 is now answered by [GUIDE] PDF 20 (p. 18): Big River MA is in "West Greenwich, Coventry, Exeter". Great Swamp is listed as "Richmond, South Kingstown"; [REG]'s "West Kingston" is a village of South Kingstown.

### Edition check per main source

| Source | Saved file vs live | In force? |
|---|---|---|
| [REG] 250-RICR-60-00-9 | identical | Yes. Landing: "ACTIVE RULE Amendment - effective from 07/28/2026 to Current". No later filing is listed. |
| [GUIDE] | **differs** | **No: superseded.** The live landing page's guide link is `26RIHD_LR4.pdf` (created 2026-10-02). The saved `26RIHD_LR2.pdf` (2026-08-20) is the earlier printing, still linked as a resource. Saved live copy: `eregs-26RIHD_LR4-live.pdf`. |
| [BIND] | identical | Yes (2026-27). |
| [CMA] 250-RICR-100-00-9 | identical | Yes. Active, effective 05/22/2024. |
| [FALC] 250-RICR-60-00-7 | identical | Yes. Active, effective 08/08/2024. |
| [FUR] 250-RICR-60-00-13 | identical | Yes. Active, effective 07/28/2026. |
| [PARKS] 250-RICR-100-00-7 and -8 | identical | Yes. Active, effective 05/12/2025. |
| [RIGL] (6 sections + Title 11 index) | identical | Yes (current statute server text). |
| [CFR49] 49 CFR part 71 | identical | Yes. eCFR current to 2026-12-03; part unchanged since 2016. |
| [CFR50] 50 CFR 32.58 | identical | Yes. Last amended 2022-09-16 (87 FR 57132). |
| [FWS] five brochures | identical | Yes (2026-2027). |
| [FWS] Trustom Pond hunt program | **differs** | Revised. The live copy (PDF modified 2026-08-20) adds one bullet: "Lottery winners have ten (10) days to purchase your permit; remaining permits sold on first come basis." No hours change. Saved live copy: `FWS-trustom-pond-nwr-hunt-program-2026-27-live.pdf`. |
| [GIS] | n/a | Live service. It matches the sheet as of 2026-12-06. |

What LR4 changes compared with LR2:
- PDF 16 (p. 14): the youth muzzleloader dates are corrected from "November 31– December 1" to "October 31– November 1".
- PDF 29 (p. 27): the coyote line now reads "Hunters taking coyotes after dark on private land must possess a predator call" (LR2: "Hunters attempting to take coyotes after dark must possess a predator call").
- PDF 31 (p. 29): a layout-only change to the trapping contact line.

No sheet claim cites a changed passage. PDF 33 and 34, every hours line and the Sunday text are unchanged. All [GUIDE] page citations hold for LR4. The sheet's source line and §8 should point to `26RIHD_LR4.pdf`.

## 12. Live check from hand downloads (2026-12-07)

The owner saved DEM's Ring-Necked Pheasant page and its Rules & Regulations index on 2026-12-07 (`shooting-hours-sources/RI/hand/`). DEM's hunting-and-trapping page returned Not Found.

- **Pheasant page: no stocking-day closure is announced for 2026.** The page gives the "2026 Pheasant Stocking Season: October 17, 2026 – December 24, 2026" and a stocking schedule by Saturday, Wednesday and Thursday dates. It says "Birds are stocked the night before to give them time to acclimate" and that the schedule "shows the dates the birds are first available for harvest". The words "closed", "closure", "noon", "Tuesday" and "Friday" do not appear (searched). So the discretionary Tuesday and Friday noon closure in § 9.16(D)(1) (section 6a, open question 3) is not being announced this season, and the stocking days are not Tuesdays and Fridays. Some digits in the saved print did not extract as text, so individual schedule dates were not read.
- **Rules & Regulations index:** lists the Hunting & Trapping Regulations Abstract, the Waterfowl Hunting Regulations Abstract and "Hunting Regulations for the Season" (250-RICR-60-00-9). The link targets are not visible in the print, so it does not show whether the abstract link goes to eRegulations (open question 7).

## 13. Pheasant program report read (2026-12-07)

**Result:** agrees with the sheet and adds nothing on the noon closure.

File: `RI/live/RI04-2025-26_20Pheasant_20Program_20Report.pdf` (10 pp., created 2026-05-14). "Legal hunting hours are sunrise to sunset." Matches § 9.12(A). The report gives the 2025-26 season (Oct. 18, 2025 – Feb. 28, 2026; stocking Oct. 18 – Dec. 27) and the 2026-27 stocking locations. It says nothing about closing management areas at noon on stocking days (searched "noon", "clos", weekday names: no hits). That is consistent with ruling RI3: the closure is in the regulation as a discretion, and no agency page or report says it is being used.


## Season audit fixes 2026-12-09

- snow goose and brant: the bind-in table, the guide (two places) all print Oct. 14-Jan. 24 and Dec. 26-Jan. 24; the regulation's day count (9.11(C), (E)) would give Oct. 13 and Dec. 25. The page already shows the published, stricter dates. No change; open question 5 settled on the published dates.

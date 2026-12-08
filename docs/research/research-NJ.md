# New Jersey: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short quote are given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations) is marked "derived" and is never VERIFIED on its own. No earlier draft of this sheet existed; everything below is from this session.

## Sources and how they were read

All files are saved under `shooting-hours-sources/NJ/` (filename -> URL). PDFs were read with `pdftotext -layout`, one page at a time.

- **[DIG]** `njdep-digest-hunting-and-trapping-2026-2027-complete.pdf` -> https://dep.nj.gov/wp-content/uploads/njfw/digest-hunting-and-trapping-2026-2027-complete.pdf . NJDEP Fish & Wildlife, *New Jersey Hunting & Trapping Digest*, cover "2026–27 Hunting and Trapping Season Dates and Limits" and "August 2026"; 76 pp; PDF created 2026-08-19, modified 2026-08-25; server Last-Modified 2026-08-25. Footers read "2026 Issue". **Printed page = PDF page − 2** (checked on PDF 25, 38, 48, 52, 55, 57, 59, 61, 73), cited as "p. 23 (PDF 25)". The DEP's own page links this exact file (archive copy, below). The masthead (PDF 4) names the State, DEP and Fish and Game Council and says the Digest "is designed and produced by Kalkomey Enterprises, LLC".
- **[EREGS]** `eregs-digest-26NJHD_LR2.pdf` -> https://www.eregulations.com/assets/docs/guides/26NJHD_LR2.pdf . The same Digest on the publisher's site (linked from https://www.eregulations.com/newjersey/hunting); created 2026-08-26, 76 pp. I compared its extracted text with [DIG]: same pages, same counts of "sunrise" (42) and "sunset" (39), same table; differences are line-wrap only. [DIG] is cited throughout; [EREGS] is a backup copy.
- **[CODE]** `nj-game-code-proposal-20260406a.pdf` -> https://dep.nj.gov/wp-content/uploads/rules/proposals/proposal-20260406a.pdf . Fish and Game Council, "2026-2027 Game Code, Proposed Repeals and New Rules: N.J.A.C. 7:25-5", PRN 2026-026, DEP Docket 01-26-03; 386 pp; PDF created 2026-04-06. Every page is headed "NOTE: THIS IS A COURTESY COPY OF THIS RULE PROPOSAL. THE OFFICIAL VERSION WILL BE PUBLISHED IN THE April 6, 2026 NEW JERSEY REGISTER." Cited by section and courtesy-copy page. **This is the proposed text, not the adopted text** (see the next item and section 7).
- **[SUMM]** `archive-20261117-njfw-summary-2026-2027-game-code-changes.html` -> archive copy of 2026-11-17 (https://web.archive.org/web/20261117185719/https://dep.nj.gov/njfw/hunting/summary-of-2026-2027-game-code-changes/), **not the live file** (the live dep.nj.gov HTML pages return an Incapsula bot challenge to automated fetches; see section 9). Page "Last Update: August 24th, 2026". It confirms the 2026 Game Code took effect and links [DIG].
- **[STAT]** `nj-PL2023-c330.htm` -> https://pub.njleg.gov/bills/2022/PL23/330_.HTM . P.L. 2023, c. 330, "Approved January 16, 2024", which re-enacts R.S. 23:4-24 (Sunday hunting) in full. The current compiled statute was not opened (section 9).
- **[CFR49]** `ecfr-49cfr71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 (eCFR up to date as of 2026-12-03).
- **[CFR32]** `ecfr-50cfr32.49.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=32&section=32.49 ; last amended "91 FR 56350, Sept. 1, 2026".
- **[CFR20]** `ecfr-50cfr20.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-50.xml?part=20 .
- **[GIS]** `gis-njdep-land-67-layer.json`, `gis-njdep-land-67-dfw-names.json` -> https://mapsdep.nj.gov/arcgis/rest/services/Features/Land/MapServer/67 (layer metadata and a query, 2026-12-06).

Legal hierarchy, **VERIFIED**: [DIG] contents page (PDF 3): "THIS IS NOT THE FULL LAW. The information in this Digest is based on N.J.S.A. Title 23, Title 13:1B-34 and N.J.A.C. 7:25-5. … All persons are reminded that the statutes, code and regulations are the legal documents."

---

## 1. How New Jersey turns the sun into legal time

**Short answer: the Game Code makes Trenton's sunrise and sunset the official time for the whole state. The Digest prints a daily Trenton table (U.S. Naval Observatory) with no correction for place. Model: Trenton sun, statewide, from the printed table. Confidence: high on the rule text, medium-high overall because the adopted text was not opened (only the proposal, which the Digest and the DEP change summary agree with).**

- **VERIFIED (proposed text): the Code names Trenton time as statewide official time.** [CODE] N.J.A.C. 7:25-5.1(d), courtesy copy p. 145: "Time: The hours listed in this Code are EST or EDT as of the current date and are based on Trenton time. A copy of the official timetable for Trenton is available from the NJDEP Fish & Wildlife. Timetables for Trenton time are also published in the annual Summary of Game Regulations and Trenton time shall be the Statewide official time."
- **VERIFIED: the Digest prints that Trenton table.** [DIG] p. 71 (PDF 73), headed "Sunrise & Sunset / TRENTON, NEW JERSEY", daily rise and set for Aug. 2026 through July 2027, footed: "Eastern Standard AND Eastern Daylight Saving Times • U. S. Naval Observatory, Washington, DC 20392-5420 / Times listed are ACTUAL times with Daylight Saving Time already shown." No correction for longitude or latitude is printed anywhere on the page.
- **VERIFIED: the Digest points deer hours at the table.** [DIG] p. 25 (PDF 27), definitions table: "Legal Deer Hunting Hours | Half hour before sunrise to half hour after sunset | See Sunrise and Sunset table, page 71".
- **VERIFIED (absence): no correction rule anywhere.** I searched all of [DIG] for "Trenton", "minute", "Naval", "local time", "time zone": the only hits are the table, office addresses and the Earle Naval Weapons Station. [CODE] 7:25-5.2 (definitions) has no definition of sunrise, sunset or daylight (searched "sunrise", "sunset": 0 hits in that section); its only time definition is "'Local time' means the time applicable in the State, reflecting either daylight savings or eastern standard time, on the date the rule is to be applied" (courtesy copy p. 161).
- **VERIFIED: table quirk.** The Nov. 25, 2026 cell is misprinted "6:5654:35" ([DIG] p. 71). Neighbouring rows (Nov. 24 6:54/4:36, Nov. 26 6:57/4:35) suggest 6:56 and 4:35 (derived).
- **Derived, UNVERIFIED (my NOAA-approximation arithmetic, not from any source):**
  - My Trenton (40.221°N, 74.760°W) sun matches the printed table within 2 minutes on the dates checked (e.g. Dec. 21: table 7:17/4:36, mine 7:18/4:36; Sept. 1: table 6:26/7:30, mine 6:26/7:32). So the table is ordinary USNO sunrise/sunset for Trenton.
  - Trenton time vs the sun where the hunter stands, Aug. 2026-July 2027: Sandy Hook runs 2.3 to 3.9 minutes **ahead** of Trenton (its real sunset is earlier, so the Trenton close is up to ~4 minutes after local sunset there); Pennsville (Salem Co.) runs 1.2 to 4.9 minutes behind; Cape May Point −3.4 to +5.0; High Point −4.1 to +3.3. The whole state sits within about ±5 minutes of Trenton.
- **Which binds:** the Code's "Trenton time shall be the Statewide official time" and the Digest's table say the same thing; no conflict found between guide and legal text on the sun model. **Recommendation:** treat Trenton time as the law (like Pennsylvania's table), compute or read Trenton's sun, and apply no per-location correction. Ruling 1 in section 9 asks the owner to confirm, since this is a reference-city method with no correction.

## 2. Time zones

- **VERIFIED: all of New Jersey is Eastern.** [CFR49] § 71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30′ W. longitude and east of the boundary line described in § 71.5". The § 71.5 line runs through Michigan, Indiana, Kentucky, Tennessee, Georgia and Florida; "New Jersey" does not occur anywhere in part 71 (searched; 0 hits). No county is on another clock; no split county.
- **VERIFIED: New Jersey observes DST.** [CODE] 7:25-5.1(d) "EST or EDT as of the current date"; [DIG] p. 71 table "with Daylight Saving Time already shown" (the rise time jumps from 7:27 on Oct. 31, 2026 to 6:28 on Nov. 1, and from 6:14 on Mar. 13 to 7:12 on Mar. 14, 2027). [CFR49] § 71.2(a): DST runs from "2 a.m. on the second Sunday in March" to "2 a.m. on the first Sunday in November". The state DST statute itself was not opened (UNVERIFIED as to its citation).
- **VERIFIED: the clock is named explicitly.** Trenton time, EST or EDT (7:25-5.1(d) above). Fixed clock times in the rules (turkey noon close, the youth pheasant 7 a.m. and 1 p.m. starts) are therefore Eastern local time.
- **VERIFIED (absence):** no place in the Code or Digest is assigned a different zone (searched [DIG] and [CODE] for "Central", "CST", "time zone": none).

## 3. Per-game shooting hours (statewide)

All rows: **no hunting on Sunday** unless the row says otherwise (section 4).

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, brant, mergansers, coot, regular and special winter Canada goose, regular-season light geese | 30 min before sunrise | sunset | **VERIFIED** [DIG] p. 57 (PDF 59) table: "Ducks, brant, mergansers, coot, 'Regular and Special Winter Season' Canada goose, and 'Regular Season' light geese. 1/2 hr before sunrise to sunset". Code defers to federal hours: [CODE] 7:25-5.9(b)3 (p. 201) "the hunting hours for migratory game birds shall be those hours that are prescribed at 50 CFR Part 20"; [CFR20] § 20.117(f) (duck season alternatives) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." |
| Snow geese, Oct. 1 to the close of the special winter Canada goose season | (30 min before sunrise) | **sunset** | **VERIFIED** [CODE] 7:25-5.9(b)3: "Except for snow geese, which shall end at sunset from October 1 until the closing of the special winter Canada goose season". Regular light goose season after Feb. 15 (to Mar. 8): Digest says sunset, Code defers to federal (section 9, ruling 3). |
| September Canada goose (Sept. 1-30) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [DIG] p. 57: "September Canada goose … 1/2 hr before sunrise to 1/2 hr after sunset". |
| Light Goose Conservation Order (if held) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [DIG] p. 57 same wording; dates "TBD" ([DIG] p. 59). Code: closed every Sunday ([CODE] 7:25-5.9(b)1i, p. 199). |
| Youth / veterans waterfowl days | 30 min before sunrise | sunset | **UNVERIFIED** (no hours printed for these days; they are waterfowl days under 7:25-5.9(b)2, so the waterfowl row should apply). |
| Rails, gallinule, snipe | 30 min before sunrise | sunset | **VERIFIED** [DIG] p. 57. |
| Woodcock | **sunrise** | sunset | **VERIFIED** [CODE] 7:25-5.9(b)4 (p. 201) "Legal hunting hours for woodcock shall be from sunrise to sunset"; [DIG] p. 57 and p. 59 "Sunrise to sunset". |
| Early teal, dove, sandhill crane | no season | | **VERIFIED** no teal season in [DIG] pp. 58-59 (searched "teal": bag-limit lines only); dove and crane closed, [CODE] 7:25-5.3(a) "Mourning dove … Sandhill crane"; [DIG] p. 59 "Swans, harlequin duck, king rail, sandhill crane and mourning dove Closed". |
| Crow (Mon., Thu., Fri., Sat. only) | **sunrise** | **30 min after sunset** | **VERIFIED** [CODE] 7:25-5.6(b) (p. 179) "Legal hunting hours shall be sunrise to a 1/2 hour after sunset"; [DIG] p. 50 and p. 57 "Sunrise to 1/2 hr after sunset". |
| Deer, every season and weapon (fall bow, permit bow, youth days, six-day firearm, permit muzzleloader, permit shotgun, winter bow) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [DIG] p. 36 (PDF 38) "Hunting hours: half hour before sunrise to half hour after sunset."; [CODE] 7:25-5.16 to 5.21 each say "1/2 hour before sunrise to 1/2 hour after sunset" (7:25-5.19(b), p. 292, reads "before sunrise **and** 1/2 hour after sunset", an evident slip). |
| Black bear (Segments A, B and extension) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CODE] 7:25-5.4(b)1 (p. 164); [DIG] p. 43 (PDF 45) "½ hour before sunrise to ½ hour after sunset". |
| Elk, other big game | no season | | **VERIFIED (absence)**: no elk or other big-game section in [CODE] 7:25-5 (section list 5.1-5.35 checked) or [DIG] contents. |
| Spring turkey, Periods A, B, C, the first three Period E Saturdays, Youth Turkey Day | 30 min before sunrise | **noon** | **VERIFIED** [CODE] 7:25-5.14(b)1-3, 5, 6 (p. 214-215): "Legal hunting hours shall be ½ hour before sunrise to noon daily"; [DIG] p. 46 (PDF 48). |
| Spring turkey, Period D and the last Period E Saturday | 30 min before sunrise | **sunset** | **VERIFIED** [CODE] 7:25-5.14(b)4-5 "1/2 hour before sunrise to sunset daily" and "from 1/2 hour before sunrise to sunset on the last Saturday of Period E"; [DIG] p. 46 "On May 22 only: ½ hour before sunrise to sunset". |
| Fall turkey | **closed** | | **VERIFIED** [CODE] 7:25-5.14(b) "There is one season for the harvest of turkey, the spring gobbler season"; [DIG] p. 46 "FALL EITHER-SEX TURKEY SEASON IS CLOSED STATEWIDE". |
| Pheasant, chukar and Hungarian partridge, stocked quail | **sunrise** | **30 min after sunset** | **VERIFIED** [CODE] 7:25-5.10(b)1 (p. 206) "Legal hunting hours shall be sunrise until ½ hour after sunset"; [DIG] p. 50 (PDF 52); [SUMM] "The hunting hours for Pheasant, Chukar partridge, Hungarian partridge, and Bobwhite quail are now sunrise to 1/2 hour after sunset." Wild quail and ruffed grouse closed ([CODE] 7:25-5.3(a)). |
| Gray squirrel, rabbit, jackrabbit, hare | **sunrise** | **30 min after sunset** | **VERIFIED** [CODE] 7:25-5.11(b)1 and 7:25-5.13(b)1 "Legal hunting hours shall be sunrise to 1/2 hour after sunset"; [DIG] p. 55 (PDF 57). |
| Woodchuck (rifle and non-rifle seasons) | **sunrise** | **30 min after sunset** | **VERIFIED** [CODE] 7:25-5.22(b)1-2 (p. 308); [DIG] p. 55. |
| Coyote and fox, **daytime season** | 30 min before sunrise | 30 min after sunset | **VERIFIED** [CODE] 7:25-5.5(b)1 (p. 175) and 7:25-5.8(b)1: "Legal hunting hours shall be ½ hour before sunrise to ½ hour after sunset"; [DIG] p. 53 (PDF 55). |
| Coyote and fox, **nighttime season** (Jan. 1-Mar. 15) | 30 min after sunset | 30 min before sunrise | **VERIFIED** [CODE] 7:25-5.5(b)2 and 7:25-5.8(b)2: "Legal hunting hours shall be ½ hour after sunset to ½ hour before sunrise"; [DIG] p. 53. Shotgun only, calling and stand hunting, lights allowed. Night-only window (text, not modelled). |
| Raccoon, opossum (night only) | **1 hour after sunset** | **1 hour before sunrise** | **VERIFIED** [CODE] 7:25-5.12(b) (p. 210) "Legal hunting hours shall be one hour after sunset to one hour before sunrise"; [DIG] p. 55. Night-only window. |
| Other furbearers (skunk, weasel, mink, muskrat, otter, beaver, nutria) | trapping only | | **VERIFIED** [CODE] 7:25-5.23 to 5.27 are trapping sections; [DIG] p. 63 (PDF 65): "No trap or trap stake may be set prior to 6 a.m. on any opening day". Out of scope for shooting hours. |
| Falconry | no hours of its own for small game; migratory birds follow federal "hawking hours" | | **VERIFIED** [CODE] 7:25-5.7(g) sets seasons and Sunday rules only (searched the section for "hours", "sunrise": none). [CFR20] § 20.109(b)(4) "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations." [CFR20] § 20.23 "No person may take migratory game birds except during the hours open to shooting, which includes hawking". |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: Sunday is closed for almost everything.** [STAT] R.S. 23:4-24 a.: "A person shall not hunt with a hound or with firearms or weapons of any kind, or carry a long gun in the woods or fields or on the waters on Sunday … except that this section shall not apply to: (1) any person hunting raccoon between midnight on Saturday and sunrise on Sunday … (2) a person … using a .22 caliber rifle … to humanely dispatch legally trapped animals; or (3) a person using a bow and arrow to hunt deer during any bow and arrow hunting season for deer … and is hunting on a State wildlife management area or on private property." Section b. lets farm owners and occupants take "crows, woodchuck, fox and vermin" on their land "at any time".
  - Deer: [CODE] 7:25-5.15(b) (p. 232) "Deer shall not be hunted for or taken on Sunday except on State wildlife management areas or private property during the prescribed fall bow, permit bow, and winter bow seasons … or on wholly enclosed preserves"; [DIG] p. 36 "Sunday deer hunting ONLY legal for Archery deer seasons and only on WMAs and private property." **No Sunday deer hunting in state parks and forests**: [DIG] p. 23 (PDF 25) "Sunday hunting is prohibited in NJ State Parks and Forests"; p. 38 (PDF 40) same.
  - Migratory birds: [DIG] p. 60 (PDF 62) "Migratory game bird hunting is not permitted on Sunday in New Jersey." LGCO: "closed on all Sundays" ([CODE] 7:25-5.9(b)1i).
  - Upland: [CODE] 7:25-5.10(b)4 "shall not be hunted for or taken on Sunday, except on semi-wild and commercial shooting preserve lands"; [DIG] p. 50 "Sunday Hunting Allowed" for preserves.
  - Small game: [CODE] 7:25-5.11(b)2, 7:25-5.13(b)2, 7:25-5.22(d)2 ("shall not be hunted for or taken on Sunday", falconry excepted). Turkey: [DIG] p. 46 "There is NO Sunday hunting for turkey." Coyote/fox: [DIG] p. 53 "Sunday Hunting Prohibited."
  - Raccoon/opossum: [CODE] 7:25-5.12(d)2 allows "between midnight on Saturday and sunrise on Sunday", but the season's own hours end one hour before sunrise, so the Digest's reading is the working one: [DIG] p. 23 "between the hours of 12:01 a.m. and one hour before sunrise"; p. 55 "Sunday Hunting: 12:01 a.m. to 1 hr. before sunrise only."
  - Falconry: Sunday allowed for small game and woodchuck with raptors, prohibited for waterfowl ([CODE] 7:25-5.7(g)2-4, p. 190); [DIG] p. 21 (PDF 23) "Hunting migratory game birds with raptors on Sunday is prohibited."
- **VERIFIED: six-day firearm deer week closes other game.** Small game, upland birds, raccoon/opossum and woodchuck are closed during the six-day season and the Wednesday after ([CODE] 7:25-5.10(b)1, 5.11(b)1, 5.12(b), 5.13(b)1, 5.22(b)2); [DIG] p. 55 "Closed Dec. 7–12 & 16, 2026". Crow is closed during the six-day season ([CODE] 7:25-5.6(b) "The season for hunting crows shall be closed during the six-day firearm deer season"); the Digest's crow dates leave a longer gap, Nov. 29-Dec. 13 (section 5).
- **VERIFIED: spring turkey closes at noon except on set days** (section 3): sunset close only on Period D weekdays May 17-21 and May 24-28, 2027 and Saturday May 22, 2027 ([DIG] p. 46).
- **VERIFIED: youth pheasant days use fixed-clock starts (past for 2026).** [DIG] p. 50: Youth Upland Bird Day Sat. Oct. 31, 2026 "7 a.m. start (Mentored)" and "1 p.m. start (Open hunt)"; p. 17 (PDF 19): open afternoon hunt "on the listed WMAs on October 31 from 1 p.m. until sunset" and open all-day hunt "from sunrise until sunset"; semi-wild preserves youth day "from 8 a.m. to sunset". These conflict with the general pheasant close (30 min after sunset); stricter = sunset. The dates are past for 2026-27.
- **VERIFIED: the old delayed starts are gone.** [SUMM]: "There is no longer an 8 a.m. start time to hunt waterfowl on opening day of pheasant season on Wildlife Management Areas stocked with pheasant and quail." [CODE] summary, item 21 (courtesy copy, Summary): the Council "proposes to eliminate the delayed 8:00 A.M. start on the opening day of pheasant season and begin the season at sunrise"; the change table also lists the delayed starts for squirrel, crow and coyote/fox on that day as repealed.
- **VERIFIED (absence): no noon opener, no opening-day late start, no county-scoped hour difference.** Searched [DIG] for "noon", "8 a.m.", "8:00", "a.m." and "delayed": hits are turkey closes, the youth pheasant day above, bear reporting deadlines and office hours. Hours do not vary by deer zone or migratory zone; zones change only season dates.
- **VERIFIED: coyote/fox daytime season started late in 2026** because of the Code's effective date: [DIG] p. 53 "Sept. 8, 2026*–Mar. 15, 2027 … *Due to the effective date of the 2026 Game Code."; [SUMM] same. (The Code's own start is Aug. 1.)
- **VERIFIED: emergency closures possible.** [CODE] 7:25-5.1(i): "The Director, with the approval of the Fish and Game Council, may close any hunting or trapping season Statewide or in a designated area, when necessary to respond to emergencies".

## 5. 2026-27 season dates

**VERIFIED** against [DIG] unless marked. ✓ = I also checked the date against the [CODE] formula (derived).

| Season | Dates | Source |
|---|---|---|
| Deer fall bow | High and Medium sets: Sept. 12-Oct. 30, 2026; Low set: Oct. 3-30, 2026 | [DIG] p. 36 |
| Deer youth days | Archery Sept. 26; firearm Nov. 21, 2026 | [DIG] p. 16, p. 36 |
| Deer permit bow | High/Medium Oct. 31-Dec. 24 and Dec. 26-31, 2026; Low Oct. 31-Nov. 29, 2026 | [DIG] p. 36 |
| Deer six-day firearm | Dec. 7-12, 2026 ✓ (second Monday after Thanksgiving) | [DIG] p. 37; [CODE] 7:25-5.19(b)1 |
| Deer permit muzzleloader / shotgun | by set, from Nov. 23, 2026 to Feb. 20, 2027 (High) / Jan. 9 or 16, 2027 (others) **DISPUTED: see 11.1** | [DIG] p. 37 |
| Deer winter bow | High Jan. 1-Feb. 20, 2027; Medium and Low Jan. 1-31, 2027 | [DIG] p. 37 |
| Black bear | Segment A Oct. 12-17 ✓; Segment B Dec. 7-12; extension Dec. 16-19, 2026 "If authorized. Notification … on Monday, Dec. 14" | [DIG] p. 43; [CODE] 7:25-5.4(b)1 |
| Spring turkey 2027 | Youth Day Apr. 24; A Apr. 26-30; B May 3-7; C May 10-14; D May 17-21 and May 24-28; E Saturdays May 1, 8, 15, 22 ✓ (Memorial Day May 31, 2027) | [DIG] p. 46; [CODE] 7:25-5.14(b). **Published; not carried forward.** |
| Pheasant, partridge | Nov. 7, 2026-Feb. 15, 2027 ✓, closed Dec. 7-12 and 16 | [DIG] p. 50; [CODE] 7:25-5.10(b)1 |
| Stocked quail (Greenwood Forest and Peaslee WMAs only) | Nov. 7, 2026-Jan. 31, 2027, closed Dec. 7-12 and 16 | [DIG] p. 50 |
| Squirrel, rabbit, hare, jackrabbit | Sept. 26, 2026-Feb. 20, 2027 ✓, closed Dec. 7-12 and 16 | [DIG] p. 55 |
| Raccoon, opossum | Oct. 1, 2026-Mar. 1, 2027 ✓, closed Dec. 7-12 and 16 | [DIG] p. 55 |
| Woodchuck | printed as "Mar. 2, 2026–Feb. 20, 2027 / Closed Dec. 7–12 & 16, 2026" and "Mar. 1, 2027–Feb. 26, 2028"; rifle "Mar. 2–Sept. 30, 2026" and "Mar. 1–Oct. 2, 2027" | [DIG] p. 55. The two rows do not match the Code's two-segment formula cleanly (section 9). |
| Coyote, fox | daytime Sept. 8, 2026-Mar. 15, 2027; nighttime Jan. 1-Mar. 15, 2027 ✓ | [DIG] p. 53 |
| Crow (Mon., Thu., Fri., Sat.) | Aug. 10-Nov. 28, 2026 and Dec. 14, 2026-Mar. 20, 2027 | [DIG] p. 50, p. 59 |
| Ducks, mergansers, coot | North Oct. 10-17 and Nov. 14, 2026-Jan. 14, 2027; South Oct. 17-24 and Nov. 21, 2026-Jan. 21, 2027; Coastal Nov. 21, 2026-Jan. 29, 2027 | [DIG] p. 58 (PDF 60) |
| Brant | North and South Nov. 21-28 and Dec. 12, 2026-Jan. 7, 2027; Coastal Nov. 26-28 and Dec. 24, 2026-Jan. 23, 2027 | [DIG] p. 58 |
| Canada goose, regular | North and South Nov. 21-30 and Dec. 19, 2026-Jan. 30, 2027; Coastal Nov. 21, 2026-Jan. 29, 2027 | [DIG] p. 58 |
| September Canada goose | Sept. 1-30, 2026 | [DIG] p. 59 |
| Special winter Canada goose (two mapped areas) | Feb. 1-15, 2027 | [DIG] p. 59 |
| Light geese, regular | Nov. 7, 2026-Mar. 8, 2027 | [DIG] p. 59 |
| Light Goose Conservation Order | **"TBD"** ([DIG] p. 59; p. 57 "a decision will be made by this Fall"). Code formula would give Feb. 16-Apr. 3, 2027, Sundays closed (derived, **UNVERIFIED** that it will be held) **DISPUTED: see 11.3** | [CODE] 7:25-5.9(b)1i |
| Youth / veterans waterfowl days | Youth: North Oct. 3, South Oct. 10, Coastal Nov. 14, 2026; veterans Oct. 31, 2026; joint youth and veterans Feb. 6, 2027 | [DIG] p. 16, p. 59, p. 61 |
| Rails, gallinule | Sept. 1-Nov. 20, 2026 | [DIG] p. 59 |
| Snipe | Sept. 5, 2026-Jan. 7, 2027 | [DIG] p. 59 |
| Woodcock | North Oct. 24-31 and Nov. 3-Dec. 5, 2026; South Nov. 7-Dec. 5 and Dec. 19-31, 2026 | [DIG] p. 59 |

Zone boundaries for migratory birds (North, South, Coastal; woodcock North/South; special winter goose areas) are not in the Digest text; it points to dep.nj.gov/njfw/hunting/migratory-bird-hunting-zones-and-closure-areas/ ([DIG] p. 58), which could not be fetched (section 9). Every Sunday inside these windows is closed (section 4).

## 6. Land with its own hours or closures

**No land with different daily hours was found.** I searched [DIG] (where-to-hunt p. 18, special deer areas pp. 38-41, WMA regulations p. 65, the Tuckahoe managed waterfowl hunt p. 61) and [CFR32] § 32.49 for noon, 1 p.m. or other fixed closes, and for sun offsets that differ from the statewide rules. None exist for the 2026-27 year. So **there is no drawn land for New Jersey** under the owner's definition, and no GIS layer is needed for it.

Summary of closures and access rules (VERIFIED unless marked):
- **National Wildlife Refuges**: no Sunday hunting and no baiting on any NWR ([DIG] p. 18, p. 23). Hours are not shortened in the CFR, but night hunting is barred on three refuges: Supawna Meadows "We prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise" (§ 32.49(d)(1)(iii), also upland and big game); Wallkill River upland "We prohibit night hunting" (§ 32.49(e)(2)(ii)); Cape May prints "We prohibit night hunting from 2 hour after legal sunset until 2 hour before legal sunrise" (§ 32.49(a)(1)(iv); the "2" appears to be a lost "1/2", ruling 7). These bar the raccoon and night coyote/fox seasons there. Great Swamp and Forsythe: no hours provisions. Refuge brochures and permits (which may add hours) were not opened (UNVERIFIED).
- **Delaware Water Gap NRA**: "No Sunday hunting." ([DIG] p. 23).
- **State parks and forests**: no Sunday hunting of any kind ([DIG] p. 23, p. 38).
- **WMAs**: "Wildlife management areas are closed from 9 p.m. until 5 a.m. unless engaged in lawful hunting, fishing or trapping activities" ([DIG] p. 65), so this does not shorten hunting hours. Higbee Beach WMA "is closed to hunting from Sept. 1 until 12:01 a.m. on Dec. 13, 2026" and the Pond Creek Marsh Area is closed for 2026/27 (p. 65). Areas closed to all game hunting: Barnegat Inlet, non-tidal Cox Hall Creek WMA, Herring Island and others ([CODE] 7:25-5.1(dd), p. 156; [DIG] p. 60).
- **GIS for the WMA/other-public split** (needed only for the Sunday deer-bow rule): NJDEP "Open Space (State Owned) Generalized", https://mapsdep.nj.gov/arcgis/rest/services/Features/Land/MapServer/67 , polygons, copyright "NJDEP", name field `FEATURE_NAME`, manager field `LAND_MANAGER`. On 2026-12-06 it held 126 features with `LAND_MANAGER = 'Division of Fish and Wildlife'` (107 of them named "… Wildlife Management Area", plus fishing access sites and others) and 248 with 'Division of Parks and Forestry'. The Digest counts "122 WMAs" (p. 19), so the layer may not hold every WMA (UNVERIFIED which are missing). `HUNTING_PERMITTED` was null on the WMA rows sampled. No NWR layer was opened this session.

## 7. Validity and publication timing

- **VERIFIED: the 2026-27 rules are a new Game Code that took effect in early September 2026.** [SUMM] (archive copy): "The 2026-27 Coyote & Fox season will begin on September 8, 2026, due to the effective date of the 2026 Game Code." [DIG] p. 53 same. [CODE] 7:25-5.1(c): "This Code, when adopted and effective, shall supersede the provisions of the previous versions of the State Game Code." The adoption notice (New Jersey Register) was **not** found: the dep.nj.gov rules pages are bot-blocked and I guessed adoption filenames for every day of Aug.-Sept. 2026 without a hit (UNVERIFIED adoption date and any changes made on adoption). Every hours rule I quote from [CODE] matches the Digest, which was printed after the Code took effect.
- **VERIFIED: the Code's title is "2026-2027 Game Code"** ([CODE] subchapter heading "SUBCHAPTER 5. 2026-2027 GAME CODE"). Most season dates are formulas, so they would roll into 2027-28 if the Code stays in force; whether it does is UNVERIFIED. **DISPUTED: see 11.2**
- **VERIFIED: licences are calendar-year.** [DIG] p. 6 (PDF 8): "Resident Licenses – Licenses valid through Dec. 31." The Digest still covers seasons running to May 2027 (turkey) and Mar. 2027.
- **VERIFIED: the Digest is published in August.** Cover "August 2026"; [DIG] PDF modified 2026-08-25. The Code proposal was published April 6, 2026 with comments to June 5, 2026 ([CODE] p. 1).
- **VERIFIED: the LGCO decision comes in autumn or winter.** [DIG] p. 57: "The season will be determined based on the 2026 Annual Spring Migration Population Count and a decision will be made by this Fall."; p. 61: "the required permit will be available January 2027 … Check NJDEP Fish & Wildlife's website in late winter".
- **Fit to the app's REGS_2026 window (Aug. 1, 2026-July 31, 2027)**: fits. Turkey 2027 is published. The 2027-28 Digest should appear around August 2027 (UNVERIFIED beyond this year's pattern).

## 8. Official source list (pollable)

1. Digest landing page (DEP): https://dep.nj.gov/njfw/digests/hunting-and-trapping/ (bot-blocked for automated fetch; named in [CODE] Summary).
2. Digest PDF (DEP; filename changes yearly): https://dep.nj.gov/wp-content/uploads/njfw/digest-hunting-and-trapping-2026-2027-complete.pdf (fetchable).
3. Publisher landing (eRegulations, links the PDF and web pages incl. "sunrise-sunset-times"): https://www.eregulations.com/newjersey/hunting
4. Game Code change summary: https://dep.nj.gov/njfw/hunting/summary-of-2026-2027-game-code-changes/
5. DEP rules (proposals and adoptions): https://dep.nj.gov/rules/ ; proposal PDF pattern https://dep.nj.gov/wp-content/uploads/rules/proposals/proposal-YYYYMMDDa.pdf
6. Migratory bird zones, closure areas, special goose areas: https://dep.nj.gov/njfw/hunting/migratory-bird-hunting-zones-and-closure-areas/ and https://dep.nj.gov/njfw/gooseareas/ (from [DIG] pp. 58-59; not opened).
7. Coyote and fox page: https://dep.nj.gov/njfw/hunting/coyote-and-fox-seasons-... (named in [DIG] p. 56 (PDF 58), URL broken across lines in print; not opened).
8. N.J.S.A. 23:4-24 (Sunday): NJ Legislature statutes, https://lis.njleg.state.nj.us/nxt/gateway.dll?f=templates&fn=default.htm&vid=Publish:10.1048/Enu ; chapter law https://pub.njleg.gov/bills/2022/PL23/330_.HTM ; watch pending bills such as A164 (2026) on Sunday deer hunting (search result only, not opened).
9. 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
10. 50 CFR 32.49 (NJ refuges): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.49 ; 50 CFR part 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20
11. GIS: https://mapsdep.nj.gov/arcgis/rest/services/Features/Land/MapServer/67

## 9. Open questions / not verified

1. **Trenton time, no correction (confirm).** The Code makes Trenton time "the Statewide official time" and the Digest prints Trenton's table with no adjustment. Recommendation: adopt the Trenton table as law (no per-location correction), as Pennsylvania's table is. The difference from local sun is within about ±5 minutes anywhere in the state (derived), and at Sandy Hook the Trenton close runs up to ~4 minutes past real sunset.
2. **Adopted Code text not opened.** The hours come from the April 2026 courtesy copy of the proposal, cross-checked against the August 2026 Digest and DEP's change summary. Recommendation: accept, and have a human fetch the New Jersey Register adoption notice (Needs hand download) to confirm nothing hours-related changed on adoption.
3. **Regular light goose season after Feb. 15 (Feb. 16-Mar. 8, 2027).** The Code fixes a sunset close for snow geese only until the special winter goose season closes, then defers to federal hours; the Digest says sunset for "Regular Season" light geese all season. The federal authorization conditions (not in the eCFR) were not opened. Recommendation: sunset (stricter, and the Digest's reading).
4. **Raccoon/opossum Sunday morning end.** Statute and Code say until "sunrise"; the season's hours and the Digest say "one hour before sunrise". Recommendation: one hour before sunrise (stricter).
5. **Youth and veterans waterfowl days** have no printed hours. Recommendation: the waterfowl row (30 min before sunrise to sunset).
6. **Crow season gap.** The Code closes crow only during the six-day season (Dec. 7-12); the Digest's dates leave Nov. 29-Dec. 13 closed. Recommendation: use the Digest's windows (stricter; likely the federal 124-day cap, UNVERIFIED).
7. **Cape May NWR night clause** prints "2 hour after legal sunset until 2 hour before legal sunrise". Recommendation: read as 1/2 hour (Supawna's wording) and treat it only as a note.
8. **Woodchuck dates** in the Digest (p. 55) look misprinted (a 2026 start and a 2028 closure inside the 2026-27 table). Hours are unaffected. Recommendation: show hours only, no woodchuck season window, until checked.
9. **Youth pheasant day (Oct. 31, 2026) closes at sunset on WMAs, 30 min after sunset elsewhere**: past for this year; ignore for 2026-27, re-check next year.
10. **WMA layer completeness**: the GIS layer has 107 WMA-named polygons against the Digest's 122. Needed only if the Sunday deer-bow land choice is ever drawn.
11. **Not researched**: state park rules (N.J.A.C. 7:2) beyond the Digest's Sunday statement; county and municipal parks; military areas (Earle NWS "NO HUNTING on Sundays", Joint Base, Picatinny) with their own permits; refuge brochures; the DST statute citation; the 2026 federal migratory-bird authorization conditions.

**Needs hand download** (live site returns an Incapsula bot challenge to automated fetches; not bypassed):
- https://dep.nj.gov/njfw/digests/hunting-and-trapping/ (the 2026-12-03 Wayback capture also holds only the challenge page)
- https://dep.nj.gov/njfw/hunting/summary-of-2026-2027-game-code-changes/ (used here as archive copy of 2026-11-17)
- https://dep.nj.gov/rules/ adoptions list: the 2026-2027 Game Code adoption notice (N.J.A.C. 7:25-5, DEP Docket 01-26-03)
- https://dep.nj.gov/njfw/hunting/migratory-bird-hunting-zones-and-closure-areas/ and https://dep.nj.gov/njfw/gooseareas/
- Light Goose Conservation Order 2027 announcement (DEP news; URL unknown)

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: header comment and helpers (lines 1-89), the KY and PA entries (lines 664-814), and the method dispatch in `hours()` (lines 903-960).

**Fits existing shapes**
- `tz: 'ET'`, no `tzCounties`, no `tzSplit` (whole state Eastern, DST observed).
- Sun offsets: waterfowl, brant, coot, rails, snipe, Canada and light geese `SR(-30)`->`SS(0)`; woodcock `SR(0)`->`SS(0)`; September goose `SR(-30)`->`SS(30)` with `season: [D(2026,9,1), D(2026,9,30)]`; deer and bear `SR(-30)`->`SS(30)`; crow, pheasant/partridge/quail, squirrel/rabbit/hare, woodchuck `SR(0)`->`SS(30)`; coyote/fox daytime `SR(-30)`->`SS(30)`.
- Turkey: `open: SR(-30)`, `close: CLOCK(12)` with `season` windows Apr. 24, Apr. 26-30, May 1-15 (Sat.), May 3-7, 10-14 and `adjust` entries `{from: D(2027,5,17), to: D(2027,5,28), close: SS(0)}` (days Mon.-Fri.) and `{on: D(2027,5,22), close: SS(0)}`. No fall turkey rule.
- Sunday: `adjust` `{days: [0], closed: true, why: ...}` on every migratory, upland, small game, turkey, coyote/fox and firearm-deer rule (PA already does this).
- Deer on Sunday: a rule `choice` (land: "state park, forest, NWR or other public land" first, as the stricter, then "WMA or private land") with `adjust {days: [0], when: ..., closed: true}`; the bow-only condition goes in the note. Six-day week closures: `{from: D(2026,12,7), to: D(2026,12,12), closed: true}` plus `{on: D(2026,12,16), closed: true}` on small game and upland rules.
- Crow: `adjust {days: [0,2,3], closed: true}` plus season windows from section 5.
- `none: true`-style text rules for raccoon/opossum and coyote/fox night seasons (night-only, described in notes per the standing ruling), and for trapping.
- `regs: REGS_2026`; `sources`/`watch` from section 8. No `siteRules` (no drawn land).

**Needs something new**
1. **`reference-table-no-correction`**: one reference town's daily printed table (Trenton, USNO, EST/EDT) used unchanged statewide. The closest shapes are `bismarck` (reference town plus a daily table, but it always adds a per-mile correction) and `meridian` (weekly table plus longitude bands). Either needs a zero-correction option, or a small new method that reads Trenton's sun (or the printed rows) and skips the correction.
2. **`night-only-window`**: raccoon/opossum (1 h after sunset to 1 h before sunrise), coyote/fox night season, and the Sunday 12:01 a.m. raccoon window. Text only under the standing ruling.
3. **`zone-scoped-override`** (season status only, not hours): North/South/Coastal waterfowl zones, woodcock zones and the two special winter Canada goose areas are non-county polygons; hours are identical across them, so this matters only if the page reports "season open here".

## 11. Verification pass (independent, 2026-12-06)

Independent re-check of sections 1 to 6 (all VERIFIED claims in 1-4; every hours or clock claim and most of the rest in 5-6; plus the section 7 claims that bear on edition). Nothing above was rewritten; disputed claims carry a " **DISPUTED: see 11.n**" tag.

### What I opened and how

- **[DIG]** saved copy, `pdftotext -layout`, split per page; every cited page re-read (PDF 3, 8, 18-19, 22-23, 25, 27, 38-40, 45, 48, 52, 55, 57, 59-63, 65, 67, 73). Printed page = PDF page − 2 holds on all of them. Live URL re-checked with `curl -I`: HTTP 200, 15,927,198 bytes, Last-Modified Tue, 25 Aug 2026 18:11:31 GMT, ETag "6a8ddad3-f3079e", the same size and date as the saved copy.
- **[EREGS]** live URL `curl -I`: 13,750,964 bytes (same as saved), Last-Modified 2 Sep 2026. Publisher landing https://www.eregulations.com/newjersey/hunting fetched live: "New Jersey Hunting Regulations 2026-27", "Last Updated: November 3, 2026", links `26NJHD_LR2.pdf`.
- **[CODE]** saved proposal re-read per page (pp. 1, 36-43, 81-82, 97-98, 103-104, 144-164, 175, 179, 190, 194-215, 232, 272-308). Live proposal URL: same size (2,671,568) and Last-Modified (6 Apr 2026).
- **Adopted Game Code (new, not in the sheet): [ADOPT]** DEP "Notice of Rule Adoptions" page (Internet Archive capture 2026-10-29, https://web.archive.org/web/20261029095956/https://dep.nj.gov/rules/notice-of-rule-adoptions/) lists "2026-2027 Game Code ... Adopted" -> https://dep.nj.gov/wp-content/uploads/rules/adoptions/adopt-20260908a.pdf with "Proposal Document" proposal-20260406a.pdf. The live PDF returns HTTP 403 to automated fetches (not bypassed); I read the Internet Archive copy of 2026-11-10 (https://web.archive.org/web/20261110095955/https://dep.nj.gov/wp-content/uploads/rules/adoptions/adopt-20260908a.pdf , 138 pp, courtesy copy, kept in my scratchpad only, not saved to the sources folder). Its p. 1: "Adopted: August 11, 2026, by the Fish and Game Council"; "Filed: August 12, 2026, as R.2026 d.099, with non-substantial changes not requiring notice and public comment"; "Effective Date: September 8, 2026. Expiration Date: May 11, 2028." Changes on adoption are listed on pp. 116-118 and the changed text on pp. 119-138.
- **[SUMM]** saved Internet Archive copy (2026-11-17) re-read. The live page still returns the Incapsula challenge (1,056 bytes), so it was not re-opened live.
- **[STAT]** live https://pub.njleg.gov/bills/2022/PL23/330_.HTM re-fetched: byte-identical to the saved copy. A query of the compiled statutes (lis.njleg.state.nj.us NXT gateway) for 23:4-24 returned no document link.
- **[CFR49], [CFR20], [CFR32]** re-fetched myself from the eCFR versioner API (`/full/2026-12-03/...`; the eCFR titles API reports titles 49 and 50 "up to date as of 2026-12-03"): all three byte-identical to the saved files. Also opened 50 CFR 21.180 (same API, same date) for the conservation order.
- **GIS layer 67** re-queried live (`returnCountOnly`).
- Sun arithmetic recomputed with my own NOAA (Julian-century) sunrise/sunset code, zenith 90.833°, US DST rule; Trenton 40.2206 N, 74.7699 W.

### Disputed claims

1. **Section 5, "Deer permit muzzleloader / shotgun ... to ... Jan. 9 or 16, 2027 (others)".** [DIG] p. 37 (PDF 39) Low set, Permit Shotgun column: "December 16–18, 2026; Bag Limit: 2 deer ... This season is CLOSED in Zones 45 and 46." So Low-set permit shotgun ends Dec. 18, 2026, not Jan. 9 or 16. Also only High opens Nov. 23; Medium and Low permit muzzleloader open "November 30, December 1, 14–24, and 26–31, 2026 and January 1–9, 2027" (Low: "November 30, December 1, 14, 15, 19–24, and 26–31, 2026 and January 1–9, 2027"), and Medium permit shotgun is "December 14–18, 2026 and January 1–16, 2027". Hours are unaffected (all deer seasons ½ hr before sunrise to ½ hr after sunset).
2. **Section 7, "VERIFIED: the Code's title is '2026-2027 Game Code' ... whether it [stays in force] is UNVERIFIED".** The adopted text in force since Sept. 8, 2026 heads the rules "SUBCHAPTER 5. 2026-2028 GAME CODE" ([ADOPT] p. 119; the proposal's heading was "2026-2027 GAME CODE", [CODE] rule text) and carries "Expiration Date: May 11, 2028" ([ADOPT] p. 1); the rule text itself sets dates through 2031 (e.g. 7:25-5.18(b)7 Zone 66 dates to "January 4, 11, 18, and 25, 2031", [ADOPT] p. 130). The adoption's caption still reads "2026-2027 Game Code", so the name is mixed, but the claim that the Code is a one-year 2026-27 Code, and that its life past 2026-27 is unknown, is contradicted: it is in force to May 11, 2028 unless replaced.
3. **Section 5, LGCO row, "Code formula would give Feb. 16-Apr. 3, 2027" (derived).** The formula arithmetic is right (Feb. 16, 2027 is a Tuesday; the first Saturday in April 2027 is Apr. 3), but those dates cannot all be legal. 50 CFR 21.180(f)(3): "Control activities may be conducted only when all waterfowl (including light goose) and crane hunting seasons, excluding falconry, are closed." The 2026-27 regular light goose season runs "Nov. 7–Mar. 8" ([DIG] p. 59, PDF 61) and the Digest notes it "starts and ends three weeks later than it typically has" (p. 57, PDF 59). So if a 2027 order is held, it cannot open before Mar. 9, 2027 (derived), and the Feb. 16 formula date must not be used. Use DEP's announced dates only. (The 30-min-after-sunset close is confirmed federally: 21.180(f)(4) "between the hours of one-half hour before sunrise to one-half hour after sunset".)

### Confirmed, with notes (not disputes)

- Sections 1 and 2: every VERIFIED claim re-found at the cited page or section. 7:25-5.1(d) Trenton-time text is at proposal p. 145 and unchanged on adoption ([ADOPT] "(a)-(j) (No change from proposal.)"). The 2026-27 Trenton table (PDF 73) matches my computed Trenton sunrise/sunset within 1.2 minutes on all 335 checked cells (days 1-28 of every month, Nov. 25 excluded), so it is ordinary sunrise/sunset for Trenton. The DST jumps (Oct. 31 → Nov. 1, 2026; Mar. 13 → Mar. 14, 2027) match 49 CFR 71.2(a). Minor quote detail: eCFR prints "67°30″ W." (double prime), not "67°30′". "New Jersey" does not occur in part 71, and 71.5 covers only Minnesota-Michigan-Wisconsin, Indiana-Illinois, Kentucky, Tennessee, Georgia-Alabama and Florida.
- Locality offsets (section 1, derived) recomputed: Sandy Hook 2.2-3.8 min ahead of Trenton; Pennsville 1.1-4.8 behind; Cape May Point −3.4 to +4.9; High Point −4.1 to +3.3. These agree with the sheet within 0.1 min.
- Nov. 25, 2026 misprint: computed Trenton 6:56 a.m. / 4:35.8 p.m. The table runs about 0.5 min early against my figures, so 6:56 / 4:35 is the likely intended value.
- Section 3: every row re-found. The adoption changed no hours clause: 5.17(b), 5.18(b), 5.20(b) and 5.22(b) are reprinted with the same hours, and every other hours-bearing subsection is marked "No change from proposal". The 5.19(b) "before sunrise and 1/2 hour after sunset" slip survives adoption ("(a)-(c) (No change from proposal.)"). Adoption removed bows from raccoon/opossum hunting (7:25-5.12(a), (e); response to comment 156, [ADOPT] p. 88: "Hunting for these species using bow and arrow at night is impractical").
- 50 CFR part 20 prints shooting hours only for ducks (§ 20.117(f)) and falconry (§ 20.109(b)(4)). Goose, rail, snipe and September-goose hours rest on the Digest table, which is how the sheet cites them.
- Section 9 item 6 (crow gap) now has a source: 50 CFR 20.133(b)(2) "The hunting season or seasons on crows must not exceed a total of 124 days during a calendar year". Derived: if the 2025-26 crow season ran Jan. 1-Mar. 21, 2026 on Mon/Thu/Fri/Sat (47 days, not verified), the 2026 calendar-year total with the Digest windows is 121 days. Closing only the six-day week would give 125. This supports the Digest gap.
- Woodchuck (section 5 row, section 9 item 8), derived: the adopted 7:25-5.22(b) ties both seasons to "the fall bow deer season specified at N.J.A.C. 7:25-5.16(b)*1*", the Low set. Low fall bow opens Oct. 3, 2026 ("fourth Saturday prior to the last Friday in October"), so the rifle season ends Wed. Sept. 30, 2026, which matches the Digest. The shotgun/bow segments overlap, so they run continuously Mar. 2, 2026 to "the third Monday of the following February" = **Feb. 15, 2027**. The Digest prints Feb. 20, 2027, the small-game "Saturday after the third Monday" end. For 2027 the formula gives rifle Mar. 1-Sept. 29, 2027 (Low fall bow opens Oct. 2, 2027), but the Digest prints "Mar. 1–Oct. 2, 2027". The sheet's "do not match cleanly" stands; the Code end is Feb. 15, 2027.
- Section 5 ✓ dates all recomputed and confirmed: six-day Dec. 7-12 (Thanksgiving Nov. 26; second Monday after = Dec. 7), Wednesday closure Dec. 16, bear Segment A Oct. 12-17, turkey A-E and Y (Memorial Day May 31, 2027), pheasant Nov. 7-Feb. 15, small game Sept. 26-Feb. 20, raccoon Oct. 1-Mar. 1, coyote/fox night Jan. 1 (a Friday)-Mar. 15, crow Aug. 10-Mar. 20.
- Section 6: 32.49 quotes confirmed, including Supawna (d)(2)(ii) and (d)(3)(i) applying the night rule to upland and big game. Cape May's "2 hour" also applies to upland and big game via (a)(2)(i) and (a)(3)(i). GIS layer 67 live recount at my run: 125 'Division of Fish and Wildlife' and 247 'Division of Parks and Forestry' features (the sheet says 126 and 248; the saved query file does hold 126), and 107 WMA-named, the same as the sheet. The layer appears to be edited; do not hard-code counts.

### Claims I could not re-open live (not disputes)

- [SUMM] quotes (pheasant hours, end of the 8 a.m. waterfowl start, coyote/fox Sept. 8 start, "Last Update: August 24th, 2026"): re-found in the Internet Archive copy of 2026-11-17 only. The live dep.nj.gov page returns an Incapsula bot challenge, which I did not bypass. All four are independently supported by [DIG] or [CODE]/[ADOPT].
- DEP Digest landing page https://dep.nj.gov/njfw/digests/hunting-and-trapping/ : bot challenge live, and the 2026-12-03 Wayback capture is only the challenge (818 bytes). Edition confirmed instead through the live PDF headers and the publisher's landing page.
- [ADOPT] live PDF: HTTP 403. Read from the Internet Archive (2026-11-10).
- Current compiled text of N.J.S.A. 23:4-24 (the statutes database query returned no link). Only the 2024 chapter law was confirmed. A later amendment (e.g. the pending Sunday bills the sheet names) cannot be ruled out from here.

### Omissions found (hours or clock rules in the official sources that the sheet does not carry)

1. **Bow use banned at night, all seasons**: [DIG] p. 20 (PDF 22), "It is unlawful to: ... Use a bow one-half hour after sunset until one-half hour before sunrise during any hunting season." This bounds any bow hunting even where a season's own hours are wider. It matters for the night seasons and the Sunday raccoon window; it is harmless for daytime rows, which already end at or before ½ hr after sunset.
2. **Adopted Code exists and governs**: R.2026 d.099, effective Sept. 8, 2026, expires May 11, 2028 ([ADOPT]). No hours clause changed. Citation shift: proposed 7:25-5.7(d)-(h) were recodified as (e)-(i), so the falconry rules the sheet cites as "7:25-5.7(g)2-4" are 7:25-5.7(h)2-4 in the adopted Code.
3. **Shooting-preserve seasons (hours stated)**: [DIG] p. 50 (PDF 52) "Commercial Shooting Preserves Pheasant/Quail/Partridge/Mallard* Sept. 1, 2026–May 1, 2027 Sunrise–½ hr. after sunset ... Sunday Hunting Allowed" and "Semi-Wild Preserves ... Nov. 7, 2026–March 15, 2027 Sunrise–½ hr. after sunset ... Sunday Hunting Allowed". These are not in section 5. Note the conflict: [CODE]/[ADOPT] 7:25-5.10(b)3 ends semi-wild preserve hunting "the following March 31". Also note preserve-released mallards on commercial preserves, outside the waterfowl row.
4. **Youth Pheasant Days Nov. 2-6, 2026** (past): [DIG] p. 50 "Nov. 2–6, 2026 Sunrise–½ hr. after sunset", but p. 17 (PDF 19) says the open all-day hunt on the listed WMAs runs "on Oct. 31 and Nov. 2–6 from sunrise until sunset". Section 4 mentions only Oct. 31. Code basis: 7:25-5.10(b)2 (youth hunting "the Saturday before the opening of the pheasant season to the Friday before").
5. **Raccoon/opossum dog training hours** (not shooting): 7:25-5.12(d)4 "Legal training hours are one hour after sunset to one hour before sunrise" (Sept. 1-30 and Mar. 2-May 1); [DIG] p. 21 (PDF 23) same.
6. **Wallkill River NWR access window**: 50 CFR 32.49(e)(1)(ii) "Hunters may enter the refuge 2 hours before legal shooting time and must leave no later than 2 hours after legal shooting time" (applied to upland via (e)(2)(i)).
7. **Cape May NWR season dates differ from State dates** (not hours): 32.49(a)(2)(ii)-(iii), coyote, fox, rabbit, squirrel and pheasant open "at the beginning of the State woodcock south zone season" (Nov. 7, 2026); woodchuck from that date "until the end of the State rabbit season"; turkey "during the State fall season only" (closed statewide in 2026-27, so no refuge turkey).
8. **Higbee Beach WMA end date conflict**: [DIG] p. 65 says closed "until 12:01 a.m. on Dec. 13, 2026" (a Sunday, when deer bow hunting on WMAs is otherwise legal), while [CODE] 7:25-5.7(g)7 (adopted (h)7) points to N.J.A.C. 7:25-2.19: "no hunting within Higbee Beach Wildlife Management Area from September 1 to the first Monday after the six-day firearm deer season ends" (Dec. 14, 2026). 7:25-2.19 itself was not opened. The stricter reading keeps Higbee closed through Dec. 14.
9. **WMA ranges** "open 8 a.m. to sunset" ([DIG] p. 19, PDF 21): target ranges, not hunting. Listed only so a later reader does not mistake it for a hunting hour.

### Edition check per main source

| Source | In force? | Evidence |
|---|---|---|
| [DIG] 2026-27 Digest | Yes | Cover "2026–27 ... August 2026"; live PDF same size and Last-Modified as the saved copy; publisher landing (updated Nov. 3, 2026) lists 2026-27 as current. DEP landing page not reachable (bot challenge). |
| [EREGS] | Yes | Live file same size as saved; linked from the live publisher landing. |
| [CODE] proposal | **No: superseded by the adoption** | Adopted Aug. 11, 2026, R.2026 d.099, effective Sept. 8, 2026, expires May 11, 2028 ([ADOPT], Internet Archive copy; live PDF 403). Hours text is unchanged on adoption, so every hours quote from [CODE] still holds. Cite [ADOPT] plus the proposal for unchanged text. |
| [SUMM] | Probably (archive only) | Archive 2026-11-17, "Last Update: August 24th, 2026"; live page bot-blocked. |
| [STAT] P.L. 2023 c.330 | Chapter law unchanged; compiled statute not confirmed | Live chapter law byte-identical. |
| [CFR49], [CFR20], [CFR32] | Yes | eCFR as of 2026-12-03 (latest), byte-identical to the saved files. |

## 12. Live check from hand downloads (2026-12-07)

The owner saved the adopted 2026-27 Game Code notice (`adopt-20260908a.pdf`, 138 pp., the courtesy copy for the September 8, 2026 New Jersey Register), the live Summary of 2026-2027 Game Code Changes page, the Digest landing page, the migratory zones and closure areas page, the special winter Canada goose area map and the DEP rules page on 2026-12-07 (`shooting-hours-sources/NJ/hand/`).

- **The adoption changes no hours.** The notice reprints only the sections changed on adoption; every other section reads "(No change from proposal.)". The changes on adoption are: crossbow draw weight (5.1(k)), deer zone lists and dates (5.17(b)2, 5.18(b)7, 5.20(b)9, 5.21(c)5), removal of bows for raccoon and opossum (5.12(a) and (e)), and wording in the woodchuck season (5.22(b)2). The hours sentences that are reprinted match the proposal: permit bow, muzzleloader and shotgun deer "1/2 hour before sunrise to 1/2 hour after sunset"; woodchuck "sunrise to 1/2 hour after sunset"; and the response to comment 156 restates raccoon and opossum as "one hour after sunset to one hour before sunrise". So the hours taken from the April proposal stand as adopted (open question 2).
- **Summary of changes page:** same content as the 2026-11-17 archive copy.
- The official New Jersey Register print was not seen; the courtesy copy says the official version governs.

# Indiana: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-05. Every point is tagged **VERIFIED** (I opened the source in this session; URL, page and quote given) or **UNVERIFIED**.

## Sources and how they were read

- **Guide**: *Indiana Hunting & Trapping Guide, 2026-2027 Regulations* (Indiana DNR; hosted by eRegulations). PDF: https://www.eregulations.com/assets/docs/guides/26INHD_LR3.pdf (52 pp; PDF metadata created 2026-11-16, so "LR3" looks like a third revised printing). In this file the **printed page number = PDF page − 2**. Citations below read "p. 14 (PDF 16)". The in.gov landing page https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/hunting-trapping-guide links to it through https://www.eregulations.com/indiana/hunting/pdf.
- **Season sheet**: "Indiana April 2026 – March 2027 Hunting & Trapping Seasons", https://www.in.gov/dA/2c17f1f4d5/fw-hunting_trapping_seasons.pdf (2 pp; modified 2026-10-19).
- **DNR web pages**: migratory gamebird seasons, light goose conservation order, waterfowl, rule changes (URLs in section 8).
- **Property PDFs**: 2026 reserved waterfowl hunt sheets for Kankakee, Goose Pond, LaSalle, Kingsbury and Hovey Lake FWAs; the Willow Slough FWA schedule; 2026 state park deer management hunt sheets.
- **312 IAC**: the official site (https://iar.iga.in.gov/code/2026/312/9) is a JavaScript app that would not serve text to my tools. **Rule text was read from the Cornell LII mirror instead** (law.cornell.edu/regulations/indiana/...), which is a secondary copy of the official text. LII's latest filing note for 9-3-2 and 9-4-11 is 12/12/2024. Treat IAC quotes as "VERIFIED-via-mirror".
- **Federal**: 49 CFR 71.5 (time zone boundary) and 50 CFR 32.33 (Indiana NWRs), both read through the eCFR API on the 2026-12-01 point-in-time text.

---

## 1. How Indiana turns the sun into legal time

- **VERIFIED**: Every rule is written as a plain offset from "sunrise" and "sunset", with no reference city, table or zone correction. Guide p. 14 (PDF 16), "Legal Hunting Hours": "Turkey: One-half hour before sunrise to sunset … Deer and Bobcat: One-half hour before sunrise to one-half hour after sunset. Furbearer: Trapping/Hunting/Running: No restrictions. Small Game: No restrictions, except for rabbits on designated DNR properties in February (page 34). Waterfowl (ducks and geese): One-half hour before sunrise to sunset, except for teals, which are sunrise to sunset."
- **VERIFIED (absence)**: The 52-page guide has **no sunrise/sunset table**. I searched every page for "sunrise", "sunset" and "table". The season sheet and the DNR migratory-bird page have none either.
- **UNVERIFIED**: I found no Indiana sentence that says "sunrise at your location" in so many words. The rules say only "sunrise"/"sunset". The natural reading, and the only workable one with no table, is local sunrise/sunset at the hunter's position, but no Indiana document I opened says so. (Ohio's guide does say it explicitly; see research-OH.md.)
- **Ambiguity worth flagging**: None of the documents define sunrise (upper limb, refraction and so on). The app has to pick a standard definition, and NOAA/USNO-style geometric sunrise is the usual choice.

## 2. Time zones

- **VERIFIED**: Indiana is split. 49 CFR 71.5(b) ("Indiana-Illinois", eCFR text as of 2026-12-01) draws the Eastern/Central boundary along the east line of LaPorte County, the north line of Starke, the west line of Marshall, the north line of Pulaski, the east and south lines of Jasper and the south line of Newton (northwest block). In the southwest it runs along the north line of Gibson, the west line of Pike, the north lines of Warrick and Spencer, and the north and east lines of Perry.
  - **Central-time counties (12), derived from that boundary text**: **Lake, Porter, LaPorte, Starke, Jasper, Newton** (northwest) and **Gibson, Posey, Vanderburgh, Warrick, Spencer, Perry** (southwest). All other counties are Eastern. (The county list is my reading of the boundary description; the CFR names boundary lines, not a list.)
  - GIS: Indiana publishes a time-zone polygon layer at https://gisdata.in.gov/server/rest/services/Hosted/Time_Zone_Boundaries/FeatureServer/0 ("Time Zone Boundaries 2023"; features Eastern UTC−05:00 and Central UTC−06:00). **VERIFIED** that the layer exists and is queryable.
- **How the regulations handle the split**:
  - **VERIFIED**: The statewide rules are sunrise/sunset-relative, so a time zone only affects how the computed instant is displayed.
  - **VERIFIED**: Time zones matter only for the fixed clock closes. Guide p. 40 (PDF 42), "Hunting Hours": "All DNR properties managed by the Division of Fish, Wildlife & Nature Preserves have spring season hunting hours one-half hour before sunrise until noon for properties on CT and until 1 p.m. for properties on ET." 312 IAC 9-4-11(a) (via LII) says the same: "only until noon (central time) or 1:00 p.m. (Eastern time)." **Noon CT and 1 p.m. ET are the same instant**, so every DFW property statewide closes at one moment. The app should apply the property's own zone.
  - **VERIFIED**: The property waterfowl sheets state their closes in the property's own zone, for example "1:00 p.m. CT" at Hovey Lake and Kingsbury and "noon ET" at Goose Pond (section 6).

## 3. Per-game hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, geese, coots, mergansers (regular seasons, incl. youth/veteran days) | 30 min before sunrise | sunset | **VERIFIED**. Guide p. 14 (PDF 16) quote above. Guide p. 36 (PDF 38): "Shooting hours for all migratory birds (except for teal during early teal season) is one-half hour before sunrise to sunset." DNR migratory page: "Shooting hours are one-half hour before sunrise to sunset." Season sheet p. 2: "Waterfowl hunting hours: ½ hour before sunrise to sunset; sunrise to sunset for teal." |
| Early teal (Sept. 5-13, 2026) | sunrise | sunset | **VERIFIED**. Guide p. 36 (PDF 38) footnote: "Shooting hours during early teal season are from sunrise to sunset." DNR migratory page: "Shooting hours: sunrise to sunset." |
| September Canada goose (part of the goose season) | 30 min before sunrise | sunset | **VERIFIED** (falls under the "all migratory birds" rule; only teal is excepted). |
| Light goose conservation order (Feb. 15 – Mar. 31, 2027) | 30 min before sunrise | **30 min after sunset** | **VERIFIED**. DNR LGCO page: "open from Feb. 15 – March 31, 2027 statewide." "Shooting hours are from one-half hour before sunrise to one-half hour after sunset." A free special permit is required ("Apply after Dec. 1, 2026"). |
| Mourning dove | 30 min before sunrise | sunset | **VERIFIED**. DNR migratory page: "Doves, woodcock, snipe … Shooting hours: half-hour before sunrise to sunset." Season sheet p. 2: "Migratory bird hunting hours: ½ hour before sunrise to sunset." **No noon opener found** in any Indiana document. |
| Woodcock, snipe | 30 min before sunrise | sunset | **VERIFIED** (same quotes). |
| Sora (rail) | 30 min before sunrise | sunset | **VERIFIED**. DNR migratory page: "Rails (sora): Shooting hours: half-hour before sunrise to sunset." |
| Deer (all seasons: reduction zone, youth, archery, firearms, muzzleloader) | 30 min before sunrise | 30 min after sunset | **VERIFIED**. Guide p. 20 (PDF 22): "The legal deer hunting hours in Indiana are from half an hour before sunrise until half an hour after sunset." Season sheet: "Deer hunting hours: ½ hour before sunrise to ½ hour after sunset." 312 IAC 9-3-2(t) (LII): "An individual may hunt a deer beginning one-half (1/2) hour before sunrise and ending one-half (1/2) hour after sunset." Hours are the same for every weapon. |
| Spring turkey (incl. youth) | 30 min before sunrise | sunset (statewide); **noon CT / 1 p.m. ET on DFW-managed properties** | **VERIFIED**. Guide p. 40 (PDF 42): "Wild turkeys may be hunted only from one-half hour before sunrise to sunset." The property clause is quoted in section 2. 312 IAC 9-4-11(e)(1) (LII): "Hunt wild turkeys except between one-half (1/2) hour before sunrise and sunset." |
| Fall turkey (archery and firearms) | 30 min before sunrise | sunset | **VERIFIED** (same rule; the noon clause applies to the spring season only, per the IAC "spring season" wording). |
| Bobcat | 30 min before sunrise | 30 min after sunset | **VERIFIED**. Guide p. 14 (PDF 16); guide p. 44 (PDF 46): "Hunting hours are one-half (1/2) hour before sunrise to one-half (1/2) hour after sunset." Season sheet: same. |
| Coyote, fox | none (any time) | none | **VERIFIED**. Guide p. 42 (PDF 44): "There are no restrictions on hunting hours or firearms for hunting fox and coyote." |
| Raccoon, opossum, other furbearers (hunting) | none | none | **VERIFIED**. Guide p. 14 (PDF 16): "Furbearer: Trapping/Hunting/Running: No restrictions." Guide p. 42 (PDF 44) requires a light "between sunset and sunrise". |
| Squirrel | none | none | **VERIFIED**. Guide p. 14 (PDF 16): "Small Game: No restrictions…" |
| Rabbit | none, except **Feb. 1-28, 2027 on FWAs and Mississinewa, Patoka and Salamonie lakes**: 30 min before sunrise to **30 min *before* sunset** | | **VERIFIED**. Guide p. 34 (PDF 36): "Hunting hours for rabbits in February on FWAs and at Mississinewa, Patoka, and Salamonie lakes are from one-half hour before sunrise to one-half hour before sunset." The IAC citation was not found (**UNVERIFIED**). |
| Pheasant, quail | no hours stated anywhere | | **UNVERIFIED**. The guide's hours list (p. 14) names turkey, deer/bobcat, furbearer, small game and waterfowl, not gamebirds. The gamebird page (p. 39, PDF 41) states no hours. 312 IAC 9-4-8 (pheasant) and 9-4-9 (quail) on LII contain no hours. The likely reading is "no restriction", but I could not confirm it from a primary source. |
| Ruffed grouse | season suspended | | **VERIFIED**. Season sheet: "Ruffed Grouse — Suspended." |
| Crow | no hours stated | | **UNVERIFIED** (out of scope). |

## 4. Date-dependent exceptions (2026-27)

- **VERIFIED**: **Early teal Sept. 5-13, 2026** uses sunrise to sunset, unlike the rest of waterfowl (sources above).
- **VERIFIED**: **Spring turkey, Apr. 21 – May 9, 2027 (youth Apr. 17-18, 2027)**: statewide to sunset; on DFW-managed properties the close is noon CT / 1 p.m. ET **for the entire spring season** (no mid-season switch; contrast Ohio).
- **VERIFIED**: **Rabbit, Feb. 1-28, 2027** on FWAs and Mississinewa/Patoka/Salamonie: close is 30 min before sunset.
- **VERIFIED**: The **LGCO, Feb. 15 – Mar. 31, 2027**, closes 30 min after sunset.
- **VERIFIED (absence)**: There is no dove noon opener, no opening-day late start and no weekday rule in the statewide regulations. Weekday rules exist only on properties (section 6).

## 5. 2026-27 season dates

All **VERIFIED** from the guide (p. 4, PDF 6, and the pages cited) and the season sheet, unless noted.

**Waterfowl zones** (guide p. 36, PDF 38, quoted in brief):
- North: north of a line along SR 18 from Illinois to US 31, US 31 north to US 24, US 24 east to Huntington, then southeast along US 224, south along SR 5, and east along SR 124 to Ohio.
- South: south of a line along I-70 from Illinois, National Ave., US 150, south on US 41, east on SR 58, south on SR 37 to Bedford, then east on US 50 to Ohio.
- Central: between the two.
- GIS: https://gisdata.in.gov/server/rest/services/Hosted/Hunting_Areas_Waterfowl_Zones/FeatureServer/0 (3 polygons: North, Central, South; last edited around April 2026). **VERIFIED** that it exists.

| Season | North | Central | South |
|---|---|---|---|
| Ducks, coots, mergansers | Oct. 24 – Dec. 13, 2026; Dec. 19-27, 2026 | Oct. 31 – Nov. 8, 2026; Nov. 21, 2026 – Jan. 10, 2027 | Nov. 7-8, 2026; Nov. 28, 2026 – Jan. 24, 2027 |
| Canada geese, light geese, brant | Sept. 5-13; Oct. 24 – Nov. 1, 2026; Nov. 21, 2026 – Feb. 14, 2027 | Sept. 5-13; Oct. 31 – Nov. 8, 2026; Nov. 21, 2026 – Feb. 14, 2027 | **Sept. 1-13**; Nov. 7-11, 2026; Nov. 21, 2026 – Feb. 14, 2027 |
| White-fronted geese | Nov. 21, 2026 – Feb. 14, 2027 | same | same |
| Youth and veteran/active-duty days | Oct. 17-18, 2026 | Oct. 24-25, 2026 | Oct. 31 – Nov. 1, 2026 |

The guide p. 36 table, the season sheet p. 2 and the DNR migratory page agree on all of these.

Statewide seasons:
- Early teal: Sept. 5-13, 2026.
- Mourning dove: Sept. 1 – Oct. 18, Nov. 1-29 and Dec. 19-31, 2026.
- Sora: Sept. 1 – Nov. 9, 2026.
- Woodcock: Oct. 15 – Nov. 28, 2026.
- Snipe: Sept. 1 – Dec. 16, 2026.
- LGCO: Feb. 15 – Mar. 31, 2027.

Deer:
- Reduction zones: Sept. 15, 2026 – Jan. 31, 2027 (designated areas).
- Youth: Sept. 26-27, 2026.
- Archery: Oct. 1, 2026 – Jan. 3, 2027.
- Firearms: Nov. 14-29, 2026.
- Muzzleloader: Dec. 5-20, 2026.

Turkey:
- Fall archery: Oct. 1 – Nov. 1, 2026 and Dec. 5, 2026 – Jan. 3, 2027, statewide.
- Fall firearms: Oct. 21 – Nov. 1, 2026, in listed counties (map on guide p. 41).
- Youth spring: Apr. 17-18, 2027.
- Spring: Apr. 21 – May 9, 2027.
- The dates are consistent with the 312 IAC 9-4-11 formulas (LII): spring "the first Wednesday after April 20" plus 18 days; fall firearms "the first Wednesday after October 14" plus 11 days; second fall bow segment "the first Saturday after the closing day of deer firearms season" through "the first Sunday in January"; youth is the Saturday-Sunday before spring. I checked the arithmetic myself.

Upland and small game:
- Pheasant (cocks): Nov. 1 – Dec. 15, 2026. Put-and-take on 6 FWAs starts Nov. 21, 2026 (guide p. 39; 312 IAC 9-4-8(c) on LII: "From the Saturday before Thanksgiving through December 15").
- Quail: north of I-74 Nov. 1 – Dec. 15, 2026; south of I-74 Nov. 1, 2026 – Jan. 10, 2027.
- Squirrel: Aug. 15, 2026 – Jan. 31, 2027.
- Rabbit: Nov. 1, 2026 – Feb. 28, 2027.

Furbearer hunting:
- Red/gray fox: Oct. 15, 2026 – Feb. 28, 2027.
- Coyote and striped skunk: Oct. 15, 2026 – Mar. 15, 2027.
- Raccoon and opossum: Nov. 8, 2026 – Jan. 31, 2027.
- Bobcat (designated counties): Nov. 8, 2026 – Jan. 31, 2027 "or until quota is met". Quota is 400 (guide p. 4 and season sheet).
- Landowners may take coyotes on their own land at any time (guide p. 33, PDF 35).

Discrepancies seen in the official documents (not hours-related):
- Crow closes "Feb. 28" in the guide but "March 1, 2027" on the season sheet.
- The dog-running line reads "Feb. 1, 2026 – Oct. 25, 2026" in both.
- The Goose Pond sheet lists pintail limit 1; the guide says 3.

## 6. Land with its own hours

**Spring turkey on DFW-managed properties** (FWAs and other properties managed by the Division of Fish, Wildlife & Nature Preserves):
- Rule: 30 min before sunrise to noon CT / 1 p.m. ET, all spring season (Apr. 17 – May 9, 2027, which includes youth days on those properties).
- **VERIFIED**: guide p. 40 (PDF 42); 312 IAC 9-4-11(a) (LII).
- **UNVERIFIED**: which exact parcels count as "managed by the division of fish and wildlife". State forests and parks are other divisions. The `manager` field in the managed-lands layer may resolve it (below).

**Rabbits in February on FWAs and Mississinewa, Patoka and Salamonie lakes**:
- Rule: close 30 min before sunset, Feb. 1-28, 2027.
- **VERIFIED** (guide p. 34). The IAC citation is **UNVERIFIED**.

**Reserved/draw waterfowl FWAs.** All from 2026 DNR property sheets (**VERIFIED** documents; the legal citation behind them is **UNVERIFIED**, probably a property-rule or posted-regulation authority I could not locate):

- **Kankakee FWA** (Starke/LaPorte, Central). https://secure.in.gov/dnr/fish-and-wildlife/files/hunts/fw-2026-Kankakee-Waterfowl.pdf
  - "All waterfowl hunting in the marsh ends at noon CT."
  - "Hunting hours in the corn units are from 7:30 AM CT to 1:00 PM CT … After ice conditions have been determined hunting hours will change to legal to noon CT." The corn-unit **start is a fixed clock time**.
  - Corn units hunted only on listed dates: "November corn dates are 2, 5, 8, 11, 14, 17, 19, 21, 23, 25, 27, and 29. December corn dates are 1, 3, 5, 7, 9, 11, 12, 13, 19, 21, 23, 25, 26, and 27."
  - "There is no waterfowl hunting at Kankakee FWA during the September waterfowl seasons."
- **LaSalle FWA** (Lake/Newton, Central). https://secure.in.gov/dnr/fish-and-wildlife/files/hunts/fw-2026-LaSalle-Waterfowl.pdf
  - "Hunting hours are ½ hour prior to sunrise to noon, Cedar Lake Marsh is 1/2 hour prior to sunrise to 1 p.m. CT, northside bayous (excluding units east of US41) are open all legal hours (1/2 hour prior to sunrise until sunset)."
- **Kingsbury FWA** (LaPorte, Central). …/fw-2026-Kingsbury-Waterfowl.pdf
  - "Half-hour before sunrise to 1:00 p.m. Central Time."
  - "Hunters are to be off the water by 2:00 p.m. Central Time."
- **Hovey Lake FWA** (Posey, Central). …/fw-2026-Hovey-Lake-Waterfowl.pdf
  - "1/2 hour before sunrise until 1:00 p.m. CT."
- **Goose Pond FWA** (Greene, Eastern). …/fw-2026-Goose-Pond-Waterfowl.pdf
  - "Wednesday hunts are afternoon only and reservations must be claimed by 11:30 a.m. ET."
  - "Draws held Monday, Thursday, and Saturday are for two-day hunt spans and allow hunting within legal hours for the first full day and until noon ET the second day."
  - The Wednesday start time is not stated (**UNVERIFIED**).
- **Willow Slough FWA** (Newton, Central). https://www.in.gov/dnr/fish-and-wildlife/files/fw-willow-slough-waterfowl-schedule.pdf (modified 2026-07-14):
  - September 2026: "FOR TEAL SUNRISE - NOON; FOR CANADA GEESE 1/2 BEFORE SUNRISE TILL NOON."
  - Oct.–Dec. 2026: "1/2 before sunrise until 12:00 p.m. (Noon) … Rookery and Salisbury Units … 10:00 a.m. to sunset. All times are Central Time."
  - Jan.–Feb. 2027: "Shooting hours for the Late Goose Season are all legal hours."
  - **Inconsistency**: it says "Only the lake and marsh zones will be hunted during the goose only season (Dec. 8-19)", but North Zone ducks are open through Dec. 13, 2026. The sheet may have been carried over from an earlier year.
- **Not found**: hours for reserved hunts at Monroe Lake and Brookville Reservoir (the DNR waterfowl page says reserved hunts are held there), and for Jasper-Pulaski, Pigeon River, Tri-County and other FWAs. **UNVERIFIED**. The guide and web pages say only "Shooting hours may differ on state-owned property."

**State park deer management hunts** (reserved, firearms): **VERIFIED**, 2026 sheets for Shakamak, Spring Mill, Shades and Indiana Dunes (https://www.in.gov/dnr/static/parks/hunts/SP-<Name>-Deer-Management-Hunt.pdf):
- Dates: Nov. 16-17 and Nov. 30 – Dec. 1, 2026 (now past).
- Hours: "½ hour before sunrise until 4 p.m. ET (3 p.m. CT)". Indiana Dunes: "until 3 p.m. CT".

**Federal NWRs** (50 CFR 32.33, eCFR 2026-12-01): **VERIFIED**. Muscatatuck NWR, 32.33(b)(2)(v): "We prohibit turkey hunting after 1 p.m. each day." No hours overrides were found for Big Oaks or Patoka River NWRs in 32.33. Refuge brochures were not checked (**UNVERIFIED**).

**GIS layers** (all **VERIFIED** to exist and respond):
- DNR hunting area polygons: https://gisdata.in.gov/server/rest/services/Hosted/Hunting_Areas_RO/FeatureServer/0 ("HuntingAreaBoundaries_FW", fields include `property`, `subunit`, `owner`, `huntfor`). Points are at /1.
- DNR managed lands, open: https://gisdata.in.gov/server/rest/services/Hosted/ManagedLands_DNR_Open/FeatureServer/0. Fields `unitname`, `manager` (manager values include "DNR FISH AND WILDLIFE"), `owner`, `access_`. This is the likely way to select "DFW-managed property" for the turkey noon rule.
- Waterfowl zones and time zones: see sections 5 and 2.
- No layer exists for property sub-units (for example Kankakee corn vs. marsh units, LaSalle Cedar Lake Marsh, Willow Slough Rookery/Salisbury): **UNVERIFIED / not found**.

## 7. Validity and publishing cadence

- **VERIFIED**: The guide covers "2026-2027 Regulations". The season sheet is titled "Indiana April 2026 – March 2027", which fits Indiana's April-March license year. The guide notes the annual hunting guide license "expires on March 31 of the following year". **UNVERIFIED** that all annual hunting licenses run April 1 – March 31.
- **VERIFIED**: in.gov guide page: "New editions of the guide appear in mid-August." It also says "Most regulations are subject to change by administrative rule."
- **VERIFIED**: DNR rule-changes page says federal law sets waterfowl and migratory bird dates each year.
- **UNVERIFIED**: when those dates are published each year. For 2026-27 they were already in the guide and on the migratory page. The September teal and goose seasons open about two weeks after mid-August guide publication, so the app should poll the migratory page from early summer.
- **VERIFIED**: LGCO permits are available "starting in December" online ("Apply after Dec. 1, 2026").
- **VERIFIED**: The rule-changes page lists only **proposed** rules (NRC final adoption Sept. 15), including 312 IAC 9-4-2 "adds federal-law methods, hours, dates, and bag limits". No emergency or interim hours rules are listed.
- **UNVERIFIED**: A secondary report (States Newsroom, dated Nov. 23, 2026) says the 400-bobcat quota was filled and the bobcat season closed. No DNR confirmation was found; quota status is at gooutdoorsin.com/available-quota (not opened).

## 8. Official source list (for a change-watcher)

1. 2026-27 Hunting & Trapping Guide (PDF): https://www.eregulations.com/assets/docs/guides/26INHD_LR3.pdf. The file name changes with each revision, so poll the stable link https://www.eregulations.com/indiana/hunting/pdf and the landing page https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/hunting-trapping-guide
2. Season sheet: https://www.in.gov/dA/2c17f1f4d5/fw-hunting_trapping_seasons.pdf
3. Migratory gamebird seasons: https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/waterfowl-and-migratory-game-birds/migratory-gamebird-seasons-and-regulations/
4. Light goose conservation order: https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/waterfowl-and-migratory-game-birds/migratory-gamebird-seasons-and-regulations/light-goose-conservation-order-permits
5. Waterfowl page: https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/waterfowl-and-migratory-game-birds/
6. Property waterfowl sheets: https://secure.in.gov/dnr/fish-and-wildlife/files/hunts/fw-2026-{Kankakee,Goose-Pond,LaSalle,Kingsbury,Hovey-Lake}-Waterfowl.pdf ; https://www.in.gov/dnr/fish-and-wildlife/files/fw-willow-slough-waterfowl-schedule.pdf
7. Reserved hunts: https://www.in.gov/dnr/fish-and-wildlife/hunting-and-trapping/reserved-hunts (linked, not opened)
8. Rule changes: https://www.in.gov/dnr/fish-and-wildlife/rule-regulation-changes
9. 312 IAC article 9, official site (JS app): https://iar.iga.in.gov/code/2026/312/9. Mirrors: https://www.law.cornell.edu/regulations/indiana/312-IAC-9-3-2 , …/312-IAC-9-4-11 , …/312-IAC-9-4-2 , …/312-IAC-9-4-8 , …/312-IAC-9-4-9
10. 49 CFR 71.5 (time zones): https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.5 (API: https://www.ecfr.gov/api/versioner/v1/full/{date}/title-49.xml?part=71&section=71.5)
11. 50 CFR 32.33 (Indiana NWRs): https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.33
12. GIS: Hunting_Areas_RO, ManagedLands_DNR_Open, Hunting_Areas_Waterfowl_Zones, Time_Zone_Boundaries (URLs above)

## 9. Open questions / not verified

1. The IAC text was read only through the LII mirror. The official IAC site could not be read, and LII's last filing note is Dec. 2024. 312 IAC 9-4-2 was readopted in 2025 ("not yet available" on LII).
2. No Indiana source says explicitly that sunrise means sunrise at the hunter's location. It is implied by the absence of any table.
3. Pheasant and quail hours (including put-and-take hunts): none stated in the guide or IAC 9-4-8/9-4-9. Is "no restriction" correct?
4. The legal basis for the FWA waterfowl closes (Kankakee, LaSalle, Kingsbury, Hovey Lake, Goose Pond, Willow Slough) and the rabbit February rule was not located.
5. Missing property hours: Jasper-Pulaski, Pigeon River, Tri-County, Atterbury, Glendale, Monroe Lake and Brookville reserved hunts, Goose Pond Wednesday start. Willow Slough's "goose only season (Dec. 8-19)" conflicts with North Zone duck dates.
6. Property sub-unit boundaries (corn vs. marsh units and so on) have no GIS layer.
7. The exact set of parcels covered by the DFW spring turkey noon/1 p.m. close is unconfirmed.
8. Bobcat season status (reported closed by quota around Nov. 23, 2026) is unconfirmed.
9. Hours on Big Oaks and Patoka River NWRs, and the NWR brochures, were not checked.
10. How waterfowl dates are announced each year and when the 2027-28 dates will appear is not documented beyond "federal law sets" and "guide mid-August".

## Zones 2026-12-08

Zone job, ruling B16. The waterfowl zone layer is drawn, and the youth, veterans and military days are placed by it.

- **Layer**: Indiana DNR `Waterfowl_Hunting_Zones_Public` FeatureServer 0, https://services.arcgis.com/2Mcx1M1MORKfBNPM/arcgis/rest/services/Waterfowl_Hunting_Zones_Public/FeatureServer/0 ("WWI_Waterfowl_Hunting_Zones"). The data is dated 2024-08-16 and the layer was edited 2026-06-02. It has 3 features, `Zone` = North, Central, South. The generator added it as `in_duck` and asks only for `Zone`. The layer's description carries the same North line text as the 2026-27 guide (SR 18, US 31, US 24, Huntington, US 224, SR 5, SR 124). It states no caveat.
- **Proof (VERIFIED)**: the layer is dated before 2026, so it was checked against the guide p. 36 text in section 5, using distances from Census 2023 Gazetteer place points to its lines.
  - North/Central: Fowler 0.38 km and Brookston 0.38 km (SR 18); Peru 1.59 km and Wabash 1.50 km (US 24, which passes south of both); Huntington 0.76 km; Bluffton 0.35 km (SR 124). The line runs south from Huntington along SR 5 and turns east on SR 124 north of Warren.
  - South/Central: Terre Haute 4.85 km (I-70 south of the city); Farmersburg 0.69 km and Sullivan 1.48 km (US 41); Carlisle 0.02 km; Odon 0.29 km (SR 58); Bedford 0.15 km (SR 37 to US 50); Seymour 1.03 km, North Vernon 1.10 km, Versailles 0.73 km, Dillsboro 0.36 km and Aurora 1.13 km (US 50 to Ohio).
  - Nothing differs.
- **Season**: rule `waterfowl` covers ducks, geese, coots, mergansers, dove, woodcock, snipe and sora. Snipe Sept. 1-Dec. 16 and geese Nov. 21-Feb. 14 run in every zone, so the season is one window, Sept. 1, 2026-Feb. 14, 2027, and is not split by zone.
- **Told days** (section 5): youth and veteran/active-duty days North Oct. 17-18, Central Oct. 24-25, South Oct. 31-Nov. 1.
- **Checks**: Indiana block in scripts/check-shooting-hours-states.mjs.

## Group picks by state (X41) 2026-12-09

Owner's decision X41: game the state treats as its own hunt with its own season gets its own pick. The `waterfowl` pick (Sept. 1-Feb. 14) carried dove, woodcock, snipe and sora. Changed in the LIVE block of public/shooting-hours-states.js (guide p. 4 and the season sheet p. 2, section 5):

- **`waterfowl`** keeps ducks, coots, mergansers and geese. Season is the union of their dates in any zone: Sept. 1-13 (South geese; North and Central Sept. 5-13), Oct. 17-18 (North youth, veterans and military), Oct. 24-Feb. 14 (North ducks Oct. 24, geese Nov. 21-Feb. 14 close the December gap). Same in every zone; the zone still places the told days.
- **`dove`** (kind dove): Sept. 1-Oct. 18, Nov. 1-29 and Dec. 19-31.
- **`rails`** ("Rails (sora)"): Sept. 1-Nov. 9.
- **`woodcock`**: Oct. 15-Nov. 28. **`snipe`**: Sept. 1-Dec. 16. Printed as separate rows, so separate picks.
- Same hours for all (30 minutes before sunrise to sunset, no noon dove opener). The `in-waterfowl` site rule still names `waterfowl` and `teal` only: the sheets for the six areas speak to waterfowl hunting.
- Saved picks: `waterfowl` stays on waterfowl; `dove`, `rails`, `woodcock` and `snipe` picks from other states land on their own ids.
- Not changed (out of X41 scope): duck and goose dates still differ by zone (Type Z); the union is across zones.

Recheck, 2026-12-09: `dove`, `rails`, `woodcock` and `snipe` now carry a `site` caveat like `waterfowl`'s: shooting hours may differ on state-owned property, the six areas named (Kankakee, LaSalle, Kingsbury, Hovey Lake, Goose Pond, Willow Slough), check the property's sheet. The `in-waterfowl` site rule is unchanged (the sheets speak only to waterfowl, so no drawn site attaches to the moved picks). No `siteKnown` on the moved picks: the engine hides the general text when a drawn site is under the hunter, and no drawn site carries these words for them. Dates unchanged.

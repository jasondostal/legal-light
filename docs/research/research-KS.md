# Kansas: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page/section and a short quote given) or **UNVERIFIED**. **UNVERIFIED-live** means the claim rests only on an Internet Archive copy of a KDWP page that blocks automated fetches. Arithmetic I did myself (date formulas, sun-table corrections) is marked "derived" and is never VERIFIED on its own.

## Sources and how they were read

Kansas moved the K.A.R. and the Kansas Register to **rules.ks.gov** in 2026 (the old sos.ks.gov `pubs_kar_Regs.aspx` returns 404). rules.ks.gov is a single-page app over a public JSON API; each regulation's current authenticated text was pulled from its active policy version (`accessibleHtmlDocument`). Every K.A.R. file ends "***** Authenticated Kansas Administrative Regulation *****". KDWP's own site (ksoutdoors.gov / ksoutdoors.com) answers every automated request with an Akamai "Access Denied" 403; it was **not** circumvented. KDWP pages below are Internet Archive copies and are labelled as such.

KAR URL form: `https://rules.ks.gov/browse/collections/0ae1e448-f5a1-4e09-9d6d-a488ac7c284a/policies/<uuid>`. Files in `~/working/shooting-hours-sources/KS/` (filename -> source):

- **[KAR]** Kansas Administrative Regulations, agency 115 (KDWP), current text as of 2026-12-06:
  - `KAR_115-1-1.html` (definitions) -> policy 5da1a0c6-7a83-496d-bd36-00ce643414fd
  - `KAR_115-3-1.html` (game birds) -> 4ecbf356-8b60-45b1-bc66-247629e4915d
  - `KAR_115-3-2.html` (rabbits, hares, squirrels) -> 4e19f681-cdbb-40c2-b0d8-fad8eb77fee0
  - `KAR_115-4-4.html` (deer/antelope/elk equipment and hours; last "amended Sept. 12, 2025") -> 46918d18-7cb6-4127-af39-d3ee1eac0d9f
  - `KAR_115-4-4a.html` (turkey) -> 15583736-a811-4de0-aae7-83822dc1cfaa
  - `KAR_115-5-1.html` (furbearers and coyotes, methods) -> 92144b49-7bdf-44bf-9b33-ad765fca6a24
  - `KAR_115-5-4.html` (nonresident bobcat) -> 66f62d93-4d9e-404a-84b1-59696bdf38d6
  - `KAR_115-8-1.html` (department lands; version effective 2026-09-25) -> bf8a0885-5547-4673-95d3-bff9940a2e21
  - `KAR_115-11-2.html` (controlled shooting areas) -> 3bad4eed-4dcb-4981-8507-0ecbd405caab
  - `KAR_115-14-11.html` (falconry) -> 7708c297-2ba6-42ef-b5ae-2d24cf44607c
  - `KAR_115-18-16.html` (light goose conservation order) -> 57cb47e4-4122-45c7-9d67-99415ee5088a
  - `KAR_115-20-1.html` (crows) -> e50f81e3-47f0-415b-b342-6699af8ca06e
  - `KAR_115-25-1.html`, `-1a`, `-1b` (pheasant, quail, prairie chicken) -> 48e689c0-..., b3808897-..., 82a4fba1-... **DISPUTED: see 11.8**
  - `KAR_115-25-2.html`, `-3`, `-4` (squirrels, rabbits, crows seasons) -> a95a78dc-..., 15bf9bcf-..., f98ab5ed-... **DISPUTED: see 11.9**
  - `KAR_115-25-5.html` (fall turkey; effective 2026-09-25) -> 14362efe-0408-41ff-8032-9dc342b3ac5b
  - `KAR_115-25-6.html` (spring turkey) -> 38d7cc3d-2a82-48ca-938c-f340d9d10dd3
  - `KAR_115-25-7.html`, `-8`, `-9`, `-9a` (antelope, elk, deer, deer on military subunits; 9a effective 2026-09-25) -> edf1adf8-..., 23ccfd15-..., de550333-..., e2668e58-...
  - `KAR_115-25-11.html` (furbearers) -> 57f6732f-32c2-4160-96f5-6ccdf1ccade4
  - `KAR_115-25-12.html` (coyotes) -> 8cf38935-7be1-47e7-bd33-3d9cb9e12699
  - `KAR_115-25-16.html`, `-19`, `-20`, `-21` (exotic dove, doves, sandhill crane, snipe/rail/woodcock) -> 73acf830-..., 0ce8288f-..., 3b1735b0-..., adefdf10-... **DISPUTED: see 11.4**
- **[REG]** Kansas Register, vol. 45 (2026), via rules.ks.gov collection 29b1a920-facc-44b1-89b2-a5ef675bf1bc:
  - `KSRegister_v45_i26_2026-06-25_KDWP_hearing_054308.html` (hearing notice: 115-2-2, 2-3, 8-1, 25-9a)
  - `KSRegister_v45_i30_2026-07-23_KDWP_hearing_054378.html` (hearing notice: 115-25-5 fall turkey)
  - `KSRegister_v45_i37_2026-09-10_KDWP_054526.html` (adopted 115-2-2, 2-3, 8-1, 25-5, 25-9a)
  - `KSRegister_v45_i38_2026-09-17_KDWP_054547.html` (hearing Nov 19, 2026 on 115-2-1, fees)
  - `KSRegister_v45_i42_2026-10-15_KDWP_hearing_054635.pdf` (hearing Nov 19, 2026 on 115-25-14, fishing only)
- **[KSA]** Kansas Statutes, https://www.ksrevisor.gov/statutes/chapters/ch32/ : `KSA_32-701.html` (032_007_0001, definitions), `KSA_32-980.html` (032_009_0080, residency exemptions), `KSA_32-1003.html` (unlawful acts), `KSA_32-1008.html` (migratory birds).
- **[CFR49]** `eCFR_49CFR71_2026-12-01.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-01/title-49.xml?part=71
- **[CFR20]** `eCFR_50CFR20_2026-12-01.xml` -> .../title-50.xml?part=20 ; **[CFR21]** `eCFR_50CFR21_2026-12-01.xml` -> ...?part=21 ; **[CFR32]** `eCFR_50CFR32.35_2026-12-01.xml` -> ...?part=32&section=32.35 (Kansas refuges; last amended "88 FR 74064, Oct. 30, 2023").
- **[WTH]** `archive_2026-11-03_KDWP_when-to-hunt.html` -> archive copy of 2026-11-03 of https://www.ksoutdoors.gov/.../when-to-hunt (KDWP seasons page), **not the live file**.
- **[RS]** `archive_2026-09-09_KDWP_regulations-statutes.html`, **[HR]** `archive_2026-07-13_KDWP_hunting-regulations.html` -> archive copies (2026-09-09, 2026-07-13) of the KDWP regulations pages, not the live files.
- **[SUM25]** `archive_2026-05-16_KDWP_Hunting-Furharvesting-Regulations-Summary_2025-26.pdf` -> archive copy of 2026-05-16 of https://www.ksoutdoors.gov/home/showpublisheddocument/2134/639041398176270000 , 56 pp, cover "Fall 2025-Spring 2026 Kansas Hunting & Furharvesting Regulations Summary", PDF created 2025-08-13. **Last year's edition, carried; not the live file.** Page numbers are PDF page indexes.
- **[GIS]** KDWP ArcGIS Online org (portal "Kansas State Government GIS", org id q2CglofYX6ACNEeu), https://services1.arcgis.com/q2CglofYX6ACNEeu/arcgis/rest/services : `KDWP_GIS_Waterfowl_Zones_attributes_2026-12-06.json` (Waterfowl_Zones layer 0, all attributes), `KDWP_GIS_Wildlife_Areas_layer_2026-12-06.json` (KDWPT_Wildlife_Areas_view layer 0 metadata), `KDWP_GIS_Wildlife_Areas_playas_2026-12-06.json` (playa query), `KDWP_GIS_Sandhill_Crane_Zones_layer_2026-12-06.json` (layer metadata).
- **[NTAD]** `NTAD_Time_Zones_point_queries_2026-12-06.txt` -> point queries against https://services.arcgis.com/xOi1kZaI0eWDREZv/arcgis/rest/services/NTAD_Time_Zones/FeatureServer/0 (US DOT BTS).

---

## 1. How Kansas turns the sun into legal time

**Short answer: the regulations say only "sunrise"/"sunset", with no definition, table or reference city. The KDWP regulations summary (last seen in its 2025-26 edition) prints a Wichita sunrise/sunset table with a longitude correction of 1 minute per 15 miles east/west, Central time only. Model: local sun at the hunter's position, with the Wichita table as a known approximation; the table's status needs a ruling (section 9, ruling 2).** **DISPUTED: see 11.1**

- **VERIFIED: hour rules use bare "sunrise"/"sunset".** [KAR] 115-4-4(e): "Shooting hours for deer, antelope, and elk during each day of any deer, antelope, or elk hunting season shall be from one-half hour before sunrise to one-half hour after sunset." Same bare wording in 115-3-1(c), 115-3-2(c), 115-4-4a(d), 115-20-1(c), 115-25-19(c), 115-25-20(c), 115-25-21 (quotes in section 3).
- **VERIFIED absence: no definition of sunrise/sunset.** Searched [KAR] 115-1-1 (all definitions) and [KSA] 32-701 (chapter 32 definitions) for "sunrise", "sunset", "daylight", "official time": no hits.
- **VERIFIED (last year's edition, archive copy): the summary prints a Wichita table.** [SUM25] PDF p.8, "SUNRISE/SUNSET TABLE (CENTRAL TIME ZONE)": "Times below are calculated based on Wichita, KS. For each 15 miles west of Wichita, ADD one minute; for each 15 miles east of Wichita, SUBTRACT one minute." The table runs Sept through May and lists east/west distances (e.g. "Garden City . . . 198 miles", "Pittsburg . . . 142 miles"). It says nothing about the four Mountain-time counties. Tag: UNVERIFIED-live (only an archive copy of the 2025-26 edition was obtained; no 2026-27 edition found, section 7). **DISPUTED: see 11.1**
- **VERIFIED (same source): the summary disclaims legal force.** [SUM25] PDF p.8: "This publication is not a comprehensive explanation of all regulations currently in effect. Persons should not rely solely on the summaries in this publication".
- **Derived:** at 38 deg N one degree of longitude is about 54.6 miles, so one minute of solar time is about 13.6 miles; the table's 15-mile step under-corrects by roughly 10%, i.e. about 2 minutes at Garden City/Liberal (198 mi) and about 1 minute at Pittsburg. A longitude-only correction also ignores latitude (Kansas spans about 37.0-40.0 deg N). These are approximation errors in the aid, not legal rules. **DISPUTED: see 11.2**
- **Recommendation:** compute local sunrise/sunset at the hunter's position (`method:'local'`). If the owner wants to mirror the printed table, it is a PA-style `meridian` method with `ref` Wichita and a 15-mile band, Central only.

## 2. Time zones

- **VERIFIED: four Kansas counties are Mountain time.** [CFR49] 49 CFR 71.7(d) (Mountain-Central boundary) runs along the east lines of Sherman, Wallace, Greeley and Hamilton counties and the north lines of Logan and Wichita counties; those four counties lie west of the line. 71.7(g): "All municipalities located upon the zone boundary line described in this section are in the mountain standard time zone, except Murdo, S. Dak."
- **VERIFIED (cross-check): [NTAD]** point queries return `"zone":"Mountain"` for points in Sherman, Wallace, Greeley and Hamilton, and `"zone":"Central"` for Cheyenne, Thomas, Logan, Wichita, Kearny and Stanton (the neighbouring counties).
- **VERIFIED absence: no split county.** The 71.7(d) line follows whole county lines in Kansas; no Kansas county is described as divided.
- **DST: UNVERIFIED from law.** No Kansas DST exemption was found (not searched in statute). [SUM25] p.8 shows the state follows DST: "*Times change from daylight savings to standard Nov. 2, 2025, and back to daylight savings time on March 8, 2026." For 2026-27 (derived): DST ends Nov 1, 2026 and starts Mar 14, 2027.
- **Clock-time rules:** the only clock-time limits are 115-8-1(b) (11:59 A.M. / 12:59 P.M., nonresidents on department lands, section 4) and the playa-area "noon" closes (section 6). None names a zone. **UNVERIFIED reading:** local clock time at the site; all three playa areas are in Ford County (Central). Department lands in the four Mountain counties (e.g. Hamilton WA, [SUM25] p.41) would close at 11:59 Mountain under that reading. **DISPUTED: see 11.3**

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Deer, antelope, elk (all seasons, all methods) | SR-30 | SS+30 | VERIFIED [KAR] 115-4-4(e) (quote in section 1) |
| Wild turkey, spring and fall | SR-30 | SS | VERIFIED [KAR] 115-4-4a(d): "Shooting hours for wild turkey during each day of any turkey hunting season shall be from one-half hour before sunrise to sunset." |
| Game birds: pheasant, quail, prairie chicken (and other 32-701 game birds) | SR-30 | SS | VERIFIED [KAR] 115-3-1(c): "Hunting hours shall be from one-half hour before sunrise to sunset." |
| Rabbits, hares, squirrels | SR-30 | SS | VERIFIED [KAR] 115-3-2(c): "from ½ hour before sunrise to sunset during established hunting seasons, except that legal hours for the running and box-trapping of rabbits and hares shall be 24 hours per day" |
| Crow | SR-30 | SS | VERIFIED [KAR] 115-20-1(c): "Hunting hours shall be from ½ hour before sunrise to sunset." |
| Mourning/white-winged dove; exotic doves | SR-30 | SS | VERIFIED [KAR] 115-25-19(c): "Shooting hours shall be from one-half hour before sunrise until sunset." Exotic doves (115-25-16) carry no hours; UNVERIFIED whether 115-25-19(c) applies to them. **DISPUTED: see 11.4** |
| Snipe, rail, woodcock | SR-30 | SS | VERIFIED [KAR] 115-25-21(a)(4), (b)(4), (c)(4): "Shooting hours shall be from one-half hour before sunrise until sunset." |
| Sandhill crane | SR | SS | VERIFIED [KAR] 115-25-20(c): "Shooting hours shall be from sunrise until sunset." |
| Ducks, geese, coots, mergansers (regular seasons, teal) | SR-30 | SS | VERIFIED (federal) [CFR20] 50 CFR 20.117(f) (Central Flyway frameworks): "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." No K.A.R. sets waterfowl hours (absence below). KDWP [WTH] (archive 2026-11-03): "Shooting Hours are one-half hour before sunrise to sunset for all migratory bird seasons, except sandhill crane." (UNVERIFIED-live) **DISPUTED: see 11.5** |
| Light geese, Conservation Order (Feb 15-Apr 30, 2027) | SR-30 | SS+30 (guide) | UNVERIFIED for 2026-27. [SUM25] PDF p.29: "for light geese during the Spring Conservation Order, which are half hour before sunrise to one-half hour after sunset." [CFR21] 50 CFR 21.180 allows states to let hours run to 30 min after sunset. [KAR] 115-18-16 sets the Jan 1-Apr 30 window but no hours. Ruling 3. |
| Nonresident bobcat hunting permit | SR-30 | SS+30 | VERIFIED [KAR] 115-5-4(g)(2): "Shooting hours shall be one-half hour before sunrise to one-half hour after sunset." |
| Other furbearers (hunting) and coyote | none | none | VERIFIED absence: [KAR] 115-5-1 (furbearer/coyote methods) and 115-25-11/115-25-12 state no hours. 115-25-11(a): "All hunting, trapping, and running seasons begin at 12:01 a.m. on the opening day and close at 11:59 p.m. on the closing day." Night methods: section 4. |
| Released game birds on controlled shooting areas | SR-30 | SS | VERIFIED [KAR] 115-11-2(g): "The shooting hours for the taking of game birds released on controlled shooting areas shall be from ½ hour before sunrise to sunset." |
| Falconry | as quarry | as quarry | VERIFIED absence: no hours in [KAR] 115-14-11 (searched 115-14-11 through -15 for "sunrise"/"hours"). Federal hawking hours [CFR20] 20.109(b)(4): "One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations". |

- **VERIFIED absence: no Kansas regulation sets waterfowl seasons or hours.** A rules.ks.gov browse of agency 115 for "duck" matched only articles 9, 11, 13 and 18 (none a season/hours rule). [KSA] 32-1008(b) lets migratory birds be taken only "as authorized and permitted by federal regulations". Federal law ([CFR20] 20.125(a)) lets states be "at least as restrictive". Where the instrument that sets Kansas's 2026-27 waterfowl dates lives is an open question (section 9). **DISPUTED: see 11.6**

## 4. Date-dependent exceptions (statewide)

- **Nonresident waterfowl noon close (new for 2026-27).** VERIFIED [KAR] 115-8-1(b), version effective Sept. 25, 2026 (adopted in [REG] issue 37): "(b) Hunting on department lands and waters pursuant to paragraph (a)(1) is subject to the following: (1) Nonresidents shall not take migratory waterfowl, coot, sandhill crane, rail, or snipe after 11:59 A.M. of each day authorized to take such wildlife pursuant to federal regulations. (2) Nonresidents who were taking [those birds] shall not remain or leave any personal possession on department lands and waters after 12:59 P.M." Exemptions, (b)(3): "(A) Nonresidents who are exempt pursuant to subsection (b) of K.S.A. 32-980"; "(B) nonresidents ... taking wildlife other than [those birds]"; "(C) ... teal during the September season and light geese in accordance with light goose conservation order"; "(D) nonresidents on walk-in hunting areas or integrated walk in hunting areas"; "(E) nonresidents participating in the department's special hunts program and events."
  - [REG] issue 26 notice summary: "The regulation is being changed to require certain nonresident waterfowl hunters to cease hunting at noon each day and exit the public property by 1:00 p.m." VERIFIED.
  - "Department lands and waters", VERIFIED [KAR] 115-1-1: state parks, state lakes, recreational grounds, wildlife areas, sanctuaries, fish hatcheries, natural areas, historic sites and other lands "under the jurisdiction and control of the secretary through ownership, lease, license, cooperative agreement" etc. WIHA/iWIHA are expressly exempted by (b)(3)(D).
  - Who is exempt: [KSA] 32-980(b) nonresidents (VERIFIED file: active-duty military stationed in Kansas, Kansas-born military and their families, full-time students in Kansas, per the statute's list). Residency: [KSA] 32-701 defines a resident by 60 days' domicile. VERIFIED. **DISPUTED: see 11.7**
  - **Conflict with the KDWP web page.** [WTH] (archive 2026-11-03, UNVERIFIED-live): "Shooting Hours for Nonresidents: one-half hour before sunrise to 11:59am for all waterfowl seasons except Teal and Light Goose Conservation Order seasons. This change will go into effect on 09/25/26." The page states it statewide with no department-lands scope and no WIHA, special-hunt or 32-980 exemptions. The regulation is unambiguous that it applies only on department lands. Per the standing rule both are recorded; the stricter reading is statewide. **Recommendation: model department lands (legal text) as the rule and flag the web page; ruling 1 decides.** Note the regulation also covers crane, rail and snipe, which the web page's "waterfowl" wording omits, so the regulation is stricter on species.
- **Coyote night window (night-only-window).** VERIFIED [KAR] 115-5-1(d): "(1) Artificial light, scopes and equipment that amplify visible light, and thermal-imaging scopes and thermal-imaging equipment may be used for hunting. (2) The use of vehicles when hunting with the equipment specified in paragraph (d)(1) shall be prohibited", and the methods "shall not be authorized on department lands and waters". Window, VERIFIED [KAR] 115-25-12(b): "September 1 through March 31, excluding ... (1) The first Saturday of September and continuing for a total of 23 days ... and (2) The Wednesday following Thanksgiving and continuing for a total of 12 days". 2026-27 (derived): Sept 1-4, Sept 28-Dec 1, 2026 and Dec 14, 2026-Mar 31, 2027; matches [WTH]. 115-25-12(c): on April 1, 2028 the (b) window expires and reverts. A night-vision permit is required (fees in 115-2-1; UNVERIFIED detail). Text only, per standing ruling; daytime coyote hunting has no hours anyway.
- **Treed furbearers at night.** VERIFIED [KAR] 115-5-1(c)(4): "Any .22 or .17 caliber rimfire rifle or handgun may be used while using a handheld, battery-powered flashlight, hat lamp, handheld lantern, or laser sight to take furbearers treed with the aid of dogs." Text only.
- **Spotlighting ban.** VERIFIED [KSA] 32-1003(a)(7): unlawful to cast artificial light on wildlife while possessing a weapon (exceptions in regulation). Text only.
- **Deer, turkey, game birds:** no date-dependent hour changes found in the K.A.R. (searched each rule for a second hours clause). VERIFIED absence.

## 5. 2026-27 season dates

Formula seasons are written in the K.A.R.; dates below are derived from them and checked against [WTH] (archive 2026-11-03). Derived dates are not VERIFIED on their own.

| Season | 2026-27 dates | Basis |
|---|---|---|
| Deer: youth/disability | Sept 5-13, 2026 | derived, 115-25-9; matches [WTH] |
| Deer: archery | Sept 14-Dec 31, 2026 | derived, 115-25-9; matches [WTH] |
| Deer: muzzleloader | Sept 14-27, 2026 | derived; matches [WTH] |
| Deer: pre-rut whitetail antlerless | Oct 10-12, 2026 | derived; matches [WTH] |
| Deer: firearm | Dec 2-13, 2026 | derived; matches [WTH] |
| Deer: extended antlerless | Jan 1-10 (unit 3), Jan 1-17 (units 4-10, 16), Jan 1-24 (units 11-15, 19), 2027 | derived; matches [WTH] |
| Deer: extended archery (urban units) | Jan 25-31, 2027 | derived; matches [WTH] |
| Deer: military subunits | per 115-25-9a (effective 2026-09-25) | VERIFIED rule exists; dates not tabulated here |
| Antelope | archery Sept 19-27; muzzleloader Sept 28-Oct 5; firearm Oct 2-5, 2026 | derived, 115-25-7; matches [WTH] |
| Elk (outside Fort Riley) | archery Sept 14-Dec 31; muzzleloader Sept 1-30; firearm Aug 1-31, Dec 2-13, 2026, Jan 1-Mar 15, 2027 | derived, 115-25-8; matches [WTH] |
| Fall turkey (residents; no unit 4 permits) | Oct 31-Dec 1, 2026 and Dec 14, 2026-Jan 31, 2027 | VERIFIED rule [KAR] 115-25-5(a): "October 31 through January 31 of the following year, excluding" the same 23-day and 12-day blocks as 115-25-12; dates derived |
| Spring turkey 2027 | special Apr 1-13; archery Apr 5-13; regular Apr 14-May 31, 2027 | derived, 115-25-6 |
| Pheasant, quail | youth Nov 7-8; regular Nov 14, 2026-Jan 31, 2027 | derived, 115-25-1/1a; matches [WTH] **DISPUTED: see 11.8** |
| Prairie chicken | east unit Sept 15, 2026-Jan 31, 2027; southwest unit closed | derived, 115-25-1b; matches [WTH] **DISPUTED: see 11.8** |
| Dove (mourning/white-winged) | Sept 1-Nov 29, 2026 | [WTH] UNVERIFIED-live |
| Exotic doves | all year | 115-25-16 **DISPUTED: see 11.4** |
| Rail / snipe / woodcock | Sept 1-Nov 9 / Sept 1-Dec 16 / Oct 17-Dec 1, 2026 | [WTH] UNVERIFIED-live **DISPUTED: see 11.10** |
| Sandhill crane | central zone Nov 11, 2026-Jan 7, 2027; west zone Oct 17-Dec 13, 2026 | derived, VERIFIED rule [KAR] 115-25-20(a): central "the Wednesday after the first Saturday in November ... for 58 days"; west "the third Saturday in October ... for 58 days" |
| Teal | High Plains Sept 19-27; Low Plains Sept 12-20, 2026 | [WTH] UNVERIFIED-live |
| Ducks, High Plains zone | Oct 10, 2026-Jan 3, 2027 and Jan 22-31, 2027; youth/veteran Oct 3-4 | VERIFIED [GIS] Waterfowl_Zones `season_dates`: "High Plains Unit: October 10, 2026-January 3, 2027 and January 22-31, 2027 Youth, Veteran & Active Military: October 3-4, 2026"; same in [WTH] |
| Ducks, Low Plains Early | Oct 10-Dec 6 and Dec 19, 2026-Jan 3, 2027; youth/veteran Sept 26-27 | VERIFIED [GIS]: " October 10-December 6, 2026 and December 19, 2026-January 3, 2027" (youth days from [WTH] only) |
| Ducks, Low Plains Late | Oct 31, 2026-Jan 3, 2027 and Jan 23-31, 2027; youth/veteran Oct 17-18 | VERIFIED [GIS]: "October 31, 2026-January 3, 2027 and January 23-31, 2027 Youth, Veteran & Active Military: October 17-18, 2026" |
| Ducks, Southeast | Nov 7, 2026-Jan 3, 2027 and Jan 16-31, 2027; youth/veteran Oct 24-25 | VERIFIED [GIS]: "November 7, 2026-January 3, 2027 and January 16-31, 2027 Youth, Veteran & Active Military: October 24-25, 2026" |
| Canada and light geese | Oct 31-Nov 1 and Nov 4, 2026-Feb 14, 2027 | [WTH] UNVERIFIED-live |
| White-fronted geese | Oct 31, 2026-Jan 3, 2027 and Jan 23-Feb 14, 2027 | [WTH] UNVERIFIED-live |
| Light goose conservation order | Feb 15-Apr 30, 2027 | [WTH] UNVERIFIED-live; window ceiling VERIFIED [KAR] 115-18-16(c) "January 1 through April 30" |
| Extended falconry (ducks), Low Plains | Feb 24-Mar 10, 2027 | [WTH] UNVERIFIED-live |
| Crow | Nov 10, 2026-Mar 10, 2027 | derived, 115-25-4; matches [WTH] **DISPUTED: see 11.9** |
| Squirrel / rabbits | June 1, 2026-Feb 28, 2027 / all year | 115-25-2, 115-25-3 **DISPUTED: see 11.9** |
| Furbearers (hunt/trap) | Nov 18, 2026-Feb 28, 2027 | derived, VERIFIED rule [KAR] 115-25-11(b): "the first Wednesday after the second Saturday in November through the last day of February" |
| Coyote | not limited to a season by 115-25-12(a) ("shall be permitted during all firearms deer seasons"); year-round per [WTH] | [WTH] UNVERIFIED-live for year-round |

- **Waterfowl zone polygons:** VERIFIED [GIS] `Waterfowl_Zones` layer 0 (fields `Duck_Zones`, `season_dates`; four features: High Plains, Low Plains Early, Low Plains Late, Southeast; last edit 2026-09-09). The zone boundary legal descriptions themselves were not read (they are in the federal frameworks/state selections, not in the K.A.R.).
- **Crane zones:** boundaries VERIFIED in text in [KAR] 115-25-20(b) (highway-defined). [GIS] `Sandhill_Crane_Zones` layer exists but was last edited 2020-08-05 (epoch 1596640379187); check it against the K.A.R. text before use.

## 6. Land with its own hours or closures

**Drawn land in Kansas = KDWP department lands for the nonresident noon close (section 4), three Ford County playa wildlife areas with a seasonal noon close, and the national wildlife refuges.**

### KDWP department lands (nonresident noon close)

- Rule: section 4, [KAR] 115-8-1(b). Applies to nonresidents (not 32-980-exempt) taking ducks, geese, coots, cranes, rails or snipe, except September teal and the light goose conservation order; shooting stops 11:59 A.M., gear off by 12:59 P.M. WIHA/iWIHA excluded.
- Boundary layer, VERIFIED [GIS]: `https://services1.arcgis.com/q2CglofYX6ACNEeu/arcgis/rest/services/KDWPT_Wildlife_Areas_view/FeatureServer/0` ("KDWP_Wildlife_Areas_export", polygons, 274 features, last edit 2026-09-09). Fields: `NAME`, `OTHER_NAME`, `MANAGER`, `Label_Name`, `Hunt_Acc` (211 "Yes", 6 "No"), `Access_Res` (e.g. "Refuge Area Closed to All Activities Year Round"), `Hyperlink`, `e_checkin`. Feature names include wildlife areas and state fishing lakes (e.g. "Cheyenne Bottoms Wildlife Area", "Mcpherson State Fishing Area"). **Gap (UNVERIFIED):** it is not established that this layer covers all "department lands and waters" (state parks, natural areas, cooperative-agreement lands). A broader layer, "Kansas Public Land" (layer 4 of `KDWP_Spatial_Directory_WFL1`, 543 features, fields `OWNER`, `MANAGER`, `STATUS`, coded), also exists; its owner codes were not decoded. Ruling 5.
- WIHA/iWIHA layers exist in the same org (e.g. `WIHA_Check_2026`, `2025_2026_WIHA_REVIEW`), not queried; WIHA is excluded from the rule, so the engine only needs department lands.

### Ford County playas: seasonal noon close (last year's guide)

- [SUM25] PDF pp.41-42 (2025-26 edition, archive copy), Herron Playa WA, Stein Playa WA and Wild Turkey Playa WA each: "Closed to all activity Feb.1-Aug. 31. Open to hunting one-half hour before sunrise to noon Sept.1-Nov. 22. Open to hunting all day Nov. 23-Jan.31." UNVERIFIED-live and UNVERIFIED for 2026-27 (dates may shift; no 2026-27 guide found). **DISPUTED: see 11.1**
- Legal hook, VERIFIED [KAR] 115-8-1(a): activities are "Subject to provisions and restrictions as established by posted notice or as specified in the document adopted by reference in subsection (f)" (the "KDWPT public lands division special use restrictions," dated April 29, 2021). That document was not obtained (needs hand download), so whether the playa noon close is in it is UNVERIFIED.
- Boundaries, VERIFIED [GIS] wildlife-areas layer: "Stein Playa Wildlife Area", "Herron Playa Wildlife Area", "Wild Turkey Playa Wildlife Area", all `Hunt_Acc` "Yes"; centroids fall in Ford County (county layer 7 of `KDWP_Spatial_Directory_WFL1`; derived lon/lat about -99.81/37.85, -99.77/37.79, -100.17/37.72).
- Other area rules in the "HUNTING ON PUBLIC LAND" pages of [SUM25] (PDF pp.38-44) are closures and equipment limits (refuges closed, e.g. "Refuge closed to all activities Sept. 1-April 1" at Cheney WA; "Closed to vehicles sunset to sunrise"), not changed hunting hours. I searched [SUM25] text for "noon", "a.m.", "p.m.", "sunrise", "sunset" from PDF p.38 to the end: only the three playas change hours. Refuge closures are whole-area closures (`closed`), drawable only if the refuge polygons in the wildlife-areas layer (`Access_Res` "Refuge Area Closed to All Activities Year Round", 2 features) or `State_Wildlife_Refuges` (last edit 2020) are trusted.

### National wildlife refuges ([CFR32] 50 CFR 32.35)

- **Flint Hills NWR** (a)(2)(ii), **Kirwin NWR** (b)(2)(iii), **Marais des Cygnes NWR** (c)(2)(ii): VERIFIED "Shooting hours for upland game species are 1/2 hour before legal sunrise until legal sunset." Upland game there includes "State-defined furbearers" (and coyote at Flint Hills and Marais des Cygnes), so on these refuges furbearer/coyote hunting gets SR-30 to SS, unlike the state's no-hours rule.
- **Flint Hills** (a)(1)(v): VERIFIED "We close the Neosho River and refuge lands north of the Neosho River to all hunting from November 1 through March 1." Sub-area closure; no official sub-area polygon found.
- **Quivira NWR** (d)(1)(i)-(ii): VERIFIED "We open refuge hunting areas from September 1 through February 28." and "The refuge is open from 1 1/2 hours before legal sunrise to 1 1/2 hours after legal sunset." This is site access, not shooting hours; state/federal shooting hours still govern. Text only.
- Boundary layer: USFWS `FWSInterest_Simplified_Authoritative` FeatureServer/0 (used for other states; not re-queried for Kansas this session).
- Federal military lands (Fort Riley, Smoky Hill ANG Range, etc.) have their own seasons via 115-25-9a; access hours not researched.
- **Tribal land:** Kansas has four reservations (Prairie Band Potawatomi, Kickapoo, Iowa, Sac and Fox). Not researched this session.

## 7. Validity and publication timing

- **Regulation year:** Kansas K.A.R. are permanent with formula dates; there is no annual reg-year cutover. Engine `regs` can mirror other states: Aug 1, 2026-Jul 31, 2027. The Sept 25, 2026 effective date of 115-8-1, 115-25-5 and 115-25-9a is VERIFIED ([KAR] metadata `effectiveStartDate` 2026-09-25; [REG] issue 37 adoption).
- **Deer permits:** VERIFIED [KAR] 115-25-9(e): "No deer permit shall be valid after January 31 following the date of issuance."
- **Pending changes:** [REG] issue 38 (hearing Nov 19, 2026 on 115-2-1, fees) and issue 42 (115-25-14, fishing) do not touch hours. VERIFIED. No other 2026 KDWP Register item touches hours (issues 4, 6, 15, 17, 26, 27, 30, 37, 38, 42 checked).
- **2026-27 regulations summary: not found.** issuu.com/kdwpt lists only "2025-2026_kansas_hunting_regulations"; the 2026-27 slug returns 404. [RS] (archive 2026-09-09) still links "Kansas Hunting & Furharvesting Regulations Summary 2025-2026 (English)". Whether KDWP published a 2026-27 edition after September is unknown (site blocked). **DISPUTED: see 11.1**
- **Watch items:** the coyote night window reverts on April 1, 2028 (115-25-12(c)); the light goose conservation order window is federal and annual.

## 8. Official source list (pollable)

| Source | URL | Poll for |
|---|---|---|
| K.A.R. 115-8-1 (rules.ks.gov) | https://rules.ks.gov/browse/collections/0ae1e448-f5a1-4e09-9d6d-a488ac7c284a/policies/bf8a0885-5547-4673-95d3-bff9940a2e21 | nonresident close changes; new `policyVersions` entry |
| rules.ks.gov API (any KAR) | https://rules.ks.gov/api/policy-library-public/collections/0ae1e448-f5a1-4e09-9d6d-a488ac7c284a/policies/<uuid> | `effectiveStartDate` of active version |
| Kansas Register vol. 45 | https://rules.ks.gov/api/policy-library-public/collections/29b1a920-facc-44b1-89b2-a5ef675bf1bc/sections/ad3cb9d3-dbdd-4279-9b7f-e7043546298b | new KDWP notices/adoptions |
| KDWP Waterfowl_Zones | https://services1.arcgis.com/q2CglofYX6ACNEeu/arcgis/rest/services/Waterfowl_Zones/FeatureServer/0 | `season_dates`, `editingInfo.lastEditDate` |
| KDWP wildlife areas | https://services1.arcgis.com/q2CglofYX6ACNEeu/arcgis/rest/services/KDWPT_Wildlife_Areas_view/FeatureServer/0 | boundaries, last edit |
| KDWP seasons page (blocked) | https://www.ksoutdoors.gov/.../when-to-hunt (hand check) | waterfowl dates, nonresident wording |
| KDWP regulations page (blocked) | https://www.ksoutdoors.gov/.../regulations-statutes (hand check) | 2026-27 summary link |
| eCFR 50 CFR 32.35 | https://www.ecfr.gov/current/title-50/part-32/section-32.35 | refuge rules |
| eCFR 50 CFR 20 / 21.180 | https://www.ecfr.gov/current/title-50/part-20 | frameworks, LGCO |
| eCFR 49 CFR 71.7 | https://www.ecfr.gov/current/title-49/part-71/section-71.7 | Mountain/Central line |

## 9. Open questions / not verified

**Rulings needed (most important first):**

1. **Nonresident noon close scope.** Legal text (115-8-1(b)): department lands only, with exemptions. KDWP web page: statewide, all waterfowl except teal/LGCO. Stricter = statewide. Recommendation: department lands, with a note that the web page says statewide.
2. **Sun model.** Local sun vs the summary's Wichita table (+1 min per 15 miles west). The table is an aid, last seen in the 2025-26 edition, Central only. Recommendation: local sun.
3. **Light goose conservation order hours.** Guide (2025-26): SS+30; federal law permits it; no K.A.R. text. Stricter = sunset. Accept the guide's SS+30?
4. **Residency as a hunter choice.** The noon close needs a resident/nonresident setting (32-980-exempt nonresidents count as resident for this rule). Default to nonresident (stricter) or resident?
5. **Which polygon is "department lands".** Wildlife-areas layer (274 features) vs the broader "Kansas Public Land" layer with undecoded owner codes; state parks may be missing from the former.
6. **Ford County playa noon close** rests on last year's guide only; carry it as a drawn rule or hold until a 2026-27 source is seen?
7. **Clock zone for 11:59 A.M.** Assume local clock time (Mountain in the four western counties).
8. **NWR furbearer/coyote hours** (SR-30 to SS on three refuges) are stricter than the state's none; model as site rules?
9. **Waterfowl dates for 2026-27** rest on the KDWP GIS layer and the archived page; no legal instrument located.

**Needs hand download (live KDWP site blocks automated fetches with 403):**

- https://www.ksoutdoors.gov/ (when-to-hunt seasons page; regulations-statutes page; hunting-regulations page)
- https://www.ksoutdoors.gov/home/showpublisheddocument/2134/639041398176270000 (2025-26 summary; any 2026-27 edition)
- https://www.ksoutdoors.gov/home/showpublisheddocument/2136/639041399131800000 and /1234/638963041879870000 ("Kansas Public Lands Special Use Restrictions", adopted by reference in 115-8-1(f))

**Not done / not verified:**

- The special use restrictions document (115-8-1(f)) was not read (archive offline at both tries).
- Whether a 2026-27 summary exists, and whether it still prints the Wichita table.
- Kansas LGCO hours for 2026-27; dove, rail, snipe, woodcock, goose and teal dates (archive page only).
- The legal source of Kansas waterfowl season selections (Secretary's order? federal frameworks only?).
- Tribal lands, military installations' access hours, state parks' gate hours.
- DST from statute; exotic-dove hours; 115-2-1 night-vision permit details.

## 10. Engine fit

Fits existing shapes:

- `method:'local'` (bare sunrise/sunset). Optional PA-style `meridian` with `ref` Wichita, 15-mile band, if ruling 2 picks the table.
- `tz:'CT'`, `tzCounties:{MT:['Sherman','Wallace','Greeley','Hamilton']}`, no `tzSplit`.
- Rules: deer/antelope/elk `SR(30)`-`SS(30)`; turkey, game birds, small game, crow, dove, snipe/rail/woodcock, waterfowl `SR(30)`-`SS(0)`; crane `SR(0)`-`SS(0)`; nonresident bobcat `SR(30)`-`SS(30)`; furbearers/coyote `none:true`; LGCO `SR(30)`-`SS(30)` with `season` Feb 15-Apr 30, 2027 (pending ruling 3).
- `season` windows: fall turkey two windows; duck zones per [GIS].
- `siteRules`: department lands (`close CLOCK(11,59)` for the bird list, with exemption text); Ford County playas (`windows` Sept 1-Nov 22 close `CLOCK(12,0)`, closed Feb 1-Aug 31); Flint Hills/Kirwin/Marais des Cygnes NWR furbearer hours; Neosho River closure as text.
- `choices`: residency (nonresident first, stricter) with `adjust when:'nonresident'`.

Labels: `night-only-window` (coyote night-vision window, text only), `zone-scoped-override` (duck zones, crane zones). `civil-twilight`, `no-dst`, `weekday-site-closure`, `site-tz-override` and `tribal-land` do not apply (tribal land not researched). **DISPUTED: see 11.11**

New shape: **`residency-scoped-site-rule`**: a site rule that applies only when the hunter's residency choice is nonresident, with its own species list and exemptions (WIHA, teal, LGCO, special hunts, 32-980). Nothing in KY/PA/MO combines a `choice` with a drawn site rule.

## 11. Verification pass (independent, 2026-12-06)

**Tally.** 84 claims checked: every VERIFIED claim in sections 1-4, every hours/clock claim and all VERIFIED claims in sections 5-6, the derived dates in section 5, the section 7 VERIFIED claims, and the source-list labels. 64 confirmed; 20 claim lines disputed under 11 numbered disputes below (each marked inline).

**What was opened and how.** Every source was re-fetched with curl (rate-limited) into a scratch folder and read as text (pdftotext for PDFs); nothing in `~/working/shooting-hours-sources/KS/` was changed or added.

- **[KAR]** rules.ks.gov public API: the agency-115 section tree was walked and the active version of every rule in articles 1, 2, 3, 4, 5, 8, 9, 11, 13, 14, 16, 18, 20 and 25 was downloaded (147 rules; document URL `https://rules.ks.gov/policy-library-documents/text/html/<contentHashSha256>`). All 30 saved `KAR_*.html` files are byte-identical (SHA-256) to the live active versions. Version history confirms 115-8-1, 115-25-5 and 115-25-9a active from 2026-09-25 (prior versions end 2026-09-24).
- **[KSA]** ksrevisor.gov 032_007_0001, 032_009_0080, 032_010_0003, 032_010_0008: byte-identical to the saved copies.
- **[CFR49]/[CFR20]/[CFR21]/[CFR32]** eCFR versioner API at 2026-12-03 (latest date eCFR offers; titles 49 and 50 "up to date as of 2026-12-03"): all four byte-identical to the saved 2026-12-01 files. 49 CFR 71.7(d) and (g) read directly.
- **[REG]** Kansas Register vol. 45 via the rules.ks.gov API: the five saved items re-read; issues 39-49 (through Dec 3, 2026) walked item by item with their `department` field: the only KDWP item is issue 42's 115-25-14 hearing notice. No new KDWP adoption or notice.
- **[GIS]** Waterfowl_Zones queried live: four `season_dates` strings identical to the saved file; last edit 2026-09-09. KDWPT_Wildlife_Areas_view: 274 features, last edit 2026-09-09, `Hunt_Acc` 211 "Yes"/6 "No", two Cherokee Lowlands refuge features, three playa names; playa centroids re-computed (returnCentroid) and confirmed in Ford County with Census TIGERweb. Sandhill_Crane_Zones last edit 2020-08-05; "Kansas Public Land" layer 543 features; State_Wildlife_Refuges last edit 2020-11-05.
- **[NTAD]** ten point queries re-run live: Sherman, Wallace, Greeley, Hamilton "Mountain"; Logan, Wichita, Kearny, Stanton, Cheyenne, Thomas "Central"; each point confirmed inside the named county with TIGERweb.
- **KDWP site** (ksoutdoors.gov): `https://www.ksoutdoors.gov/` answers 403 to curl; not circumvented. Internet Archive CDX was used instead: the newest when-to-hunt capture is 2026-11-03 (the saved [WTH]); no regulations-statutes capture after 2026-09-09; no hunting-regulations capture after 2026-07-13. A CDX prefix listing of `www.ksoutdoors.gov/home/showpublisheddocument/` found two documents the sheet did not have, both fetched from the Archive (`id_` raw copies):
  - **[SUM26]** `showpublisheddocument/2504/639228126078700000`, Archive capture 2026-10-04 (`https://web.archive.org/web/20261004144223/https://www.ksoutdoors.gov/home/showpublisheddocument/2504/639228126078700000`): 72 pp, cover "KANSAS HUNTING & FURHARVESTING REGULATIONS SUMMARY Fall 2026-Spring 2027", PDF created 2026-08-07, modified 2026-08-19. Page numbers below are PDF page indexes.
  - **[SUR]** `showpublisheddocument/1234/638963041879870000`, Archive capture 2026-06-07 (doc 2136/639041399131800000 has the same Archive digest): 13 pp, headed "KDWPT Public Lands Division Special Use Restrictions April 29, 2021", i.e. the document 115-8-1(f) adopts by reference.
- **[SUM25]** saved PDF re-read page by page (pp. 7, 8, 11, 29, 30, 35, 38-44).

**Disputed claims.**

1. **"No 2026-27 summary found" / table "last seen in the 2025-26 edition"** (sections 1, 6, 7). A 2026-27 edition exists ([SUM26], see above; Archive copy only). It still prints the Wichita table, Central only: [SUM26] p.6, "SUNRISE/SUNSET TABLE (CENTRAL TIME ZONE) ... Times below are calculated based on Wichita, KS. For each 15 miles west of Wichita, ADD one minute ... *Times change from daylight savings to standard Nov. 1, 2026, and back to daylight savings time on March 14, 2027." Same distance list (Garden City, Liberal, Oakley 198 miles; Pittsburg 142). The playa text is unchanged for 2026-27 ([SUM26] pp.12-13, Herron, Stein, Wild Turkey Playa: "Closed to all activity Feb.1-Aug. 31. Open to hunting one-half hour before sunrise to noon Sept.1-Nov. 22. Open to hunting all day Nov. 23-Jan.31."). The LGCO line is unchanged ([SUM26] p.44: "for light geese during the Spring Conservation Order, which are half hour before sunrise to one-half hour after sunset"). [SUM26] does not mention the nonresident noon close (it was printed before the Sept. 25, 2026 amendment).
2. **Derived: the 15-mile step under-corrects "about 2 minutes at Garden City/Liberal (198 mi)"** (section 1). Recomputed: 69.17 mi x cos 38 deg = 54.5 mi per degree, 13.6 mi per solar minute; 198/13.6 = 14.5 min vs the table's 198/15 = 13.2 min, a shortfall of about 1.3 min (about 1.0 min using the cities' actual longitudes, Wichita -97.34 vs Garden City -100.87 / Liberal -100.92). "About 2 minutes" overstates; the sheet's own "roughly 10%" gives 1.3. Pittsburg "about 1 minute" is right (0.95).
3. **"The only clock-time limits are 115-8-1(b) ... and the playa-area 'noon' closes"** (section 2). Also clock-timed: [KAR] 115-25-11(a) "All hunting, trapping, and running seasons begin at 12:01 a.m. on the opening day and close at 11:59 p.m. on the closing day" (quoted by the sheet itself in section 3); and the document adopted by 115-8-1(f), [SUR] p.1 I: "Neosho WA - no access into the wetland before 5:00AM and must exit wetland by one hour after sunset" ([SUM26] p.15: "No Entry into the marsh before 5:00 a.m."), "Pratt Backwater Channel-open 6 a.m. through 10 p.m.", "Pillsbury Crossing WA-open 6 a.m. through 10 p.m." (both also listed in [SUR] VII "Closed to All Hunting").
4. **Exotic doves cited to 115-25-16, "carry no hours"** (sources list, section 3 dove row, section 5). [KAR] 115-25-16 is "Crows; open season, bag limit, and possession limit" ("(a) The open season for the hunting and taking of crows shall be November 10 through March 10."). Exotic doves are in 115-25-19 itself: "(a) ... The open season for the taking of exotic doves shall be year-round"; "(h) ... 'exotic dove' shall mean a Eurasian collared dove or ringed turtledove"; and 115-25-19 (titled "Doves; ... shooting hours ...") states "(c) Shooting hours shall be from one-half hour before sunrise until sunset" without limiting it to migratory doves. So exotic doves have hours (SR-30 to SS) on the regulation's face; the open question is gone.
5. **Waterfowl row: "VERIFIED (federal) 50 CFR 20.117(f) (Central Flyway frameworks)" for ducks, geese, coots, mergansers.** 20.117 is "Duck season regulatory alternatives" covering all four flyways and Alaska; (f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily" sits in that duck section and is not Central-Flyway-specific. No section of current 50 CFR part 20 states shooting hours for geese or coots: part 20 subpart K was rewritten (20.23 now cites "[91 FR 55810, Aug. 31, 2026]") so that hours are part of "authorization conditions" (20.107: "Authorization conditions specify the bracket dates, season lengths, shooting hours ...") published in the Migratory Game Bird Hunting Memorandum (20.121). The duck part of the row is supported; geese and coots rest on [WTH] and [SUM26] p.44, not on the cited CFR text.
6. **"VERIFIED absence: no Kansas regulation sets waterfowl seasons or hours"** (section 3; also "No K.A.R. sets waterfowl hours" in the waterfowl row). [KAR] 115-8-1(b)(1) does set a waterfowl closing hour: "Nonresidents shall not take migratory waterfowl, coot, sandhill crane, rail, or snipe after 11:59 A.M." on department lands. The absence holds only for general statewide waterfowl hours and seasons. (The "duck" browse result itself re-checks: "duck" appears only in 115-9-8, 115-11-2, 115-13-1/2/3 and 115-18-8.)
7. **32-980(b) exempt list "Kansas-born military and their families"** (section 4). [KSA] 32-980(b)(2): "A person who is on active duty ... and who was a resident of this state immediately prior to entry into the armed forces, and any member of the immediate family of such person who is domiciled with such person". The test is residency before entry, not birth, and family must be domiciled with the member. (b)(1) active duty "while stationed within this state" and (b)(3) "registered full time student in residence" are stated correctly.
8. **Pheasant / prairie chicken citations swapped** (sources list; section 5 rows). [KAR] 115-25-1 is "Prairie chickens; open seasons ..."; 115-25-1a is "Quail ..."; 115-25-1b is "Pheasants ...". The pheasant row should cite 115-25-1b/1a, the prairie chicken row 115-25-1. Dates are right (first Saturday of Nov 2026 = Nov 7; second = Nov 14; prairie chicken east unit "September 15 through January 31").
9. **Rabbit / hare / squirrel / crow citations wrong** (sources list; section 5 rows). [KAR] 115-25-2 is "Rabbits" (Jan 1-Dec 31), 115-25-3 is "Hares" (Jan 1-Dec 31), 115-25-4 is "Squirrel" ("June 1 through the last day of February"), and the crow season is 115-25-16 (Nov 10-Mar 10), not 115-25-4. Dates in both rows are right.
10. **Woodcock "Oct 17-Dec 1, 2026"** (section 5, from [WTH]). [KAR] 115-25-21(c)(2): "The open season for the taking of woodcock shall begin on the Saturday nearest October 14 and shall continue for 45 days." Oct 14, 2026 is a Wednesday, nearest Saturday Oct 17; 45 days including opening day ends **Nov 30, 2026**. Oct 17-Dec 1 is 46 days. [WTH]'s own 2027 (Oct 16-Nov 29) and 2028 (Oct 14-Nov 27) rows are 45 days, so the 2026 row looks like a web-page error. Model Oct 17-Nov 30 from the rule; flag the page.
11. **"`weekday-site-closure` ... do[es] not apply"** (section 10; rests on section 6's search of [SUM25] for hour words only). The document adopted by 115-8-1(f), [SUR] XIII "Seasonal Closures": "c.) Open to Hunting Thursday, Saturday and Sunday 9/10 through 3/31 - Brown SFL"; "d.) Open to Hunting Tuesday, Thursday and Saturday - Berentz/Dick WA"; "e.) Open to Upland Bird Hunting Tuesday, Thursday and Sunday - Burr Oak WA, Elwood WA". [SUR] II: "Hillsdale WA-Big Bull wetland area, youth/mentor area- all activities, weekends and holidays only"; "Neosho WA- Pool 8, mentor waterfowl hunters on weekends and holidays, all other days open to general public". The same rules are printed in [SUM25] p.40 (Brown SFL "Hunting allowed Thursday, Saturday, and Sunday Sept.10-March 31"; Elwood WA "Upland bird hunting Tuesday, Thursday, and Sundays only") and p.43 (Neosho Pool 8), and again in [SUM26] (pp.9, 10, 15). Weekday-limited site rules do apply in Kansas.

**Could not re-open (not disputes).**

- All [WTH], [RS], [HR], [SUM25] claims: the live KDWP site returns 403 to automated requests; only Archive copies were read, and the Archive has no capture of the regulations pages after 2026-09-09 (RS) / 2026-07-13 (HR), so whether the live pages now link [SUM26] is unknown. [WTH] quotes were re-checked against the saved 2026-11-03 copy (the newest capture): nonresident line, migratory hours line, teal, dove, rail, snipe, goose, LGCO, falconry and coyote dates all match the sheet except woodcock (11.10).
- [SUM26] and [SUR] are Archive copies of KDWP files (captures 2026-10-04 and 2026-06-07); the live files could not be fetched. They are cited here, not saved to the sources folder.
- The issuu.com listing claim (section 7) was not re-opened (not an agency domain).
- Kansas Register issues 1-38 other than the five saved items were not re-walked; issues 39-49 were.
- The USFWS `FWSInterest_Simplified_Authoritative` layer (section 6) was not queried; the sheet does not claim it verified.

**Resolved by this pass (were open in the sheet).** The 115-8-1(f) document ([SUR]) was obtained: it does **not** contain the Ford County playa noon close (the playas appear only in its non-toxic-shot list, "Playa Lakes (Heron, Stein, Wild Turkey)"), so the noon close rests on the summaries ([SUM25], [SUM26]) and any posted notice, not on the adopted document. 115-14-12 through 115-14-15 (falconry) contain no hour terms (confirmed from the live texts).

**Omissions (hours rules found in official sources, not in the sheet).** Search of the 147 live KDWP rules for sunrise, sunset, shooting/legal/hunting hours, daylight, a.m., p.m., noon, Sunday, midnight, one-half hour, 11:59, 12:01; of [SUR]; of [SUM25] and [SUM26] page by page; and of 50 CFR parts 20 and 21 for sunrise/sunset/hours.

- [SUR] I (adopted by 115-8-1(f)): Neosho WA wetland "no access ... before 5:00AM and must exit wetland by one hour after sunset" (an SS+60 site exit and a 5:00 a.m. entry floor); Benedictine WA "use of parking lot ½ hour after sunset to ½ hour before sunrise restricted to individuals authorized by permit"; Greeley WA (Greeley County, Mountain time) "Closed to all activities February 1 through August 31"; Grand Osage WA "Access by Special Permit Only".
- [SUR] II, XIII: weekday and weekend-only hunting (see 11.11), plus "Glen Elder WA- Granite Creek area, youth/mentor area-all species, October 1-January 31" and the other youth/mentor areas; [SUR] XII seasonal refuge closures by date (e.g. "Refuge Area Closed to All Activities 9/1 to 1/31", "10/1 through 1/15", "11/1 to 1/31") with named areas; [SUR] VI(a) "Cheyenne Bottoms WA – Pool 4A after 1:00PM only" (motorized-boat rule).
- [KAR] 115-4-4(i)(2): when tracking a wounded big game animal with a leashed dog, "An individual tracking big game animals outside of legal shooting hours shall not carry any equipment capable of harvesting the big game animal."
- Furbearer season clock: [KAR] 115-25-11(a) says 12:01 a.m. / 11:59 p.m.; [WTH] says "begin at 12:00 a.m. on opening day and close at midnight of closing day"; [SUM26] p.52 says "begin at 12:01 a.m. on opening day and close at midnight of closing day". Conflict not recorded. [SUM26] p.52 also: "Legal hours for running furbearers are 24 hours daily" (no K.A.R. text found for this).
- 50 CFR 21.183 (resident Canada goose managed take): Kansas is a listed eligible state; "allows shooting hours for resident Canada geese to extend to one-half hour after sunset". No Kansas adoption found; not mentioned in the sheet.
- 50 CFR 21.180(f)(4): conservation-order "Control measures ... may be used only between the hours of one-half hour before sunrise to one-half hour after sunset", and the order runs only when the Director publishes a notice (population trigger 1,600,000). The sheet cites 21.180 for SS+30 but not the notice condition.
- Federal source for non-duck migratory hours (geese, coot, dove, crane, woodcock, snipe, rail) is now the Migratory Game Bird Hunting Memorandum (11.5); not obtained.
- Season dates (not hours): unit 12 extended pre-rut whitetail antlerless, [KAR] 115-25-9(a)(2)(C) "Tuesday immediately following Columbus Day ... six days" = Oct 13-18, 2026; missing from section 5.
- [GIS] wildlife-areas layer: Grand Osage WA `Hunt_Acc` "gate opens 5:30 am" (attribute only, not legal text).
- Non-hunting clock rules found and judged out of scope: 115-8-13 unconventional vehicles "only from sunrise to sunset"; 115-8-19 quiet hours 11:00 p.m.-6:00 a.m.; 115-2-2/115-2-3 permits expire 2:00 p.m.

**Recomputed derived arithmetic (all match unless listed above).** 2026 calendar: Sept 1 Tue, first Saturday Sept 5, Thanksgiving Nov 26, Columbus Day Oct 12, Nov 1 Sun, Jan 3 2027 Sun, Jan 4 2027 Mon, Apr 1 2027 Thu. Deer youth Sept 5-13, archery Sept 14-Dec 31, muzzleloader Sept 14-27, pre-rut Oct 10-12, firearm Dec 2-13, extended Jan 1-10/17/24, urban archery Jan 25-31; antelope Sept 19-27 / Sept 28-Oct 5 / Oct 2-5; elk archery Sept 14-Dec 31, firearm Dec 2-13; fall turkey Oct 31-Dec 1 and Dec 14-Jan 31; spring turkey Apr 1-13 / Apr 5-13 / Apr 14-May 31, 2027; pheasant/quail youth Nov 7-8, regular Nov 14-Jan 31; dove Sept 1-Nov 29 (90 days; the rule itself, not only [WTH], supports it); crane central Nov 11-Jan 7, west Oct 17-Dec 13; furbearer Nov 18-Feb 28; coyote night window Sept 1-4, Sept 28-Dec 1, Dec 14-Mar 31; DST ends Nov 1, 2026, starts Mar 14, 2027. Woodcock: see 11.10. Solar-minute arithmetic: see 11.2.

**Edition check per main source.**

| Source | Saved file | Live / newest check | In force? |
|---|---|---|---|
| [KAR] 30 rules | saved 2026-12-06 | live API 2026-12-06, SHA-256 identical; active versions | Yes |
| [KSA] 4 sections | saved | ksrevisor.gov live, identical | Yes |
| [CFR49]/[CFR20]/[CFR21]/[CFR32] | eCFR 2026-12-01 | eCFR 2026-12-03 (latest), identical | Yes |
| [REG] vol. 45 | 5 items | live API; no new KDWP item through issue 49 (Dec 3, 2026) | Yes (pending 115-2-1 fees and 115-25-14 fishing, neither hours) |
| [GIS] Waterfowl_Zones, Wildlife_Areas | 2026-12-06 | live, identical attributes; last edit 2026-09-09 | Current layer (not a legal instrument) |
| [WTH] | Archive 2026-11-03 | live blocked (403); newest Archive capture is the saved one | Unknown live |
| [RS], [HR] | Archive 2026-09-09, 2026-07-13 | live blocked; no newer captures | Unknown live; RS still linked 2025-26 summary on 2026-09-09 |
| [SUM25] 2025-26 summary | Archive 2026-05-16 | **superseded** by [SUM26] Fall 2026-Spring 2027 (Archive 2026-10-04) | No |
| [SUR] 115-8-1(f) document | not in sources | Archive 2026-06-07, dated April 29, 2021 = the date 115-8-1(f) adopts | Yes by reference (live copy not reachable) |

## 12. Live check from official files (2026-12-07)

**Result.** Official copies of the 2026-27 summary and of the 115-8-1(f) document were downloaded by hand on 2026-12-07 and read as text. The summary is the same edition the verification pass read from the Archive ([SUM26]). Every hours rule the sheet took from [SUM25] holds in it, but it does not mention the nonresident noon close at all, and it has three date or quote problems (items 2, 3 and 5 below). The public-lands document is the April 29, 2021 edition that 115-8-1(f) adopts, and it matches every [SUR] quote in section 11.

| Source (under `shooting-hours-sources/KS/`) | Compared with | Result |
|---|---|---|
| `hand/Kansas Hunting  Furharvesting Regulations Summary Fall 2026Spring 2027.pdf`: 72 pp; PDF created 2026-08-07, modified 2026-08-19; page slugs "26_080526 PRODUCTION" | [SUM25] claims in sections 1, 2, 3, 6 and 7; [SUM26] page cites in section 11; section 5 dates | Same page count and timestamps as [SUM26] (not byte-compared; the Archive copy was not saved). Hours rules confirmed. Items 1-7 below |
| `hand/11581 Reference Document  Public Lands Special Use Restrictions 42921.pdf`: 13 pp, headed "April 29, 2021"; PDF created 2024-09-17, modified 2025-03-19 | Section 6 site rules; [SUR] quotes in section 11 | The date matches the one 115-8-1(f) adopts in the version effective 2026-09-25, so this is the current adopted document. All [SUR] quotes match. It has no noon close, no nonresident rule and no playa hours |
| `hand/Kansas Department of Wildlife and Parks \| Home.pdf`: browser print of the home page, 2026-12-07, 7 pp | KS1 | No rule text. It only links to a FAQ page (item 1) |

**Confirmed in the 2026-27 summary (PDF page = printed page):**

- Sun table, p.6: "SUNRISE/SUNSET TABLE (CENTRAL TIME ZONE)"; "Times below are calculated based on Wichita, KS. For each 15 miles west of Wichita, ADD one minute; for each 15 miles east of Wichita, SUBTRACT one minute. *Times change from daylight savings to standard Nov. 1, 2026, and back to daylight savings time on March 14, 2027." The distance list is the same (Garden City, Liberal and Oakley 198 miles; Pittsburg 142) and says: "These distances are approximate and should serve as a frame of reference for hunters statewide. Check a Kansas highway map for more detailed information." The table runs Sept-May and gives sunrise and sunset only. It never calls the times legal or shooting time, and it never mentions Mountain time (the only "Mountain" in the booklet is "Rocky Mountain spotted fever"). The disclaimer is on the same page: "This publication is not a comprehensive explanation of all regulations currently in effect. Persons should not rely solely on the summaries in this publication". The DST dates match the derived ones in section 2.
- Hours. p.44, for migratory birds: "Shooting hours are one-half hour before sunrise to sunset, except for sandhill crane, which are sunrise to sunset and for light geese during the Spring Conservation Order, which are half hour before sunrise to one-half hour after sunset." The LGCO is listed again on p.47 for "Feb. 15 - April 30, 2027" ("One-half hour before sunrise to one-half hour after sunset"). Teal, duck and youth days (p.46) and geese (p.47) are SR-30 to SS. Crane (p.49): "Sunrise to sunset." Game birds and small game (p.22), spring turkey (p.23) and crow (p.48) are SR-30 to SS. Big game (pp.26, 27, 36, 38) is SR-30 to SS+30. The nonresident bobcat permit (p.53) is SR-30 to SS+30. Furbearers (p.52): "Furbearers may be taken at night"; seasons "begin at 12:01 a.m. on opening day and close at midnight of closing day"; "Legal hours for running furbearers are 24 hours daily."
- Ford County playas, pp.12-13: wording unchanged (quote in 11.1). Hamilton WA (Syracuse) is on p.12. Greeley County WA, p.12: "Closed to public access Feb.1-Aug 31."
- Section 5 dates that rested on [WTH] only are now matched by the booklet: dove Sept 1-Nov 29, snipe Sept 1-Dec 16 and rail Sept 1-Nov 9 (p.48); teal (p.46); Canada and light geese, and white-fronted geese (p.47); LGCO (p.47); extended falconry Feb 24-Mar 10, 2027 in the Early, Late and Southeast zones, High Plains "Closed" (p.46); coyote "All year" plus the night-vision window (p.53). Ducks (p.46) match [GIS]. Deer (p.30, including unit 12 "Oct. 13-18, 2026"), antelope (p.36), elk (p.38), spring turkey (p.23), pheasant, quail, prairie chicken, squirrel and rabbit (p.22), crow (p.48) and furbearers Nov 18 (p.52) all match.
- Weekday rules (11.11): Brown SFL (p.9) and Elwood WA (p.10) are confirmed. Neosho WA, p.15: "No Entry into the marsh before 5:00 a.m."

**Differences and new findings:**

1. **KS1: the summary says nothing about the nonresident noon close.** There is no "11:59", "12:59" or nonresident hours text anywhere in it. "Noon" appears only in the three playa entries. The p.44 hours statement has no nonresident exception. On p.46 nonresidents appear only for stamps: "Non-resident hunters 16 years of age and older must possess a Kansas HIP Permit, Kansas Waterfowl Permit, and Federal Duck Stamp." It was printed in August, before 115-8-1(b) took effect on 2026-09-25, and p.6 says: "Regulation changes may occur after this brochure has been printed. Updates will be posted on ksoutdoors.gov and the GoOutdoorsKS mobile app once available." The home page print says: "Get clear answers to common questions about nonresident waterfowl hunting hours, Kansas State Park fees, and the new fall turkey season before your next trip outdoors." It links to a "Learn More" page that was not printed. KS1 is still the regulation (department lands only) against [WTH] (statewide), and the summary does not help settle it.
2. **Woodcock, p.48: "Oct. 17-Dec. 1, 2026".** The summary agrees with [WTH], not with the 45-day count in 115-25-21(c)(2), which ends on Nov 30 (11.10). Two agency publications now say Dec 1 and the rule says Nov 30. The owner needs to rule.
3. **Nonresident bobcat permit, p.53: "Season Dates (statewide): Nov. 12, 2026 - Feb. 28, 2027".** Under 115-5-4(c) the permit is "valid only for the hunting season specified in K.A.R. 115-25-11", which is Nov 18, 2026, and p.52 gives the furbearer season as Nov 18. The 2025-26 booklet printed "Nov. 12, 2025", which was right for 2025, so this looks like last year's date carried over. Section 3 gives no window for the bobcat row. If it gets one, use Nov 18 from the rule and flag the booklet.
4. **Rabbit box traps, p.22:** "Box traps are legal for rabbits during legal shooting hours, except that they are legal 24 hours a day March 1 - Nov. 1." The section 3 quote of 115-3-2(c) stops at "24 hours per day"; the rule goes on "during established running seasons". This is text only and does not change shooting hours.
5. **Cheney WA, p.13:** "Refuge closed to all activities Sept. 1-March 31." Section 6 quotes the 2025-26 wording, "Sept. 1-April 1"; [SUR] XII(d) also says 9/1-3/31. In section 6, the quote "Closed to vehicles sunset to sunrise" belongs to Saline SFL (p.9), not Cheney.
6. **Other public-land time rules, none of which changes shooting hours:**
   - Benedictine Bottoms WA, p.8: "Parking area restricted to daylight hours except by permit".
   - Glen Elder WA, p.8: "Shooting range open daylight hours".
   - Berentz/Dick WA, p.14: "Hunting allowed on Tue., Thurs. and Sat. only."
   - pp.7 and 26: "Portable blinds may not be left unattended overnight"; p.7: "Decoys may not be left unattended overnight."
   - [SUR] XIII(g), "Closed to pheasant hunting 2021 – 2024" at Dalbey Bottoms WA, has expired but is still in the adopted document.
7. **Fall turkey** is not in the summary, which was printed before 115-25-5 took effect, so the section 5 fall turkey row rests on the K.A.R. alone. The summary still sends readers to "www.sos.ks.gov" for the full regulations; section 7 found that address returns 404.

**Still unread.** The "2026 Regulation Changes" FAQ page that the home page links to, which is the most likely place for KDWP's own answer to KS1. The live when-to-hunt and regulations-statutes pages. The Migratory Game Bird Hunting Memorandum. Tribal lands, military installation access hours and state park gate hours. The booklet's unit maps were not checked against [GIS].

## 13. Live check from hand downloads, second batch (2026-12-07)

The owner saved the agency page "Frequently Asked Questions About Fall 2026 Regulation Changes" ("updated December 3, 2026"; https://www.ksoutdoors.gov/programs-services/law-enforcement/regulations-statutes/september-2026-faqs; three print copies with identical text), the KDWP Wildlife Areas list page, and K.S.A. 32-969 and 32-980 from the Revisor of Statutes (`shooting-hours-sources/KS/hand/`).

**Nonresident noon close: scope settled by the agency (open question 1).**

- "Where do the nonresident hunting time restrictions apply? The regulation applies to all KDWP wildlife areas, state fishing lakes, and state parks where waterfowl, coot, sandhill crane, rail, or snipe hunting is allowed. It also applies across the entire body of water at these federal reservoirs where KDWP manages hunting: Cedar Bluff Reservoir, Cheney Reservoir, Glen Elder Reservoir, Keith Sebelius Reservoir (Norton), Lovewell Reservoir, and Webster Reservoir."
- "Where do the nonresident hunting time restrictions not apply? All private property, including land leased for Walk-In Hunting Access (WIHA and iWIHA)."
- So the agency itself reads 115-8-1(b) as department lands only. The statewide wording on the When to Hunt page (section 4) was loose; the conflict is closed in favour of the regulation.
- "Department lands" is wider than the Wildlife Areas layer: it takes in state fishing lakes and state parks, and the whole water body at the six named federal reservoirs (open question on the boundary layer).
- **New: Corps of Engineers land.** "November 2026: The U.S. Army Corps of Engineers (USACE) announced it will apply Kansas hunting regulations that are limited to KDWP-owned or managed lands, including the new non-resident waterfowl shooting hours, on USACE-managed lands and waters in Kansas, including federal reservoirs and surrounding public lands managed by the Corps." This is the agency reporting a federal announcement; the Corps notice itself was not found (one web search) and is UNVERIFIED. It is not in 115-8-1. Other federal land (refuges) is not covered: "Federal agencies set their regulations".
- Other answers: takes effect "September 25, 2026"; applies on Youth, Veteran and Active Military days; a nonresident holding a Kansas lifetime license is a nonresident for this rule (K.S.A. 32-930); nonresidents in a mixed group "must stop hunting ... by 12:00 pm" and may only observe; entry from 12:00 a.m. on the day of the hunt (Neosho Wildlife Area wetland not before 5:00 a.m.). Exemptions listed match 115-8-1(b)(3): 32-980 nonresidents, September teal, the light goose conservation order, special hunts and events.
- The FAQ says "by noon" and "12:00 pm"; the regulation says "after 11:59 A.M." Same minute.

**K.S.A. 32-980(b)** (live): the three exempt classes are (1) nonresidents on active duty stationed in Kansas, (2) active-duty members who were Kansas residents immediately before entry, and immediate family domiciled with them, (3) registered full-time students in residence at a Kansas secondary, postsecondary or vocational school. Matches section 4.

**Fall turkey** (FAQ): reopened for Kansas residents only, "October 31, 2026 through January 31, 2027 except for a 12-day closure period beginning the Wednesday following Thanksgiving" (Dec. 2-13, 2026); nonresidents not eligible except as K.S.A. 32-969 provides. Hours unchanged.

**Wildlife Areas page**: a list of 83 facilities with addresses; no hours or rules. Useful only as a name check for the boundary layer.

**Still silent**: nothing here addresses the woodcock closing date (ruling on Dec. 1 against Nov. 30).

## 14. Corps of Engineers notice, second search (2026-12-07)

Still not found. A second web search returned the agency's FAQ and changes pages and news coverage of the September change, but no Corps of Engineers release. The Corps extension therefore still rests on the agency's own statement alone (ruling KS11).

## Own-dates marking 2026-12-08

Ruling on "depth" (owner, 2026-12-08): land whose own season dates have not been read for this season claims no season there and says so (`ownDates: true`). Light read of the 2026-27 booklet's public-land pages (hand/Kansas Hunting Furharvesting Regulations Summary Fall 2026Spring 2027.pdf, pp. 7-16) and the 115-8-1(f) document (hand/11581 Reference Document, April 29, 2021). No dates modelled. Booklet p. 7: "CLOSED TO ALL HUNTING: Properties so described could be open to special hunts."

Marked, drawn (KDWPT_Wildlife_Areas layer and the USFWS refuge layer, outlines the land file already fetches):
- Brzon WA, every game: "Area open to hunting by special hunt permit Oct. 1-March 1. Area open to hunting without special permit March 2-Sept. 30. Novice/Mentor only dove hunting Sept. 1-15." (p. 8)
- Gurley Salt Marsh, every game: "Open to hunting by special hunt permit." (p. 8)
- Benedictine Bottoms WA (layer: "Bennedectine Bottoms Wildlife Area"), every game: "Hunting by special permit Oct. 1-March 31; application deadline July 15." (p. 9)
- Buck Creek WA, every game: "All other hunts are available through the Special Hunts program." (p. 10; layer Access_Res "Special Hunts Only")
- Grand Osage WA, every game: "Access requires admission through Great Plains Industrial Park and permitted through KDWP special permits only." (p. 14; layer "By special hunt application for all species except doves"). Newly drawn (the nonresident-close land leaves it out).
- Kaw River WA (Kansas River WA), every game but dove: Fitzgerald tract "This is a youth hunting area. Dove hunting uses the same electronic check-in system ... All other hunts are available through the Special Hunts program"; MacVicar tract the same (p. 10). The tracts are on no layer: the whole Kaw River WA carries it, with the tracts named (the Urish tract has no such line).
- Saline SFL, ducks, geese, teal and the light goose order: "Special waterfowl hunts only. ... Closed to all access except by special hunt permit Oct. 1- March 3. Special hunt only (waterfowl)." (p. 9). Newly drawn (layer Hunt_Acc "No").
- Marais des Cygnes NWR, deer and turkey: "Special Hunts drawing for archery deer and spring turkey hunting. No firearm deer hunting during firearm deer season." (p. 16; the text sits at the top of the third column and continues the refuge's entry, which ends the second column; 50 CFR 32.35(c)(3)(i) "a State-issued refuge access permit to hunt deer and spring turkey").
- Quivira NWR, deer: "Deer hunting is allowed on the Refuge under a limited-draw system. Permits are administered through the Special Hunts program" (p. 16; 32.35(d)(3)).

Marked, undrawn (words on all seventeen rules):
- Pottawatomie SFL No. 2: "Open to hunting by special permit. Closed to all other hunting." (p. 11). Not a feature of the wildlife areas layer (only No. 1 is).
- Sand Hills State Park: "Hunting only by special permit only. Deer hunting by permit." (p. 14). Not in the Kansas Public Land layer's state parks.

Standing closures added:
- Saline SFL, every game but the special waterfowl hunts: booklet p. 9 (above) and 115-8-1(f) document VII "Closed to All Hunting ... Saline SFL".
- Pratt Backwaters, every game: 115-8-1(f) document VII "Closed to All Hunting ... Pratt Backwater". The layer marks it Hunt_Acc "Yes"; the adopted document is the stricter (S1).

Left as words or unmarked, for later:
- Kirwin NWR: not marked. The p. 16 "limited-draw" sentence belongs to Quivira (third column), not Kirwin; Kirwin is "Deer hunting restricted to archery only" with a refuge-issued self-clearing permit (32.35(b)).
- Kanopolis Reservoir: not marked; its entry sets only equipment ("Archery/shotshell hunting only on wildlife area downstream of the dam").
- Flint Hills NWR, p. 16: "No furbearer or coyote hunting or trapping." The app opens furbearers and coyote there 30 minutes before sunrise to sunset under 50 CFR 32.35(a). Not changed here: for a person (S1 would show it closed).
- 115-8-1(f) document VII areas closed to all hunting that no layer the land file reads carries: Big Basin Prairie Preserve, Ford SFL, Kiowa SFL, Osawatomie Dam Fishing Area, Pillsbury Crossing WA, Rocky Ford Fishing Area, Maxwell Wildlife Refuge, Montgomery SFL, Neosho SFL (Pottawatomie SFL No. 2 is in the words above).
- Refuge parts open by permit only on set dates, on no layer: Jamestown and Lovewell (Oct. 1-Mar. 1), Norton and Webster (Nov. 1-Jan. 31), Smoky Hill and Wilson (Sept. 1-Jan. 31), Ottawa SFL, Cedar Bluff "Special Hunts available for select areas", Cheyenne Bottoms "Pools 5 and 1C maybe open for special seasons" (pp. 8-11).
- Richard B. Hanger WA: special permit for all activities (document IX); the layer says youth, disabled and veterans only (B17 words, not dates).
- Follow-up 2026-12-08 (integrator, S1): Flint Hills NWR now shows coyote, furbearers and bobcat closed (ks-flint-fur-closed, huntDays [] on the refuge outline; the refuge left ks-nwr-fur). Booklet p. 16 "No furbearer or coyote hunting or trapping" is stricter than 50 CFR 32.35(a); bobcat is read as covered because K.S.A. 32-701(e) lists it as a "furbearing animal". Marais des Cygnes unchanged.

## Gap pass 2026-12-09

Facts verified on disk this pass and now in the app. [SUR] = hand/11581 Reference Document (115-8-1(f), April 29, 2021); [SUM26] = hand/ booklet Fall 2026-Spring 2027 (PDF page = printed page).

- Rails have their own season: [KAR] 115-25-21(b)(2) "The open season for the taking of rail shall begin on the first day of September and shall continue through November 9"; [SUM26] p. 48 "RAIL (VIRGINIA, SORA) Season Dates (statewide): Sept. 1 - Nov. 9, 2026". Snipe: 115-25-21(a)(2) "first day of September ... through December 16"; [SUM26] p. 48 "Sept. 1 - Dec. 16, 2026". Rails are now their own rule (X41).
- Neosho WA marsh: [SUR] I "no access into the wetland before 5:00AM and must exit wetland by one hour after sunset"; [SUM26] p. 15 "No Entry into the marsh before 5:00 a.m." Now on ducks, furbearers and coyote, and drawn as a warning on Neosho WA (KS5).
- Neosho, Cheney, Elk City, Marion WAs: [SUR] XII(d) "Refuge Area Closed to Hunting Year Round, Closed to all activities 9/1 - 3/31". [SUM26] p. 13 Cheney "Refuge closed to all activities Sept. 1-March 31"; p. 14 Elk City the same; p. 15 Neosho "Refuge closed to all activity Sept. 1-March 31"; p. 13 Marion "Refuge closed to all activity Oct. 1-March 1" (the document's longer span is shown, S1).
- Year-round refuges, [SUR] XII(a) "Refuge Area Closed to All Activities Year Round": Cedar Bluff (Operations Area East of Dam), Cheyenne Bottoms Pool 1, Lovewell (designated land area), Benedictine, Jeffrey Energy Center Area #3, Marais des Cygnes WA, Fall River, McPherson Wetlands South Refuge, Mined Land bison pen (Unit 1), Byron Walker (headquarters and archery range). [SUM26] p. 9 Benedictine "Refuge closed to all activities year round"; p. 10 JEC "Refuge closed to all activities year round on Area 3"; p. 11 Cheyenne Bottoms "Refuge pools closed to all activities; Pools 5 and 1C maybe open for special seasons"; p. 11 Milford "Steve Lloyd Refuge closed to all activities year-round"; p. 14 Fall River "Refuges closed to all activity year-round"; p. 14 Cherokee Lowlands "Refuges closed to all activities year-round"; p. 15 Marais des Cygnes WA "Refuges closed year-round to all activities"; p. 15 Mined Land "The bison exhibit in Unit 1 is closed to all activities".
- Closed to hunting year-round, [SUR] XII(b): Ottawa SFL, Rooks SFL, Sheridan SFL, Leavenworth SFL & WA, Kingman WA waterfowl refuge. [SUM26] p. 8 Rooks "Refuge closed to hunting year-round"; p. 9 Sheridan SFL "Portions closed to hunting year-round"; p. 12 Meade SFL and WA "Refuge closed to hunting year-round"; p. 13 Kingman SFL and Byron Walker WA "Portions of the SFL are closed to hunting year-round"; p. 13 McPherson Wetlands "Portions of the area closed to hunting year-round".
- Dated refuges: [SUR] XII(c) Cedar Bluff Cove 1 and Lovewell water closed to hunting 11/1-1/31; XII(f) Cedar Bluff west refuge, Smoky Hill, Wilson closed to all activities 9/1-1/31 ([SUM26] p. 9 Smoky Hill and Wilson "open by special access permit only Sept. 1-Jan. 31"); XII(g) Clinton, Hillsdale, Milford, Melvern, Perry 10/1-1/15 ([SUM26] pp. 10, 11, 15 "Refuge closed to all activities Oct. 1-Jan. 15"); XII(h) Brzon, Jamestown, Ottawa SFL 10/1-1/31 ([SUM26] p. 8 Jamestown "Refuge open by permit only, Oct.1-March 1"); XII(i) McPherson Valley Wetlands 10/1-3/31; XII(j) Cedar Bluff Church Camp Cove, Glen Elder, Norton, Webster 11/1-1/31 ([SUM26] pp. 8-9 Norton and Webster "Refuge access by permit only Nov. 1-Jan. 31"). [SUM26] p. 8 Griswold WA "Refuge open by permit only Oct. 1-March 1" (not in [SUR]).
- Youth and mentor parts, [SUR] II: Cedar Bluff North Dam (archery and shotgun only) and Threshing Machine Canyon (west); Cheyenne Bottoms Mitigation Marsh; Jamestown Ringneck Marsh (mentor); Glen Elder Granite Creek Oct. 1-Jan. 31; Hillsdale Big Bull; Kansas River Fitzgerald Tract; Indian Hills WA designated area; Milford West Broughton; Perry designated area; Neosho Pool 8. [SUM26] p. 8 Jamestown "Novice/Mentor areas: Puddler and Ringneck Marshes"; p. 11 Cheyenne Bottoms "Youth/mentor only area: Mitigation Marsh, all seasons", Milford "Youth/Mentor area: West Broughton area", Perry "Designated youth/mentor/handicapped area"; p. 15 Melvern "Youth/Mentor: designated area for all seasons, all species" (not in [SUR]).
- Richard B. Hanger WA: [SUR] IX "special permit required for all activities, area-wide"; [GIS] wildlife-areas layer Access_Res "Yes- Youth, disabled, and veterans only", Hunt_Acc "By Permission Only- Must Call" (B17).
- Cherokee Lowlands WA refuges: [GIS] two features with Access_Res "Refuge Area Closed to All Activities Year Round" (Hunt_Acc "No"), with [SUM26] p. 14; drawn shut.
- Noe WA and Buck Creek WA: [SUR] XIII(b) "Access by Permit Only 4/1 through 5/31 and 9/1 through 1/31"; XVI daily use permits through the e-permit system.
- Sandsage Bison Range: [SUM26] p. 12 "Pastures with bison are closed to public access". Not on the wildlife areas layer.
- [SUR] VII "Closed to All Hunting" areas on no layer read here: Big Basin Prairie Preserve, Ford SFL, Kiowa SFL, Osawatomie Dam Fishing Area, Pillsbury Crossing WA, Rocky Ford Fishing Area, Maxwell Wildlife Refuge, Montgomery SFL, Neosho SFL. Words on every rule.
- Weapon limits: [CFR32] 32.35(b)(3)(i) Kirwin "We only allow archery hunting of deer"; (c)(3)(vi) Marais des Cygnes "We only allow archery deer hunting, except during the January antlerless deer season when we allow the use of archery, muzzleloader, and shotgun"; (a)(3)(v) Flint Hills and (d)(3)(vi) Quivira "We only allow muzzleloaders, shotguns, and archery equipment". [SUM26] p. 10 Buck Creek "No firearm deer hunting", Kansas River MacVicar and Urish "No firearm deer hunting"; [SUR] VIII(c) "Kansas River WA-no firearm deer hunting, Urish, Macvicar & K-18 tracts"; [SUR] VIII(a) and [SUM26] pp. 13-14 Cherokee Lowlands and McPherson SFL archery only for deer and turkey; [GIS] Access_Res "Archery Only for Deer & Turkey" on those features.

## Owner decisions applied 2026-12-09

Decided by S1, B12 and X25; no owner question. Sources: [SUR] the 115-8-1(f) reference document (April 29, 2021), [SUM26] the 2026-27 booklet, [GIS] the cached KDWP wildlife areas layer. Gate: 6942/6942 checks pass.

- Marais des Cygnes WA refuge drawn shut (all rules, huntDays []): the small layer feature with Hunt_Acc "No" (about -94.752..-94.743, 38.299..38.304), [SUR] XII(a) "Refuge Area Closed to All Activities Year Round: Marais des Cygnes WA"; [SUM26] p. 15. Site `marais-des-cygnes-wa-refuge`, rule `ks-refuge-closed`.
- Cheney WA refuge drawn shut (S1): the layer feature with Access_Res "No" and Hunt_Acc "No" (about -97.79..-97.772, 37.723..37.74), [SUR] XII(d) "Closed to Hunting Year Round"; [SUM26] p. 13. The words say the layer marks it no hunting and the posted refuge governs. Site `cheney-wa-refuge`.
- Pack WA has a layer feature with Hunt_Acc "No" (about -97.547..-97.542, 39.965..39.972) but no source names a refuge there: not drawn, no words. Left as a known gap.
- Richard B. Hanger WA (X25): `ks-hanger` is now `ownDates: true`; no 2026-27 dates on disk, special permit for all activities ([SUR] IX). The page claims no season there and says the area sets its own dates.
- Weapon-limit words on the deer rule's site text, quoting [SUR] VIII: "Shotgun & Archery Only" (Berentz/Dick WA, Osage SFL, Wilson SFL, Sandsage north pasture); "Shotshell & Archery Only" (Shoal Creek WA, VIII(d); the booklet p. 15 says shotgun and archery); "Shotgun, Archery & Muzzleloader Only" (Elwood WA, Middle Creek, Rutlader WA, Otter Creek WA, Jeffrey Energy Center Area 2 except special draw youth hunts); "No Center fire Rifles/Handguns" (La Cygne, McPherson Wetlands, Neosho WA, Kansas River Urish, MacVicar and K-18 tracts; Douglas, Leavenworth and Shawnee SFLs and WAs are "Shotgun, archery and rim-fire only. No centerfire rifles." in the booklet); Flint Hills refuge "centerfire rifles and handguns prohibited" (booklet p. 16). Also in the area words of `ks-berentz` and (Elwood) `ks-upland-tts`.
- Brzon WA: its words now say the refuge is closed to all activities Oct. 1-Jan. 31 ([SUR] XII(h)).
- Cedar Bluff youth/mentor area: [SUR] II says the North Dam area, [SUM26] p. 8 says east of the dam (both shotgun and archery only); both are said, with "follow the posted signs". (The operations area east of the dam is also a year-round refuge, [SUR] XII(a), which is why the pointer to the signs matters.)
- Jeffrey Energy Center Area 2: "(except for special draw youth hunts)" added ([SUR] VIII(e)).
- FOR A PERSON TO DECIDE: none settled here beyond the above; the Pack WA feature stays open until a source names its refuge.

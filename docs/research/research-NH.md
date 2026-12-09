# New Hampshire: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, page or section and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, sun calculations) is marked **derived** and is never VERIFIED on its own. An earlier, unfinished draft of this sheet existed; I used it only as a map. Every claim below was re-read from the saved or live source in this session.

## Sources and how they were read

Local copies are in `shooting-hours-sources/NH/` (filename -> URL). Most of them were downloaded by the earlier run. For each one I either confirmed it against the live server today (same byte size, or byte-identical on re-fetch) or re-fetched it. HTML was read as text with tags stripped (Fis files are windows-1252). The PDF was read with `pdftotext`, page by page.

- **[DIG]** `nh-hunting-digest-2026-27.pdf` -> https://www.eregulations.com/assets/docs/guides/26NHHD_LR2.pdf . *New Hampshire Hunting & Trapping Digest*, 44 pp.
  - Edition: the cover reads "HUNTING DIGEST & TRAPPING September 2026–August 2027 … Official NH Regulations". PDF metadata: created and modified 2026-09-09 (InDesign).
  - Live check: on 2026-12-06 the stable alias https://www.eregulations.com/newhampshire/hunting/pdf redirected (302) to `/assets/docs/resources/NH/26NHHD_LR2.pdf`. That file has Content-Length 14,046,308, the same as the saved copy, and Last-Modified "Wed, 09 Sep 2026".
  - Publisher: eRegulations, the agency's contracted publisher. The agency links to it (see [NHFG-ARCH]), and PDF p. 3 reads "© 2026 N.H. Fish and Game Department".
  - Page numbers: **printed page = PDF page − 2** (PDF 12 is footed "10", PDF 41 "39"). Cited as "p. 39 (PDF 41)".
- **[EREG]** `ereg-nh-hunting.html` -> https://www.eregulations.com/newhampshire/hunting . It reads "eRegulations partners directly with the New Hampshire Fish and Game Department to publish current regulations" and "Last Updated: November 3, 2026" (re-fetched today, unchanged). `ereg-sunrise-sunset-table.html` -> https://www.eregulations.com/newhampshire/hunting/sunrise-sunset-table ("Last Updated: August 27, 2026"; its text is the same as [DIG] p. 39).
- **[NHFG-ARCH]** `archive-20261003-nhfg-dates-and-seasons.html` -> https://web.archive.org/web/20261003012325id_/https://www.wildlife.nh.gov/hunting-nh/dates-and-seasons?ref=outdoor.unitedinnature.com . This is an **archive copy of 2026-10-03, not the live file**: www.wildlife.nh.gov answered HTTP 403 to automated requests today. Its "Read Hunting Digest" button links to `https://www.eregulations.com/newhampshire/hunting/`, which ties the eRegulations digest to the agency.
- **[FIS300]** `fis300.html` -> https://gc.nh.gov/rules/state_agencies/fis300.html . N.H. Code of Administrative Rules, Fis 300, from the General Court's rules site.
  - Live check: live Content-Length 1,898,785 equals the saved copy; Last-Modified 2026-08-20. Word "LastSaved" is 2026-06-24.
  - Newest source notes in the file: Fis 302 migratory rules "#14557, EXEMPT, eff 4-18-26"; Fis 301.06 bear "#14494, eff 1-24-26"; Fis 302.11 pheasant "#14308, eff 7-10-25".
- **[FIS1200]** `fis1200.html` (Fis 1204, youth and veteran days). **[FIS900]** `fis900.html` (department lands; "#14495, eff 1-27-26"). **[FIS1100]** `fis1100.html` (Fis 1102.11, coyote night permit). **[FIS800]** `fis800.html` (falconry and regulated shooting areas). All are https://gc.nh.gov/rules/state_agencies/{name}.html, and each matches its live Content-Length today.
- **[RSA]** https://gc.nh.gov/rsa/html/XVIII/{ch}/{ch}-mrg.htm for chapters 207, 208, 209, 209-A and 210 (`rsa-207.html`, `rsa-208.html`, `rsa-209.html`, `rsa-209-A.html`, `rsa-210.html`). RSA 207 and 208 match their live sizes; live Last-Modified 2026-09-02. RSA 21 is `rsa-21.html` -> https://gc.nh.gov/rsa/html/I/21/21-mrg.htm .
- **[RES]** `res7300.html` -> https://gc.nh.gov/rules/state_agencies/res7300.html (state parks; Res 7301.10). Matches the live size; Last-Modified 2026-11-20.
- **[CFR49]** `cfr49-71.xml` -> https://www.ecfr.gov/api/versioner/v1/full/2026-12-03/title-49.xml?part=71 . Re-fetched today and byte-identical; eCFR reports title 49 "up to date as of 2026-12-03".
- **[CFR50]** `cfr50-32.48.xml` -> …/full/2026-12-03/title-50.xml?part=32&section=32.48 (last amended "88 FR 74065, Oct. 30, 2023"). `cfr50-20.133.xml` -> …&part=20&section=20.133 ("91 FR 55815, Aug. 31, 2026"). Both byte-identical on re-fetch today.
- **[GIS]** `gis-nhfg-wma-layer2.json` -> https://services8.arcgis.com/hg1B9Egwk1I5p300/arcgis/rest/services/NHFG_WMA_online/FeatureServer/2?f=json ; `gis-fws-interest-layer0.json` -> https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0?f=json ; `gis-fws-nh-units-query.json` (the NH refuge query in section 6).

**Legal hierarchy, VERIFIED:** [DIG] p. 1 (PDF 3), "About This Publication": "This publication is a summary of hunting and trapping regulations. It is not the full laws or rules. It is intended only as a general guide." So RSA and the Fis rules bind where they differ from [DIG].

---

## 1. How New Hampshire turns the sun into legal time

**Short answer: the statute and every species rule say plain "1/2 hour before sunrise" and "1/2 hour after sunset" (or "sunset"). There is no definition, table, reference city or correction in the law. The digest prints a Concord table, but the table itself says local times differ and tells hunters to check local times. Recommended model: local sun at the hunter's spot (`method: 'local'`). Confidence: high.**

- **VERIFIED: the statewide default is in statute.** [RSA] 207:3, I: "Wildlife shall be taken in the daytime between 1/2 hour before sunrise and 1/2 hour after sunset with a gun, firearm, muzzleloader, or an air rifle …, bow and arrow or crossbow, … unless otherwise specifically permitted."
- **VERIFIED: night taking is a misdemeanor.** [RSA] 208:8, I(a): "A person is guilty of a misdemeanor if the person: (a) Knowingly takes wild birds or wild animals between 1/2 hour after sunset and 1/2 hour before sunrise." [RSA] 207:1: "XXXIII. Wild Animals: All animals other than domestic animals. XXXIV. Wild Birds: All birds other than domestic birds."
- **VERIFIED: species rules use the same bare words.** [FIS300] Fis 301.03(b): "Wild deer shall be taken only from 1/2 hour before sunrise to 1/2 hour after sunset". Fis 302.04(d): "Daily shooting or falconry hours shall begin at one-half hour before sunrise and end at sunset."
- **VERIFIED (absence): no definition of sunrise, sunset or "daytime" anywhere in the law I read.** I searched the full text of RSA 207, 208, 209, 209-A and 210 and of Fis 300, 800, 900, 1100 and 1200 for "sunrise", "sunset" and "daytime". The only hits are the hours rules quoted in this sheet, plus range, dog-pen and hound-telemetry rules. There is no table, reference city, longitude correction or civil-twilight wording.
- **VERIFIED: the digest's table covers Concord only and disclaims itself.** [DIG] p. 39 (PDF 41): "Please note that the N.H. Sunrise and Sunset times may be several minutes before or after the times shown below, which are for Concord, NH. Check local media for exact sunrise/sunset times. Daylight Savings Time has been incorporated into this chart (in red)." Footer: "*Source: sunrisesunset.com | Concord, NH". It covers Sept.–Dec. 2026 and May 2027 only, and gives no correction rule. **VERIFIED (absence):** [DIG] is not incorporated by reference into the rules. I searched Fis 300, 900, 1100 and 1200 for "digest" and "incorporated by reference". The digest is mentioned only as a place to find the deer/bear tag (Fis 1204.02(g): "the Special Deer and/or BearTag provided in the New Hampshire Hunting Digest"), as a place to announce permit sales (Fis 301.031(a)(4)c.1.: "In the NH Hunting Digest"), and as a hunter-education handout (Fis 1200).
- **UNVERIFIED (inference): use local sunrise and sunset at the hunter's position.** Support: the statute's bare words, the table's "several minutes before or after" disclaimer and "check local media" instruction, and [DIG]'s statement that it is not the law.
- **Derived (my NOAA-formula arithmetic, −0.833° altitude, not from any source).**
  - My Concord (43.207°N, 71.538°W) times match the printed table within 1 minute on every date I checked. Examples: Sept. 15 table 6:25/6:58, mine 6:24/6:58; Dec. 6 table 7:03/4:11, mine 7:03/4:12; May 31, 2027 table 5:10/8:17, mine 5:10/8:17. So the table is ordinary sunrise/sunset for Concord. **DISPUTED: see 11.1**
  - Local sun differs from Concord by up to about **8 minutes**: **DISPUTED: see 11.2**
    - Pittsburg (far north), Dec. 21: sunrise +6, sunset −8.
    - Pittsburg, May 31: sunrise −7, sunset +6.
    - Hinsdale (southwest): +2 to +5.
    - Seabrook (coast): −2 to −4.
  - A far-north hunter who used the Concord table in December would keep shooting about 8 minutes past local legal light at the end of the day. **DISPUTED: see 11.2**

## 2. Time zones

- **VERIFIED: the whole state is Eastern.** [CFR49] §71.4: "The second zone, the eastern standard time zone, includes that part of the United States that is west of 67°30″ W. longitude and east of the boundary line described in § 71.5, and includes all of the State of Maine". §71.3 puts only land east of 67°30″ W in the Atlantic zone. The §71.5 eastern/central line is described only for Minnesota-Michigan-Wisconsin, Indiana, Kentucky, Tennessee, Georgia-Alabama and Florida, and "New Hampshire" does not occur anywhere in part 71 (searched).
  - **Derived:** New Hampshire lies at about 70.6°–72.6°W, so all ten counties (Belknap, Carroll, Cheshire, Coös, Grafton, Hillsborough, Merrimack, Rockingham, Strafford, Sullivan) are Eastern. No county is on a minority clock and no county is split.
- **VERIFIED: state law fixes Eastern time with DST and applies it to rules.** [RSA] 21:36:
  - "The standard time within the state … shall be based on the mean astronomical time of the seventy-fifth degree of longitude west from Greenwich, known and designated by the federal statute as 'Eastern Standard Time.'"
  - "At 2 o'clock ante-meridian of the second Sunday in March of each year, the standard time in this state shall be advanced one hour", and it is retarded at 2 a.m. on "the first Sunday in November".
  - "In all laws, statutes, orders, decrees, rules, and regulations relating to … the time … within which any act shall or shall not be performed … it shall be understood and intended that the time shall be as set forth in this section."
  - So "12:00 noon" and "2:00 pm" in the rules are prevailing Eastern clock time. Searched RSA 21 for "Atlantic" and "daylight": no other time provision.
  - **Derived:** DST ends Nov. 1, 2026 and starts Mar. 14, 2027.
- **VERIFIED: the digest table switches clocks** ([DIG] p. 39: "Daylight Savings Time has been incorporated"; Oct. 31 sunrise 7:19, Nov. 1 6:21).
- **VERIFIED (absence): no hunting rule names its clock.** There is no "EST", "EDT" or "Eastern" in the hours text of Fis 300 or [DIG] (searched). None is needed with one zone. **UNVERIFIED:** that no place keeps a clock other than its legal one. None was found, and none would be expected in a one-zone state.

## 3. Per-game shooting hours (statewide)

"30/30" = 30 min before sunrise to 30 min after sunset (the RSA 207:3, I default).

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, sea ducks (incl. falconry on them) | 30 min before sunrise | **sunset** | **VERIFIED** Fis 302.04(d) (quoted §1). [DIG] p. 31 (PDF 33): "Waterfowl, woodcock, snipe: ½ hour before sunrise to sunset." |
| Coots | 30 min before sunrise | sunset | **VERIFIED** Fis 302.05(c): "Daily shooting hours shall be from one-half hour before sunrise until sunset." |
| Canada and snow geese, regular season | 30 min before sunrise | sunset | **VERIFIED** Fis 302.06(d): "Daily shooting hours shall begin at one-half hour before sunrise and end at sunset." |
| September Canada goose | 30 min before sunrise | sunset | **VERIFIED** Fis 302.061(d): "Daily shooting hours shall begin one-half hour before sunrise and end at sunset." |
| Brant | 30 min before sunrise | sunset | **VERIFIED** Fis 302.09(c), same words. |
| Early teal season | none exists | | **VERIFIED (absence)**: no teal season in Fis 302 (section list read) or in the [DIG] p. 30 (PDF 32) season table. |
| Light-goose conservation order | none exists | | **VERIFIED (absence)**: "conservation order" does not occur in [DIG] or Fis 300; snow geese are in the regular season only (Fis 302.06(b)). |
| Doves | no season | | **VERIFIED (absence)**: no dove section in Fis 302 and no dove row in the [DIG] p. 30 table. |
| Woodcock, common snipe | 30 min before sunrise | sunset | **VERIFIED** Fis 302.08(c), 302.07(c): "Daily shooting hours shall begin one-half hour before sunrise and end at sunset." |
| Rails, gallinules | closed | | **VERIFIED** Fis 302.10: "There shall be no open season for rails or for gallinules." |
| Crow | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [DIG] p. 31: "Crow: ½ hour before sunrise to ½ hour after sunset." Fis 302.02 sets only dates and methods, so the RSA 207:3 default applies (VERIFIED text). 50 CFR 20.133 sets no hours (read in full). |
| Youth waterfowl weekend | 30 min before sunrise | sunset | Fis 1204.01 sets no hours (**VERIFIED absence**, read in full). **VERIFIED** [DIG] p. 31: youth "may take waterfowl in accordance with the 2026–2027 NH migratory bird hunting regulations." |
| Veteran / active-military waterfowl weekend | 30 min before sunrise | sunset | Fis 1204.04 sets no hours (**VERIFIED absence**, read in full). Applying the Fis 302 hours is **UNVERIFIED** inference (open question 4). |
| Deer, all seasons and weapons (archery, muzzleloader, firearms, youth, Unit L/M permits) | 30 min before sunrise | 30 min after sunset | **VERIFIED** Fis 301.03(b) (quoted §1). [DIG] p. 20 (PDF 22): "Hunting Hours: ½ hour before sunrise to ½ hour after sunset." |
| Moose (permit) | 30 min before sunrise | 30 min after sunset | Fis 301.07 has no hours (**VERIFIED absence**; read in full). RSA 207:3 default (**VERIFIED** text). |
| Elk, other big game | no season | | **VERIFIED (absence)**: Fis 301 has sections for deer, bear and moose only. |
| Black bear (still, bait, dogs) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [DIG] p. 29 (PDF 31): "Hunting Hours: ½ hour before sunrise to ½ hour after sunset." Fis 301.06 has no hours (VERIFIED absence), so the RSA 207:3 default applies. |
| Spring turkey, including the youth weekend | 30 min before sunrise | **12:00 noon** | **VERIFIED** Fis 302.01(e)(1): "The shooting hours during the spring turkey season shall begin one half hour before sunrise and end at 12:00 noon". Youth: Fis 1204.03(f), "Youth shall also comply with the requirements for taking turkey in the spring turkey season as specified in Fis 302.01(c), (e)(1), …". [DIG] p. 26 (PDF 28): "Spring: ½ hour before sunrise to 12 noon." |
| Fall turkey (archery and shotgun) | 30 min before sunrise | 30 min after sunset | **VERIFIED** Fis 302.01(e)(2): "…during the fall seasons for the taking of wild turkeys shall begin one half hour before sunrise and end one half hour after sunset." [DIG] p. 26: "Fall: ½ hour before sunrise to ½ hour after sunset". |
| Small game: ruffed grouse, pheasant, quail, chukar, Hungarian partridge, snowshoe hare, cottontail, gray squirrel (incl. youth pheasant weekend) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [DIG] p. 24 (PDF 26): "Hunting Hours: ½ hour before sunrise to ½ hour after sunset, except for migratory birds". Fis 301.10, 301.11 and 302.11–302.13 set no hours (VERIFIED absence), so the RSA 207:3 default applies. Pheasant stocking days: section 4. |
| Furbearers by hunting: fox, opossum, skunk, fisher, mink, muskrat, weasel | 30 min before sunrise | 30 min after sunset | **VERIFIED** [DIG] p. 32 (PDF 34): "Furbearer Hunting Regulations Hunting Hours: ½ hour before sunrise to ½ hour after sunset." Bobcat closed (Fis 303.05); marten and lynx closed ([DIG] p. 32 "Bobcat, Lynx, Pine marten CLOSED"); "There is no open hunting season for otter or beaver" ([DIG] p. 32). |
| Raccoon | 30/30, **plus night hunting** during the season (Sept. 1–Mar. 31) | | **VERIFIED** Fis 303.03(c): "raccoons may be taken at night during the open season in accordance with the provisions of RSA 210:2." RSA 210:2: "Lights may be used to take or attempt to take raccoons, except by use of a light from a motor vehicle"; no rifle or pistol larger than .22 LR, no shot larger than No. 4. |
| Coyote | 30/30 year-round; **night Jan. 1–Mar. 31** with a written landowner permit | | **VERIFIED** Fis 303.06(a): "Coyote may be taken by use of firearm, crossbow, or bow and arrow year round ½ hour before sunrise to ½ hour after sunset." (b): night hunting "in accordance with RSA 208:1-e … (1) The open season shall be from January 1 through March 31". (c) a written landowner permit per Fis 1102.11, whose form records "(6) The hours that coyote can be hunted at night, specified by the landowner" ([FIS1100] Fis 1102.11(c)). |
| Woodchuck, porcupine, red squirrel, other rodents; English sparrow, starling, feral pigeon | **conflict**: digest "no restriction"; statute 30/30 | | **VERIFIED both.** [DIG] p. 34 (PDF 36): "There is no restriction in New Hampshire on the taking of woodchucks, porcupines, English sparrows, European starlings, common feral pigeons, red squirrels, and other rodents not covered in this publication." But RSA 207:3, I covers all "Wildlife" and 208:8 all "wild animals"/"wild birds" (quoted §1). Open question 3. |
| Falconry, non-migratory quarry | no falconry hours stated | | **VERIFIED absence** in [RSA] 209-A and all of [FIS800] (searched "sunrise", "sunset", "noon"). The RSA 208:8 night ban covers any taking, so 30/30 by inference (**UNVERIFIED**). Migratory falconry: Fis 302.04(d) above. |

**Night hunting, VERIFIED:** only raccoon (its open season) and coyote (Jan. 1–Mar. 31, with a permit) may be taken at night. [DIG] p. 12 (PDF 14) makes it unlawful to "Possess a firearm with ammunition, bow and arrow, or crossbow and bolt while attempting to locate or illuminate wild animals at night at any time of the year, except while coyote night hunting from January 1–March 31, raccoon hunting (see page 32), or checking traps at night". The statutory hooks are RSA 208:1-e ("shall establish … a night hunting season for coyote") and RSA 210:2. RSA 208:8 itself lists no exception for either species (read in full).

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: pheasant is closed until 2:00 p.m. on six stocking days.**
  - [FIS300] Fis 302.11(a): "the pheasant season shall be closed until 2:00 pm each Thursday and Friday as specified in Table 300.02 below". The table row for a Thursday opener reads "Thursday and Friday, October 8-9, 15-16, and 22-23".
  - [DIG] p. 24 (PDF 26): "the pheasant season will be closed statewide until 2:00 PM on in-season stocking days. These closures will occur on Thursdays and Fridays, October 8–9, 15–16, 22–23".
  - **Derived:** Oct. 1, 2026 is a Thursday, so that row applies. The days are Oct. 8, 9, 15, 16, 22 and 23, 2026, all on EDT.
  - **Wrinkle, VERIFIED:** the table's caption reads "Table 300.02 Days Pheasant Season Closed Until Noon", while the operative sentence, the table's column header ("Days the Season is Closed Until 2:00 pm") and the digest all say 2:00 pm. Open question 2.
- **VERIFIED: spring turkey closes at noon every day of the season** (May 1–31, 2027) and on the youth weekend (section 3). There is no mid-season switch.
- **VERIFIED: night windows.** Coyote nights run Jan. 1–Mar. 31, 2027 (Fis 303.06(b)(1)). Raccoon nights run for the whole hunting season, Sept. 1, 2026–Mar. 31, 2027 (Fis 303.03(b)-(c)).
- **VERIFIED (absence): no statewide Sunday or weekday closure.** I searched [RSA] 207–210 and [FIS300] for "Sunday" and "Saturday". The only hunting hits are the Governor's Island and Long Island deer permits (section 6).
- **VERIFIED (absence): no other noon opener, opening-day late start or early close.** I searched [DIG] for "noon", "2:00", "sunrise" and "sunset", and [FIS300] for "noon", "a.m.", "p.m." and clock times. The only shooting-hours hits are the pheasant closure and the spring-turkey noon close. The other hits are office deadlines, a moose-illumination window (RSA 208:8-a, I-a: "from 9:00 a.m. to 11:00 p.m."; viewing only, not shooting), and an advertiser's store hours on PDF 40 ("9–noon Sunday").
- **VERIFIED: youth days keep the normal hours for their species.** [DIG] p. 14 (PDF 16): "All NH Hunting rules apply during special youth hunts."
- **VERIFIED: zones change season dates only, not hours.**
  - Duck zones are bounded by highways and cut counties. The Northern and Coastal zones are defined in Fis 302.04(b)(1)-(2); the Inland zone includes the Connecticut River zone of RSA 209:5-a, II ("west of the line defined by New Hampshire Route 63 … U.S. Route 3 north to the intersection with the Connecticut River").
  - Deer, bear, fall-shotgun-turkey, cottontail and mink/muskrat/weasel dates vary by WMU (Fis 301.03, 301.06, 302.01(d)(2), 301.10(b), 303.02(b)).
  - Every hours rule in section 3 is statewide.

## 5. 2026-27 season dates

All **VERIFIED** in [DIG] (page cited) and in the matching rule, unless marked otherwise. "✓" = I also checked the date against the rule's formula (derived).

The Fis 302 migratory rules give month and day without a year. Their year comes from the April 2026 filing ("#14557, EXEMPT, eff 4-18-26") and from [DIG]'s "2026–2027 MIGRATORY BIRD HUNTING SEASONS" table (PDF 32).

| Season | Dates | Source |
|---|---|---|
| Ducks, mergansers, sea ducks, coots, Canada and snow geese: Northern zone | Oct. 2–Nov. 30, 2026 | Fis 302.04(a)(3), 302.05(a)(3), 302.06(a)(3), (b)(3); [DIG] p. 30 |
| same: Inland zone (incl. Connecticut River zone) | Oct. 13–Nov. 11 and Nov. 25–Dec. 24, 2026 | Fis 302.04(a)(1) etc.; [DIG] p. 30 |
| same: Coastal zone | Oct. 6–12, 2026 and Nov. 26, 2026–Jan. 17, 2027 | Fis 302.04(a)(2) etc.; [DIG] p. 30 |
| Brant | Northern Oct. 2–31; Inland Oct. 13–Nov. 11; Coastal Oct. 6–12 and Nov. 26–Dec. 18, 2026 | Fis 302.09(a); [DIG] p. 30 |
| September Canada goose (statewide) | Sept. 1–25, 2026 | Fis 302.061(a); [DIG] p. 30 |
| Falconry extension (ducks, mergansers, coots) | Inland Nov. 12–24, 2026 and Dec. 25, 2026–Jan. 23, 2027; Northern Dec. 1, 2026–Jan. 12, 2027; Coastal Jan. 27–Mar. 10, **2027** | Fis 302.04(g). [DIG] p. 30 misprints the coastal year as "Jan. 27–Mar. 10, 2026" (VERIFIED misprint). |
| Youth waterfowl weekend | Sept. 26–27, 2026 ✓ (Fis 1204.01(a) "The last weekend in September") | [DIG] p. 30 |
| Veteran and active-military waterfowl weekend | Jan. 23–24, 2027 ✓ (Fis 1204.04(a) "The first weekend following the close of the regular season in all zones"; the last close is Sun. Jan. 17) | [DIG] p. 30 |
| Woodcock | Oct. 1–Nov. 14, 2026 | Fis 302.08(a); [DIG] p. 30 |
| Common snipe | Sept. 15–Nov. 14, 2026 | Fis 302.07(a); [DIG] p. 30 |
| Crow | Aug. 15–Nov. 30, 2026; Mar. 16–31, 2027 | Fis 302.02(a); [DIG] p. 30 |
| Deer archery | Sept. 15–Dec. 15, 2026 (WMU A to Dec. 8) | Fis 301.03(d); [DIG] p. 18 (PDF 20) |
| Deer youth weekend | Oct. 24–25, 2026 ✓ (Fis 1204.02(a), "The Saturday and Sunday prior to the opening day of the muzzleloader season") | [DIG] p. 18 |
| Deer muzzleloader | Oct. 31–Nov. 10, 2026 ✓ (Fis 301.03(e), "the 11 days immediately prior to the regular firearms season") | [DIG] p. 18 |
| Deer firearms | Nov. 11–Dec. 6, 2026; WMU A Nov. 11–29 ✓ (Fis 301.03(f), "begin on the second Wednesday in November", 26 days, A 19 days) | [DIG] p. 18; next year "2027 Firearms Opening Day – November 10, 2027" |
| Moose (permit) | Oct. 17–25, 2026 ✓ (Fis 301.07(c), "9 consecutive days and shall open on the third Saturday in October") | [DIG] p. 40 (PDF 42): "taking place October 17–25, 2026" |
| Black bear | No bait or dogs: Sept. 1–Nov. 10 (A, B, C2, D1, H1 …) or Sept. 1–Nov. 30 (C1, D2, E, F, G …). Bait: Sept. 1–28 or Sept. 1–Oct. 5. Dogs: Sept. 21–Nov. 10, 2026. All by WMU. | Fis 301.06, Table 300.1 "Open Season Dates for the Taking of Wild Black Bear in 2025 and 2026"; [DIG] p. 29 |
| Fall turkey archery | Sept. 15–Dec. 15, 2026 (WMU A to Dec. 8) | Fis 302.01(d)(1); [DIG] p. 26 |
| Fall turkey shotgun (WMUs D2, H1, H2, I1, J2, K, L, M only) | Oct. 12–18, 2026 ✓ (Fis 302.01(d)(2): "7 consecutive days in length, beginning 5 days immediately preceding the moose season") | [DIG] p. 26 |
| Spring turkey youth weekend | Apr. 24–25, 2027 ✓ (Fis 1204.03(a), "the first weekend prior to May 1"; May 1, 2027 is a Saturday) | [DIG] p. 26: "Youth Hunt April 24–25, 2027" |
| Spring turkey | May 1–31, 2027 (fixed by rule: Fis 302.01(c), "The spring turkey season shall be May 1 through May 31.") | [DIG] p. 26: "Spring May 1–May 31, 2027" |
| Gray squirrel | Sept. 1, 2026–Jan. 31, 2027 | Fis 301.11(a); [DIG] p. 24 |
| Pheasant | youth Sept. 26–27, 2026 (Fis 1204.05(a), "The last weekend in September"); regular Oct. 1–Dec. 31, 2026 | Fis 302.11(a); [DIG] p. 24 |
| Ruffed grouse, quail, chukar, Hungarian partridge | Oct. 1–Dec. 31, 2026 | Fis 302.12(a), 302.13(a); [DIG] p. 24 |
| Snowshoe hare | Oct. 1, 2026–Mar. 31, 2027 | Fis 301.10(a)(1); [DIG] p. 24 |
| Cottontail (WMUs H2, K, L, M, minus two closed areas) | Oct. 1, 2026–Mar. 15, 2027 | Fis 301.10(b)-(c); [DIG] p. 24 |
| Fox, raccoon, opossum, skunk (hunting) | Sept. 1, 2026–Mar. 31, 2027 | Fis 303.03(b); [DIG] p. 32 |
| Fisher (hunting) | Dec. 1, 2026–Jan. 31, 2027 | Fis 303.04(b); [DIG] p. 32 |
| Mink, muskrat, weasel (hunting) | Oct. 15, 2026–Apr. 10, 2027 (WMUs A–F); Nov. 1, 2026–Apr. 10, 2027 (G–M) | Fis 303.02(b); [DIG] p. 32 |
| Coyote | no closed season; night Jan. 1–Mar. 31, 2027 | Fis 303.06; [DIG] p. 32: "No closed season; Night hunting allowed, Jan. 1–Mar. 31" |

Spring 2027 turkey dates are published: the rule fixes them and [DIG] prints the 2027 dates. Nothing in this table is carried forward from last year.

## 6. Land with its own hours or closures

**Result: in the official texts I read, no New Hampshire land has different daily shooting hours. So there is no drawn land for the app and no GIS layer is needed for hours.**

- **VERIFIED (absence), state department lands.** [FIS900] Fis 902–906 covers all department-controlled lands. It includes site rules for the Adams Point, Webster, Chadwick Meadows Marsh, Ellis Hatch Jr., Wilcox Point, Piscassic River, Brackett Brook and Crommett Creek WMAs and for the Connecticut Lakes Natural Area. None of them sets hunting hours.
  - Fis 902.02(c)(1): "The taking of wildlife and fish shall be permitted during the open seasons, in accordance with the statutes under Title 18, and Fis 300, …".
  - The only sun-based or clock times in Fis 900 are for the Owl Brook archery range and course (Fis 904.03-904.04, "open from ½ hour before sunrise to ½ hour after sunset") and dog call-back pens ("only during daylight hours"). Neither is a hunting rule.
- **VERIFIED (absence), state parks.** [RES] Res 7301.10 "Hunting" sets firearm distances, closures and bow-only at Bear Brook's game refuge, but no hours. The closed places are "Robert Frost historic site, the Urban Forestry Center, that portion of Odiorne Point state park located on the east side of NH route 1-A, Opechee Bay state forest and Shieling state forest". The bow-only rule reads: "At Bear Brook state park, hunting in the area known as the game refuge east of Podunk Road shall be limited to bow and arrow".
- **VERIFIED, federal refuges** ([CFR50] 32.48, read in full):
  - Great Bay NWR (deer by permit, "a 2-day hunt during the first weekend of the State's firearms season"; archery deer and turkey by permit) and Silvio O. Conte NFWR set no hours.
  - **Umbagog NWR** (c)(2)(i), upland game (fox, raccoon, woodchuck, squirrel, porcupine, skunk, hare, pheasant, grouse): "We prohibit night hunting from 1/2 hour after legal sunset until 1/2 hour before legal sunrise the following day." That removes **raccoon night hunting** there. Coyote is listed under big game with no night clause.
  - Daytime hours are unchanged everywhere, so this is a note, not drawn land.
  - Wapack NWR has no entry in 32.48.
- **Closures and access rules, in summary (all VERIFIED in [FIS300]/[FIS900]):**
  - Fis 306.01(a) has 19 numbered items closing named waters and shore strips to waterfowl or all hunting. Examples are the Winnipesaukee River to Silver Lake, the Squam River, part of Big Squam Lake, Paugus Bay's Pickerel Cove, much of Lake Winnisquam, Kendall Pond and Fresh Creek. The stated reason is "Because of the danger to human life and property".
  - Wilcox Point WMA "shall be closed to the public from December 1 through April 1" (Fis 903.05).
  - Deer may not be taken "in any waters in lakes or ponds" (Fis 301.03(c)(3)).
  - **Governor's Island** (Gilford, Fis 301.031(c)(8)) and **Long Island** (Moultonborough, Fis 301.032(j)) are permit-only archery/crossbow deer islands. **DISPUTED: see 11.3** Their season is "the first weekday in October through December 15, except: … No person shall take deer on Saturday or Sunday until after October 31; and … No person shall take deer on the second Monday in October or for 4 consecutive days beginning on Thanksgiving Day".
  - On Long Island the landowner's permission form may also restrict "Times of the day that hunting will not be allowed" (Fis 301.032(e)(5)d.). These are permit hunts with landowner-set limits: note text, not drawn land.
- **GIS (VERIFIED to exist and answer queries on 2026-12-06; for notes only):**
  - USFWS `FWSInterest_Simplified_Authoritative/FeatureServer/0` (polygons; name field `ORGNAME`, division field `DIVNAME`). The NH query returned "UMBAGOG NATIONAL WILDLIFE REFUGE" (6 features), "GREAT BAY NATIONAL WILDLIFE REFUGE" (3), "WAPACK NATIONAL WILDLIFE REFUGE" (1) and Conte "Pondicherry Division" (4) and "Mascoma River Division" (2).
  - NHFG `NHFG_WMA_online/FeatureServer/2`: polygons, 127 features, name field `NAME`, plus `WMU`, `TOWN` and `HUNTING`. Copyright reads "NH FIsh and Game Department, November 3, 2025"; data last edited 2026-10-08. Adams Point WMA (Durham, WMU L) and Herbert L. Webster WMA (Canaan, G1) are in it. Wilcox Point was not found by name.
  - Neither layer has an hours attribute.

## 7. Validity and publication timing

- **VERIFIED: the digest covers September 2026–August 2027** ([DIG] cover). It already prints the spring 2027 turkey dates and the 2027 firearms opener (p. 18: "2027 Firearms Opening Day – November 10, 2027").
- **VERIFIED: the licence year is the calendar year.** [DIG] p. 7 (PDF 9): "Hunting licenses, valid Jan. 1 to Dec. 31"; "Trapping and fur buyer licenses, valid July 1" to June 30.
- **VERIFIED: the migratory-bird rules are re-filed every spring and do not lapse.** Fis 302 revision note: "The documents are exempt from the requirements of RSA 541-A pursuant to RSA 209:6-b. Therefore the rules in these documents do not expire but remain in effect unless repealed or superseded by later filings". The Fis 302.04 history shows "eff 4-15-23", "eff 4-16-24", "eff 4-18-25" and "eff 4-18-26". **UNVERIFIED:** that the 2027-28 filing will come around April 2027 (inferred from the pattern).
- **VERIFIED: other dates are mostly formulas or fixed dates that roll forward** (deer, moose, turkey, youth days; section 5). The exception is the bear table, which covers "2025 and 2026" only (Fis 301.06 Table 300.1), so a new bear rule is due before Sept. 2027. That does not affect 2026-27.
- **Publication cadence, UNVERIFIED-live:** [NHFG-ARCH] (archive copy of 2026-10-03, not the live file) says the digest is "published each year in August". The 2026 PDF is dated 2026-09-09 (**VERIFIED** metadata). The same archived page still listed "Youth Turkey-Hunting Weekend April 25-26, 2026" and "Moose October 18- October 26, 2025", so the agency page lags the digest.
- **Fit to REGS_2026 (Aug. 1, 2026–July 31, 2027):** everything in section 5 falls inside it, including crow from Aug. 15, which is earlier than the digest's September cover date. A Sept. 1, 2026–Aug. 31, 2027 window would match the digest's cover but would cut off crow Aug. 15–31, 2026.
- **Not checked (UNVERIFIED):** the N.H. Rulemaking Register for Fis 300 changes proposed or adopted after the gc.nh.gov files were posted (Aug. 20, 2026), and any mid-season digest update on the agency site (blocked; section 9).

## 8. Official source list (pollable)

1. Digest landing (publisher, stable): https://www.eregulations.com/newhampshire/hunting ; current-PDF alias: https://www.eregulations.com/newhampshire/hunting/pdf . On 2026-12-06 it redirected to `.../assets/docs/resources/NH/26NHHD_LR2.pdf`; the filename changes yearly, so poll the alias.
2. Digest sunrise page: https://www.eregulations.com/newhampshire/hunting/sunrise-sunset-table
3. NHFG season page: https://www.wildlife.nh.gov/hunting-nh/dates-and-seasons ; hunting hub: https://www.wildlife.nh.gov/hunting-nh . Both refuse automated fetches (HTTP 403), so watch them by hand or via archive copies.
4. Fis rules index: https://gc.nh.gov/rules/state_agencies/fis.html ; Fis 300: https://gc.nh.gov/rules/state_agencies/fis300.html (watch Fis 302 each April and Fis 301.06 before Sept. 2027); Fis 1200, 900, 1100 and 800 use the same URL pattern.
5. RSA: 207:3 https://gc.nh.gov/rsa/html/XVIII/207/207-3.htm ; chapter merges `https://gc.nh.gov/rsa/html/XVIII/{207,208,209,210}/{ch}-mrg.htm` ; RSA 21:36 is in https://gc.nh.gov/rsa/html/I/21/21-mrg.htm
6. State parks rules: https://gc.nh.gov/rules/state_agencies/res7300.html
7. 50 CFR 32.48: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.48 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
8. GIS: the two layers in section 6.

## 9. Open questions / not verified

1. **Local sun or the Concord table?** Recommendation: local sun. The statute says bare sunrise/sunset; the table is labelled Concord-only, says local times differ, and tells hunters to check local times; and the digest is not law. The table drifts up to about 8 minutes from local sun (derived). **DISPUTED: see 11.2** Confidence high.
2. **Pheasant stocking days: closed until noon or until 2:00 p.m.?** The Fis 302.11 table caption says "Closed Until Noon". The rule sentence, the table's column header and the digest all say 2:00 pm. Recommendation: 2:00 p.m., which is the operative text and the stricter reading.
3. **Woodchuck, porcupine, red squirrel, starling, sparrow and feral pigeon at night.** The digest says "no restriction"; RSA 207:3, I and 208:8 forbid taking any wild animal or bird outside 30/30. Recommendation (stricter, per the standing ruling): show 30/30 and note that the digest calls them unrestricted.
4. **Veteran weekend hours** (Jan. 23–24, 2027): no rule states them. Recommendation: waterfowl hours (30 min before sunrise to sunset). The weekend is a waterfowl season under Fis 302.04–302.09, and the youth weekend gets those hours explicitly.
5. **Falconry on non-migratory game:** no hours in RSA 209-A or Fis 800. Recommendation: 30/30 via RSA 207:3 and 208:8.
6. **Coyote nights Jan. 1–Mar. 31** require a written landowner permit, and the landowner may limit the hours. Recommendation: show 30/30 as the headline and put the night allowance in the note (standing ruling: night windows are text). Do the same for raccoon nights, and note Umbagog NWR's ban on night hunting of upland game.
7. **"Sunrise" is undefined** (upper limb, refraction). Recommendation: the standard −0.833° (USNO/NOAA). It reproduces the Concord table within 1 minute (derived). **DISPUTED: see 11.1**
8. **Regs window:** keep REGS_2026 (Aug. 1–July 31). It contains every 2026-27 date, including crow's Aug. 15 opener, which the digest's Sept.–Aug. window would split.
9. **Not checked:**
   - refuge hunt brochures and permit conditions (Great Bay, Umbagog, Conte);
   - White Mountain National Forest orders;
   - New Boston Space Force Station hunting rules;
   - 50 CFR 20 subpart K frameworks;
   - the N.H. Rulemaking Register;
   - any mid-season digest update;
   - an official WMU or duck-zone polygon layer (needed only if the app reports "season open here").

**Needs hand download** (the agency site answered HTTP 403 to automated fetches; I did not try to get around it):
- https://www.wildlife.nh.gov/hunting-nh/dates-and-seasons (used here only as an archive copy of 2026-10-03)
- https://www.wildlife.nh.gov/hunting-nh (hunting hub; check for the digest link and any updates notice)
- www.huntnh.com/hunting/publications.html, the "check for updates" page named in [DIG] p. 1. `www.huntnh.com` fails a TLS name check, and `huntnh.com` redirects (302) to https://www.wildlife.nh.gov/hunting-nh, which answers 403.

## 10. Engine fit

I read `ducktyping/public/shooting-hours-states.js` (read-only): the header comment and helpers (lines 1–90), the Kentucky entry (lines 664–740) and the Pennsylvania entry (lines 742–814).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz: 'ET'`, `home: 'Concord'`; no `tzCounties`, no `tzSplit`. One zone with DST, which the engine's clock handles.
- `regs: REGS_2026` (open question 8).
- Waterfowl, coot, brant, woodcock and snipe (including the youth and veteran weekends and falconry): `SR(-30)`–`SS(0)`. Zone dates go in the note only.
- Deer, moose, bear, fall turkey, small game, and fox/opossum/skunk/fisher/mink/muskrat/weasel: one `SR(-30)`–`SS(30)` rule.
- Crow: its own `SR(-30)`–`SS(30)` rule with `season: [[D(2026,8,15), D(2026,11,30)], [D(2027,3,16), D(2027,3,31)]]`.
- Spring turkey: `SR(-30)`–`CLOCK(12)` with `season: [[D(2027,4,24), D(2027,4,25)], [D(2027,5,1), D(2027,5,31)]]`. Fall turkey sits in the deer rule's hours, or gets its own rule if the season list matters.
- Pheasant: `SR(-30)`–`SS(30)` with `season: [[D(2026,9,26), D(2026,9,27)], [D(2026,10,1), D(2026,12,31)]]` and one adjust: `{ from: D(2026,10,8), to: D(2026,10,23), days: [4, 5], open: CLOCK(14), why: 'Stocking day: pheasant hunting opens at 2:00 p.m.' }`. `adjust.open` with `CLOCK` already exists (WI pheasant opener). The clock is the hunter's own, which is Eastern statewide.
- Coyote and raccoon: inside the 30/30 rule, with the night allowances as note text (standing ruling). Woodchuck and the other "unrestricted" species: the same 30/30 rule with a note, per open question 3.
- No `siteRules`: there is no drawn land (section 6). Umbagog's night ban, the Fis 306.01 closures, Wilcox Point and the Governor's/Long Island weekday limits are note text.
- `sources`/`watch` map to section 8.

**Needs something new**
- Nothing is needed for hours. Every New Hampshire hour is a sun offset, a statewide noon close, or a statewide dated 2 p.m. open.
- Optional, **zone-scoped-override**, only if the page should report "season open here". Duck zones and WMUs are highway-bounded polygons that cut counties. Examples: deer firearms ends Nov. 29 in WMU A vs Dec. 6 elsewhere; fall shotgun turkey runs only in eight WMUs; bear dates vary by WMU. Hours are identical everywhere, so this is a season-window need, not an hours need. I recommend not building it for New Hampshire.

## 11. Verification pass (independent, 2026-12-06)

**What I opened and how.** I re-read every cited source myself and did not rely on the researcher's quotes. HTML was converted to text with tags stripped (Fis and Res files as windows-1252). The digest was read with `pdftotext` twice, once in layout mode and once in reading order, and split on form feeds so PDF page numbers are exact. Every PDF page I cite was matched to its printed footer (printed page = PDF page − 2 holds). Scripts were kept in a scratch folder, and nothing was written to the sources folder.
- **Sections 1–4:** every VERIFIED claim was checked, none sampled. **Section 5:** all 30 rows were checked against both the Fis rule and [DIG]. **Section 6:** every claim was checked, including the GIS metadata, which I re-queried live.
- **49 CFR 71:** re-fetched from the eCFR versioner (2026-12-03) and byte-identical to `cfr49-71.xml`. §71.3 puts only 52°30′–67°30′ W (and excludes Maine) in the Atlantic zone. §71.4 makes everything west of 67°30′ W Eastern. §71.5 has subsections (a) Minnesota-Michigan-Wisconsin, (b) Indiana-Illinois, (c) Kentucky, (d) Tennessee, (e) Georgia-Alabama, (f) Florida and (h) municipalities. "Hampshire" does not occur in part 71. The eCFR versions API gives part 71's last amendment as 2016-10-17. Section 2 stands.
- **Sun arithmetic:** recomputed with my own NOAA implementation (−0.833°) and cross-checked against the app's engine (`shooting-hours-engine.js` `sunTimes`, run on a copy). The two agree to the second. The USNO API could not be reached (DNS failure), so there is no third-party check.
- **Dates:** I recomputed every ✓ date formula in section 5 and the section 4 pheasant days, and all of them are correct. Oct. 1, 2026 is a Thursday. The last weekend of September is Sept. 26–27. The second Wednesday of November is Nov. 11, so the firearms season runs Nov. 11–Dec. 6 (26 days) and to Nov. 29 in WMU A (19 days). Muzzleloader is Oct. 31–Nov. 10. Youth deer is Oct. 24–25. The third Saturday of October is Oct. 17, so moose runs Oct. 17–25 and fall shotgun turkey Oct. 12–18. May 1, 2027 is a Saturday, so the youth turkey weekend is Apr. 24–25. The last regular close is Sun. Jan. 17, 2027, so the veteran weekend is Jan. 23–24. DST ends Nov. 1, 2026 and starts Mar. 14, 2027. The 2027 firearms opener is Nov. 10, 2027.

**Disputed claims**

1. **§1 derived (and §9 q7): "My Concord times match the printed table within 1 minute on every date I checked … Sept. 15 table 6:25/6:58, mine 6:24/6:58 … May 31, 2027 table 5:10/8:17."**
   - Correct NOAA values for Concord (43.207°N, 71.538°W) are Sept. 15 sunrise 6:25:47 and sunset 6:56:05 EDT. The table's 6:58 sunset is therefore about 2 minutes late, not a match.
   - Across the whole table, Sept.–Nov. sunsets run 1.0–2.3 minutes later than computed. Sunrises (−0.9 to +0.4), December sunsets (−1.1 to +0.7) and May (−1.5 to +0.9) are within about 1 minute. Other spot checks: Oct. 20 table 5:57 vs computed 5:55:05; Nov. 15 table 4:23 vs 4:21:53.
   - The May 31, 2027 row reads "5:10 8:18" ([DIG] p. 39, PDF 41: "31 … 5:10 8:18"); 5:10/8:17 is the May 30 row. Computed May 31 is 5:09:41/20:18:27.
   - So −0.833° does not reproduce the table within 1 minute in autumn. The table's fall sunsets are biased late, which strengthens the sheet's local-sun recommendation.
2. **§1 derived (and §9 q1): "Local sun differs from Concord by up to about 8 minutes"; "Pittsburg … Dec. 21 … sunset −8"; "about 8 minutes past local legal light".**
   - With Pittsburg village (45.051°N, 71.392°W), Dec. 21 comes out sunrise +6.0 and sunset −7.2, not −8. The May 31 figures (−7.1/+5.9) match the sheet.
   - The state's northern tip (about 45.305°N, 71.084°W, also in Pittsburg) reaches −9.4 minutes against computed Concord at the December sunset and the late-May sunrise. Against the printed table it reaches −9.5 minutes (sunset Dec. 3).
   - Other extremes against the table: SW corner (42.727°N, 72.557°W) up to +6.8; Seabrook up to −5.5 (sunset Sept. 4).
   - The worst case is therefore about 9½–10 minutes, not 8. Hinsdale (+2 to +5) and Seabrook against computed Concord (−2 to −4) hold.
3. **§6: "Governor's Island … and Long Island … are permit-only archery/crossbow deer islands."**
   - Governor's Island is bow and arrow only. [FIS300] Fis 301.031(c): "Persons shall only take additional deer by bow and arrow on Governor's Island, Town of Gilford". (c)(7): "in accordance with the manner and methods for taking deer with bow and arrow as specified in Fis 301.041".
   - Only Long Island allows crossbow (Fis 301.032(j): "The open season for taking deer by bow and arrow or crossbow…").
   - This does not affect hours.

Everything else in sections 1–6 was confirmed as worded, with the right game, open and close, dates, WMU and zone lists, clock and page. Two small exactness notes, which are not disputes:
- §4's "only hunting hits [for Saturday/Sunday] are the islands": Fis 300 also uses weekday names in the moose opener (Fis 301.07(c), "third Saturday") and the pheasant table. Neither is a closure.
- §3's coyote night permit: Fis 303.06(c) also allows, for hunting over bait, "a permit described in Fis 1102.04 or Fis 307.05".

**Could not re-open (not disputes)**
- https://www.wildlife.nh.gov/hunting-nh/dates-and-seasons and https://www.wildlife.nh.gov/hunting-nh answered HTTP 403 again today. I did not try to get around it. I used Internet Archive copies instead:
  - a newer copy of the dates page, 2026-10-21 (`/web/20261021020026id_/…/dates-and-seasons`), whose text is the same as the 2026-10-03 copy, including the stale "April 25-26, 2026" and "October 18- October 26, 2025" lines;
  - a copy of the hunting hub from 2026-12-04 (`/web/20261204014635id_/…/hunting-nh`), whose "New Hampshire Hunting Digest / See Digest" link goes to `https://www.eregulations.com/newhampshire/hunting`, with no update or correction notice on the page.
- www.huntnh.com/hunting/publications.html (the digest's "check for updates" page) also could not be re-opened.
- The USNO sun API (aa.usno.navy.mil) did not resolve, so the sun figures have no third-party check.

**Omissions found** (hours-related text in the official sources that the sheet does not mention)
1. **Dispatching wounded big game outside legal hours.**
   - [FIS300] Fis 311.03(i): "During legal hunting hours, the hunter or licensed tracker shall euthanize the wounded big game animal…". (k): "Outside of legal hunting hours or outside the open season, only the licensed tracker shall euthanize wounded big game animals and only with a handgun of no less than .35 caliber."
   - (b)(1)–(2): leashed tracking is allowed "until midnight the day immediately following the last day of the appropriate hunting season" and "During the day or at night".
   - [DIG] p. 12 (PDF 14) makes it unlawful to "Dispatch a wounded deer, bear, moose, turkey, or other game animal that is not permitted to be taken at night with a firearm, unless you are a licensed dog tracker."
   - This is note text for the deer, bear, moose and turkey rules.
2. **Regulated shooting areas set their own shooting hours.** [FIS800] Fis 808.05: "Each regulated shooting area shall establish rules for the regulated shooting area including: (a) Shooting hours; …" (ss by #14558, eff 4-21-26). This qualifies §6's "no New Hampshire land has different daily shooting hours". These are permitted private preserves of 50–500 acres (Fis 808.03), not public land. Note text, not drawn land.
3. **Crop-damage permits set their own daily times, including night.**
   - Fis 304.03(h) (pre-damage deer kill permits): "The dates seasonally and the times daily when deer may be taken under this permit shall be determined by the executive director based on the type of crop being damaged and safety considerations associated with shooting at night."
   - Fis 304.04(g) (wildlife depredation permits) has the same wording.
   - These are permit-holder exceptions outside the hunting hours, and do not apply to the general public.
4. **The digest states hours for the veteran weekend (relevant to §9 q4).** [DIG] p. 30 (PDF 32) season table: "Veteran & Active Military Weekend … Statewide: January 23 & 24, 2027 Same as regular season". The youth waterfowl weekend row reads the same. Fis 1204.04(g) says only that "Bag and possession limits for each species shall be the same as during regular season". So the rule is still silent on hours, but the digest's "Same as regular season" supports the sheet's recommendation.
5. **Sporting-club youth pheasant events** (dates, not hours). [FIS1200] Fis 1205.01(m): events "may be held Saturday and Sunday on the 2 full weekends in September immediately prior to September 29th". Derived: Sept. 29, 2026 is a Tuesday, so the weekends are Sept. 19–20 and 26–27, 2026. The sheet's pheasant `season` list has only Sept. 26–27.
6. **Glenn Cove and the Great Bay Discovery Center** (a closure, not hours). Fis 906.01(b): "Hunting and trapping shall be prohibited, except waterfowl hunting from the shoreline is permitted." This is missing from §6's closure summary.
7. **Not hunting rules, listed for completeness:**
   - RSA 208:8-a, I makes any use of artificial light "from September 1 through December 31 to illuminate, jack, locate or attempt to locate wild birds or wild animals" a violation, with taking raccoons under RSA 210:2 as an affirmative defense (II). The sheet cites only I-a.
   - Fis 305.01 bans night dog training except for raccoon.
   - Res 7300 has after-dark rules for sleeping in vehicles, beaches and bicycles in parks, which are not hunting rules.

I searched all of RSA 207, 208, 209, 209-A and 210; Fis 300, 800, 900, 1100 and 1200; Res 7300; and the full digest for "sunrise", "sunset", "shooting hours", "legal hours", "hunting hours", "daylight", "daytime", "a.m.", "p.m.", "noon", "Sunday" and clock times. RSA 207:3, I is the only statutory hours rule. The only species hours in Fis 300 are 301.03(b), 302.01(e), 302.04(d), 302.05(c), 302.06(d), 302.061(d), 302.07(c), 302.08(c), 302.09(c), 302.11(a) and 303.06(a), all of them in the sheet. Every other hit is one of the items above or an office, registration or campground time.

**Edition check per main source**
- **[DIG]:** on 2026-12-06 the alias https://www.eregulations.com/newhampshire/hunting/pdf redirects (302) to `/assets/docs/resources/NH/26NHHD_LR2.pdf` (Content-Length 14,046,308; Last-Modified Wed, 09 Sep 2026). I downloaded it, and it is byte-identical to the saved copy.
  - The cover reads "September 2026–August 2027". The eRegulations landing page says "Last Updated: November 3, 2026" and calls itself "New Hampshire Hunting Regulations 2026-27".
  - The agency hub's latest archive copy (2026-12-04) links "See Digest" to that page.
  - Verdict: the edition in force.
- **[EREG] sunrise page:** live today, "Last Updated: August 27, 2026". All 306 times are the same as [DIG] p. 39.
- **[FIS300], [FIS1200], [FIS900], [FIS1100], [FIS800], [RES]:** re-downloaded today from gc.nh.gov, and all are byte-identical to the saved copies. Fis 300 Last-Modified is 2026-08-20.
  - The newest source notes are Fis 302 "eff 4-18-26" and Fis 808.05 "eff 4-21-26", and the 2026-27 digest dates agree with the rule text throughout.
  - The N.H. Rulemaking Register was not checked, so a filing adopted after Aug. 20, 2026 and not yet merged into gc.nh.gov is not ruled out (as the sheet already says in §7).
- **[RSA] 207, 208, 209, 209-A, 210 and 21:** re-downloaded today and all byte-identical. RSA 207:3's latest source note is "2025, 21:1, eff. July 13, 2025"; RSA 21:36's is "2011, 103:1".
- **[CFR49] and [CFR50]:** re-fetched today and byte-identical.
  - eCFR titles 49 and 50 are "up to date as of 2026-12-03". Part 71 was last amended 2016-10-17 and §32.48 on 2023-10-30 (88 FR 74065). §20.133 cites 91 FR 55815, Aug. 31, 2026.
- **[NHFG-ARCH]:** the live page is blocked (403). The archive copies are agency pages, not the regulations themselves, and nothing hours-related depends on them.
- **[GIS]:** re-queried live. The NHFG layer has 127 features, copyright "NH FIsh and Game Department, November 3, 2025", and data last edited 2026-10-08. Adams Point (Durham, L) and Herbert L. Webster (Canaan, G1) are present. The saved FWS query has the same per-refuge counts as the sheet (Great Bay 2 + 1 = 3).

## 12. Live check from hand downloads (2026-12-07)

The owner saved the 2026-27 hunting digest, the live Dates and Seasons page and the Wildlife Management Units page on 2026-12-07 (`shooting-hours-sources/NH/hand/`). The digest is byte-identical to the saved copy. The live Dates and Seasons page carries the same dates as the 2026-10-03 archive copy (every date on the page compared). Nothing changes.

## Top-up 2026-12-08 (zone job, ruling B16)

- **VERIFIED: the zone layer.** NH Fish and Game "NH_Waterfowl_Hunting_Zones" (`services8.arcgis.com/hg1B9Egwk1I5p300/arcgis/rest/services/NH_Waterfowl_Hunting_Zones/FeatureServer/0`, edited 2026-10-20), four features by `ZONE`: COASTAL, CONNECTICUT RIVER, INLAND, NORTHERN.
- **VERIFIED: three season zones, four drawn.** Fis 302.04(b) (fis300.html): "(1) Coastal zone ... (2) Northern zone - That area of the state east of the Connecticut River zone and north of the inland zone ... (3) Inland zone - The remaining portion of the state including the Connecticut river zone as specified in RSA 209:5-a." RSA 209:5-a, II (rsa-209.html): "The Connecticut River zone in New Hampshire shall include that portion of New Hampshire lying west of the line defined by New Hampshire Route 63 from the Massachusetts border north to Route 12; Route 12 north to Route 12-A; Route 12-A north to Route 10; Route 10 north to Route 135; Route 135 north to U.S. Route 3; U.S. Route 3 north to the intersection with the Connecticut River." RSA 209:5-a, I: Vermont residents with a Vermont waterfowl licence may take migratory game birds, except woodcock and snipe, in that zone, if Vermont returns the right. [DIG] p. 30 prints one column "INLAND & CT. RIVER ZONE". So the fourth feature is the RSA 209:5-a zone, with the Inland dates.
- **VERIFIED: the layer against the text** (Census 2023 Gazetteer place points; km to the layer's line between the two zones): Coastal/Inland, highway 108 and 85: Newmarket 0.2, Newfields 0.2, Durham 0.8, Dover 0.7; Northern/Inland: Ashland 0.0 (I-93 exit 24, route 3), Center Sandwich 0.3 (route 113), Conway 0.6 (route 16 to 302); Connecticut River/Inland: Hinsdale 0.5 (route 63), Walpole 0.6, North Walpole 0.4, Charlestown 0.1 (route 12), Hanover 0.4 (route 10); Connecticut River/Northern: Woodsville 0.6 (route 10 to 135), Lancaster 0.2, Groveton 0.7, Colebrook 0.1 (U.S. route 3).
- **VERIFIED: the days each zone is open** ([DIG] p. 30): Northern ducks Oct. 2-Nov. 30, brant Oct. 2-31, falconry Dec. 1, 2026-Jan. 12, 2027; Inland and Ct. River ducks Oct. 13-Nov. 11 and Nov. 25-Dec. 24, brant Oct. 13-Nov. 11, falconry Nov. 12-24 and Dec. 25-Jan. 23; Coastal ducks Oct. 6-12 and Nov. 26-Jan. 17, brant Oct. 6-12 and Nov. 26-Dec. 18, falconry Jan. 27-Mar. 10 (printed "2026", the misprint already in section 5); youth Sept. 26-27 and veteran and active military Jan. 23-24 statewide. Footnote D: "These special waterfowl hunting days apply to hunters licensed in New Hampshire only. Hunters may hunt the Connecticut River Zone but must launch from New Hampshire."
- **No land added**: the punch rows (NH1, NH2) call for none.

## Season audit fixes 2026-12-09

- `fallturkey`: WMU A closes Dec. 8 (digest p. 26: "Sept. 15-Dec. 8, 2026, A"). No official WMU layer is drawn, so a question `wmu` (first answer WMU A, the stricter) closes Dec. 9-15 for it.
- `waterfowl`: NOT changed. Inland Nov. 12-24 is a falconry-only stretch already carried as a tell ("Falconry season: ... the gun season is closed"), the same convention as youth-only days.
- Not in the list, same shape: deer archery also closes Dec. 8 in WMU A (digest, "Any deer Sept. 15-Dec. 8"); the `deer` rule was not touched.

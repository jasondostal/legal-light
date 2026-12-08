# Nebraska: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-05. Every point is tagged **VERIFIED** (I opened the official source in this session; URL, page or section, and a short quote given) or **UNVERIFIED**.

## Sources and how they were read

- **[SGW]** NGPC, *2026-2027 Small Game & Waterfowl Guide* ("Seasons starting fall 2026"). Digital edition https://digital.outdoornebraska.gov/i/1545976 ; PDF pulled from that flipbook's own "Download PDF" link (https://content.cdntwrk.com/files/aT0xNTQ1OTc2JnY9MiZpc3N1ZU5hbWU9MjAyNi0yNy1zbWFsbC1nYW1lLWFuZC13YXRlcmZvd2wtZ3VpZGUmY21kPWQmc2lnPWQ2ZjE2NGYyZGE5ZDNiMjgyODAwNTg4MGUxNDdkOWU2). 56 pp; PDF created 2026-07-23, modified 2026-11-17. Printed page = PDF page. (The cover's text layer also carries a stray hidden "2023-2024" string next to "2026-2027".)
- **[BG]** NGPC, *2026 Big Game Guide* (deer, antelope, elk, bighorn sheep), https://digital.outdoornebraska.gov/i/1544968 (PDF via the same flipbook mechanism). 56 pp; created 2026-05-14, modified 2026-06-04. Printed page = PDF page up to p. 26; four unnumbered application-form pages follow, so later citations read "p. 33 (PDF 37)".
- **[TG]** NGPC, *2026 Turkey Guide* (spring 2026 and fall 2026), https://digital.outdoornebraska.gov/i/1541327 . 28 pp; created 2025-11-13. Printed page = PDF page. **No 2027 turkey guide exists yet**: the flipbook archive (48 issues, listed 2026-12-05) has none.
- **[C06-1]** Commission Order C06-1, "Coot, Duck, Goose, and Crow Hunting", "Last Approved Date: March 20, 2026" (PDF created 2026-03-20). Official URL https://outdoornebraska.gov/wp-content/uploads/2026/03/CO6-1_FINAL_Waterfowl-Orders-2026.pdf . **outdoornebraska.gov answers every automated request with a Cloudflare 403** (curl with a browser UA and WebFetch both refused; the Chrome extension was not connected). The text was read from the Internet Archive's raw capture of that exact official URL (capture 2026-04-07, `id_` mode, so the original bytes). Treat order quotes as **VERIFIED-via-archive**.
- **[C03]** Commission Order C03, "Antelope, Deer, and Elk Hunting", "Last Approved Date: April 17, 2026"; official URL .../uploads/2026/04/2026-CO3-Deer-Antelope-Elk-FINAL.pdf ; read via archive capture 2026-05-13. VERIFIED-via-archive.
- **[C05d]**, **[C02d]** the **35-day proposed** (pre-adoption, redlined) drafts of Orders C05 (game birds, furbearers, rabbit, squirrel) and C02 (turkey), PDFs created 2026-05-08; official URLs .../uploads/2026/05/CO5-35-day-Game-Birds.pdf and .../CO2-35-day-Turkey.pdf ; read via archive captures 2026-05-13/14. **The adopted June 2026 versions were not found** in the archive. These are drafts, not law; I cite them only where the guide agrees.
- **[ATLAS]** NGPC, *2026-27 Nebraska Public Access Atlas* (December edition), https://digital.outdoornebraska.gov/i/1547878 . 132 pp; PDF created 2026-12-03; cover "Valid through July 31, 2027". Added in a second pass on 2026-12-05 from a hand download.
- **[NAC]** Nebraska Administrative Code from the Secretary of State's official rules system, https://rules.nebraska.gov (JSON API `https://rules.nebraska.gov/api/chapter/{id}`). **The lead "Title 163" is out of date: hunting rules are now Title 166 "Wildlife Regulations"** (Title 163 is Administration). Read: 166 NAC 1 (eff. 2026-10-24), 2, 3, 5, 6, 9 (falconry), 18, 19 (area-specific), 20 (mountain lion, eff. 2026-10-24); 167 NAC 3 (parks hunting); 169 NAC (state game refuge boundaries, eff. 2026-09-23).
- **[NRS]** Nebraska Revised Statutes, https://nebraskalegislature.gov/laws/statutes.php?statute=37-514 (and 37-202 to 37-247, 37-314, 37-559, 37-708).
- **[CFR49]** 49 CFR 71.7-71.8, eCFR API point-in-time 2026-12-01 (section unchanged since 2016-10-17).
- **[CFR50]** 50 CFR 32.46 (Nebraska refuges), eCFR 2026-12-01 (last amended 89 FR 88167, Nov. 7, 2024).
- **GIS**: NGPC's ArcGIS Online organization `services5.arcgis.com/IOshH1zLrIieqrNk` (owner NGPC.GISAdmin); USDOT/BTS NTAD time zones; USFWS interest boundaries. URLs in section 6.

Where the guide and an order disagree, **the Commission Order is the legal text**. Each NAC chapter says so for its species, e.g. 166 NAC 6 001: "For rules regarding season dates, bag limits, hunting zones, and Conservation Orders, see Nebraska Game and Parks Commission Order C06-1"; 166 NAC 5 001 sends "season dates, bag limits, possession limits, open areas and shooting hours" to Order C05. The guides call themselves advisory: [SGW] p. 3 "This guidance document is advisory in nature but is binding on an agency until amended by such agency" (Neb. Rev. Stat. 84-901.03).

---

## 1. How Nebraska turns the sun into legal time

**The headline: the guide prints a reference-city table with a longitude correction, while every legal text says only "sunrise"/"sunset".**

- **VERIFIED**: the Small Game & Waterfowl guide prints a Kearney table and a correction rule. [SGW] p. 38, "Sunrise/Sunset Schedule for Kearney": "This schedule applies to any point in Nebraska that is due north or due south of Kearney. For each 9 miles west of Kearney, add 1 minute. For each 9 miles east of Kearney, subtract 1 minute. It is a hunter's responsibility to be aware of legal shooting hours for game they are hunting." The table covers **Sept. 1, 2026 to Feb. 28, 2027** only, credited "U.S. Naval Observatory", footnoted "Daylight Savings Time ends at 2 a.m. Sunday, Nov. 1, 2026", and adds: "Scan to QR code at the right to create sunrise/sunset tables for your location from the U.S. Naval Observatory's site."
- **VERIFIED**: the table is the **only** one. [BG] and [TG] have no sunrise table (full-text search for "rise", "Kearney", "Naval": none). Big game and turkey hours are stated only as sunrise offsets ([BG] p. 33 (PDF 37); [TG] p. 8).
- **VERIFIED**: the legal texts say only "sunrise"/"sunset", with no table, reference city or definition. Examples: [C06-1] C06-1.01A4 "Shooting Hours: 30 minutes before sunrise to sunset."; [C03] C03.01 "Shooting Hours: 30 minutes before sunrise to 30 after sunset."; 166 NAC 20 001.06 "Shooting Hours: Sunrise to sunset." The Game Law definitions (Neb. Rev. Stat. 37-202 to 37-247, each opened) define neither sunrise nor sunset nor any clock.
- **VERIFIED (my arithmetic, not a source claim): the 9-mile correction is physically wrong by about 30%.** At Nebraska's latitudes one minute of solar time is 0.25 deg of longitude, about **13.1 statute miles at 41 N** (12.9 at 42 N). Applying "1 minute per 9 miles" at Kearney's latitude gives:
  - Wyoming line (104.05 W): the table rule says +28.9 min; the true shift is +19.9 min, so the rule runs about **9 min late**.
  - Omaha (95.94 W): rule −18.3 min vs true −12.6 min, about **6 min early**.
  - Missouri River at the southeast corner (95.31 W): rule −22.0 vs true −15.1, about **7 min early**.
  
  North Dakota's equivalent rule (1 min per 12.5 miles at 47 N, true value about 11.8) is far closer. The Nebraska rule also says "due north or due south", which ignores the latitude change across the state's 3 degrees of latitude.
- **VERIFIED (my computation): the printed Kearney values match a standard sun at Kearney** (40.70 N, 99.08 W) to within my approximate algorithm's ±2 min, for example Dec. 1 7:41/5:10 printed vs 7:41/5:11 computed, **except two printing errors**:
  - **Nov. 1-4 sunsets are printed in daylight time.** Printed 6:32, 6:31, 6:30, 6:29; computed standard-time values are about 5:34-5:31. The sunrises flip to standard time on Nov. 1, as they should; the sunsets flip only on Nov. 5 (printed 5:28). Read literally, the table would put the Nov. 1-4 waterfowl close **an hour after sunset**.
  - Sept. 7 sunrise is printed "7:9" (presumably 7:09).
- **VERIFIED (absence)**: nothing in [SGW], [BG], [TG], the orders or the NAC says which clock the Kearney table is in, or what Mountain-time hunters should do. Kearney is in Central time and the printed times are Central clock times (daylight time through Oct. 31). See section 2.
- **UNVERIFIED (interpretation)**: which binds, the Kearney table plus 9-mile rule, or the true local sun? The orders say "sunrise" and the guide calls itself advisory, which points to local sun. On the other hand the table is NGPC's only stated method, and the same page points hunters to USNO tables "for your location". No Nebraska text settles it. **Human ruling needed** (section 9, Q1).

## 2. Time zones

- **VERIFIED**: Nebraska is split Central/Mountain. [CFR49] 71.7(c) "Nebraska": "From the junction of the west line of Tripp County, South Dakota with the South Dakota-Nebraska boundary west along that boundary to the west line of R. 30 W.; thence south along the range line between Rs. 30 and 31 W. ... thence southerly along the range line to the north line of Thomas County; thence westerly along the north line of Thomas County to the west line of Thomas County; thence south along the west line of Thomas County to the north line of McPherson County; thence west along the north line of McPherson County to the west line of McPherson County; thence south along the west line of McPherson County to the north line of Keith County; thence east along the north line of Keith County to the west line of Lincoln County; thence south along the west line of Lincoln County to the north line of Hayes County; thence west along the north lines of Hayes County to the west line of Hayes County; thence south along the west line of Hayes and Hitchcock Counties to the Nebraska-Kansas boundary." Between the state line and Thomas County the line follows township, range and section lines (R. 30/31 W., with jogs at T. 33, 32, 31, 30-29, 28, 27-26 N.). §71.8: Mountain is "west of the boundary line" in §71.7.
- **UNVERIFIED (derived by me from the §71.7 text; no source gives a county list)**: **Mountain-time counties (18 whole + part of 1)**: Arthur, Banner, Box Butte, Chase, Cheyenne, Dawes, Deuel, Dundy, Garden, Grant, Hooker, Keith, Kimball, Morrill, Perkins, Scotts Bluff, Sheridan, Sioux, and **western Cherry**. Every other county, including Thomas, McPherson, Lincoln, Hayes and Hitchcock, is Central.
- **Cherry County is cut by the line. VERIFIED** that the line runs through it on township/range lines (the §71.7 quote above: from the South Dakota line south along R. 30/31 W. to Thomas County's north line, which is Cherry's south edge in that stretch). **VERIFIED** against the USDOT/BTS time-zone polygon (queried points): Valentine (−100.55, 42.87) → "Central"; (−101.6, 42.5) and (−100.95, 42.3) in western/south-central Cherry → "Mountain". The line sits at about 100.9 W, so roughly the western 60% of Cherry County is Mountain (my estimate). Fort Niobrara NWR and Valentine (the county seat) are on the Central side. **No other county is cut.** Every other segment of the line follows whole county lines.
- **VERIFIED**: a federal time-zone polygon exists: USDOT/BTS NTAD "Time Zones", https://services.arcgis.com/xOi1kZaI0eWDREZv/arcgis/rest/services/NTAD_Time_Zones/FeatureServer/0 (fields `zone`, `utc`; owner USDOT_BTS; "updated January 05, 2023"). It reproduces the Cherry split.
- **How the regulations treat the split**:
  - **VERIFIED (absence)**: no hours rule anywhere is pinned to one zone. Every daily rule is a sunrise/sunset offset (section 3), so under a local-sun model the zone only changes how the instant is displayed.
  - **VERIFIED**: clock times in the rules are for permit sales and paperwork only, and each names its zone: "10 a.m. Central time" sales ([BG] p. 6); "1 p.m. CST" turkey application (166 NAC 2 001.01A1); "5 p.m. local time" for landowner elk applications (166 NAC 3 001.02B1a); deer check-in "prior to 1:00 p.m. of the day following the close of the season" (166 NAC 1 001.01B13, zone unstated). None is a shooting hour.
  - **UNVERIFIED (consequence)**: under the Kearney-table model the zone matters. The table gives Central clock times, and NGPC never tells Mountain-time hunters to subtract an hour (North Dakota's guides do say their table is Central statewide).
- **UNVERIFIED**: DST is observed in both zones. Only the table footnote is sourced ("Daylight Savings Time ends at 2 a.m. Sunday, Nov. 1, 2026", VERIFIED [SGW] p. 38). DST 2027 starts Mar. 14, inside the light-goose order and before spring turkey, and the table does not cover either.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, mergansers, coots (all zones) | 30 min before sunrise | sunset | **VERIFIED** [C06-1] C06-1.01A4, C06-1.01B4 "30 minutes before sunrise to sunset."; [SGW] p. 17 |
| Early teal (Sept. 5-13, 2026) | 30 min before sunrise | sunset | **VERIFIED** [C06-1] C06-1.01F6; [SGW] p. 16 "Shooting Hours: 30 minutes before sunrise to sunset". **Not sunrise**: unlike IN/IA/OH, Nebraska's teal season uses full waterfowl hours. |
| Youth / veteran & active-duty waterfowl days | 30 min before sunrise | sunset | **VERIFIED** [C06-1] C06-1.01E7; [SGW] p. 22 |
| Dark geese, white-fronted geese, light geese (regular season) | 30 min before sunrise | sunset | **VERIFIED** [C06-1] C06-1.01C1f (light), C06-1.01C4 (all geese); [SGW] pp. 21-22 |
| Light Goose Conservation Order (Feb. 10-Apr. 5/15, 2027) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [C06-1] C06-1.02A1g "30 minutes before sunrise to 30 minutes after sunset."; [SGW] p. 23 |
| Crow | 30 min before sunrise | **60 min after sunset**, *except during waterfowl seasons*: waterfowl hours (close at sunset) | **VERIFIED** [C06-1] C06-1.01D2 "Hours Open: 30 minutes before sunrise to 60 minutes after sunset except during waterfowl seasons when hours are concurrent with waterfowl shooting hours."; [SGW] p. 11 same. **UNVERIFIED**: whether "during waterfowl seasons" means any waterfowl season open anywhere in the state, or one open at the hunter's spot. During the light goose order the "waterfowl hours" would themselves be sunset+30. |
| Dove (mourning, white-winged, Eurasian collared), snipe, rail, woodcock | 30 min before sunrise | sunset | **VERIFIED** [SGW] p. 8 "Small Game Shooting Hours – 30 minutes before sunrise to sunset (except crow)"; [C05d] C05.01A4, B4, C04, D4 (draft, same). **No noon dove opener**: VERIFIED absent from [SGW] and [C05d]. |
| Eurasian collared-dove, Oct. 31-Aug. 31 (year-round species) | 30 min before sunrise | sunset | **VERIFIED** [C05d] C05.01D4 covers "all legal species"; [SGW] p. 10 season line |
| Pheasant, quail, partridge, prairie grouse (incl. youth season) | 30 min before sunrise | sunset | **VERIFIED** [SGW] p. 8; [C05d] C05.01E4, F4, G4, H4. **No late-morning pheasant opener** (contrast SD's 10 a.m. and IA's 8 a.m.): VERIFIED absent. |
| Cottontail, squirrel, jackrabbit | 30 min before sunrise | sunset | **VERIFIED** [SGW] p. 8 (small game statement); [C05d] C05.01I4, J4. Jackrabbit hours not in the C05 draft (jackrabbit is not in its section list): **UNVERIFIED** in the order, covered only by the guide's general small-game line. |
| Deer (archery, Nov. firearm, muzzleloader, Oct./late antlerless, youth, landowner, special landowner) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [C03] C03.01; [BG] p. 33 (PDF 37) "It is legal to hunt big game 30 minutes before sunrise to 30 minutes following sunset." Same for every weapon. |
| Antelope, elk | 30 min before sunrise | 30 min after sunset | **VERIFIED** [C03] C03.01 (covers "Antelope, Deer, Elk"); [BG] p. 33 (PDF 37) |
| Bighorn sheep (Dec. 1-22, 2026) | 30 min before sunrise | 30 min after sunset | **VERIFIED** only via [BG] p. 33 (PDF 37) "big game" statement; Order C14 not read (**UNVERIFIED** in the order) |
| Deer depredation seasons (by Secretary's order) | 30 min before sunrise | 30 min after sunset | **VERIFIED** 166 NAC 1 001.08B8c |
| Spring turkey | 30 min before sunrise | sunset | **VERIFIED** [TG] p. 8 "For both spring and fall seasons, shooting hours are 30 minutes before sunrise to sunset."; [C02d] C02.01F. Sub-rule, VERIFIED: "It is unlawful to take or attempt to take any turkey perched in a tree before sunrise" ([TG] p. 8; 166 NAC 1 001.01B8). |
| Fall turkey (Oct. 1-Nov. 30, 2026; now over) | 30 min before sunrise | sunset | **VERIFIED** [TG] p. 8; [C02d] C02.02E |
| Mountain lion (Jan. 2-end Feb., 2027, if held) | **sunrise** | sunset | **VERIFIED** 166 NAC 20 001.06 "Shooting Hours: Sunrise to sunset." (chapter effective 2026-10-24). Not in any guide. |
| Furbearers: raccoon, opossum, red and gray fox, bobcat, badger, mink, weasel, striped skunk (hunting and trapping); beaver, muskrat, otter (trapping) | **no daily hours** ("24 hours a day") | — | **VERIFIED** [SGW] p. 12 "For all furbearers, hunting and trapping hours are 24 hours a day (12:01 a.m. on opening day)."; [C05d] C05.02B "All hours, except opens at 12:01 a.m. opening day." |
| Coyote, prairie dog, porcupine, woodchuck (nongame) | no hours | — | **VERIFIED** [SGW] p. 11: "Nongame may be hunted statewide, year-round, with no bag or possession limits" (no hours stated anywhere). Landowners may kill predators damaging property without a permit (Neb. Rev. Stat. 37-559, VERIFIED). |
| Night hunting / lights | allowed on foot for unprotected species and listed furbearers; no lights from vehicles or boats | — | **VERIFIED** [SGW] p. 15 "Artificial lights may be used only while hunting on foot to take unprotected species, including coyotes and the following furbearers: badger, bobcat, gray fox, long-tailed weasel, mink, Virginia opossum, raccoon, red fox and striped skunk. They may not be used ... from or attached to a vehicle or boat." Statute 37-514(1) bars hunting with a light "attached to or used from a vehicle or boat" while holding a firearm or bow (VERIFIED). Night-vision and projected-light sights are banned for game animals and game birds (166 NAC 1 001.01B3, VERIFIED). |
| Falconry, upland and small game (Sept. 1-Mar. 31) | 30 min before sunrise | sunset | **VERIFIED** 166 NAC 9 001.03C "HOURS OPEN EACH DAY: 30 minutes before sunrise to sunset." (other hours "only with written permission from the Commission") |
| Falconry, migratory birds | 30 min before sunrise | sunset | **VERIFIED** 166 NAC 9 001.04B |
| Dog training (pen-raised birds) | "session ... defined as sunrise to sunset" | | **VERIFIED** 166 NAC 1 001.02B1d; [SGW] p. 29 |
| General rule | no take outside legal hours | | **VERIFIED** [SGW] p. 29: unlawful to harvest "game birds or game animals or falconry except during the legal shooting or falconry hours" |

## 4. Date-dependent exceptions (2026-27)

- **VERIFIED**: there are **no noon openers, opening-day late starts or weekday rules** in [SGW], [BG], [TG], [C06-1], [C03], [C05d], [C02d] or 166 NAC 1-20. Every season keeps the same daily hours from opening day to close.
- **VERIFIED**: **Light Goose Conservation Order**, from Feb. 10, 2027: close moves to sunset+30 ([C06-1] C06-1.02A1g). It starts "the first day after the termination date of the Platte River Unit (C06-1.01C2b(1)) dark goose season" (C06-1.02A1b(1), c(1), d(1)). Dark goose season ends Feb. 9, 2027, so the order starts Feb. 10 (matches [SGW] p. 23).
- **VERIFIED**: **Crow** close flips between sunset+60 and sunset depending on whether "waterfowl seasons" are open ([C06-1] C06-1.01D2). Crow is open Oct. 10-Dec. 10, 2026 and Jan. 9-Mar. 11, 2027 ([SGW] p. 11), and both windows overlap duck, goose and light-goose order dates that differ by zone.
- **VERIFIED**: **Platte River closures by date and distance** (closures, not hours). [C06-1] C06-1.02A1b(3)-(4) for the Rainwater Basin Zone during the light goose order: no light goose hunting "within 0.5 mile of an area bounded by the outermost channel with flowing water on the north and south sides of the Platte River" Feb. 10-17 (Spur 10D/Shelton to NE 14), Feb. 18-Mar. 4 (Spur L24B/Overton to NE 14), Mar. 5-Apr. 5 (US 281 to NE 14), and "within 3.0 miles" Mar. 5-Apr. 5 (Overton to US 281). West Zone, C06-1.02A1c(2): 3.0 miles, "for that portion of the Platte River lying south of Interstate 80", Mar. 5-Apr. 5, Overton to US 281. The same Feb. 10-17 and Feb. 18-Mar. 4 half-mile closures are written into the Platte River Unit dark goose and white-fronted goose sections (C06-1.01C2b(1), C06-1.01C3a), even though those seasons end Feb. 9 (drafting carry-over; harmless).
  - **Guide/order conflict (the order is the legal text)**: [SGW] p. 23 says West Zone "It is illegal to hunt March 11 - April 5, 2026, within 3 miles". The 2026 order says **March 5**-April 5. The 2025 order (archive, approved 2025-03-21) had "March 11-April 5", so the guide carried the old West Zone date forward. The guide's Rainwater Basin lines carry the new dates but print the year as "**2026**" for a 2027 season.
- **VERIFIED**: **State Recreation Areas are closed to hunting outside "the first Tuesday following Labor Day through conclusion of the Spring Turkey season"** (167 NAC 3 001.05A; [SGW] p. 31). In 2026 that is Sept. 8, 2026 (Labor Day Sept. 7) through May 31, 2027, so SRAs are closed for dove Sept. 1-7 and the first three days of early teal (Sept. 5-7). Two Rivers SRA keeps the same window "except for any special waterfowl season" (167 NAC 3 001.10E). [SGW] p. 16 tells teal hunters to contact NGPC about SRAs.
- **VERIFIED**: **Falconry-only extended duck season, Low Plains, Feb. 25-Mar. 10** (166 NAC 9 001.04F2), same hours (30 min before sunrise to sunset).
- **VERIFIED**: **Mountain lion** Season 1 runs "January 2nd through the end of February", closing "immediately" if the harvest limit or female sub-limit is reached; the Niobrara unit adds an auxiliary season from "the Saturday closest to March 13th through end of March" if quota remains (166 NAC 20 001.02). Hunters must check the season-status line each day (001.10B).
- **VERIFIED**: **Elk antlerless**: "State and Federal public lands are closed to antlerless elk hunting until September 21" ([C03] C03.12B). Dates, not hours.

## 5. 2026-27 season dates

All **VERIFIED** from the guide page cited and checked against the order (✓ = order agrees, by date or formula).

**Duck zones** ([C06-1] C06-1.01A5; [SGW] pp. 17-20 maps only, no boundary text in the guide). **New for 2026: three zones instead of four**: "duck Zone 4 being relabeled to Zone 1. The former Zone 1 is being absorbed into Zone 2" ([SGW] p. 5).
- **Low Plains / High Plains line** (C06-1.01A5a/b): "beginning at the South Dakota-Nebraska border on U.S. Hwy. 183, south on U.S. Hwy. 183 to U.S. Hwy. 20, west on U.S. Hwy. 20 to NE Hwy. 7, south on NE Hwy. 7 to NE Hwy. 91, southwest on NE Hwy. 91 to NE Hwy. 2, southeast on NE Hwy. 2 to NE Hwy. 92, west on NE Hwy. 92 to NE Hwy. 40, south on NE Hwy. 40 to NE Hwy. 47, south on NE Hwy. 47 to NE Hwy. 23, east on NE Hwy. 23 to U.S. Hwy. 283 and south on U.S. Hwy. 283 to the Kansas-Nebraska border." Low Plains lies east of it, High Plains west. (Unchanged from 2025, VERIFIED by text comparison with the 2025 order.)
- **Zone 1** (Low Plains, C06-1.01A5a(1)): a long road-by-road polygon covering the Platte valley from US 283 (Kansas line) east through Dawson, Buffalo, Hall, Hamilton, Merrick, Polk, Butler, Saunders and Cass counties to the Missouri River, plus the Republican/Big Blue/Little Blue southeast, ending "east to the Iowa-Nebraska border; south to the Missouri-Nebraska border; south to Kansas-Nebraska border; west along Kansas-Nebraska border to U.S. Hwy. 283." About 150 named road segments. **Too long to quote; use the GIS layer.**
- **Zone 3** (High Plains, C06-1.01A5b(1)): from the Wyoming line at the Interstate Canal, east along county roads through Scotts Bluff, Morrill, Garden, Keith and Lincoln counties, "south to U.S. Hwy 83 ... east to NE Hwy 47; south to NE Hwy 23; east on NE Hwy 23 to U.S. Hwy 283; south on U.S. Hwy 283 to the Kansas-Nebraska border", then west along the Kansas and Colorado lines back to Wyoming (the southwest).
- **Zone 2**: "Those areas of the state that are not contained in Zones 1, or 3." **Zone 2 straddles the Low/High Plains line, and its two halves have different seasons.**

| Season | Dates | Source |
|---|---|---|
| Ducks, mergansers, coots: Zone 1 | Oct. 24-Dec. 6, 2026; Dec. 19, 2026-Jan. 17, 2027 | [SGW] p. 17 ✓ C06-1.01A1 |
| Zone 2, Low Plains part | Oct. 3-Dec. 15, 2026 | ✓ C06-1.01A1 ("Low Plains: October 3 through December 15, 2026") |
| Zone 2, High Plains part | Oct. 3-Dec. 15, 2026; Jan. 6-27, 2027 | [SGW] p. 17 "(High Plains)" ✓ |
| Zone 3 | Oct. 24, 2026-Jan. 5, 2027; Jan. 6-27, 2027 (consecutive; written as two segments) | [SGW] p. 17 ✓ |
| Youth and veteran/active-duty waterfowl | Zones 1 and 3: Oct. 17-18; Zone 2: Sept. 26-27, 2026 | [SGW] p. 22 ✓ C06-1.01E3 ("Saturday and Sunday immediately preceding" each zone's opener) |
| Early teal: Low Plains and High Plains | Sept. 5-13, 2026 | [SGW] p. 16 ✓ C06-1.01F2 |
| Dark geese: North Central Unit | Oct. 3, 2026-Jan. 15, 2027 | [SGW] p. 21 ✓ C06-1.01C2c |
| Dark geese: Niobrara Unit, Platte River Unit | Oct. 28, 2026-Feb. 9, 2027 | [SGW] p. 21 ✓ |
| White-fronted geese (statewide) | Oct. 17-Dec. 27, 2026; Jan. 25-Feb. 9, 2027 | [SGW] p. 22 ✓ |
| Light geese, regular (statewide; all three zones same dates) | Oct. 3-Dec. 30, 2026; Jan. 25-Feb. 9, 2027 | [SGW] p. 22 ✓ C06-1.01C1a-c |
| Light Goose Conservation Order 2027 | Rainwater Basin and West zones Feb. 10-Apr. 5; East Zone Feb. 10-Apr. 15, 2027 | [SGW] p. 23 ✓ C06-1.02A1b-d |
| Crow | Oct. 10-Dec. 10, 2026; Jan. 9-Mar. 11, 2027 | [SGW] p. 11 ✓ C06-1.01D1 |
| Dove | Sept. 1-Oct. 30, 2026 (Eurasian collared also Oct. 31, 2026-Aug. 31, 2027) | [SGW] p. 10; ✓ C05d |
| Snipe / rail / woodcock | Sept. 1-Dec. 16 / Sept. 1-Nov. 9 / Oct. 3-Nov. 16, 2026 | [SGW] p. 10; ✓ C05d (woodcock "Saturday closest to October 5 through the Monday closest to November 18") |
| Pheasant, quail, partridge | Oct. 31, 2026-Jan. 31, 2027; youth Oct. 24-25, 2026 | [SGW] pp. 8-9; ✓ C05d ("last Saturday in October") |
| Prairie grouse | Sept. 1, 2026-Jan. 31, 2027 (East Zone east of US 81 needs a free special permit, 400 issued) | [SGW] p. 9 ✓ |
| Squirrel / cottontail / jackrabbit (west of US 81) | Aug. 1, 2026-Feb. 28, 2027 / Sept. 1, 2026-Feb. 28, 2027 / Sept. 1, 2026-Feb. 28, 2027 | [SGW] p. 11 (squirrel close extended to end of Feb., "New for 2026" p. 5) |
| Furbearers | Raccoon/opossum hunt-only Sept. 1-Oct. 31, hunt/trap Nov. 1-Feb. 28; red fox, gray fox, badger, mink, weasel Nov. 1-Feb. 28; bobcat Dec. 1-Feb. 28; beaver/muskrat (trap) Nov. 1-Mar. 31; river otter (trap) Nov. 1-Feb. 28 (closes 3 days after 125 taken, per C05d); striped skunk year-round | [SGW] pp. 12-13 |
| Deer: archery / muzzleloader | Sept. 1-Dec. 31, 2026 / Dec. 1-31, 2026 | [BG] p. 11 ✓ C03.06A, C03.07A |
| Deer: special landowner / November firearm | Nov. 7-9 / Nov. 14-22, 2026 | [BG] p. 11 ✓ C03 ("Saturday closest to November 13", nine days) |
| Deer: October river antlerless (private land) / late antlerless | Oct. 1-15, 2026 / Jan. 1-15, 2027 | [BG] pp. 11, 15 ✓ |
| Antelope | Archery Aug. 20-Dec. 31; muzzleloader Sept. 19-Oct. 4; firearm Oct. 10-25, 2026; late doe/fawn Nov. 1, 2026-Jan. 31, 2027 | [BG] p. 25 ✓ C03.02-C03.04 |
| Elk | Archery bull Sept. 1-Oct. 31 and Dec. 16-31; firearm bull Sept. 21-Oct. 31 and Dec. 16-31, 2026; antlerless Aug. 1, 2026-Jan. 31, 2027 (early units to Oct. 31, late units from Nov. 1) | [BG] p. 20 ✓ C03.12 |
| Bighorn sheep | Dec. 1-22, 2026 | [BG] p. 28 (PDF 32) |
| Fall turkey | Oct. 1-Nov. 30, 2026 (over) | [TG] p. 4 ✓ C02d |
| Mountain lion 2027 | By rule: Season 1 Jan. 2-Feb. 28, 2027 (Pine Ridge, Niobrara, Wildcat Hills units); Niobrara auxiliary from Mar. 13, 2027 (the Saturday closest to Mar. 13) if quota remains. **UNVERIFIED** that a 2027 season and permits were authorized: a trade-press report says the Commission tabled 2027 lion regulations from June to August 2026; the rule chapter was re-filed effective 2026-10-24. | 166 NAC 20 001.02 (VERIFIED text) |
| **Spring turkey 2027** | **VERIFIED (added 2026-12-05, second pass): archery Apr. 10-May 31, youth shotgun Apr. 17-May 31, shotgun Apr. 24-May 31, 2027.** [ATLAS] p. 12, "2026-2027 Hunting and Trapping Season Dates", Turkey: "Spring Archery .. April 10 – May 31", "Youth Spring Shotgun .. April 17 – May 31", "Spring Shotgun .. April 24 – May 31". These are the draft's new formulas applied to 2027, so the June 2026 change was adopted at least as to the opening dates. The adopted Order C02 itself is still unread, and the draft's youth wording ("the seven (7) days beginning on the Saturday closest to April 15th") does not match the atlas's "April 17 – May 31": unresolved. Earlier notes follow. No 2027 turkey guide yet. 2026 was archery and youth archery Mar. 25-May 31, youth shotgun Apr. 11, shotgun Apr. 18-May 31 ([TG] p. 4). **The 35-day draft [C02d] moves the starts later**: archery from "March 25" to "Saturday closest to April 8th"; youth "seven (7) days beginning on the Saturday closest to April 15th" (was April 8); shotgun "Saturday closest to April 22nd" (was April 15) to May 31 (redline, VERIFIED as a draft). If adopted, 2027 would be archery Apr. 10, youth shotgun Apr. 17, shotgun Apr. 24, all to May 31 (**UNVERIFIED**: adoption is reported only by a trade-press republication, The Outdoor Wire, 2026-06-15, "Commissioners approve changes to start of spring turkey season"; no NGPC primary seen). | |

**Other zone and unit texts (quoted from [C06-1])**:
- **Light goose zones** (C06-1.01C1h): **Rainwater Basin Zone** "bounded by the intersection of NE Hwy. 92 and NE Hwy. 15, south along NE Hwy. 15 to NE Hwy. 4, west along NE Hwy. 4 to U.S. Hwy. 34, west along U.S. Hwy. 34 to U.S. Hwy. 283, north along U.S. Hwy. 283 to U.S. Hwy. 30, east along U.S. Hwy. 30 to NE Hwy. 92, east along NE Hwy. 92 to the beginning." **West Zone**: "west of U.S. Highway 81 ... excluding the area contained within the Rainwater Basin Zone". **East Zone**: the remainder. (Unchanged from 2025, VERIFIED by text comparison.)
- **Dark goose units**: **Niobrara Unit** (C06-1.01C2a(4)) "bounded by the intersection of the Nebraska-South Dakota border and U.S. Hwy. 83, south to U.S. Hwy. 20, east to NE Hwy. 14, north along NE Hwy. 14 to NE Hwy. 59 and County Road 872, west along County Road 872 to the Knox County Line, north along the Knox County Line to the Nebraska-South Dakota border ... Where the Niobrara River forms the boundary, both banks of the river are included". **Platte River Unit** (C06-1.01C2b(4)): the southern and western two-thirds, bounded on the north by a road line from the Missouri River (US 77/US 75/US 275/NE 91/NE 45/NE 32/NE 14/NE 70/US 281/Cedar River Rd/NE 11), the north lines of Garfield, Loup, Blaine and Thomas counties, the Thomas/Hooker and Custer/Logan lines, NE 92/US 83/NE 61/NE 2, and the north lines of Garden, Morrill and Scotts Bluff counties to the Interstate Canal. **North Central Unit**: "Those portions of the State not in the Niobrara and Platte River units."
- **Teal zones** = Low Plains and High Plains (C06-1.01F3a).
- **Prairie grouse zones**: East and West of US 81 ([C05d] C05.01E5).

## 6. Land with its own hours or closures

**No state area has its own daily shooting hours.** VERIFIED: 166 NAC 18 and 19 (all 23 area sections read), 167 NAC 3 and the guides contain no area with earlier or later daily hours. (Contrast Indiana's noon closes.) The one park clause with hours, Two Rivers SRA, is "one-half hour before sunrise to one-half hour after sunset or in accordance with general hunting regulations if more restrictive" (167 NAC 3 001.10F), so it never changes the statewide result. What exists:

- **VERIFIED: refuges and sanctuaries closed.** Every order's "Area Open" line excludes "federal or state sanctuaries and refuges, unless otherwise authorized" (e.g. C06-1.01A5c, C03, C02d). State game refuges (statutory, Neb. Rev. Stat. 37-706/37-708): no hunting or firearms ("to carry firearms of any kind"), with deer exceptions for Dodge-Saunders and North Platte River refuges and archery deer Sept. 1-Oct. 31 on Garden County refuge ([C03] C03.11A-B). Boundaries: 169 NAC (eff. 2026-09-23) says they are "depicted by a line on maps produced by the Nebraska Game and Parks Commission".
- **VERIFIED: area waterfowl refuges and closures by date** (166 NAC 19): Clear Creek seasonal refuge closed "From the Monday before Thanksgiving through February 15" (001.05B3); Enders Reservoir State Waterfowl Refuge closed to waterfowl (001.07B1); Kiowa WMA Sec. 33 closed "from October 1 until the close of the Dark Goose Hunting Season" (001.11A); Sacramento-Wilcox refuge portion closed from the early teal opener through the end of spring turkey shotgun (001.16B); Twin Lakes closed Oct. 15-Dec. 31 except archery deer (001.17D); Conestoga Lake no waterfowl hunting (001.17B).
- **VERIFIED: State Recreation Areas** open to hunting only from the first Tuesday after Labor Day through the end of spring turkey, and never within 100 yards of facilities (167 NAC 3 001.05A). State parks, wayside areas, hatcheries, reserves and state refuges are closed "unless otherwise posted" ([SGW] p. 33; [BG] p. 29 (PDF 33)).
- **VERIFIED: Rainwater Basin USFWS lands closed during the light goose order** except Harvard and Cottonwood WPAs; Ducks Unlimited Verona Complex and "revolving lands #18 and revolving lands # 11" also closed ([C06-1] C06-1.02A1b(2)). Falconry duck hunting on USFWS lands in the Low Plains extended season is barred on the same basis (166 NAC 9 001.04F2).
- **VERIFIED: federal refuges with their own hours** ([CFR50] 32.46):
  - **Crescent Lake NWR** (Garden County, Mountain time): coyote/furbearer/upland "Shooting hours are from 1/2 hour before legal sunrise until 1/2 hour after legal sunset" ((b)(2)(iv)); open to hunting Sept. 1-Mar. 15 ((b)(1)(iii)); access 2 h before sunrise to 2 h after sunset.
  - **Fort Niobrara NWR** (Cherry County, Central side): coyote, prairie dog, porcupine, woodchuck and furbearers 1/2 h before to 1/2 h after legal sunset ((c)(2)(iv)); big game muzzleloader and archery only.
  - **John W. and Louise Seier NWR**: same furbearer/coyote hours ((d)(2)(iii)).
  - **Valentine NWR** (Cherry County): coyote and furbearers Sept. 1-Mar. 31 only, 1/2 h before to 1/2 h after legal sunset ((g)(2)(ii)).
  
  So on these four refuges coyote and furbearers get hours, where statewide they have none.
  - **North Platte NWR**: youth-only upland hunting; "We close the refuge to public use from legal sunset to legal sunrise" ((e)(2)(iii)); units closed Oct. 15 or Nov. 1-Jan. 14.
  - **Boyer Chute NWR**: access 2 h before sunrise to 2 h after sunset; deer/turkey dates set annually in the refuge brochure.
  - **Rainwater Basin WMD**: dog limits only.
  - **DeSoto NWR**: no managed antlerless hunts in 2026-27; archery Oct. 1, 2026-Jan. 10, 2027 by brochure ([BG] p. 30 (PDF 34)). Its federal section was not opened (**UNVERIFIED**).
- **VERIFIED: Fort Robinson State Park** firearm big game needs daily registration in the Controlled Area (167 NAC 3 001.11); no hours change.
- **VERIFIED: state-park antlerless deer hunts** (Platte River SP, Mahoney SP, Schramm SRA): dated windows (Nov. 30-Dec. 3, Dec. 7-10, Dec. 14-17, 2026; Jan. 4-7, Jan. 11-14, 2027) by access permit, no hours change stated ([BG] p. 31 (PDF 35)).

**GIS layers** (all **VERIFIED** to exist and answer queries, 2026-12-05):
- Duck zones 2026: https://services5.arcgis.com/IOshH1zLrIieqrNk/arcgis/rest/services/duck_updataes/FeatureServer/0 ("Duck_Zone_Updates_April_2026"; **4 polygons**: "Zone 1", "Low Plains Zone 2", "High Plains Zone 2", "Zone 3", which are exactly the season-bearing pieces; field `ShootingHo` = "30 minutes before sunrise to sunset"; data last edited 2026-04-10).
- Dark goose units 2026: .../goose_updataes/FeatureServer/3 (field `Zone_Updated`: "Niobrara Unit", "North Central Unit", "Platte River Unit"; seasons match the order; data last edited 2026-04-06).
- Teal zones: .../Teal_Data/FeatureServer/0 ("Low Plains", "High Plains"; Sept. 5-13; edited 2026-04-23).
- Light goose order zones: .../light_goose_data/FeatureServer/0 ("Rainwater Basin Zone", "East Zone", "West Zone"; last edited 2025-08-08, still valid because the zone text is unchanged).
- State game refuges: .../Nebraska_Game_Refuge_Boundary/FeatureServer/0 (8 features: North Platte, Douglas-Saunders, Niobrara, Garden County game refuges; Lake Babcock, Enders, Wanamaker, Kiowa refuges; field `RegulationsFinal`).
- NGPC properties: .../NPGCProperties2023_2024/FeatureServer/268 ("NGPC_Property", 366 features; fields `AreaName`, `AreaType`, `Designation`, `HuntGuide`, `Regulations`; data edited 2026-11-19). This is the likely way to find SRAs for the post-Labor Day window.
- Other public lands (WPAs, NWRs, USACE, NPS): .../StateLands/FeatureServer/0 ("Other Public Recreation Lands", edited 2026-06-30).
- Deer, antelope, elk, bighorn and lion units: .../Deer_Mangement_Units_2022, Antelope_Hunting_Units_2022, Elk_Hunting_Units_2022, MT_Lion_Hunting_Units_2022 (names say 2022; the 2026 elk 4/10 and Pine Ridge/Plains boundary changes ([BG] p. 4) may not be in them, **UNVERIFIED**).
- USFWS refuges and WPAs: https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0 (covers Crescent Lake, Fort Niobrara, Seier, Valentine, North Platte, Boyer Chute, DeSoto and county WPAs).
- **Not found**: any layer for the Platte River "outermost channel with flowing water" buffers (0.5 mi/3 mi), Ducks Unlimited Verona/revolving lands, the 166 NAC 19 area refuge portions (Clear Creek, Sacramento-Wilcox, Kiowa Sec. 33), or a prairie-grouse US 81 line (trivial to draw). **UNVERIFIED / not found.**
- **Read 2026-12-05 (second pass)**: the 2026-27 Public Access Atlas PDF (December edition, https://digital.outdoornebraska.gov/i/1547878, 297 MB, 132 pp, PDF created 2026-12-03), downloaded by hand and text-searched. Cover: "Valid through July 31, 2027". p. 12 is a one-page 2026-2027 season-date table (the source for the spring 2027 turkey dates in section 5). It prints no shooting hours: p. 11 sends readers to the guides for those. The area table near the back lists per-area notes (portions posted as refuge, areas closed to hunting); not yet read line by line.

## 7. Validity and publication timing

- **VERIFIED: the editions.**
  - [SGW] cover: "2026-2027 Seasons starting fall 2026"; HIP covers "Sept. 1, 2026, and July 31, 2027" (p. 6); the Kearney table runs Sept. 2026-Feb. 2027 (p. 38).
  - [BG] cover: "2026"; seasons Aug. 2026-Jan. 31, 2027.
  - [TG] cover: "2026" (spring 2026 and fall 2026), so **it is not the 2027 spring edition**.
- **VERIFIED: permits run on the calendar year.** [SGW] p. 8: "Permits and stamps are valid for the calendar year as dated ... Small game permits expire on Dec. 31." A 2026-27 waterfowl/small-game hunter therefore needs a 2027 permit from Jan. 1 even though the guide and orders cover the whole season.
- **VERIFIED: orders take effect 15 days after posting.** [C06-1] header: "This order is effective fifteen (15) days following enactment by the Commission and posting on the Commission's website." The same sentence is in [C03], [C05d] and [C02d].
- **VERIFIED: 2026 cycle.**
  - Waterfowl order approved Mar. 20, 2026 ([C06-1]).
  - Big game order approved Apr. 17, 2026 ([C03]).
  - Turkey and game-bird 35-day drafts posted May 2026 (PDFs dated 2026-05-08).
  - Public hearing notices posted for 6-12-26 and 8-14-26 (archive file list: .../2026/05/6-12-26-Public-Hearing-notice.pdf, .../2026/07/8-14-26-Public-Hearing-notice.pdf).
  - Guides: big game May-June, small game & waterfowl July (re-issued Nov. 17), turkey Nov. of the prior year (the 2026 guide was created 2025-11-13).
- **UNVERIFIED**: the 2027 turkey guide would appear about now (Nov.-Dec. 2026) by that pattern; it had not appeared on 2026-12-05. Spring permits go on sale "the second Monday in January" (166 NAC 2 001.01A1, VERIFIED), i.e. Jan. 11, 2027.
- **VERIFIED**: NAC chapters are re-filed periodically. 166 NAC 1 and 20 show effective 2026-10-24; 166 NAC 3, 5, 18, 19 show 2026-01-03; 166 NAC 2, 6, 9 show 2025-06-04 (rules.nebraska.gov chapter metadata).
- **UNVERIFIED**: no emergency or mid-season hours change was found, but the NGPC news pages could not be read (Cloudflare).

## 8. Official source list (pollable)

1. Digital guides, flipbook archive: https://digital.outdoornebraska.gov/read/archives/issue/77373/1545976/4/?page=1&sortBy=Date&sortDirection=DESC (HTML list of every issue). A new "turkey-guide-2027" or "2027-28 small game" issue will appear here. The PDF for issue N is at content.cdntwrk.com via `https://digital.outdoornebraska.gov/read/flipbook3_title_settings/77373/{N}` → `pdf_download_uri`.
   - 2026-27 Small Game & Waterfowl Guide: https://digital.outdoornebraska.gov/i/1545976
   - 2026 Big Game Guide: https://digital.outdoornebraska.gov/i/1544968
   - 2026 Turkey Guide: https://digital.outdoornebraska.gov/i/1541327
2. Commission Orders (official, but Cloudflare blocks automated fetches; poll through the Internet Archive CDX API: `https://web.archive.org/cdx/search/cdx?url=outdoornebraska.gov/wp-content/uploads/2026/*&filter=mimetype:application/pdf&collapse=urlkey`; next year `/2027/*`):
   - C06-1 waterfowl: https://outdoornebraska.gov/wp-content/uploads/2026/03/CO6-1_FINAL_Waterfowl-Orders-2026.pdf
   - C03 big game: https://outdoornebraska.gov/wp-content/uploads/2026/04/2026-CO3-Deer-Antelope-Elk-FINAL.pdf
   - C02 turkey (draft): https://outdoornebraska.gov/wp-content/uploads/2026/05/CO2-35-day-Turkey.pdf
   - C05 game birds (draft): https://outdoornebraska.gov/wp-content/uploads/2026/05/CO5-35-day-Game-Birds.pdf
3. Nebraska Administrative Code, Title 166 chapter list (JSON): https://rules.nebraska.gov/api/chapter/GetByTitleId/254 ; chapter text `https://rules.nebraska.gov/api/chapter/{id}` (ids: ch.1 1908, ch.2 1909, ch.3 1911, ch.5 1913, ch.6 1915, ch.9 1918, ch.18 1927, ch.19 1928, ch.20 1930). Title 167 (parks): GetByTitleId/255 (ch.3 = 1894). Title 169 (refuge boundaries): GetByTitleId/278. Each record carries `effectiveDate`, a good change signal.
4. Neb. Rev. Stat. 37-514 (lights): https://nebraskalegislature.gov/laws/statutes.php?statute=37-514
5. 49 CFR 71.7: https://www.ecfr.gov/current/title-49/subtitle-A/part-71/section-71.7 (API needs `Accept-Encoding: gzip`)
6. 50 CFR 32.46: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.46
7. NGPC GIS service directory: https://services5.arcgis.com/IOshH1zLrIieqrNk/arcgis/rest/services?f=json (layers in section 6; `editingInfo.dataLastEditDate` is a change signal)
8. USDOT/BTS time zones: https://services.arcgis.com/xOi1kZaI0eWDREZv/arcgis/rest/services/NTAD_Time_Zones/FeatureServer/0

## 9. Open questions / not verified

1. **Which model binds: the Kearney table plus "1 minute per 9 miles", or local sunrise?** The orders and NAC say only "sunrise"; the guide prints the Kearney rule and also points to USNO tables "for your location". The 9-mile figure is about 30% off physics (true is about 13 mi/min), so the two models differ by up to about 9 min at the Wyoming line and about 7 min at the Missouri. **Human ruling needed.** ND precedent: the app follows the printed table.
2. **If table: does it cover only small game and waterfowl?** Only [SGW] prints it. The big game and turkey guides give no table, so deer, antelope, elk, sheep, turkey and lion would be local sun, or the Kearney rule extended by analogy.
3. **If table: Mountain-time counties.** The table is Central clock and NGPC never says to subtract an hour. Should the app treat it as Central statewide (as ND's guide states) and show Mountain clocks an hour earlier?
4. **Table printing errors**: the Nov. 1-4 sunsets are an hour late (DST), and Sept. 7 reads "7:9". Use computed values for those dates (like ND's `deerFix`), or the printed ones?
5. **Crow "concurrent with waterfowl shooting hours during waterfowl seasons"**: any waterfowl season statewide, or at the hunter's spot (duck zone, goose unit, light-goose zone)? And during the light goose order, does crow then run to sunset+30?
6. **Spring 2027 turkey dates**: now VERIFIED from [ATLAS] p. 12 (archery Apr. 10, youth shotgun Apr. 17, shotgun Apr. 24, all to May 31). Still open: the adopted C02 and C05 orders were not read, and whether the youth shotgun season is seven days (draft wording) or runs to May 31 (atlas).
7. **Mountain lion 2027**: whether a season and permits were authorized after the August 2026 meeting is unconfirmed.
8. **Cherry County default clock**: split roughly 60/40 by area (my estimate). Valentine and Fort Niobrara NWR are Central; Valentine NWR's side was not checked.
9. **Commission Orders: partly closed 2026-12-05.** C06-1 and C03 were downloaded by hand from the live official URLs and are byte-identical (SHA-256) to the Internet Archive copies read here, so those quotes are VERIFIED against the live site. The two live "35-day" URLs still serve the same proposed drafts (also byte-identical), so **the adopted C02 and C05 orders remain unread**, as does C14 (bighorn sheep).
10. **Mountain-county list** is my reading of 49 CFR 71.7, not a Nebraska document. It agrees with the BTS polygon at the points tested.
11. **Jackrabbit** hours are in the guide's small-game line but absent from the C05 draft.
12. **DST** observance is assumed, not sourced (beyond the table footnote).
13. **NGPC's 2022-named big game unit layers** may not reflect 2026 boundary edits.
14. **No GIS** exists for the Platte River channel buffers or the area-refuge portions.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js` lines 329-512 (IA/SD/IN/OH drafts). I also looked at the ND entry (lines 144-214) and the `bismarck` branch (lines 590-600), because Nebraska's table method is ND's shape.

**Fits existing shapes**
- **Sun offsets**: waterfowl/teal/youth `SR(-30)`→`SS(0)`; deer/antelope/elk/sheep `SR(-30)`→`SS(30)`; light goose order `SR(-30)`→`SS(30)` with `season: [D(2027,2,10), D(2027,4,15)]`; turkey `SR(-30)`→`SS(0)`; small game/upland `SR(-30)`→`SS(0)`; mountain lion `SR(0)`→`SS(0)`.
- **Teal is not special.** It opens 30 min before sunrise, so no IA/IN-style `teal` rule with `SR(0)` is needed; teal folds into waterfowl.
- **`none: true`** for furbearers, coyote and other nongame (24-hour), with a note on lights on foot.
- **`tz` + `tzCounties`**: `tzCounties: { MT: ['Arthur','Banner','Box Butte','Chase','Cheyenne','Dawes','Deuel','Dundy','Garden','Grant','Hooker','Keith','Kimball','Morrill','Perkins','Scotts Bluff','Sheridan','Sioux'] }`, `tzSplit: ['Cherry']` with a `tzSplitNote`, exactly the SD Stanley pattern. Under a local-sun model no rule's instant depends on the zone, so the split is display-only, as in SD.
- **Table method**: the ND `bismarck` shape (`ref`, a `table` of minute strings in Central clock from a start date, computed fallback outside the printed window, per-date fixes) carries Kearney (`ref: {lat: 40.70, lon: -99.08}`), the Sept. 1-Feb. 28 table, and fixes for Nov. 1-4 and Sept. 7.
- **Site closures by date window** (`siteRules` with `windows` + `own: true`, the ND rest-area shape):
  - SRA hunting window (closed before Sept. 8, 2026 and after May 31, 2027), from the NGPC_Property layer's `AreaType`
  - Rainwater Basin USFWS lands during the light goose order
  - Clear Creek, Kiowa, Sacramento-Wilcox, Twin Lakes closures
  - state game refuges (closed)
- **`regs` window** = the 2026-27 guide plus the orders.

**Needs something new**
1. **A configurable miles-per-minute.** The engine hard-codes `12.5` (`shooting-hours-states.js` line 594 and `shooting-hours-map.js` line 309). Nebraska needs `9`, and the UI text ("Bismarck's sun", "NDGF's printed Bismarck table", calc.js lines 387-439) is ND-specific. Generalize to `ref.name`/`ref.milesPerMin`.
2. **Per-rule model switch.** If the ruling is "table for small game and waterfowl only", big game, turkey and lion rules need a `localSun: true` (or similar) flag inside a table-method state. ND's `deerTable` swaps tables, not methods.
3. **Crow's conditional close.** `SS(60)` normally, `SS(0)` (or `SS(30)` during the light goose order) "during waterfowl seasons". That needs an `adjust` whose window is "any waterfowl season open", ideally at the spot (zone- or polygon-scoped). Today's `adjust` takes fixed dates plus `counties`/`exceptCounties`.
4. **Polygon-scoped seasons.** Duck seasons vary by four polygons (Zone 1, LP Zone 2, HP Zone 2, Zone 3), goose by three units, the light goose order by three zones. The drafts scope by county only; none of these boundaries follow counties. Hours do not vary by zone, so this matters only for season display and the crow rule.
5. **Refuge sites with computable hours, not text.** Crescent Lake, Fort Niobrara, Seier and Valentine NWRs give coyote/furbearers `SR(-30)`→`SS(30)` where the statewide rule is `none`. That is a site rule that turns a `none` rule into an offset rule. IN's `siteRules` only override text (`own: true`) or a close clock. North Platte NWR is "closed sunset to sunrise".
6. **Distance-buffer closures by date.** The Platte River 0.5-mile/3-mile buffers from the "outermost channel with flowing water" (three date windows) have no GIS. The engine would need a river-channel geometry plus buffers, or a text-only warning in the Rainwater Basin and West zones from Feb. 10-Apr. 5.
7. **Quota-closed season.** Mountain lion closes when the harvest limit is hit (daily status line). Treat it as a note, as Indiana's bobcat quota is.
8. **Falconry-only season** (Low Plains ducks Feb. 25-Mar. 10): a separate rule or note; the hours are standard.

## 11. Live check from hand downloads (2026-12-07): adopted Orders C02 and C05

The owner saved the adopted orders from the agency's rules page (https://outdoornebraska.gov/about/notices/public-notices/rules-orders-regulations/) on 2026-12-07: `CO2-FINAL-Turkey.pdf` (2 pp., PDF created 2026-06-12) and `CO5-FINAL-Game-Birds.pdf` (6 pp., PDF created 2026-07-21), both headed "Last Approved Date: June 12, 2026" (`shooting-hours-sources/NE/hand/`). This closes the "adopted C02 and C05 orders remain unread" item; quotes below replace the draft citations [C02d] and [C05d].

- **Hours, all confirmed in the adopted text.** C02.01F (spring turkey) and C02.02E (fall turkey): "Shooting Hours: 30 minutes before sunrise to sunset". C05.01A4 through C05.01J4 (rail, snipe, woodcock, dove, grouse, pheasant, quail, partridge, cottontail, squirrel): "Shooting Hours: 30 minutes before sunrise to sunset." C05.02B (furbearers): "Hours Open Each Day: All hours, except opens at 12:01 a.m. opening day."
- **Spring turkey dates (settles open question 6).** C02.01A archery "Saturday closest to April 8th through May 31st"; C02.01B youth "During the seven (7) days beginning on the Saturday closest to April 15th"; C02.01C shotgun "The Saturday closest to April 22nd to May 31". For 2027: archery Apr. 10 to May 31, **youth Apr. 17-23**, shotgun Apr. 24 to May 31. The adopted order keeps the seven-day youth season, so the atlas line "Youth Spring Shotgun .. April 17 – May 31" is not the order's season. Hours are the same on every one of these days, so no computed time changes.
- **Season formulas match the guide dates in section 5**: rail Sept. 1 to Nov. 9; snipe Sept. 1 to Dec. 16; woodcock "the Saturday closest to October 5 through the Monday closest to November 18"; dove Sept. 1 to Oct. 30 (Eurasian collared also Oct. 31 to Aug. 31); grouse Sept. 1 to Jan. 31; pheasant, quail and partridge last Saturday in October to Jan. 31 with a youth Saturday and Sunday before; cottontail Sept. 1 and squirrel Aug. 1 to the last day of February.
- **Jackrabbit is not in the adopted order either**, as in the draft; its hours still rest on the guide's general small game line.
- Follow-up for the next rulebook edit (not done): the live Nebraska turkey note says "the draft order gives youth shotgun only Apr. 17-23"; it should say the adopted order.

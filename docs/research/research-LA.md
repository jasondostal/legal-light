# Louisiana: legal hunting/shooting hours, 2026-27 regulation year

Researched 2026-12-06. Every point is tagged **VERIFIED** (I opened the cited official source in this session; URL, section or page and a short verbatim quote given) or **UNVERIFIED**. Arithmetic I did myself (date formulas, zone membership) is marked "derived" and is never VERIFIED on its own. **UNVERIFIED-live** marks a claim that rests only on a copy the agency's own site would not serve me (see the [PAM] note below).

## Sources and how they were read

**The LDWF website (www.wlf.louisiana.gov) refuses automated fetches**: every URL I tried returned `HTTP/2 403` from `awselb/2.0` with or without a browser user-agent. I did not try to get around it. Everything LDWF hosts was read either from its contracted publisher or from Internet Archive copies, as marked. The legal text (Louisiana Administrative Code, Louisiana Register, Revised Statutes) comes from other state hosts that served normally, so **the hours rules in this sheet rest on the legal text, not on the pamphlet**.

All files are saved in `shooting-hours-sources/LA/`. DOCX files were read with `textutil`, PDFs with `pdftotext -layout`.

- **[LAC]** `lac-title76.docx` <- https://www.doa.la.gov/media/ln5kb5vu/76.docx , *Louisiana Administrative Code, Title 76 (Wildlife and Fisheries)*, linked as "Title 76, Wildlife and Fisheries" from the Office of the State Register's index https://www.doa.la.gov/doa/osr/louisiana-administrative-code/ . Page footers read "Louisiana Administrative Code November 2026". DOCX modified 2026-11-30; server Last-Modified "Mon, 30 Nov 2026 18:25:51 GMT". Part XIX (Hunting and WMA Regulations), §§101-117, carries the history note "LR 52:992 (June 2026)" (§101), "LR 52:993 (June 2026)" (§103), "LR 52:1030 (June 2026)" (§113), "LR 52:1033 (June 2026)" (§117). Cited as "LAC 76:XIX.111.G.13.a" etc.
- **[LR-JUN]** `la-register-2026-06.docx` <- https://www.doa.la.gov/media/myymobcj/2606.docx , *Louisiana Register* Vol. 52 No. 6: "The publication date for this issue of the Louisiana Register is June 20, 2026." Contains the final Rule "Hunting Regulations for the 2026-2028 Seasons (LAC 76:XIX.Chapter 1)" at p. 992, whose text matches [LAC] Part XIX on every hours provision I compared (§103.A, §111.G.13.a, Biloxi, Sherburne, Russell Sage, Kisatchie, Bayou Teche, the three Corps areas).
- **[LR-SEP]** `la-register-2026-09.docx` <- https://www.doa.la.gov/media/yk4houdl/2609.docx , *Louisiana Register* September 20, 2026, Declaration of Emergency "2026-2027 Seasons and Regulations for Coochie Brake Wildlife Management Areas", p. 1496. I also read the contents pages of the July, August, October and November 2026 issues (same index page); none has another hunting-season rule. **DISPUTED: see 11.4**
- **[RS116.1]** `rs-56-116.1.html` <- https://legis.la.gov/Legis/Law.aspx?d=104867 (R.S. 56:116.1, history ends "Acts 2022, No. 215, §1"). **[RS8]** `rs-56-8.html` <- https://legis.la.gov/Legis/Law.aspx?d=105616 (R.S. 56:8, definitions). **[RS1:50]** `rs-1-50.html` <- https://legis.la.gov/Legis/Law.aspx?d=1187421 .
- **[PAM]** `la-hunting-regs-2026-27-eregs.pdf` <- https://www.eregulations.com/assets/docs/guides/26LAHD-LR3.pdf , *Louisiana 2026-2027 Hunting & WMA Regulations*, cover "UPDATED OCTOBER 16, 2026", 80 pp, PDF created 2026-10-22. Printed page = PDF page − 2; cited "p. 54 (PDF 56)". Imprint, p. 1 (PDF 3): "This document was published by Kalkomey ... for the Louisiana Department of Wildlife and Fisheries to provide regulations on the 2026-2027 hunting season." The publisher's page `eregs-louisiana-hunting.html` (https://www.eregulations.com/louisiana/hunting) says "eRegulations partners directly with the Louisiana Department of Wildlife & Fisheries". **But I could not confirm that LDWF links to the eRegulations copy**: the archive copy of LDWF's regulations page links LDWF's own file (`/assets/Resources/Publications/Regulations/26LAHD.pdf`) and a fliphtml5 flipbook, not eRegulations. So [PAM] does not meet the "agency links to it" test, and claims resting on [PAM] alone are tagged **UNVERIFIED-live**.
- **[PAM-JUL]** `archive-20260722-ldwf-26LAHD.pdf` <- archive copy of 2026-07-22 of https://www.wlf.louisiana.gov/assets/Resources/Publications/Regulations/26LAHD.pdf (not the live file). Cover "UPDATED JULY 7, 2026", 80 pp, created 2026-07-13. I diffed every line containing "noon", "2 p.m.", "shooting hours" or "hunting hours" against [PAM]: the only two differing lines are layout artifacts with no hours content. So the October update did not change any hours text.
- **[SCHED]** `la-hunting-schedules-2026-27-eregs.pdf` <- https://www.eregulations.com/assets/docs/resources/LA/2026-2027-Louisiana-Hunting-Schedules.pdf (1 p., created 2026-09-01; the schedule insert, pp. 38-39 of the pamphlet). Same caveat as [PAM].
- **[ARCH-SR]** `archive-20261015-ldwf-seasons-and-regulations.html` <- archive copy of 2026-10-15 of https://www.wlf.louisiana.gov/page/seasons-and-regulations (not the live page). **[ARCH-NEWS]** `archive-20260814-ldwf-news-pamphlet-release.html` <- archive copy of 2026-08-14 of https://www.wlf.louisiana.gov/news/ldwf-releases-202627-hunting-regulation-online-pamphlet .
- **[CFR49]** `ecfr-49cfr71.xml` <- eCFR API, 49 CFR part 71, point-in-time 2026-12-01. **[CFR32]** `ecfr-50cfr32.37.xml` <- eCFR API, 50 CFR 32.37 (Louisiana refuges), 2026-12-01, last amended "91 FR 56326, Sept. 1, 2026". **[CFR20]** `ecfr-50cfr20.xml` <- eCFR API, 50 CFR part 20, 2026-12-01.
- **[USC]** `usc-15-260a.html` <- https://www.govinfo.gov/link/uscode/15/260a?type=usc&year=mostrecent&link-type=html (United States Code, **2024 Edition**).
- **GIS** (`gis-*.json`, queried 2026-12-06): LDWF-labelled ArcGIS Online services under `https://services1.arcgis.com/6euNCaGPCgCzgAVF/arcgis/rest/services/`; USFWS `FWSInterest_Simplified_Authoritative`; USFS `EDW_ForestSystemBoundaries_01`. Details in 6d.

Legal hierarchy. [PAM] p. 1 (PDF 3): "This publication is not an official copy of the laws in effect and should not be utilized or relied upon as such." The Commission's rule points back to the pamphlet, though: LAC 76:XIX.101.A "A complete copy of the regulations pamphlet may be obtained from the department"; §103.B "Consult Regulation Pamphlet for Seasons or Specific Regulations on Wildlife Management Areas or Specific Localities"; §111.G.11 "For season dates, bag limits, shooting hours, special seasons and other information consult the annual regulations pamphlet". **The LAC and R.S. 56 are the legal text**; [PAM] is the agency's summary and, by those cross-references, the place the rule sends hunters for detail.

---

## 1. How Louisiana turns the sun into legal time

**Short answer: bare offsets from "official sunrise"/"official sunset" (statute) or "sunrise"/"sunset" (Commission rule and pamphlet). No table, no reference city, no zones, no correction, no definition. Model: local sun at the hunter's spot. Confidence: high that no table or reference method exists; the meaning of "official" is unstated.**

- **VERIFIED: the statute uses "official sunrise"/"official sunset".** [RS116.1] R.S. 56:116.1(A): "Resident game birds, outlaw birds, game quadrupeds, and outlaw quadrupeds may be taken only in accordance with all of the following: ... (5) From one-half hour before official sunrise to one-half hour after official sunset." And (B)(10): no person shall "Hunt with firearms of any type or with bows and arrows after one-half hour after official sunset and before one-half hour before official sunrise", with carve-outs for night raccoon/opossum (Subsection C) and outlaw quadrupeds, nutria and beaver (Subsection D).
- **VERIFIED (absence): "official sunrise" is not defined.** [RS8] R.S. 56:8 (the Title 56 definitions section) contains no occurrence of "sunrise" or "sunset" (searched the full text). It defines "daylight" only inside "Blaze pink"/"Hunter orange" ("a daylight fluorescent pink color").
- **VERIFIED: the Commission rule uses bare offsets.** [LAC] 76:XIX.103.A: "Shooting Hours—one-half hour before sunrise to one-half hour after sunset." Same words in §111.B.1, §113.E (turkey), §109.B.1 (bear: "Bears may only be harvested one-half hour before sunrise to one-half hour after sunset."). Migratory: §117.D.1 (dove) "one-half hour before sunrise to sunset"; §117.E.1 (black-bellied whistling duck) "sunrise to sunset"; §117.G (light goose order) "one-half hour before sunrise until one-half hour after sunset".
- **VERIFIED: one rule defines the night window in the same terms.** [LAC] 76:V.126.A (night take permits): "nighttime hours (one-half hour after official sunset to one-half hour before official sunrise)".
- **VERIFIED (absence): no table, reference city or correction anywhere.** [PAM] has 15 occurrences of "sunrise", all of them rule text (no table; searched "sunrise", "sunset", "table"); [LAC] Title 76 has 47 occurrences of "sunrise", none in a table or naming a reference place, and no mention of the Naval Observatory or USNO (searched "table", "observatory", "usno", "reference"). **DISPUTED: see 11.1**
- **UNVERIFIED (inference): use sunrise/sunset at the hunter's own location**, standard upper-limb sun with refraction (−0.833°). "Official" most naturally means the published astronomical (USNO/NOAA) time, but no Louisiana text says so. With no table, local sun is the only workable reading, as in KY, IN and SD.
- **Guide vs legal text:** they agree on the sun method. Where they disagree on hours (Atchafalaya Delta, Russell Sage, "public lands"), see sections 6 and 9.

## 2. Time zones

- **VERIFIED: all of Louisiana is Central.** [CFR49] §71.6(a): "The third zone, the central standard time zone, includes that part of the United States that is west of the boundary line between the eastern and central standard time zones described in § 71.5 and east of the boundary line between the central and mountain standard time zones described in § 71.7." The §71.5 boundary runs through Minnesota-Michigan-Wisconsin, Indiana-Illinois, Kentucky, Tennessee, Georgia-Alabama and Florida; §71.7 through Montana-North Dakota, South Dakota, Nebraska, Kansas-Colorado and Oklahoma-Texas-New Mexico (paragraph headings read). "Louisiana" does not appear in part 71 (searched). Louisiana lies wholly between the two lines: no minority clock, no split parish.
- **VERIFIED (absence): no Louisiana hunting rule names a clock zone.** The fixed clock times (noon, 2 p.m.) in [LAC] Part XIX and [CFR32] are bare ("12 noon", "2 p.m.", "1 p.m."); searched [LAC] Part XIX for "CST", "CDT", "Central".
- **VERIFIED: Louisiana's only DST statute is conditional.** [RS1:50] R.S. 1:50: "If the United States Congress amends 15 U.S.C. 260(a) to authorize states to observe daylight saving time year-round, the state shall adopt daylight saving time as the year-round standard time of the entire state". [USC] 15 U.S.C. 260a(a) (2024 edition) still provides only for exemption to year-round *standard* time.
- **UNVERIFIED: Louisiana observes DST in 2026-27** (CDT until Nov. 1, 2026, CST to Mar. 14, 2027). Basis: the federal default in 260a, R.S. 1:50 being conditional, and no exemption law found; but the USC copy I could open is the 2024 edition, so a 2025-26 federal amendment is not ruled out. No Louisiana hunting document states it.
- **Derived: DST barely touches the hunting year.** The light goose order ends Mar. 7, 2027, before the Mar. 14 change; spring turkey (April) and spring squirrel (May) fall in CDT.

## 3. Per-game shooting hours (statewide)

| Game | Open | Close | Status / source |
|---|---|---|---|
| Ducks, coots, mergansers (regular season, both zones) | 30 min before sunrise | sunset | **LAC silent** (VERIFIED absence: §117 gives hours only for dove, black-bellied whistling duck, snipe and the light goose order). **VERIFIED** federal: [CFR20] 50 CFR 20.117(f) "Shooting and hawking hours are from one-half hour before sunrise to sunset daily." **UNVERIFIED-live** [PAM] p. 33 (PDF 35): "Ducks, geese, teal, rail, gallinule, snipe and woodcock: One-Half Hour before sunrise to sunset". |
| Youth and veterans waterfowl days | 30 min before sunrise | sunset | Hours by inheritance from the row above. Dates VERIFIED [LAC] §117.A. |
| Teal, Sept. 19-27, 2026 | **30 min before sunrise** (no sunrise-only teal rule) | sunset | **UNVERIFIED-live** [PAM] p. 33 (above). Supporting, VERIFIED: [LAC] §111.G.17.c.iv (Atchafalaya Delta) sets "1/2 hour before sunrise to 2 p.m. during opening weekends of teal and duck season", which presumes a 30-minute teal start. |
| Black-bellied whistling duck, Oct. 3-11, 2026 (new; free permit) | **sunrise** | sunset | **VERIFIED** [LAC] §117.E.1 "Shooting Hours: sunrise to sunset." |
| Geese (light, white-fronted, Canada) | 30 min before sunrise | sunset | **UNVERIFIED-live** [PAM] p. 33. LAC silent (VERIFIED absence, as above). |
| Light goose conservation order (Dec. 7-18, 2026; Feb. 8-Mar. 7, 2027) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [LAC] §117.G "Shooting hours one-half hour before sunrise until one-half hour after sunset." [PAM] p. 36 (PDF 38) same. |
| Mourning, white-winged, Eurasian collared dove | 30 min before sunrise | sunset | **VERIFIED** [LAC] §117.D.1 "Shooting hours: one-half hour before sunrise to sunset." **No noon opener**: VERIFIED absence, §117.D and [PAM] pp. 33-34 searched for "noon", "12", "p.m.". |
| Snipe | 30 min before sunrise | sunset (**2 p.m. at Spanish Lake Recreation Area, Iberia Parish**) | **VERIFIED** [LAC] §117.F "Shooting hours one-half hour before sunrise to sunset, except at the Spanish Lake recreation area in Iberia Parish where shooting hours, including the conservation end at 2 p.m." |
| Rails, gallinules, woodcock | 30 min before sunrise | sunset | **UNVERIFIED-live** [PAM] p. 33. LAC silent. |
| Falconry, migratory birds | 30 min before sunrise | sunset | **VERIFIED** [CFR20] 50 CFR 20.109(a) "General hunting regulations, including seasons and shooting hours, apply to falconry"; (b)(4) "Hawking hours: One-half hour before sunrise until sunset except as otherwise restricted by State or Tribal regulations." |
| Falconry, resident game | as the quarry | | **VERIFIED** [LAC] §111.C.6 "Seasons and bag limits are the same as for statewide and WMA regulations." Hours not restated; R.S. 56:116.1(A)(5) covers all methods. |
| Deer, every season and weapon (archery, primitive, still and dog seasons, youth/veterans, physically challenged) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [LAC] §103.A; [RS116.1] (A)(5) (deer covered by (G): "the provisions of this Section shall apply to the taking or possession of deer, bear, and turkey"). [PAM] p. 14 (PDF 16) same. |
| Black bear (permit; Dec. 5-20, 2026) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [LAC] §109.B.1 (quoted section 1). |
| Elk, other big game | no season | | **VERIFIED** (absence of an open season): [RS8] "Game quadrupeds: wild deer, bears, squirrels, and wild rabbits"; no elk season in [LAC] Part XIX. Exotics on licensed supplemented shooting preserves: "one-half hour before sunrise to one-half hour after sunset" (§111.C.9.d.ii). |
| Turkey, spring (youth and regular, all areas) | 30 min before sunrise | **30 min after sunset** | **VERIFIED** [LAC] §113.E "Shooting Hours—one-half hour before sunrise to one-half hour after sunset." [PAM] p. 30 (PDF 32) same. Unusual (like KY): most states close turkey at sunset or noon. No fall turkey season (none in §§113-115). |
| Quail, pheasant, squirrel (fall, spring, youth), rabbit | 30 min before sunrise | 30 min after sunset | **VERIFIED** [LAC] §103.A covers "Resident Game Birds and Animals" (quail, rabbit, squirrel rows); [RS116.1] (A)(5) covers "resident game birds" (defined in [RS8] as "wild turkey, black francolin, bobwhite quail, and pheasants of all species"). Pheasant season "Open concurrently with the quail season; no limit" (§111.C.5). |
| Crow (outlaw bird), Sept. 1, 2026-Jan. 1, 2027 | 30 min before sunrise | 30 min after sunset | **VERIFIED** [RS8] "Outlaw birds: crows, red-wing blackbirds (rice birds), English sparrows, starlings ..."; [RS116.1] (A)(5) applies to "outlaw birds". Season: [LAC] §111.C.4 "The season for crows shall be September 1 through January 1 with no limit." 50 CFR 20.133 sets no hours (VERIFIED). |
| Coyote, feral hog, armadillo (outlaw quadrupeds), year-round | 30 min before sunrise | 30 min after sunset; **night allowed on private land for the landowner, lessee or agent** | **VERIFIED** [LAC] §111.D.9 "Holders of a legal hunting license may take coyotes, feral hogs, and armadillos year-round during legal daylight shooting hours." [RS116.1] (D)(1) "from one-half hour before official sunrise to one-half hour after official sunset"; (D)(2) "On private property, the landowner, or his lessee or agent with written permission and the landowner's contact information in his possession, may take outlaw quadrupeds, nutria, or beaver during nighttime hours." [LAC] §111.D.10 and 76:V.126 add sheriff notification; lights, night vision and thermal allowed. |
| Nutria (Sept. 1-Feb. 28; to Mar. 31 on four coastal WMAs), beaver | "legal shooting hours" (30/30) | | **VERIFIED** [LAC] §111.C.3 "may be taken recreationally ... during legal shooting hours by any legal hunting method". Night take on private land as for outlaw quadrupeds. |
| Raccoon, opossum (no closed season) | **any hour** | | **VERIFIED** [LAC] §111.C.2 "Raccoon and opossum can be taken at night by one or more licensed hunters with one or more dogs and one .22 caliber or smaller rimfire firearm. A licensed hunter may take raccoon or opossum with .22 caliber or smaller rimfire firearm, .36 caliber or smaller muzzleloader rifle, archery gear, air rifle or shotgun during daylight hours." [RS116.1] (C)(1). On WMAs: daylight only except listed night seasons (§111.G.3.i). |
| Bobcat (one per calendar year) | 30 min before sunrise | 30 min after sunset | **VERIFIED** [LAC] §111.C.10 "A basic hunting licensee shall only take bobcat during the time period from one-half hour before sunrise to one-half hour after sunset". Not on state or federal refuges. |
| Fox | no hunting (trap only; chase only otherwise) | | **VERIFIED** [LAC] §111.D.9 "Foxes are protected quadrupeds and may be taken only with traps by licensed trappers during the trapping season." |
| Pen-raised birds on licensed hunting preserves (Oct. 1-Apr. 30) | 30 min before sunrise | **sunset** | **VERIFIED** [LAC] 76:V.305 "The current hours are one-half hour before sunrise to sunset." |

## 4. Date-dependent exceptions (statewide)

- **VERIFIED: black-bellied whistling duck season, Oct. 3-11, 2026, opens at sunrise** ([LAC] §117.E.1). It is a separate, permit-only season; teal (Sept. 19-27) is not sunrise-only (UNVERIFIED-live, [PAM] p. 33).
- **VERIFIED: light goose conservation order runs to 30 min after sunset**, Dec. 7-18, 2026 (between duck splits) and Feb. 8-Mar. 7, 2027, both zones ([LAC] §117.B, §117.G).
- **VERIFIED (absence): no noon or late openers, no early closes, no Sunday or weekday closures statewide.** Searched [LAC] §§103-117 and [PAM] pp. 14-36 for "noon", "a.m.", "p.m.", "Sunday", "Monday" ... "Saturday". The only clock times are on specific lands (section 6) and in the snipe rule for Spanish Lake.
- **VERIFIED: youth and special days keep ordinary hours.** Youth/veterans waterfowl days (§117.I), youth deer and physically challenged deer (§111.E.15-16), youth squirrel, youth turkey (§115.C) carry no hours of their own.
- **Zone- and area-scoped differences change dates only, not hours.** Waterfowl East/West zones, dove North/South zones, deer areas 1-10, turkey areas A-C (all VERIFIED as dates in [LAC]; hours identical across them).
- **VERIFIED: gauge-driven closures (not hours):** Deer Area 1, "Deer hunting in that portion of Madison Parish, east of US-65 and north of the Port Elevator Road, and all lands east of US-65 in East Carroll Parish, will be archery hunting only once the Mississippi River water level at Vicksburg reaches 43.0 feet MSL" ([LAC] §111.F.1.a.i). WMA gauge closures (Attakapas, Pearl River) in section 6.
- **VERIFIED: emergency power.** [LAC] §111.A.1 "The secretary ... has the authority to close or alter seasons in emergency situations"; §111.G.1.c same for WMAs.

## 5. 2026-27 season dates

Dates are **VERIFIED** in [LAC] Part XIX (the June 2026 rule "for the 2026-2027 hunting season", [LR-JUN] p. 992) unless marked; [PAM]/[SCHED] print the same dates. Weekdays derived.

**Zones.** Waterfowl, [PAM] p. 34 (PDF 36) (**UNVERIFIED-live**; the LAC §117 table uses "East Zone"/"West Zone" without describing them, VERIFIED absence): "West: That portion of the state between the Texas State line and the line going south on LA Hwy 79 from the Arkansas border to Homer; then south on LA 9 to Arcadia; then south on LA 147 to Hodge; then south on US 167 to Lafayette; then south and east on US Hwy 90 to the Mississippi state line. East: Remainder of state." Dove, **VERIFIED** [LAC] §117.D.3: "beginning at the Texas-Louisiana border on LA Hwy. 12; thence east along LA Hwy 12 to its intersection with U.S. Hwy 190; thence east along U.S. Hwy 190 to its intersection with I-12; thence east along I-12 to its intersection with I-10; then east along I-10 to the Mississippi state line." Both lines follow highways and cut parishes.

| Season | Dates | Source |
|---|---|---|
| Dove, North Zone | Sept. 5-27; Oct. 10-Nov. 15; Dec. 19, 2026-Jan. 17, 2027 | [LAC] §117.A |
| Dove, South Zone | Sept. 5-20; Oct. 17-Nov. 29; Dec. 12, 2026-Jan. 10, 2027 | [LAC] §117.A |
| Teal | Sept. 19-27, 2026 | [LAC] §117.A |
| Black-bellied whistling duck | Oct. 3-11, 2026 | [LAC] §117.A |
| King/clapper, sora/Virginia rails; gallinules | Sept. 19-27 and Nov. 7, 2026-Jan. 6, 2027 | [LAC] §117.A |
| Snipe | Oct. 31, 2026-Jan. 10, 2027; Jan. 25-Feb. 28, 2027 | [LAC] §117.A |
| Woodcock | Dec. 18, 2026-Jan. 31, 2027 | [LAC] §117.A |
| Ducks, coots, mergansers, West Zone | youth/veterans Nov. 7 and Jan. 30; Nov. 14-Dec. 6; Dec. 19, 2026-Jan. 24, 2027 | [LAC] §117.A |
| Ducks, coots, mergansers, East Zone | youth/veterans Nov. 14 and Feb. 6; Nov. 21-Dec. 6; Dec. 19, 2026-Jan. 31, 2027 | [LAC] §117.A |
| Geese (light, white-fronted, Canada), both zones | Nov. 14-Dec. 6; Dec. 19, 2026-Feb. 7, 2027 (Canada geese closed in a described SW Louisiana area, §117.H) | [LAC] §117.A |
| Light goose conservation order, both zones | Dec. 7-18, 2026; Feb. 8-Mar. 7, 2027 | [LAC] §117.B |
| Falconry extended (ducks, rails, woodcock, dove) | **conflict**: LAC ducks East Oct. 31-Nov. 20 and Dec. 7-18, West Oct. 31-Nov. 13, Dec. 7-18, Jan. 25-31; [PAM] p. 33 East "Nov. 5-20", West "Nov. 5-13"; LAC rails "Oct. 31-Nov. 6, Jan. 7-Jan. 31" vs [PAM] "Nov. 1 - Jan. 31"; LAC woodcock "Nov. 1-Dec. 17" vs [PAM] "Nov. 1 - Jan. 31"; dove Sept. 21-Oct. 7 both | [LAC] §117.C vs [PAM]; hours unaffected (section 9) |
| Crow | Sept. 1, 2026-Jan. 1, 2027 | [LAC] §111.C.4 |
| Quail (and pheasant) | Nov. 21, 2026-Feb. 28, 2027 (rule: third Saturday of November to last day of February; Nov. 21 is a Saturday, derived) | [LAC] §103.B, §111.C.5; [SCHED] |
| Rabbit, squirrel | Oct. 3, 2026-Feb. 28, 2027 (first Saturday of October) | [LAC] §103.B; [SCHED] |
| Squirrel, youth (private land) | Sept. 26-27, 2026 (fourth Saturday of September) | [LAC] §103.B; [SCHED] |
| Squirrel, spring | **May 1-23, 2027** (first Saturday of May for 23 days); closed on Kisatchie NF, NWRs, Corps land; WMAs May 1-9 | [LAC] §103.G; [SCHED] "May 1-23*" |
| Deer, by area (10 areas; archery, CWD-zone archery, primitive, still, dog) | Earliest Aug. 29, 2026 (Area 2 CWD archery); latest Feb. 15, 2027 (Areas 5, 6, 9 archery). Full grid in [SCHED]; formulas in [LAC] §103.C | [LAC] §103.C (formulas); [SCHED] (dates, UNVERIFIED-live as printed dates; the formulas are VERIFIED) |
| Deer, private-land specials | physically challenged Oct. 3-4; youth/veterans Areas 1,4,5,6,9 Oct. 31-Nov. 6, Area 2 Oct. 10-16, Areas 3,7,8,10 Sept. 26-Oct. 2 | [LAC] §111.E.15-16 (formulas); [SCHED] |
| Black bear (permit; Bear Areas 1-7) | **Dec. 5-20, 2026** (derived: "opens the first Saturday in December and remains open through Sunday following the third Saturday in December") | formula VERIFIED [LAC] §109.A.2; dates derived |
| Turkey 2027, Areas A / B / C (private land) | **Apr. 3-May 2 / Apr. 3-25 / Apr. 3-18, 2027** | **Published.** [LAC] §115.B formula (opens first Saturday in April; 30/23/16 days); derived dates match [PAM] p. 30 "Area A: April 3 - May 2*", "Area B: April 3-25*", "Area C: April 3-18*" |
| Turkey 2027, youth and physically challenged (private land) | **Mar. 26-28, 2027** | [LAC] §115.C ("weekend prior ... falls on Easter weekend, then ... will open on Good Friday"; Easter 2027 is Mar. 28, derived); [PAM] p. 30 "March 26-28" |
| Turkey 2027 on NWRs, KNF | Bayou Cocodrie Mar. 27-28 (youth lottery); Lake Ophelia Mar. 27 (youth) and Apr. 3-18; Tensas Mar. 27-28 (youth) and Apr. 3-11; KNF Caney District Apr. 3-18, rest of KNF Apr. 3-25, youth Mar. 26-28 | **UNVERIFIED-live** [PAM] p. 30 and p. 72 (federal brochures not opened) |
| Coochie Brake WMA (new) | deer archery same as outside; small game and waterfowl same as outside; night raccoon Feb. 1-28; turkey closed | **VERIFIED** [LR-SEP] p. 1496, effective Oct. 1, 2026 "for the duration of the 2026-2027 Resident Game Hunting Season" |

## 6. Land with its own hours or closures

### 6a. State land and Commission-regulated federal land (all Central time)

**The headline rule is new for 2026-27: waterfowl on WMAs ends at noon.** [PAM] p. 4 (PDF 6) lists it as major change 14: "Closes waterfowl hunting at 12 noon on all WMAs and public lands EXCEPT for Atchafalaya Delta and Pass-a-Loutre WMAs (pages 54, 57-70 & 72-74)" (UNVERIFIED-live). The legal text is narrower in wording (WMAs only), but the Commission also wrote noon closes into each federal area it regulates.

| Land | Rule | Legal cite (VERIFIED, quoted) | Parish | GIS |
|---|---|---|---|---|
| **Every LDWF WMA except Atchafalaya Delta and Pass-a-Loutre** | waterfowl (ducks, geese, coots) ends **12 noon**; plain reading covers teal, youth/veterans days, BBWD and the light goose order | [LAC] §111.G.13.a "Hunting after 12 noon prohibited on all WMAs except for Atchafalaya Delta and Pass-a-Loutre." (heading 13 "Waterfowl (ducks, geese and coots)"). Individual WMA entries repeat it, e.g. Biloxi §111.G.17.i.ii "waterfowl closed after 12 noon". | statewide | LDWF WMA_2021, incomplete (6d) |
| Atchafalaya Delta WMA | **conflict**: LAC "1/2 hour before sunrise to **2 p.m.** during opening weekends of teal and duck season and 1/2 hour before sunrise to sunset the remainder of the season, and except shooting hours are the same as outside for the Youth Hunt weekend"; [PAM] p. 57 (PDF 59) says "to **12 noon**" on those weekends (UNVERIFIED-live) | [LAC] §111.G.17.c.iv | St. Mary (UNVERIFIED) | present ("Atchafalaya Delta WMA") |
| Pass-a-Loutre WMA | waterfowl to **sunset** (exempt) | [LAC] §111.G.17.jj.ii "Small Game and Waterfowl: same as outside." | Plaquemines (UNVERIFIED) | present ("Pass A Loutre WMA") |
| Sherburne WMA | waterfowl, **snipe, rail, gallinules** end **noon** | [LAC] §111.G.17.tt.iv "Waterfowl, Snipe, Rail, and Gallinules: same as outside except closed during Firearms Either-Sex Deer and except hunting after 12 noon prohibited" | not stated | present |
| Russell Sage WMA | **snipe** ends **noon** "during duck season" (LAC); [PAM] p. 67 (PDF 69): "during open waterfowl seasons" (broader, includes goose-only days Feb. 1-7 East / Jan. 25-Feb. 7 West) | [LAC] §111.G.17.oo.ii "Snipe hunting after 12 noon prohibited during duck season." | Ouachita (owner Ouachita Parish School Board, [PAM]; UNVERIFIED) | present |
| Spanish Lake Recreation Area | **snipe** ends **2 p.m.**, including the conservation order | [LAC] §117.F (section 3) | Iberia | **none found** (not a WMA) |
| Kisatchie National Forest (incl. Catahoula and Red Dirt NWMPs) | waterfowl ends **noon** | [LAC] §111.G.19.a.xi.(b) "Waterfowl: same as outside except waterfowl hunting ceases at 12 noon." | Grant, Rapides, Winn, Natchitoches, Vernon, Webster, Claiborne ([PAM] pp. 71-72; UNVERIFIED-live) | USFS admin boundary only (6d) |
| Bayou Teche NWR | waterfowl ends **noon** (LAC) vs **2 p.m.** (50 CFR, below) | [LAC] §111.G.20.c "Waterfowl: same as outside except closed after 12 noon" | St. Mary ("9,028 acres within St. Mary Parish", §111.G.20) | FWS layer |
| Bonnet Carré Spillway (Corps) | waterfowl ends **noon** | [LAC] §111.G.21.a.iv "Hunting waterfowl after 12 p.m. (noon) prohibited." | St. Charles ([PAM] p. 74; UNVERIFIED-live) | none found |
| Indian Bayou Area (Corps) | waterfowl ends **noon** | [LAC] §111.G.21.b.iii "Hunting waterfowl after 12 noon prohibited." | St. Martin, St. Landry ([PAM] p. 73) | none found |
| Old River Control and Lock Area (Corps) | waterfowl ends **noon**; **Keller's Lake: no waterfowl Sun., Mon., Wed., Fri.** | [LAC] §111.G.21.c.iii "except hunting waterfowl after 12 noon prohibited, waterfowl hunting on Keller's Lake same as outside except prohibited on Sun., Mon., Wed., and Fri." | Pointe Coupee, West Feliciana, Concordia ([PAM] p. 74) | none found |
| Coochie Brake WMA (new, Oct. 1, 2026) | "Small Game and Waterfowl: same as outside" in the emergency rule; the general WMA noon rule (§111.G.13.a) should still apply (ruling 9.5) | [LR-SEP] p. 1496 | not stated | **missing** |

### 6b. National Wildlife Refuges (50 CFR 32.37, VERIFIED, eCFR 2026-12-01)

The CFR opens each refuge "as governed by applicable Federal and State regulations" (§32.37 intro), so the stricter of the two binds (my reading, UNVERIFIED). All quotes from [CFR32]. Clock: Central.

| Refuge | Migratory-bird hours in 50 CFR 32.37 | Days |
|---|---|---|
| Atchafalaya (a) | "as governed by State-issued Sherburne Wildlife Management Area regulations" → **noon** (waterfowl, snipe, rail, gallinule) | |
| Bayou Cocodrie (b)(1)(ii) | "until 12 p.m. (noon) during the State season. We do not open for the special teal season or the State youth waterfowl hunt." | **Wed, Sat, Sun only** |
| Bayou Sauvage (c)(1)(vi) | "from 1/2 hour before legal sunrise until 2 p.m." | **Wed, Thu, Sat, Sun** |
| Bayou Teche (d)(1)(vi) | waterfowl "daily until 2 p.m." incl. teal, youth, veteran; "gallinule, snipe, and rail hunting until 2 p.m." (state rule says noon, 6a) | |
| Big Branch Marsh (e)(1)(ii)-(iii), (e)(2)(v) | waterfowl, snipe, rail, gallinule, dove, goose "until 2 p.m."; "woodcock until 2 p.m."; light goose beyond duck season "until 2 p.m."; **quail "until 2 p.m."** | **Wed, Thu, Sat, Sun** |
| Black Bayou Lake (f)(1)(iii) | "waterfowl hunting until 12 p.m. (noon) ... exit the refuge no later than 1:30 p.m. except for woodcock hunting which ends at legal sunset" | |
| Bogue Chitto (g)(1)(ii), (g)(2)(viii) | duck, merganser, teal, goose, gallinule "until 2 p.m." incl. teal, youth, veterans and "special light goose conservation season"; **quail "until 2 p.m."** | |
| Breton (h) | "[Reserved]" (no hunting) | |
| Cameron Prairie (i)(1)(ii) | "Shooting hours for waterfowl hunts end at 2 p.m. each day." | |
| Cat Island (j)(1)(vii) | waterfowl and gallinule "until 2 p.m." incl. teal, youth, veterans | |
| Catahoula (k)(1)(i) | duck, goose, coot "until 12 p.m. (noon)" | **Tue, Thu, Sat, Sun** |
| D'Arbonne (l)(1)(iii) | "migratory bird hunting until 12 p.m. (noon) ... except for woodcock hunting which ends at legal sunset"; exit by 1:00 p.m. | |
| Delta (m)(1)(ii) | "until 2 p.m." incl. teal, youth, veterans, light goose conservation season | **Wed, Thu, Sat, Sun** |
| Grand Cote (n)(1)(i) | waterfowl "until 12 p.m. (noon)" | **Wed, Sat only** |
| Lacassine (o)(1)(iii) | "Shooting hours end at 2 p.m. each day." | |
| Lake Ophelia (p)(1)(i), (p)(3)(ix) | waterfowl "until 12 p.m. (noon) during the State duck season"; **turkey "only during the first 16 days of the State season until 12 p.m. (noon)"** | **Tue, Thu, Sat** |
| Mandalay (q)(1)(ii)-(iii) | youth only, Hanson Unit, "until 2 p.m." | **Wed, Thu, Sat, Sun** |
| Red River (r)(1)(ii) | waterfowl and other migratory "until 12 p.m. (noon)", woodcock to legal sunset; exit 1:30 p.m. | |
| Sabine (s)(1)(iii) | "Shooting hours end at 2 p.m. each day." | |
| Tensas (t)(1)(iii) | duck, goose, rail, gallinule, coot, snipe "until 2 p.m." | **Tue, Thu, Sat, Sun** |
| Upper Ouachita (u)(1)(iii) | "migratory bird hunting until 12 p.m. (noon)", woodcock to legal sunset; exit 1:00 p.m. | |

Night raccoon/opossum hunts with dogs are allowed on some refuges in December-January (e.g. Black Bayou Lake (f)(2)(iii), D'Arbonne (l)(2)(iii), Red River, Upper Ouachita): text only. Refuge brochures, which can add designated days and times, were not opened (UNVERIFIED).

### 6c. Closures and access rules (summary, VERIFIED unless noted)

WMA entry no earlier than 4 a.m. and exit within two hours after sunset ([LAC] §111.G.1.d); many WMAs close small game and some waterfowl during either-sex firearm deer days or youth deer hunts (individual entries in §111.G.17); waterfowl sanctuaries on Biloxi, Boeuf and Russell Sage closed Nov. 1 through the last day of the light goose order (§111.G.13.b); Elbow Slough WMA dove only on "Saturdays, Sundays and Wednesdays" of the first two splits ([LAC] Elbow Slough entry; [PAM] p. 61); Pearl River WMA all hunting except waterfowl south of US 90 closes when the Pearl River gauge reaches 16.5 ft (§111.G.17.kk); Attakapas deer closes at 15 ft on the Atchafalaya at Butte LaRose (§111.G.17.d.i.(a)); state wildlife refuges (Rockefeller, Marsh Island, State Wildlife Refuge, Elmer's Island) are use-limited by Part III and largely closed to hunting (76:III.309, .337 read only for their "official sunrise" access hours); Bussey Brake WMA "closed to all hunting"; Atchafalaya NWR, Barataria Preserve (National Park Service) and military lands (Fort Polk, Camp Beauregard) carry their own permits (not researched beyond the LAC entries).

### 6d. GIS layers

- **LDWF WMA boundaries (LDWF-labelled, but stale).** ArcGIS Online owner `LDWF_ArcGIS1`, item `accessInformation` "Louisiana Department of Wildlife & Fisheries" (VERIFIED in `gis-agol-item-WMA_2021.json`). That the account is the agency's own could not be confirmed from LDWF's site (403); **UNVERIFIED** ownership.
  - `https://services1.arcgis.com/6euNCaGPCgCzgAVF/arcgis/rest/services/WMA_2021/FeatureServer/0` — polygons, 60 features, fields `FID`, `NAME`, `Date_Estab`, `GIS_Acres`; last edit 2021-05-07. **Name field: `NAME`.** No parish field, no hours field.
  - `.../LDWF_WMA_Refuge/FeatureServer/0` — 59 polygons, fields add `Link`, `Lease`; last edit 2019-11-25.
  - `.../LDWF_WMA/FeatureServer` (item modified 2024-03-14) returns **no layers** (`"layers":[]`).
  - **Completeness, VERIFIED by name comparison with [LAC] §111.G.17:** present: Atchafalaya Delta, Pass A Loutre, Sherburne, Russell Sage, Biloxi and most others. **Missing:** Bogue Chitto WMA and Flatwoods Savanna WMA (new seasons 2026-27), Bussey Brake, Coochie Brake (new Oct. 2026) **DISPUTED: see 11.2**; renamed or differently spelled: "Fort Polk WMA"/"Peason Ridge WMA" vs LAC "Fort Polk-Vernon"/"Fort Polk North", "Hutchinson Creek" (LAC uses both spellings) **DISPUTED: see 11.3**, "Lake Ramsay Savannah" vs "Lake Ramsey". The layer also holds refuges and conservation areas (e.g. "Rockefeller Wildlife Refuge", "White Lake Wetlands Conservation Area") that are not WMAs for the noon rule.
- **USFWS refuges, VERIFIED:** `https://services.arcgis.com/QVENGdaPbd4LUkLV/ArcGIS/rest/services/FWSInterest_Simplified_Authoritative/FeatureServer/0`, name field `ORGNAME`. A Louisiana-envelope query returned all 20 hunt refuges in 6b (Tensas appears as "TENSAS RIVER NATIONAL WILDLIFE REFUGE", Bayou Sauvage as "BAYOU SAUVAGE URBAN ..."), plus out-of-state neighbours to filter out.
- **Kisatchie NF, VERIFIED exists:** `https://apps.fs.usda.gov/arcx/rest/services/EDW/EDW_ForestSystemBoundaries_01/MapServer/0`, `forestname` "Kisatchie National Forest". This is the **administrative** boundary, which includes private inholdings; a USFS ownership layer was not checked.
- **Not found:** Corps areas (Bonnet Carré, Indian Bayou, Old River), Spanish Lake Recreation Area, waterfowl and dove zone polygons, any statewide "public lands" layer (PAD-US not checked).

## 7. Validity and publication timing

- **VERIFIED: licences run 365 days from purchase, not a fixed year.** [PAM] p. 6 (PDF 8) "(LICENSES VALID FOR 365 DAYS FROM PURCHASE)" (UNVERIFIED-live as a pamphlet claim; not needed for hours).
- **VERIFIED: the rule is adopted per hunting season, with a two-year deer schedule.** [LR-JUN] p. 992 preamble: the Commission "amends ... the resident game hunting season for the 2026-2027 hunting seasons ... the turkey hunting areas, and seasons, and bag limits for the 2027 turkey season, and the migratory bird seasons, regulations, and bag limits for the 2026-2027 hunting season ... This Rule is hereby adopted on the day of promulgation." [LAC] §103.C "Deer Hunting Schedule 2026-2027" and §103.D "Deer Hunting Schedule 2027-2028" (next year's deer dates are already law).
- **Derived: the 2026-27 regulation year runs from Aug. 29, 2026** (Area 2 CWD archery) **to May 23, 2027** (spring squirrel), with the 2027 turkey season inside it. All of it fits the app's REGS_2026 window (Aug. 1, 2026-July 31, 2027).
- **VERIFIED: publication cadence in 2026.** Final rule in the June 20, 2026 Register ([LR-JUN]); pamphlet "UPDATED JULY 7, 2026" ([PAM-JUL], archive copy) announced Jul. 15, 2026: "The Louisiana Department of Wildlife and Fisheries (LDWF) has released its 2026-27 hunting regulation pamphlet online at the LDWF website ... Printed copies of the pamphlets will be available in August" ([ARCH-NEWS], archive copy, UNVERIFIED-live); revised pamphlet "UPDATED OCTOBER 16, 2026" ([PAM]) with no hours changes. Mid-season emergency rules appear in the Register (Coochie Brake, Sept. 2026).
- **UNVERIFIED: next year.** Expect a Notice of Intent for 2027-28 migratory dates in early-to-mid 2027 and a final rule in the June 2027 Register (pattern of LR 50:790 June 2024, LR 51:825 June 2025, LR 52:992 June 2026 in the §101 history). Teal and BBWD dates for September 2027 will come with it.
- **UNVERIFIED-live: pending turkey methods rule.** [PAM] p. 32 (PDF 34): "a proposed rule prohibiting the use of hunting methods known as fanning or reaping for turkey hunting on Wildlife Management Areas (WMAs) and other public lands is under consideration and may be in effect for the 2027 turkey season." Methods only.

## 8. Official source list (pollable)

1. LAC Title 76 (whole title, re-issued as the code updates; stable media path so far): https://www.doa.la.gov/media/ln5kb5vu/76.docx , index https://www.doa.la.gov/doa/osr/louisiana-administrative-code/
2. Louisiana Register monthly issues (watch for Wildlife and Fisheries Commission Notices of Intent, Rules and Declarations of Emergency): https://www.doa.la.gov/doa/osr/louisiana-register/ (each issue is `/media/<id>/26MM.docx`; ids change)
3. R.S. 56:116.1 https://legis.la.gov/Legis/Law.aspx?d=104867 ; R.S. 56:8 https://legis.la.gov/Legis/Law.aspx?d=105616 ; R.S. 1:50 https://legis.la.gov/Legis/Law.aspx?d=1187421
4. LDWF seasons and regulations page (**403 to scripts; hand check**): https://www.wlf.louisiana.gov/page/seasons-and-regulations ; pamphlet file https://www.wlf.louisiana.gov/assets/Resources/Publications/Regulations/26LAHD.pdf (name changes yearly)
5. Publisher copies: https://www.eregulations.com/louisiana/hunting (shows "Last Updated"), PDF https://www.eregulations.com/assets/docs/guides/26LAHD-LR3.pdf (suffix changes with each update), schedules https://www.eregulations.com/assets/docs/resources/LA/2026-2027-Louisiana-Hunting-Schedules.pdf
6. 50 CFR 32.37: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-C/part-32/subpart-B/section-32.37
7. 50 CFR part 20: https://www.ecfr.gov/current/title-50/chapter-I/subchapter-B/part-20 ; 49 CFR 71: https://www.ecfr.gov/current/title-49/subtitle-A/part-71
8. GIS: the WMA_2021 and FWS layers in 6d.

## 9. Open questions / not verified

1. **Does the noon close reach every "public land", including NWRs whose federal rule says 2 p.m.?** The LAC says noon on WMAs and writes noon into Kisatchie, Bayou Teche NWR and the three Corps areas; the pamphlet says "all WMAs and public lands"; 50 CFR 32.37 lets Bayou Sauvage, Bayou Teche, Big Branch Marsh, Bogue Chitto, Cameron Prairie, Cat Island, Delta, Lacassine, Mandalay, Sabine and Tensas run to 2 p.m. Recommendation (stricter, per standing ruling): show **noon** on every WMA, Kisatchie, Corps area and NWR, and say the refuge's own rule reads 2 p.m.
2. **Atchafalaya Delta opening weekends: 2 p.m. (LAC) or noon (pamphlet)?** Recommendation: noon (stricter), naming both. Also rule on which weekends count: teal Sept. 19-20 and the first duck weekend (Atchafalaya Delta lies south of US 90, so West Zone, Nov. 14-15, derived); is the second split's opening (Dec. 19-20) an "opening weekend"? Recommend yes (stricter).
3. **Does the WMA noon rule cover teal, BBWD, youth/veterans days and the light goose order?** Plain reading of §111.G.13.a ("Waterfowl (ducks, geese and coots)") says yes, and Atchafalaya Delta's text exempting "the Youth Hunt weekend" implies the default covers youth days. Recommend yes.
4. **Russell Sage snipe: "duck season" (LAC) or "open waterfowl seasons" (pamphlet)?** Recommend the pamphlet's broader window (stricter).
5. **Coochie Brake WMA** emergency rule says waterfowl "same as outside"; recommend the general WMA noon close applies (it is a WMA), and note the boundary is not in any layer.
6. **"Official sunrise"** is undefined; recommend standard USNO/NOAA sunrise at the spot.
7. **Teal, geese, rails, gallinules, woodcock hours** rest on the pamphlet (and 50 CFR 20.117(f) for ducks only); the LAC is silent. Recommend 30 min before sunrise to sunset, as printed.
8. **Falconry extended-season dates** differ between LAC §117.C and the pamphlet; hours are the same either way. Recommend the LAC dates if the app ever shows falconry seasons.
9. **DST**: confirm no 2025-26 federal change made R.S. 1:50 operative (only the 2024 USC edition was opened).
10. **WMA boundaries**: the LDWF layer is from 2021, misses at least four current WMAs and mixes in refuges/conservation areas; ownership of the ArcGIS account is unconfirmed. Needs a current layer from LDWF or hand-built polygons.
11. **Refuge brochures** (fws.gov) and Barataria Preserve (NPS) rules not opened; they may add days or times.
12. **Tribal lands** (Louisiana has federally recognised tribes) not researched.
13. **Parish of each site** in 6a is unconfirmed where marked; the GIS layer has no parish field.

**Needs hand download** (live LDWF files the scripts were refused):
- https://www.wlf.louisiana.gov/page/seasons-and-regulations (archive copy of 2026-10-15 used)
- https://www.wlf.louisiana.gov/assets/Resources/Publications/Regulations/26LAHD.pdf (archive copy of 2026-07-22 used; the October 16 update was read from eRegulations)
- https://www.wlf.louisiana.gov/news/ldwf-releases-202627-hunting-regulation-online-pamphlet (archive copy of 2026-08-14 used)
- Check on the live LDWF page whether it links the eRegulations copy, which would lift the [PAM] claims to VERIFIED.

## 10. Engine fit

Read-only review of `ducktyping/public/shooting-hours-states.js`: the header comment and helpers (lines 1-88: `D`, `REGS_2026`, `SR`, `SS`, `CLOCK`, `CLOCK_IN`, `TZ_SHIFT`, `zoneOf`, `looseZones`), the KY entry (lines 664-740) and the PA entry (lines 742-814).

**Fits existing shapes**
- `method: 'local'`, `fidelity: 'local'`, `tz` omitted (CT), no `tzCounties`, no `tzSplit`; `regs: REGS_2026`.
- `waterfowl` `SR(-30)`→`SS(0)` (ducks, geese, coots, teal, youth/veterans days, rails, gallinules, snipe, woodcock); `siteKnown: true` with a `site` text for the noon close.
- `bbwd` `SR(0)`→`SS(0)`, `season: [D(2026,10,3), D(2026,10,11)]` (like KY's crane rule).
- `lightgoose` `SR(-30)`→`SS(30)`, `season: [[D(2026,12,7), D(2026,12,18)], [D(2027,2,8), D(2027,3,7)]]`.
- `dove` `SR(-30)`→`SS(0)`; no `adjust` needed (no noon opener).
- `deer` (deer, bear, exotics), `turkey`, `small` (quail, pheasant, rabbit, squirrel), crow, bobcat, nutria, coyote/hog/armadillo by day: all `SR(-30)`→`SS(30)`. Turkey note as in KY (closes 30 min after sunset). Turkey `season` for 2027 can be filled now (Areas A-C, youth Mar. 26-28).
- `nohours` `none: true` for raccoon/opossum, with text for the night rules and the private-land night take of coyote, hog, armadillo, nutria and beaver (standing ruling: night windows in text).
- WMA noon close: `siteRules` like KY's `'ky-waterfowl'`, `{ rules: ['waterfowl', 'lightgoose', 'bbwd'], own: true }`, with `close: CLOCK(12)` per site; Atchafalaya Delta and Pass-a-Loutre as their own site records. NWR 2 p.m./noon closes and Lake Ophelia's turkey noon are the same shape (`own: true`), keyed to the FWS layer.
- Atchafalaya Delta's dated close (opening weekends only): a site rule with `windows` (as KY uses), close `CLOCK(12)` under ruling 9.2.
- Sources/watch lists map onto section 8.

**Needs something new**
1. **weekday-site-closure** — refuge waterfowl only on named weekdays (Bayou Cocodrie Wed/Sat/Sun; Bayou Sauvage, Big Branch, Delta, Mandalay Wed/Thu/Sat/Sun; Catahoula and Tensas Tue/Thu/Sat/Sun; Grand Cote Wed/Sat; Lake Ophelia Tue/Thu/Sat), Keller's Lake closed Sun/Mon/Wed/Fri, Elbow Slough dove Sat/Sun/Wed. `adjust.days` exists for statewide rules; site rules with `days` are not visible in the KY/PA entries.
2. **zone-scoped-override** — waterfowl East/West and dove North/South zones follow highways and cut parishes; hours are identical, so this matters only for "is the season open here". No official zone polygons found.
3. **public-land-scope** (new label) — the pamphlet's "noon on all public lands" cannot be drawn without a statewide public-land layer; WMA polygons are incomplete (9.10) and Corps areas and Spanish Lake have none. Until then the honest form is `site` note text plus `siteRules` for the polygons that exist.
4. **site-dated-close by species group** — Sherburne (noon for waterfowl and snipe/rail/gallinule) and Russell Sage (noon for snipe only during duck season) need a site rule that applies to a sub-group inside the `waterfowl` rule. Separate `snipe` rule ids, or `own: true` text, would cover it.

## 11. Verification pass (independent, 2026-12-06)

**Bottom line:** every hours and clock claim in sections 1 to 6 holds against the source. The four disputes are a miscount, two errors in the GIS-layer audit and one wrong statement in the source notes. None of them changes an opening or closing time. The more important findings are under *Omissions*: White Lake WCA has a noon waterfowl close and 9 a.m. lottery-hunt ends, and Louisiana now has a recreational alligator season with sunrise-to-sunset dispatch hours. Neither is in the sheet.

### What I opened and how

- **LAC Title 76.** I downloaded the live https://www.doa.la.gov/media/ln5kb5vu/76.docx again on 2026-12-06. It is still the file linked as "Title 76, Wildlife and Fisheries" from the OSR index, and it is byte-identical to `lac-title76.docx` (Last-Modified Mon, 30 Nov 2026 18:25:51 GMT). I read it with `textutil` and checked §§101-117 of Part XIX line by line: §103.A-G, §109.A-B, §111.A, B, C.2-10, D.7, D.9-10, E.8, E.15-16, F.1.a.i, G.1.c-d, G.3.i, G.5.f, G.8, G.9.m, G.13.a-c, every §111.G.17 entry the sheet cites (c, d, i, jj, kk, n, oo, r, tt), G.19.a (KNF), G.20 (Bayou Teche) and G.21.a-c (Corps). I also read §113.E, §115.B-C, §117.A-I, 76:V.126 and V.305, and 76:III.309, 310, 323, 335 and 337.
- **Louisiana Register.** I downloaded the June 2026 and September 2026 issues live from the OSR Register index; both are byte-identical to the saved copies. I compared 14 hours provisions verbatim between the LR June Rule (p. 992 ff.) and the LAC; all 14 match. I also downloaded the July, August, October and November 2026 issues (copies kept only in my scratchpad) and read their contents pages and Wildlife and Fisheries items.
- **R.S. 56:116.1, R.S. 56:8 and R.S. 1:50.** I fetched them live from legis.la.gov; all three are byte-identical to the saved HTML.
- **eCFR.** I fetched 49 CFR part 71, 50 CFR 32.37 and 50 CFR part 20 live through the eCFR versioner API at 2026-12-03, the latest date for titles 49 and 50. The text of each is identical to the saved 2026-12-01 copies. The last amendments are 32.37 on 2026-09-01 and part 20 on 2026-08-31. 15 U.S.C. 260a on govinfo is still the 2024 edition and is byte-identical to the saved copy.
- **LDWF.** The LDWF site **did not refuse me**: on 2026-12-06 https://www.wlf.louisiana.gov/page/seasons-and-regulations and the pamphlet PDF both returned HTTP 200 to curl. Under "Hunting: 2026-2027" the live page links LDWF's own `/assets/Resources/Publications/Regulations/26LAHD.pdf` and a fliphtml5 flipbook; it does not link eRegulations.
  - The live 26LAHD.pdf (Last-Modified 20 Oct 2026, cover "UPDATED OCTOBER 16, 2026", 80 pp.) differs from the July archive copy, so I saved it as `ldwf-26LAHD-live.pdf` next to the other downloads.
  - Word for word, its text is identical to [PAM] (`26LAHD-LR3.pdf`, eRegulations). The only differences are 13 hyphenation splits.
  - Every [PAM] quote I checked is at the cited page of the live LDWF file, including:
    - p. 33 (PDF 35), migratory hours, which also reads "Shooting hours for snipe at the Spanish Lake Recreation Area in Iberia Parish, including the Conservation Order, shall end at 2 p.m.";
    - p. 4 (PDF 6), change 14;
    - p. 57 (PDF 59), Atchafalaya Delta "to 12 noon";
    - p. 67 (PDF 69), Russell Sage "during open waterfowl seasons";
    - p. 34 (PDF 36), waterfowl zones;
    - p. 36 (PDF 38), conservation order hours;
    - p. 14 (PDF 16), deer hours, and p. 30 (PDF 32), turkey hours and dates;
    - p. 33, falconry dates, and p. 1 (PDF 3), disclaimer and imprint.
  - The **[PAM] claims tagged UNVERIFIED-live now rest on a live agency copy**. I left the tags as written.
- **eRegulations.** The live eRegulations [PAM] and [SCHED] files have the same length and Last-Modified as the saved copies (26 Oct 2026 and 3 Sep 2026).
- **GIS.** I re-queried the LDWF `WMA_2021` layer live. It has 60 names, fields `FID`, `NAME`, `Date_Estab`, `GIS_Acres` and a last edit of 2021-05-07, and `LDWF_WMA` still has no layers. I re-queried the USFS and FWS layers with spot queries.
- **Derived dates.** I recomputed every date the rules depend on with Python's calendar, and all of them match the sheet:
  - Aug. 29, Sept. 26, Oct. 3 and Nov. 21, 2026 are Saturdays.
  - Bear: Dec. 5-20.
  - Easter 2027 is Mar. 28, so youth turkey runs Mar. 26-28. The §115.B Good-Friday shift does not apply, because Apr. 3 is not the day before Easter.
  - Turkey Areas A, B and C run Apr. 3-May 2, Apr. 3-25 and Apr. 3-18.
  - Spring squirrel runs May 1-23 (WMAs May 1-9).
  - Youth deer runs Oct. 31-Nov. 6, Oct. 10-16 and Sept. 26-Oct. 2.
  - DST ends Nov. 1, 2026 and starts Mar. 14, 2027, both Sundays.
- **Clock zone (section 2).** I confirmed it against the live eCFR. §71.6(a) is quoted correctly. The paragraph headings of §71.5 are Minnesota-Michigan-Wisconsin, Indiana-Illinois, Kentucky, Tennessee, Georgia-Alabama and Florida; those of §71.7 are Montana-North Dakota, South Dakota, Nebraska, Kansas-Colorado and Oklahoma-Texas-New Mexico. "Louisiana" does not occur in part 71. §71.2 (current to 2026-12-03) restates DST from 2 a.m. on the second Sunday in March to 2 a.m. on the first Sunday in November. That supports, but does not by itself prove, the UNVERIFIED DST line in section 2.

All VERIFIED claims in sections 1-4 were checked. In sections 5 and 6, every hours or clock claim was checked (all of 6a and 6b) along with most of the rest. I checked all date rows in section 5 against §117.A-C, §103, §109, §111.E and §115.

### Disputed claims

1. **Section 1, count of "sunrise" in the LAC.** The sheet says "[LAC] Title 76 has 47 occurrences of "sunrise"". The same file (`lac-title76.docx`, byte-identical to the live 76.docx) converted with `textutil` has **49** occurrences of "sunrise", all lowercase. The point the count supports still holds: none of them is in a table, names a reference place or mentions the USNO.
2. **Section 6d, list of WMAs missing from the GIS layer.** The sheet lists the WMAs missing from `WMA_2021` as Bogue Chitto, Flatwoods Savanna, Bussey Brake and Coochie Brake. The list leaves out **John Franks WMA**, which has its own entry, LAC §111.G.17.aa: "John Franks ... Deer ... Archery Only: Oct. 1-Jan. 31, either-sex ... Small Game and Waterfowl: same as outside." No John Franks feature is among the 60 `NAME` values (live query, 2026-12-06), so it is a fifth WMA with no polygon that is still subject to the §111.G.13.a noon close.
3. **Section 6d, the "Hutchinson Creek" spelling.** The sheet says "(LAC uses both spellings)". The LAC has one occurrence, "Hutchinson" (§111.G.17.y, "Hutchinson Creek"). The other spelling, "Hutchison" (2 occurrences), comes from the pamphlet, for example p. 48 (PDF 50) "Hutchison Creek". The layer's "Hutchinson Creek WMA" matches the LAC, so this name is not a mismatch.
4. **Source [LR-SEP], "none has another hunting-season rule".** This is wrong. The August 2026 Register (https://www.doa.la.gov/media/1lrkr4q4/2608.docx, p. 1392) prints a final **RULE**, "Recreational Alligator Hunting Season (LAC 76:V.703)": "hereby adopts LAC 76:V.703 to establish a recreational alligator hunting season". The rule carries an hours provision; see omission 2. The November 2026 issue also holds a Notice of Intent amending LAC 76:XIX.111 (see omission 8). It is proposed only and not in force.

### Claims I could not re-open

None. Every source was reachable live on 2026-12-06, including LDWF. Two things I did not redo:
- I did not re-check the section 7 claims, which were outside this pass.
- I did not re-read the LDWF news release behind [ARCH-NEWS].

### Omissions (hours rules in the official texts that the sheet does not mention)

1. **White Lake Wetlands Conservation Area (LDWF-administered, not a WMA).**
   - LAC 76:III.335.M: "Waterfowl hunting is prohibited after noon on all portions of the White Lake WCA, including those areas which are leased for hunting purposes."
   - Lottery hunts end earlier still:
     - teal: "Hunting will end no later than 9 a.m." (335.P.b.i(b));
     - marsh waterfowl: "begin in the morning at legal shooting time and will end no later than 9 a.m." (335.P.c);
     - rice field: "no later than 9:30 a.m." (335.P.d);
     - youth: "no later than 9 a.m." (335.P.e).
   - Neither the sheet nor the pamphlet mentions any of this. The sheet's 6d calls White Lake "not a WMA for the noon rule", but it has its own noon rule.
2. **Recreational and commercial alligator hunting.** LAC 76:V.703 (new; LR 52:1392, Aug. 2026): "Alligators taken from the wild may be dispatched or removed from hook and line, or snatch hook, only during daylight hours between official sunrise and official sunset". Lines must be removed "no later than sunset of the last day of the open season". 76:V.701 (commercial) says the same. The rule does not fix season dates ("set by the ... Commission").
3. **Nuisance nutria.** LAC 76:XIX.111.D.7: "nutria cannot be taken by the use of headlight and gun between the hours of sunset and sunrise." This is a sunset-to-sunrise bar on nuisance removal, not the 30/30 window.
4. **Nuisance and depredation permits.**
   - 76:V.125: "only by trapping or shooting during legal daylight hours"; deer "may only be taken during daylight hours".
   - 76:V.135 (aerial feral hog control): "from one-half hour before official sunrise to one-half hour after official sunset."
5. **After-hours deer recovery.**
   - §111.E.8 (not on WMAs): a hunter or tracker may pursue a deer "legally shot and mortally wounded during legal hunting hours, after legal hunting hours, and to dispatch the deer", using a handgun.
   - §111.G.8 (WMAs): tracking dogs may be used after legal hunting hours, but "no person accompanying a dog after legal hunting hours may carry a firearm".
   - §111.D (drones): "A drone may only be used for deer or bear recovery outside of legal hunting hours."
6. **Kisatchie NF, beyond waterfowl.**
   - LAC §111.G.19.a.xi.(c): "Feral Hogs, Coyotes, Armadillos and Beavers: may be taken during daylight hours only, on any KNF hunt".
   - xi.(d): raccoon and opossum "during daylight or nighttime from Oct. 1 through Feb. 28".
   - The sheet's KNF row gives only the waterfowl noon close.
7. **Mandalay NWR, a 2 p.m. start for non-waterfowl hunting.** 50 CFR 32.37(q): "The Hanson Unit is closed to youth hunting prior to 2 p.m. on Wednesdays, Thursdays, Saturdays, and Sundays during waterfowl hunt season", and "We close the Hanson Unit to big game hunting prior to 2 p.m." on those days. This is a late opener, which the sheet's table (closes only) does not carry. Also from 50 CFR 32.37:
   - Grand Cote (n)(1)(ii): "We prohibit teal hunting during the State September season" (a date rule, not hours).
   - Bayou Cocodrie (b)(1)(ii) and Grand Cote also exclude teal; Bayou Cocodrie also excludes youth days, which the sheet quotes.
8. **Pending rule (watch item, not in force).** The November 2026 Register's Notice of Intent "Rule Review and Streamlining of Refuges, Conservation Areas, Preserves, and Wildlife Management Area Provisions (LAC 76:III.Chapters 1 and 3; and LAC 76:XIX.111)" moves WMA rules into Part XIX and amends Spanish Lake and White Lake provisions. Comments close "4:30 p.m., December 29, 2026", so it cannot take effect before then. I found no change to hunting hours in it, but it may renumber the cites in 6a.
9. **Lesser access-time rules** that the app may want as text:
   - WMA ATVs are barred "from two hours after sunset to 4 a.m." (§111.G.9.m).
   - Internal-combustion vessels are barred "12 noon to 4 a.m. from Nov. 1-Jan. 31" on named WMAs (§111.G.13.c).
   - Blinds must be removed "within two hours after the end of legal shooting time" (§111.G.5.f).
   - Joyce WMA Swamp Walk is closed "from 30 minutes after sunset to 30 minutes before sunrise" (§111.G.17.bb).
   - Elmer's Island access runs "thirty minutes before official sunrise to thirty minutes after official sunset" (76:III.337).

### Edition check, per main source

| Source | Live landing page / file checked 2026-12-06 | Result |
|---|---|---|
| [LAC] Title 76 | OSR LAC index → `/media/ln5kb5vu/76.docx` | Same file (byte-identical), "November 2026", Last-Modified 2026-11-30. **In force.** |
| [LR-JUN] June 2026 Register | OSR Register index, "June Edition" | Byte-identical. Final Rule for 2026-27; no later rule amends Part XIX hours (Jul-Nov issues read; Dec. issue not yet out). **In force.** |
| [LR-SEP] Sept. 2026 Register | OSR Register index, "September Edition" | Byte-identical. Coochie Brake emergency rule effective Oct. 1, 2026. **In force.** |
| R.S. 56:116.1, 56:8, 1:50 | legis.la.gov | Byte-identical. **Current.** |
| [PAM] eRegulations 26LAHD-LR3 | eRegulations; LDWF page links LDWF's own 26LAHD.pdf | eRegs file unchanged. LDWF's live file (Oct. 16 update) saved as `ldwf-26LAHD-live.pdf`; text identical to [PAM]. **Current edition.** |
| [PAM-JUL] archive 26LAHD (July 7) | LDWF live 26LAHD.pdf | **Superseded** by the Oct. 16 update (the sheet already says so). Hours text unchanged. |
| [SCHED] eRegs schedules | eRegulations | Unchanged (Last-Modified 2026-09-03). Current. |
| [CFR32] 50 CFR 32.37 | eCFR, up to date 2026-12-03 | Identical text; last amended 91 FR 56326 (Sept. 1, 2026). **In force.** |
| [CFR20] 50 CFR part 20 | eCFR 2026-12-03 | Identical text. **In force.** |
| [CFR49] 49 CFR part 71 | eCFR 2026-12-03 | Identical text. **In force.** |
| [USC] 15 U.S.C. 260a | govinfo "mostrecent" | Still the 2024 edition (byte-identical). Later amendment not ruled out from this source; 49 CFR 71.2 (current) restates the same DST rule. |

## Top-up 2026-12-08

Sources read for this pass: [PAM-LIVE] `ldwf-26LAHD-live.pdf` (LDWF's own 26LAHD.pdf, "UPDATED OCTOBER 16, 2026"), the WMA schedules pp. 57-70 (PDF 59-72), federal lands pp. 71-75 (PDF 73-77), turkey p. 30 (PDF 32), zones p. 34 (PDF 36); [LAC] Part XIX; [CFR32] 50 CFR 32.37; LDWF ArcGIS HuntingAreas layer 4. VERIFIED unless marked derived.

- Waterfowl zones, 2026-27: [PAM-LIVE] p. 34 "WATERFOWL AND GOOSE HUNTING ZONES / West: That portion of the state between the Texas State line and the line going south on LA Hwy 79 from the Arkansas border to Homer; then south on LA 9 to Arcadia; then south on LA 147 to Hodge; then south on US 167 to Lafayette; then south and east on US Hwy 90 to the Mississippi state line. East: Remainder of state."
- Zone layer: https://services1.arcgis.com/6euNCaGPCgCzgAVF/arcgis/rest/services/HuntingAreas/FeatureServer/4 "WaterfowlZones", field Zone (East, West), lastEditDate 2021-11-15, no description or copyright text. Same service: layer 1 DoveHuntingZones, layer 2 GooseHuntingZones (same edit date).
- Zone layer proved against the text (derived, Census 2023 gazetteer place points vs the layer's shared East/West line): Haynesville (LA 79) 0.27 km, Homer 0.18 km, Arcadia 0.19 km, Hodge 0.51 km, Jonesboro 0.11 km, Winnfield 0.12 km, Ville Platte 0.15 km, Opelousas 1.2 km, Lafayette 2.5 km (city centroid), Franklin 0.9 km, Morgan City 0.9 km, Boutte 1.1 km from the line; the line's north end is on the Arkansas line (33.017 N) near LA 79 and its east end on the Pearl River (-89.61). Minden and Lake Charles fall West, Ruston, Monroe, Baton Rouge and Slidell East.
- Goose seasons are the same in both zones: [LAC] §117.A light and white-fronted geese and Canada geese, "East Zone: Nov. 14-Dec. 6, Dec. 19-Feb. 7; West Zone: Nov. 14-Dec. 6, Dec. 19-Feb. 7" (Canada geese: same dates; closed area §117.H).
- Youth and veterans duck days: [LAC] §117.A "West Zone: Nov. 7 and Jan. 30 (Youth and Veteran's only)"; "East Zone: Nov. 14 and Feb. 6 (Youth and Veteran's only)".
- WMA small game: [PAM-LIVE] p. 54 "SMALL GAME (SQUIRREL, RABBIT, QUAIL, MOURNING DOVE, WOODCOCK, SNIPE, RAIL AND GALLINULE) Same as outside unless otherwise specified"; [LAC] §111.G.12 same list.
- Statewide turkey on private land only: [PAM-LIVE] p. 30 "*Seasons Open in Areas A, B and C, on private lands only. See separate WMA Schedules, National Wildlife Refuge Schedules, and Federal Lands Schedules for season dates on those areas."
- Spring squirrel: [LAC] §103.G.2-3 closed on "Kisatchie National Forest, national wildlife refuges, and U.S. Army Corps of Engineers property and all WMAs except as provided in Paragraph 3"; WMAs "first Saturday of May for nine days on all WMAs except Fort Polk-Vernon, Fort Polk North, Camp Beauregard, Atchafalaya Delta, Pass-a-Loutre and Salvador/Timken"; [PAM-LIVE] WMA entries print "May 1-9"; Biloxi and Bogue Chitto entries "CLOSED to ... squirrel hunting during the spring season".
- WMA closed days, turkey days and squirrel days, by entry ([PAM-LIVE] pp. 57-70; "SGW" = small game and waterfowl closed; turkey "none listed" = no WMA turkey season):
  - Alexander State Forest: small game closed Oct. 10-11, Nov. 7-8 & 27-29; Turkey CLOSED; spring squirrel May 1-9.
  - Atchafalaya Delta: "Small Game: Same as outside EXCEPT Rabbit Only: Wax Lake Delta: Oct. 3-31 and Feb. 1-28 ... Nov. 1 - Jan. 31 without beagles only. Main Delta: Feb. 1-28 ... CLOSED October through January"; Big Island closed Oct. 1 through the last youth deer day; Main Delta closed to all but youth deer hunters in the youth deer seasons; no turkey listed.
  - Attakapas: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1, Nov. 27-29 and Dec. 12-13; Turkey Closed; spring May 1-9.
  - Bayou Macon: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; Turkey CLOSED; spring May 1-9.
  - Bayou Pierre, Big Colewa Bayou, Manchac, Marsh Bayou, Soda Lake (east of Twelve Mile Bayou; west of it falconry only): no closed days; no turkey listed; spring May 1-9.
  - Big Lake: SGW closed Nov. 27-29 (small game also Oct. 31-Nov. 1 south of Big Lake and Crystal roads only); Turkey April 3-11, Youth March 26-28; spring May 1-9.
  - Biloxi: no closed days; spring squirrel closed; no turkey listed; sanctuary closed Nov. 1-March 7.
  - Bodcau: SGW closed "ONLY during youth deer hunt on designated portion and entire area Oct. 24-25"; Turkey April 3-18, Youth March 26-28 and April 24-25; Youth Squirrel Hunt Sept. 26-27; spring May 1-9.
  - Boeuf: SGW closed Oct. 10-11 (south of LA 4 only) and Nov. 27-29; Turkey CLOSED; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Buckhorn: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1, Nov. 27-29 and Dec. 12-13; Turkey CLOSED; spring May 1-9.
  - Camp Beauregard: AREA CLOSED Nov. 14-15; SGW closed Nov. 14-15 & 27-29 and Dec. 12-13; spring squirrel closed; Turkey April 3-11.
  - Clear Creek: AREA CLOSED Oct. 24-25; SGW closed Oct. 24-25, Oct. 31-Nov. 1 and Nov. 27-29; Turkey April 12-May 2, lottery youth March 26-27 and general April 3-4 & 10-11; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Dewey W. Wills: SGW closed Oct. 31-Nov. 1 (north of the Diversion Canal only) and Nov. 27-29 (entire area) "EXCEPT waterfowl hunting will be allowed in the greentree impoundment and Catahoula/Little River Basin ... Nov. 27-29"; Turkey Closed; spring May 1-9.
  - Elm Hall: SGW closed Nov. 27-28; no turkey listed; spring May 1-9.
  - Floy Ward McElroy: "Access restricted"; only lottery deer hunts listed.
  - Fort Polk-Vernon and Fort Polk North (layer: Fort Polk, Peason Ridge): SGW closed Oct. 31-Nov. 1 and Nov. 27-29; spring squirrel closed; Turkey April 3-May 2, Youth Lottery March 27.
  - Grassy Lake: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; Turkey CLOSED; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Hutchinson Creek and Tangipahoa Parish School Board: Turkey Youth March 26-27, "Turkey: Same as outside"; no closed days; spring May 1-9.
  - J.C. "Sonny" Gilbert: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; Turkey Youth March 26-28, General Lottery April 3-5, 6-8 & 9-11; spring May 1-9.
  - Joyce: AREA CLOSED Nov. 7-8; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; no turkey listed; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Lake Boeuf: "Small Game: Nov. 1 - Feb. 28"; no turkey listed; spring May 1-9.
  - Lake Ramsay Savannah: Turkey Youth March 26-27, Turkey April 3-18; no closed days; spring May 1-9.
  - Little River: Turkey April 3-18; Youth Squirrel Sept. 26-27; no closed days; spring May 1-9.
  - Loggy Bayou: SGW closed Nov. 27-29; no turkey listed; spring May 1-9.
  - Maurepas Swamp: AREA CLOSED Nov. 7-8; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; Turkey CLOSED; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Pass-a-Loutre: "Small Game and Waterfowl: Same as outside"; no turkey listed; no spring squirrel (§103.G.3).
  - Pearl River: AREA CLOSED Nov. 7-8; waterfowl "CLOSED Oct. 31 - Nov. 1 and Nov. 27-29 north of US 90"; small game closed Oct. 31-Nov. 1; Youth Turkey March 26-27, General Lottery April 3-4; Youth Squirrel Sept. 26-28; spring May 1-9.
  - Pointe-aux-Chenes: small game "CLOSED during bucks only firearms season" (Nov. 27-29 and Dec. 12-18); Point Farm Unit waterfowl CLOSED; no turkey listed; spring May 1-9.
  - Pomme de Terre: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1 and Nov. 27-29; Turkey April 24-May 2, Youth April 17-18; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Richard K. Yancey: SGW closed Nov. 27-29; Quail: CLOSED; Turkey: CLOSED; spring May 1-9.
  - Russell Sage: SGW closed Nov. 27-29 "EXCEPT Wham Brake Area, South Bosco Tract and Pintail Alley Area will remain open"; no turkey listed; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Sabine: AREA CLOSED Oct. 17-18; SGW closed Oct. 17-18 & 24-25 and Nov. 27-29; Turkey General Lottery Apr. 9-11 & 23-25; spring May 1-9.
  - Sabine Island: AREA CLOSED Sept. 26-27; SGW closed Sept. 26-27; no turkey listed; spring May 1-9.
  - Salvador/Timken: "AREA CLOSED: During the month of October to all activities EXCEPT fishing, Youth Deer Hunters and Youth Waterfowl Hunters, if the latter is provided for"; "Small Game: Same as outside EXCEPT CLOSED October through December"; no turkey listed; no spring squirrel (§103.G.3).
  - Sandy Hollow: AREA CLOSED Nov. 7-8; SGW closed Nov. 7-8 & 27-29; Mourning Dove "CLOSED Sept. 6-11 of first split"; Turkey April 3-18, Youth Lottery March 26-27; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Sherburne: AREA CLOSED Oct. 31-Nov. 1; "Waterfowl, Snipe, Rail and Gallinules" and small game closed Oct. 31-Nov. 1, Nov. 27-29 and Dec. 5-6; Quail: CLOSED; Turkey: CLOSED; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Spring Bayou: small game closed Oct. 31-Nov. 1 and Nov. 27-29, "WATERFOWL to remain open during either sex firearms hunts for deer"; Turkey Youth April 17-18; Youth Squirrel Sept. 26-27; spring May 1-9.
  - Thistlethwaite: AREA CLOSED Oct. 31-Nov. 1; SGW closed Oct. 31-Nov. 1, Nov. 27-29 and Dec. 5-13 & 26-27; no turkey listed; spring May 1-9.
  - Tunica Hills: AREA CLOSED Nov. 7-8, and Friday-Sunday before the statewide turkey opener (except youth) and the first nine days of it (except turkey hunters); SGW closed Nov. 7-8 & 27-29 and Dec. 12-20; Turkey April 3-11, Youth Lottery March 27-28; spring squirrel on the South Tract only.
  - Walnut Hill: "Turkey: Same as outside"; small game same as outside; spring May 1-9.
  - West Bay: AREA CLOSED Oct. 24-25; SGW closed Oct. 24-25, Oct. 31-Nov. 1 and Nov. 27-29; Turkey Lottery youth March 26-27, general April 3-4, 10-11 & 17-18; Youth Squirrel Sept. 26-27; spring May 1-9.
- Kisatchie NF: [PAM-LIVE] p. 72 "Rabbit, Squirrel, Quail & Migratory Game Birds: Same dates, shooting hours and bag limits as outside, EXCEPT CLOSED to squirrel hunting during the spring season"; "Youth Only Squirrel: Sept. 26-27"; "Turkey: Caney Ranger District: April 3-18. All remaining KNF lands: April 3-25. Youth Only: March 26-28". Catahoula and Red Dirt NWMPs (p. 73): small game, dove, woodcock and waterfowl "CLOSED during deer firearm hunts" (Oct. 10-16 youth, Oct. 24-25, Oct. 31-Nov. 1, Nov. 27-29); turkey April 3-25, youth March 26-28; no spring squirrel.
- Corps areas: Indian Bayou (p. 73) "Turkey: CLOSED"; "Small Game, Migratory Game Birds and Waterfowl: Same as outside EXCEPT CLOSED Oct. 31 - Nov. 1, Nov. 27-29 and Dec. 5-6 (EXCEPT waterfowl season will remain open during all Deer Gun hunts)"; "No spring squirrel season"; Old River (p. 74) "Turkey: CLOSED"; Bonnet Carré (p. 75) small game and migratory "Same as outside", "the Bonnet Carre Spillway is included in the South Hunt Zone" (dove) and "Eastern Hunt Zone" (waterfowl).
- Refuge turkey, 2027: [PAM-LIVE] p. 30 "Bayou Cocodrie NWR: March 27-28 (Youth Lottery Only); Lake Ophelia NWR: March 27 (Youth Lottery Only) and April 3-18; Tensas NWR: March 27-28 (Youth Only) and April 3-11". No dates on disk for Bogue Chitto, Red River and Upper Ouachita, whose 32.37 paragraphs open turkey.
- Refuge upland lists, [CFR32] paragraph (2): Atchafalaya squirrel, rabbit, opossum, raccoon; Bayou Cocodrie squirrel, rabbit; Bayou Sauvage rabbit ("We only allow youth hunting of upland game"); Bayou Teche squirrel, rabbit ("We only allow hunting from the start of the State squirrel and rabbit seasons until the last day of State waterfowl season for the State Waterfowl Zone in which you are hunting"); Big Branch Marsh squirrel, rabbit, quail; Black Bayou Lake quail, squirrel, rabbit; Bogue Chitto squirrel, rabbit, quail; Cat Island squirrel, rabbit; Catahoula squirrel, rabbit; D'Arbonne squirrel, rabbit; Delta rabbit ("The refuge rabbit season opens the day after the State duck season closes and continues through the remainder of the State rabbit season"); Grand Cote rabbit; Lake Ophelia squirrel, rabbit; Mandalay "youth hunting of squirrel and rabbit"; Red River quail, squirrel, rabbit; Tensas squirrel, rabbit; Upper Ouachita quail, squirrel, rabbit; Cameron Prairie, Lacassine and Sabine none.
- Refuge zones (derived from the zone layer): Delta NWR West (whole), Lake Ophelia, Bayou Cocodrie and Russell Sage WMA East (whole), Atchafalaya Delta WMA West (whole), Bayou Teche NWR split (71% West), Pearl River WMA split (78% East).
- Refuge migratory wording: Bayou Cocodrie (b)(1)(ii), Catahoula (k)(1)(i), Grand Cote (n)(1)(i), D'Arbonne (l)(1)(iii), Red River (r)(1)(ii), Upper Ouachita (u)(1)(iii) "during the State season"; Tensas (t)(1)(iii) "during the State season"; Lake Ophelia (p)(1)(i) "during the State duck season"; Bogue Chitto (g)(1)(ii) and Delta (m)(1)(ii) name the "light goose conservation season" as one of the State seasons; Bayou Sauvage (c)(1)(ii) "We only allow youth to hunt migratory game birds"; Mandalay (q)(1)(ii) "We allow only youth hunting of migratory game birds and only in the Hanson Unit".
- Follow-up 2026-12-08, youth-only refuge game: [CFR32] Bayou Sauvage (c)(2)(i) "We only allow youth hunting of upland game"; (c)(3) "We only allow youth hunting of white-tailed deer" (in the State deer archery season); Mandalay (q)(2) "We allow youth hunting of squirrel and rabbit". Shown closed with the youth words, matching the owner's waterfowl decision (Bayou Sauvage rabbit and deer; Mandalay squirrel and rabbit). Mandalay (q)(3) "We allow the hunting of white-tailed deer" is not youth only and stays open.
- Follow-up 2026-12-08, light goose order on refuges that name their State seasons: [CFR32] Cat Island (j)(1)(vii) "waterfowl ... hunting daily during the State regular season, including waterfowl hunting during the State teal season and State youth and veteran waterfowl seasons"; Bayou Teche (d)(1)(vi) "We allow waterfowl hunting daily until 2 p.m. during the State regular season, State teal season, and State youth and veteran waterfowl seasons". Neither names the conservation order: closed, the same reading as the seven "during the State season" refuges. Cameron Prairie (i)(1)(i) "Hunters may only hunt during designated days and times"; Lacassine (o)(1)(i) and Sabine (s)(1)(i) "Hunters may only hunt migratory game birds during designated refuge seasons". Different wording: the refuge sets its own seasons, which are not on disk (the pamphlet does not list them). The order is not closed there by this reading.
- Follow-up 2026-12-08, Pearl River WMA youth squirrel: [PAM-LIVE] p. 65 (PDF 67) "Youth Squirrel Hunt: Sept. 26-28". Sept. 28, 2026 is a Monday past the statewide youth weekend (Sept. 26-27). Shown open on the WMA's line, youth only; the statewide headline stays closed that day. The other WMA youth squirrel hunts in the pamphlet are Sept. 26-27, inside the statewide youth weekend. WMA youth turkey days fall inside each WMA's turkey windows. Sandy Hollow's dove line, "EXCEPT youth hunt on Northern Tract (north of LA 10) during the opening day of the first split (Sept. 5)", falls on a statewide open day.
- Dove zones: [LAC] 76:XIX.117.D.3 "beginning at the Texas-Louisiana border on LA Hwy. 12; thence east along LA Hwy 12 to its intersection with U.S. Hwy 190; thence east along U.S. Hwy 190 to its intersection with I-12; thence east along I-12 to its intersection with I-10; then east along I-10 to the Mississippi state line." [PAM-LIVE] p. 34 (PDF 36) "The state shall be divided into North and South Dove Hunting Zones by the following boundary" (same roads). Bonnet Carré "is included in the South Hunt Zone" (p. 75).
- Dove zone layer: LDWF HuntingAreas FeatureServer layer 1 "DoveHuntingZones", two polygons, Zone = North and South. Same outline as the waterfowl zone layer (symmetric difference 0.001 square degrees).
- Dove zone proof, from Census gazetteer town points (distance to the North-South shared line): Starks 0.5 km and DeQuincy 0.3 km (LA 12); the line crosses 30.51 N at Ragley's longitude (the LA 12 and US 190 junction); Reeves 0.3 km, Kinder 0.8 km, Elton 0.04 km, Basile 0.5 km, Eunice 0.4 km, Opelousas 1.0 km, Port Barre 1.1 km, Livonia 0.9 km, Erwinville 1.6 km (US 190); Denham Springs 0.3 km, Walker 0.2 km, Livingston 0.9 km, Albany 0.6 km, Hammond 0.4 km. These follow US 190, not I-12, which runs 2-4 km south, as the description says: US 190 does not meet I-12 until Covington. The line then drops to 30.42 N at the Covington and Mandeville interchange (I-12), runs past Lacombe, and meets I-10 at Slidell (30.31 N, 2.3 km from the town point). It ends at the Mississippi line by the Pearl River (89.64 W). Proof holds; drawn as la_dove.
- Dove zones of drawn land (derived): Elbow Slough WMA (Rapides) North, so its windows are the North Zone splits. Bonnet Carré South, matching the pamphlet. Spot towns: Shreveport and Monroe North; Lake Charles, Baton Rouge, New Orleans and Lafayette South.
- Left as built: Sandy Hollow WMA "Mourning Dove: Sept. 5 & 12 through the end of first split. CLOSED Sept. 6-11 of first split" (p. 68, PDF 70) is in its words only. The Sept. 6-11 closure is not a closed day on its line.
- Integrator fix 2026-12-08, Sandy Hollow WMA dove: [PAM-LIVE] p. 68 (PDF 70) "CLOSED Sept. 6-11 of first split" is now a closed-days rule (la-wma-sandy-hollow-dove) on the WMA's outline.

// Regenerates HoursCore's bundled data from the ducktyping.dev web toy, which
// stays the single source of truth for the DNR tables and the geography.
//   node tools/gen-data.mjs [path/to/ducktyping]   (default ../ducktyping)
// Writes:
//   HoursCore/Sources/HoursCore/Data/official.json  DNR Zone A tables by year
//   HoursCore/Sources/HoursCore/Data/geo.json       county outlines + towns
//   HoursCore/Sources/HoursCore/Data/ducks.json     duck-zone line + open water
//   HoursCore/Tests/HoursCoreTests/Fixtures/fixture.json the DNR transcription (tests)
//   HoursCore/Tests/HoursCoreTests/Fixtures/web-cases.json engine answers to diff against
import { readFileSync, writeFileSync } from 'node:fs';
import { resolve } from 'node:path';

const dt = resolve(process.argv[2] || new URL('../../ducktyping', import.meta.url).pathname);
const load = (f) => { const m = { exports: {} }; new Function('module', readFileSync(resolve(dt, f), 'utf8'))(m); return m.exports; };
const E = load('public/shooting-hours-engine.js');
const GEO = load('public/shooting-hours-geo.js');
const MD = load('public/shooting-hours-mapdata.js');
const FX = JSON.parse(readFileSync(resolve(dt, 'scripts/shooting-hours-fixture.json'), 'utf8'));
const out = (p, v) => { writeFileSync(new URL('../' + p, import.meta.url), JSON.stringify(v)); console.log('wrote', p); };

// Official tables. The engine embeds the same strings as the fixture; take the
// fixture (it has the source URLs) and keep the engine's per-month layout.
out('HoursCore/Sources/HoursCore/Data/official.json', {
  source: FX._urls,
  years: { [FX.year]: {
    north: { waterfowl: FX['wf-north'], smallgame: FX['dg-north'] },
    south: { waterfowl: FX['wf-south'], smallgame: FX['dg-south'] },
  } },
});
out('HoursCore/Sources/HoursCore/Data/geo.json', {
  counties: GEO.counties.map((c) => ({ name: c.name, area: c.area, polys: c.polys })),
  places: GEO.places.map(([name, county, lat, lon, seat]) => ({ name, county, lat, lon, seat: !!seat })),
});
out('HoursCore/Sources/HoursCore/Data/ducks.json', { duckLine: MD.duckLine, openWater: MD.openWater });
// The zone map: neighbouring states, the northern/southern table line, county label spots.
out('HoursCore/Sources/HoursCore/Data/map.json', {
  neighbors: MD.neighbors.map((n) => n.polys),
  areaLine: MD.areaLine,
  countyLabels: MD.countyLabels.map(([name, lon, lat]) => ({ name, lon, lat })),
});
out('HoursCore/Tests/HoursCoreTests/Fixtures/fixture.json', FX);

// Cross-check cases: the JS engine's own answers over a spread of places,
// dates and seasons, including years with no official table (computed path)
// and both DST changes. The Swift port must reproduce these exactly.
const cases = [];
const pts = GEO.places.filter((_, i) => i % 3 === 0).map((p) => [p[2], p[3]])
  .concat([[44.75, -87.85], [43.05, -87.75], [44.98, -93.27], [46.9, -90.5], [44.5253, -89.5504]]);
const dates = [];
for (const y of [2026, 2027, 2030]) for (const [m, d] of [[1, 1], [3, 7], [3, 8], [3, 9], [6, 21], [9, 1], [9, 26], [10, 31], [11, 1], [11, 7], [11, 21], [12, 21], [12, 31]]) dates.push({ y, m, d });
for (const [lat, lon] of pts) {
  const loc = E.locate(lat, lon, GEO);
  const dz = E.duckZone(lat, lon, loc, MD);
  for (const ymd of dates) for (const season of Object.keys(E.SEASONS)) {
    const h = E.shootingHours(ymd, lat, lon, loc.area, season);
    cases.push({ lat, lon, ymd, season, county: loc.county, area: loc.area, inside: loc.inside,
      duck: dz && dz.id, zone: h.zone.id, openMin: h.openMin, closeMin: h.closeMin, source: h.source,
      open: h.open, close: h.close, sunrise: h.local.sun.sunrise, sunset: h.local.sun.sunset });
  }
}
out('HoursCore/Tests/HoursCoreTests/Fixtures/web-cases.json', cases);
console.log(cases.length, 'cross-check cases');

// ── multi-state (2026-12-01): the rulebook, the region and the official layers ──
// shooting-hours-states.js is plain data, dated rules included (each state's
// regulation year, season windows, `adjust` lists, site windows: every date
// carries its year), so the yearly refresh is this script and nothing by hand.
// The cases below pin all of it, inside the regulation year and outside.
globalThis.ShootingHoursEngine = E;
const S = load('public/shooting-hours-states.js');
const win = (f, name) => { const w = {}; new Function('window', readFileSync(resolve(dt, f), 'utf8'))(w); return w[name]; };
const R = win('public/shooting-hours-region.js', 'ShootingHoursRegion');
const Z = win('public/shooting-hours-zones.js', 'ShootingHoursZones');
const SITES = win('public/shooting-hours-sites.js', 'ShootingHoursSites');
const noCache = (k, v) => (k.startsWith('_') ? undefined : v);
const states = JSON.parse(JSON.stringify(S.STATES, noCache));
for (const st of S.ORDER) for (const r of S.STATES[st].rules) if (typeof r.adjust === 'function') throw new Error(`${st}.${r.id}: adjust must be data`);
// the next states ride along as drafts until the region file has their counties and towns
const drafts = S.NEXT && !S.STATES.IA ? Object.keys(S.NEXT) : [];
for (const st of drafts) for (const r of S.NEXT[st].rules) if (typeof r.adjust === 'function') throw new Error(`${st}.${r.id}: adjust must be data`);
out('HoursCore/Sources/HoursCore/Data/states.json', { order: S.ORDER.slice(), states, nextOrder: drafts, next: JSON.parse(JSON.stringify(Object.fromEntries(drafts.map((st) => [st, S.NEXT[st]])), noCache)) });
// key order matters (locateState walks the outlines in it); Swift dictionaries don't keep it
out('HoursCore/Sources/HoursCore/Data/region.json', { order: Object.keys(R.states), ...R });
out('HoursCore/Sources/HoursCore/Data/zones.json', Z);
out('HoursCore/Sources/HoursCore/Data/sites.json', SITES);
S.deriveZones(Z, R); // Michigan's hours zones, as the page does before zonesAt

// 1. where is a point: a grid over the whole region, plus edge cases
const where = [];
const edge = [[46.78, -92.08], [46.75, -91.9], [47.92, -97.05], [45.82, -88.06], [46.02, -83.68], [45.84, -84.5],
  [46.88, -102.79], [46.1, -103.9], [42.5, -90.65], [41.6, -87.4], [43.07, -89.4], [44.98, -93.27], [41.95, -87.65],
  [45.3, -87.1], [44.2, -86.6], [47.4, -88.0], [40.0, -95.0], [48.9, -95.3], [42.0, -82.6], [44.52, -89.57],
  // border rivers, where the simplified outlines overlap: Cincinnati / Covington, Evansville, Council Bluffs / Omaha,
  // Pierre / Fort Pierre (the clock line), Sioux City, Chouteau Island, Cave-in-Rock, Burlington, Toledo, Gary, Ashtabula
  [39.1, -84.51], [39.08, -84.51], [37.97, -87.56], [41.26, -95.86], [41.26, -95.94], [44.368, -100.351], [44.354, -100.374], [42.5, -96.4],
  [38.76, -90.14], [37.47, -88.16], [40.81, -91.1], [41.65, -83.54], [41.59, -87.35], [41.87, -80.79], [44.08, -103.23], [38.25, -85.76]];
const grid = [];
for (let lat = 36.7; lat <= 49.2; lat += 0.3) for (let lon = -104.3; lon <= -80.3; lon += 0.3) grid.push([+lat.toFixed(3), +lon.toFixed(3)]);
for (const [lat, lon] of edge.concat(grid)) {
  const w = S.locateState(lat, lon, GEO, R);
  const zs = w.state && w.state !== 'WI' ? S.zonesAt(w.state, lat, lon, Z).map((z) => z.layer + ':' + z.name) : [];
  where.push({ lat, lon, state: w.state, inside: !!w.inside, snapped: !!w.snapped, county: w.county || null,
    area: w.state === 'WI' ? w.area : null, km: w.state ? null : Math.round(w.km * 10) / 10, zones: zs,
    miLine: w.state === 'MI' && w.county ? Math.round(S.miLineKm(lat, lon, w.county, R) * 1000) / 1000 : null });
}

// 2. hours: every rule of every state at towns across each, over dates that
// cross every printed table's edges, the openers, goose weekdays and DST
const dts = [];
for (const [y, m, d] of [[2026, 1, 1], [2026, 3, 8], [2026, 4, 20], [2026, 6, 21], [2026, 8, 14], [2026, 8, 15], [2026, 8, 31], [2026, 9, 1],
  [2026, 9, 4], [2026, 9, 9], [2026, 9, 11], [2026, 9, 12], [2026, 9, 18], [2026, 9, 19], [2026, 9, 25], [2026, 9, 26], [2026, 9, 30],
  [2026, 10, 3], [2026, 10, 14], [2026, 10, 17], [2026, 10, 18], [2026, 10, 31], [2026, 11, 1], [2026, 11, 2], [2026, 11, 6], [2026, 11, 11],
  [2026, 11, 21], [2026, 11, 27], [2026, 11, 28], [2026, 11, 29], [2026, 11, 30], [2026, 12, 1], [2026, 12, 2], [2026, 12, 21], [2026, 12, 31],
  [2027, 1, 3], [2027, 1, 4], [2027, 1, 5], [2027, 2, 28], [2027, 3, 1], [2027, 3, 14], [2027, 4, 25],
  // the regulation year's edges, and next fall, when none of 2026's dated rules may carry over
  [2026, 7, 31], [2026, 8, 1], [2027, 7, 31], [2027, 8, 1], [2027, 9, 4], [2027, 10, 6], [2027, 10, 17], [2027, 11, 6], [2030, 11, 6]]) dts.push({ y, m, d });
const spots = [];
for (const st of S.ORDER) {
  const ps = st === 'WI' ? GEO.places.filter((_, i) => i % 9 === 0).map((p) => [p[2], p[3]]) : R.places[st].filter((_, i) => i % Math.max(1, Math.floor(R.places[st].length / 12)) === 0).map((p) => [p[1], p[2]]);
  ps.forEach((p) => spots.push(p));
}
edge.forEach((p) => spots.push(p));
// a point inside some Illinois sites and every Michigan / North Dakota one, so
// the hours cases carry their site hits too
for (const s of (SITES.IL || []).filter((_, i) => i % 8 === 0).concat(SITES.MI || [], SITES.ND || [], (SITES.IN || []).filter((_, i) => i % 9 === 0))) {
  const [x0, y0, x1, y1] = s.bb;
  search: for (let i = 1; i < 40; i++) for (let j = 1; j < 40; j++) {
    const lon = x0 + (x1 - x0) * i / 40, lat = y0 + (y1 - y0) * j / 40;
    if (s.polys.some((p) => E.inRings(lon, lat, p))) { spots.push([lat, lon]); break search; }
  }
}
const hcases = [];
for (const [lat, lon] of spots) {
  const w = S.locateState(lat, lon, GEO, R);
  if (!w.state || !S.STATES[w.state]) continue;
  const st = w.state;
  // the four newer states take every other date here: their own edge dates are pinned in section 5
  const newer = ['IA', 'SD', 'IN', 'OH'].includes(st);
  for (const r of S.STATES[st].rules) for (const ymd of (newer ? dts.filter((_, i) => i % 2 === 0) : dts)) {
    const h = S.hours(st, r.id, ymd, lat, lon, { area: w.area || 'south', county: w.county });
    const sites = S.sitesAt(st, r.id, ymd, lat, lon, SITES).map((s) => s.id + (s.today === null ? '?' : s.today ? '' : '-') + '@' + s.closeMin);
    if (!h) { hcases.push({ lat, lon, st, rule: r.id, ymd, nil: true }); continue; }
    if (h.none) { hcases.push({ lat, lon, st, rule: r.id, ymd, none: true }); continue; }
    hcases.push({ lat, lon, st, rule: r.id, ymd, county: w.county || null, area: w.area || null,
      openMin: h.openMin, closeMin: h.closeMin, open: h.open, close: h.close, source: h.source, method: h.method,
      fixedOpen: !!h.fixedOpen, fixedClose: !!h.fixedClose, why: h.why || null, site: h.site || null,
      tz: h.tz || null, zone: h.zone ? h.zone.id : null, corr: h.corr || 0, inSeason: S.inSeason(r, ymd), reg: h.reg, sites });
  }
}
// 3. site rules: points inside every Wisconsin and Illinois site, on dates around each window
const scases = [];
for (const s of Object.keys(SITES).flatMap((k) => SITES[k].map((x) => ({ ...x, st: k })))) {
  const st = s.st;
  const [x0, y0, x1, y1] = s.bb;
  let pt = null;
  for (let i = 1; i < 40 && !pt; i++) for (let j = 1; j < 40 && !pt; j++) {
    const lon = x0 + (x1 - x0) * i / 40, lat = y0 + (y1 - y0) * j / 40;
    for (const k in s.polys) if (E.inRings(lon, lat, s.polys[k])) { pt = [lat, lon]; break; }
  }
  if (!pt) continue;
  // Indiana's turkey close is dated: the spring season's edges, and the year after
  const inDts = st === 'IN' ? [[2027, 4, 16], [2027, 4, 17], [2027, 4, 25], [2027, 5, 9], [2027, 5, 10], [2028, 4, 25]].map(([y, m, d]) => ({ y, m, d })) : [];
  for (const r of S.STATES[st].rules) for (const ymd of (st === 'WI' ? dts : dts.filter((_, i) => i % 4 === 0).concat(inDts))) {
    const hit = S.sitesAt(st, r.id, ymd, pt[0], pt[1], SITES);
    scases.push({ st, lat: pt[0], lon: pt[1], rule: r.id, ymd, hits: hit.map((h) => ({ id: h.id, today: h.today, closeMin: h.closeMin, text: h.text })) });
  }
}
// 4. matchRule: carrying a pick from one state to the next
const mcases = [];
for (const a of S.ORDER) for (const r of S.STATES[a].rules) for (const b of S.ORDER) {
  mcases.push({ from: a, id: r.id, kind: r.kind, to: b, got: S.matchRule(b, { id: r.id, kind: r.kind }).id });
}
// 5. Iowa, South Dakota, Indiana and Ohio with the county given: towns on both
// sides of every clock line and in both Ohio turkey zones, on each state's own
// edge dates. (This is also how a drafted state is pinned before the region
// file has its counties.)
const ncases = [], nmatch = [];
{
  const five = S.ORDER.slice();
  if (drafts.length) S.goLive();
  const pinned = ['IA', 'SD', 'IN', 'OH'];
  const npts = {
    IA: [[41.59, -93.62, 'Polk'], [42.5, -96.4, 'Woodbury'], [42.5, -90.66, 'Dubuque'], [43.3, -91.79, 'Winneshiek'], [40.74, -92.87, 'Appanoose']],
    SD: [[43.55, -96.73, 'Minnehaha'], [44.08, -103.23, 'Pennington'], [44.37, -100.35, 'Hughes'], [44.35, -100.37, 'Stanley'], [45.46, -98.49, 'Brown'],
      [45.54, -100.43, 'Walworth'], [45.58, -103.55, 'Harding'], [43.3, -100.66, 'Todd'], [43.18, -101.73, 'Bennett']],
    IN: [[39.77, -86.16, 'Marion'], [37.97, -87.56, 'Vanderburgh'], [41.59, -87.35, 'Lake'], [41.08, -85.14, 'Allen'], [41.68, -86.25, 'St. Joseph'],
      [38.39, -86.93, 'Dubois'], [37.95, -86.77, 'Perry'], [41.61, -86.72, 'LaPorte']],
    OH: [[39.96, -83.0, 'Franklin'], [41.87, -80.79, 'Ashtabula'], [41.5, -81.69, 'Cuyahoga'], [39.1, -84.51, 'Hamilton'], [41.65, -83.54, 'Lucas'],
      [41.24, -80.82, 'Trumbull'], [41.1, -80.65, 'Mahoning'], [38.42, -82.45, 'Lawrence']],
  };
  const ndts = dts.filter((_, i) => drafts.length || i % 6 === 0).concat([[2026, 9, 5], [2026, 9, 13], [2026, 9, 14], [2026, 10, 4], [2026, 10, 5], [2026, 10, 9], [2026, 10, 10], [2026, 10, 12], [2026, 10, 13], [2026, 10, 16],
    [2026, 12, 4], [2026, 12, 5], [2026, 12, 21], [2027, 1, 10], [2027, 1, 11], [2027, 1, 23], [2027, 1, 24], [2027, 1, 31], [2027, 2, 1], [2027, 2, 15], [2027, 3, 31], [2027, 4, 1],
    [2027, 4, 9], [2027, 4, 17], [2027, 4, 23], [2027, 4, 24], [2027, 4, 26], [2027, 5, 1], [2027, 5, 2], [2027, 5, 3], [2027, 5, 5], [2027, 5, 9], [2027, 5, 10], [2027, 5, 16],
    [2027, 5, 23], [2027, 5, 30], [2027, 5, 31], [2028, 4, 26], [2028, 5, 5]].map(([y, m, d]) => ({ y, m, d })));
  for (const st of pinned) for (const [lat, lon, county] of npts[st]) for (const r of S.STATES[st].rules) for (const ymd of ndts) {
    const h = S.hours(st, r.id, ymd, lat, lon, { county });
    if (!h) { ncases.push({ lat, lon, st, rule: r.id, ymd, nil: true }); continue; }
    if (h.none) { ncases.push({ lat, lon, st, rule: r.id, ymd, none: true }); continue; }
    ncases.push({ lat, lon, st, rule: r.id, ymd, county, area: null,
      openMin: h.openMin, closeMin: h.closeMin, open: h.open, close: h.close, source: h.source, method: h.method,
      fixedOpen: !!h.fixedOpen, fixedClose: !!h.fixedClose, why: h.why || null, site: h.site || null,
      tz: h.tz || null, zone: null, corr: h.corr || 0, inSeason: S.inSeason(r, ymd), reg: h.reg });
  }
  if (drafts.length) for (const a of S.ORDER) for (const r of S.STATES[a].rules) for (const b of S.ORDER) {
    if (five.includes(a) && five.includes(b)) continue;
    nmatch.push({ from: a, id: r.id, kind: r.kind, to: b, got: S.matchRule(b, { id: r.id, kind: r.kind }).id });
  }
}
out('HoursCore/Tests/HoursCoreTests/Fixtures/states-cases.json', { where, hours: hcases, sites: scases, match: mcases, pinned: ncases, nextMatch: nmatch });
console.log(ncases.length, 'pinned-county hours cases,', nmatch.length, 'match cases for drafted states');
console.log(where.length, 'where,', hcases.length, 'hours,', scases.length, 'site,', mcases.length, 'match cases');

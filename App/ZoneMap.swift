import SwiftUI
import HoursCore

/// The zone map from the web page, drawn natively. Same projection
/// (kilometres on a plane tangent at mid-Wisconsin), same layers, same colours.
///
/// Every state outline is drawn; the spot's state is lit, the rest dimmed.
/// While the spot is in Wisconsin the Wisconsin layers show:
///   hours  the A–F longitude bands + the northern/southern table line
///   duck   northern / southern / open water, split by US 10 and US 41
///   both   duck zones shaded, A–F as dashed lines, both lines
/// Anywhere else the state's county lines show, plus one of its official zone
/// layers at a time (North Dakota's units, Michigan's hours zones A–D and
/// waterfowl zones), by default the one that goes with the rule you hunt.
/// A new state flies the map to it. Pinch or double-tap to zoom, drag to pan
/// once zoomed, tap to read any spot, in any state.
struct ZoneMap: View {
    enum Layer: String, CaseIterable { case hours, duck, both
        var label: String { self == .hours ? "Hours zones" : self == .duck ? "Duck zones" : "Both" }
    }

    let spot: Spot
    var useSpot: (Double, Double) -> Void

    /// 1.0's single Wisconsin choice (hours/duck/both): the default until you toggle.
    @AppStorage("map.layer") private var layerRaw = Layer.hours.rawValue
    /// The layers on, per state, in the order you turned them on (the last is
    /// shaded, the rest outlined): "WI=hours,duck;ND=nd_goose". A state that
    /// isn't here hasn't been touched and follows its default.
    @AppStorage("map.layers") private var layersRaw = ""
    /// Wisconsin-relative zoom (1 = Wisconsin fills the box); nil = fit the state.
    @State private var zoom: CGFloat? = nil
    @State private var center: CGPoint? = nil   // km; nil = the state's middle
    /// The state drawn lit. Trails the spot by one update so a new state can fly in.
    @State private var shown: String? = nil
    @State private var mapSize: CGSize = .zero
    @State private var pinchStart: (zoom: CGFloat, center: CGPoint)? = nil
    @State private var dragStart: CGPoint? = nil
    /// A finger is down: draw geometry and the essential labels only (towns,
    /// counties and water names come back when the gesture ends).
    @State private var interacting = false
    @State private var pick: (lat: Double, lon: Double)? = nil
    @State private var pulse = false
    /// The spot is about to move because of "Use this spot": don't fly away.
    @State private var usedFromMap = false

    private var legacyWI: [String] {
        switch Layer(rawValue: layerRaw) ?? .hours { case .hours: return ["hours"]; case .duck: return ["duck"]; case .both: return ["hours", "duck"] }
    }
    private static let geo = MapGeometry.shared
    private static let zmax: CGFloat = 40

    /// The state a spot is in (outline-only states included), Wisconsin outside the map.
    static func context(_ s: Spot) -> String { s.whereabouts.state ?? "WI" }
    private var ctx: String { shown ?? Self.context(spot) }

    // MARK: layers: toggles, any number on; the last turned on is shaded

    private static func parse(_ raw: String) -> [String: [String]] {
        var out: [String: [String]] = [:]
        for part in raw.split(separator: ";") {
            let kv = part.split(separator: "=", maxSplits: 1)
            guard let k = kv.first else { continue }
            out[String(k)] = kv.count > 1 ? kv[1].split(separator: ",").map(String.init) : []
        }
        return out
    }
    /// Toggle chips for a state: Wisconsin's two, or its official layers.
    private func chips(_ st: String) -> [(id: String, label: String)] {
        if st == "WI" { return [("hours", "Hours zones"), ("duck", "Duck zones")] }
        return Self.geo.zones(st).map { ($0.id, $0.label) }
    }
    /// The layers on in a state, in the order turned on (the last is shaded).
    /// Untouched: Wisconsin keeps 1.0's choice; elsewhere the layer for the rule in use.
    private func onLayers(_ st: String) -> [String] {
        let valid = Set(chips(st).map(\.id))
        if let saved = Self.parse(layersRaw)[st] { return saved.filter(valid.contains) }
        if st == "WI" { return legacyWI }
        let ls = Self.geo.zones(st)
        guard !ls.isEmpty else { return [] }
        if let r = spot.rule?.id, let l = ls.first(where: { $0.rules.contains(r) }) { return [l.id] }
        return [ls[0].id]
    }
    /// On → off; off → on and shaded (to the front).
    private func toggle(_ st: String, _ id: String) {
        var on = onLayers(st)
        if let i = on.firstIndex(of: id) { on.remove(at: i) } else { on.append(id) }
        var all = Self.parse(layersRaw)
        all[st] = on
        layersRaw = all.keys.sorted().map { "\($0)=\(all[$0]!.joined(separator: ","))" }.joined(separator: ";")
    }
    private func wiLayers(_ st: String) -> WILayers {
        let on = st == "WI" ? onLayers("WI") : []
        return WILayers(hours: on.contains("hours"), duck: on.contains("duck"), front: on.last)
    }
    /// The official layers on, shaded one last.
    private func zoneLayers(_ st: String) -> [MapGeometry.Zones] {
        guard st != "WI" else { return [] }
        let ls = Self.geo.zones(st)
        return onLayers(st).compactMap { id in ls.first { $0.id == id } }
    }

    var body: some View {
        let st = ctx
        let zls = zoneLayers(st), wi = wiLayers(st)
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                SectionHead(text: "The map")
                Spacer()
                SectionHead(text: Rulebook.name(st), color: Theme.reed)
            }
            if !chips(st).isEmpty {
                LayerToggles(items: chips(st), on: onLayers(st)) { id in withAnimation(.snappy) { toggle(st, id) } }
            }
            GeometryReader { gp in
                let size = gp.size
                let r = resolved(size)
                let s0 = refScale(size)
                let v = ViewXf(zoom: r.zoom, center: r.center, s0: s0, size: size)
                ZStack(alignment: .topLeading) {
                    // The map and its gestures. The buttons must NOT live inside this
                    // layer: its tap gestures swallowed every tap meant for them
                    // (Jason, 2026-11-09: "the double arrow button does nothing").
                    MapPaint(lz: log(r.zoom), cx: r.center.x, cy: r.center.y, s0: s0, size: size, pulse: pulse,
                             scene: MapScene(spot: spot, ctx: st, wi: wi, zls: zls, pick: pick, busy: interacting))
                        .allowsHitTesting(false)
                    // touches: UIKit, so a pinch beats the page's scroll (see MapTouch)
                    MapTouch(canPan: { canPan(mapSize) },
                             pinch: { ph, at, scale, moved in pinchStep(ph, at, scale, moved, size) },
                             pan: { ph, t in panStep(ph, t, size) },
                             tap: { at in let p = v.unproject(at); withAnimation(.snappy) { pick = (p.lat, p.lon) } },
                             doubleTap: { at in zoomAt(at, by: 2, size) })
                    zoomButtons(size).padding(8)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                        .allowsHitTesting(true)
                    #if DEBUG
                    Color.clear.frame(width: 1, height: 1)   // UI tests read the zoom here
                        .accessibilityElement()
                        .accessibilityIdentifier("mapzoom")
                        .accessibilityValue(String(format: "zoom %.2f", r.zoom))
                        .allowsHitTesting(false)
                    #endif
                }
                .onAppear { mapSize = size }
                .onChange(of: size) { _, s in mapSize = s }
            }
            .frame(height: 380)
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("zonemap")
            .background(Theme.water)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous).stroke(Theme.line))
            readout
            legend(st, wi, zls)
        }
        .panel()
        .onAppear {
            pulse = true; if shown == nil { shown = Self.context(spot) }
            #if DEBUG
            // -mapzoom 6: open zoomed in on the spot (screenshots)
            if let i = CommandLine.arguments.firstIndex(of: "-mapzoom"), i + 1 < CommandLine.arguments.count,
               let z = Double(CommandLine.arguments[i + 1]) { zoom = CGFloat(z); center = spotKm }
            #endif
        }
        // Follow the spot: after a GPS fix or a town pick, a zoomed-in map stayed
        // parked wherever you'd left it (east coast, in Jason's case). A spot in
        // another state flies the map there.
        .onChange(of: "\(spot.lat),\(spot.lon)") { _, _ in spotMoved() }
    }

    private func spotMoved() {
        // a spot off the map (Canada, out in a lake) keeps the state you were looking at
        let new = spot.whereabouts.state ?? ctx
        let fromMap = usedFromMap
        usedFromMap = false
        pick = nil
        if new != ctx {
            if fromMap || mapSize == .zero {
                // you picked it on the map, so you're already looking at it: stay put
                if mapSize != .zero { let r = resolved(mapSize); zoom = r.zoom; center = r.center }
                shown = new
            } else {
                withAnimation(.easeInOut(duration: 0.45)) { shown = new; zoom = nil; center = nil }
            }
        } else if mapSize != .zero, resolved(mapSize).zoom > fitZoom(ctx, mapSize) * 1.01 {
            withAnimation(.snappy) { center = spotKm }
        }
    }

    // MARK: view: screen = km * s + t, s = s0 (Wisconsin fills the box) * zoom

    struct ViewXf {
        let s: CGFloat, tx: CGFloat, ty: CGFloat, zoom: CGFloat, size: CGSize
        init(zoom: CGFloat, center c: CGPoint, s0: CGFloat, size: CGSize) {
            s = s0 * zoom; self.zoom = zoom; self.size = size
            tx = size.width / 2 - c.x * s; ty = size.height / 2 - c.y * s
        }
        var affine: CGAffineTransform { CGAffineTransform(a: s, b: 0, c: 0, d: s, tx: tx, ty: ty) }
        /// What's on screen, in km.
        var visible: CGRect { CGRect(x: -tx / s, y: -ty / s, width: size.width / s, height: size.height / s) }
        func point(lat: Double, lon: Double) -> CGPoint {
            CGPoint(x: MapGeometry.px(lon) * s + tx, y: MapGeometry.py(lat) * s + ty)
        }
        func unproject(_ p: CGPoint) -> (lat: Double, lon: Double) {
            MapGeometry.unproject(x: (p.x - tx) / s, y: (p.y - ty) / s)
        }
    }

    private static func fit(_ b: CGRect, _ size: CGSize) -> CGFloat {
        min(size.width / (b.width * 1.06), size.height / (b.height * 1.06))
    }
    /// Zoom levels count from Wisconsin filling the box, in every state (as on the web).
    private func refScale(_ size: CGSize) -> CGFloat { Self.fit(Self.geo.bounds, size) }
    private func fitZoom(_ st: String, _ size: CGSize) -> CGFloat {
        Self.fit(Self.geo.box(st), size) / refScale(size)
    }
    /// Every state with rules in the box: as far out as the map goes.
    private func minZoom(_ size: CGSize) -> CGFloat { Self.fit(Self.geo.region, size) / refScale(size) }

    private func clamped(_ c: CGPoint) -> CGPoint {
        let b = Self.geo.region
        return CGPoint(x: min(b.maxX, max(b.minX, c.x)), y: min(b.maxY, max(b.minY, c.y)))
    }

    /// The zoom and centre actually shown.
    private func resolved(_ size: CGSize) -> (zoom: CGFloat, center: CGPoint) {
        guard size.width > 0, size.height > 0 else { return (1, CGPoint(x: Self.geo.bounds.midX, y: Self.geo.bounds.midY)) }
        let mz = minZoom(size)
        let z = min(Self.zmax, max(mz, zoom ?? fitZoom(ctx, size)))
        if z <= mz * 1.001 { return (mz, CGPoint(x: Self.geo.region.midX, y: Self.geo.region.midY)) }
        let b = Self.geo.box(ctx)
        return (z, clamped(center ?? CGPoint(x: b.midX, y: b.midY)))
    }

    /// Off the state's fit (and not at the whole region): one finger pans the
    /// map; otherwise it scrolls the page.
    private func canPan(_ size: CGSize) -> Bool {
        let r = resolved(size), f = fitZoom(ctx, size)
        return r.zoom > minZoom(size) * 1.001 && abs(r.zoom / f - 1) > 0.01
    }

    /// Zoom by f keeping the km point under `at` where it is.
    private func zoomAt(_ at: CGPoint, by f: CGFloat, _ size: CGSize, from base: (zoom: CGFloat, center: CGPoint)? = nil) {
        let s0 = refScale(size)
        let b = base ?? resolved(size)
        let s = s0 * b.zoom
        let k = CGPoint(x: (at.x - size.width / 2) / s + b.center.x, y: (at.y - size.height / 2) / s + b.center.y)
        let z = min(Self.zmax, max(minZoom(size), b.zoom * f))
        let s2 = s0 * z
        let c = CGPoint(x: k.x - (at.x - size.width / 2) / s2, y: k.y - (at.y - size.height / 2) / s2)
        if base == nil {
            withAnimation(.snappy) { zoom = z; center = clamped(c) }
        } else { zoom = z; center = clamped(c) }
    }

    /// A pinch: zoom by `scale` around where the fingers started, and follow
    /// them as their middle moves.
    private func pinchStep(_ ph: MapTouch.Phase, _ at: CGPoint, _ scale: CGFloat, _ moved: CGSize, _ size: CGSize) {
        switch ph {
        case .began:
            pinchStart = resolved(size); interacting = true; dragStart = nil
        case .changed:
            guard let b = pinchStart else { return }
            let s0 = refScale(size), s = s0 * b.zoom
            // the km point under the fingers at the start...
            let k = CGPoint(x: (at.x - size.width / 2) / s + b.center.x, y: (at.y - size.height / 2) / s + b.center.y)
            let z = min(Self.zmax, max(minZoom(size), b.zoom * scale)), s2 = s0 * z
            // ...stays under them wherever they've moved to
            let now = CGPoint(x: at.x + moved.width, y: at.y + moved.height)
            zoom = z
            center = clamped(CGPoint(x: k.x - (now.x - size.width / 2) / s2, y: k.y - (now.y - size.height / 2) / s2))
        case .ended:
            pinchStart = nil; interacting = false
        }
    }
    /// One finger, zoomed in: move the map with it.
    private func panStep(_ ph: MapTouch.Phase, _ t: CGSize, _ size: CGSize) {
        switch ph {
        case .began:
            guard pinchStart == nil else { return }
            let r = resolved(size); dragStart = r.center; zoom = r.zoom; interacting = true
        case .changed:
            guard pinchStart == nil, let d = dragStart else { return }
            let s = refScale(size) * resolved(size).zoom
            center = clamped(CGPoint(x: d.x - t.width / s, y: d.y - t.height / s))
        case .ended:
            dragStart = nil; if pinchStart == nil { interacting = false }
        }
    }

    private func zoomButtons(_ size: CGSize) -> some View {
        VStack(spacing: 6) {
            mapButton("plus", id: "Zoom in") {
                zoom = min(Self.zmax, resolved(size).zoom * 1.8); if center == nil { center = spotKm }
            }
            mapButton("minus", id: "Zoom out") {
                let r = resolved(size); zoom = max(minZoom(size), r.zoom / 1.8); center = r.center
            }
            mapButton("location.fill", id: "Center on your spot") { zoom = max(resolved(size).zoom, 4); center = spotKm }
            if zoom != nil || center != nil {
                mapButton("arrow.down.right.and.arrow.up.left", id: "Whole state") { zoom = nil; center = nil }
            }
        }
    }

    private var spotKm: CGPoint { CGPoint(x: MapGeometry.px(spot.lon), y: MapGeometry.py(spot.lat)) }

    private func mapButton(_ icon: String, id: String, _ act: @escaping () -> Void) -> some View {
        Button { withAnimation(.snappy) { act() } } label: {
            Image(systemName: icon).font(.system(size: 13, weight: .bold))
                .frame(width: 34, height: 34)
                .foregroundStyle(Theme.bone)
                .background(Theme.night.opacity(0.85), in: RoundedRectangle(cornerRadius: 7))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Theme.line))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(id)
    }

    // MARK: readout

    private var readout: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let pick {
                describe(lat: pick.lat, lon: pick.lon, prefix: String(format: "%.4f, %.4f: ", pick.lat, pick.lon))
                HStack(spacing: 8) {
                    Button {
                        usedFromMap = true
                        useSpot(pick.lat, pick.lon)
                        withAnimation { self.pick = nil }
                    } label: {
                        Text("Use this spot").font(.mono(13, .bold)).foregroundStyle(Theme.ink)
                            .padding(.horizontal, 12).padding(.vertical, 7)
                            .background(Theme.mallard, in: RoundedRectangle(cornerRadius: 7))
                    }
                    Button { withAnimation { self.pick = nil } } label: {
                        Text("Clear").font(.mono(13)).foregroundStyle(Theme.bone)
                            .padding(.horizontal, 12).padding(.vertical, 7)
                            .overlay(RoundedRectangle(cornerRadius: 7).stroke(Theme.line))
                    }
                }
                .buttonStyle(.plain)
            } else {
                describe(lat: spot.lat, lon: spot.lon, prefix: "You: ")
            }
        }
    }

    private func describe(lat: Double, lon: Double, prefix: String) -> some View {
        let w = Locator.locate(lat: lat, lon: lon)
        if let st = w.state, st != "WI" { return AnyView(describeState(st, w, lat: lat, lon: lon, prefix: prefix)) }
        return AnyView(describeWI(lat: lat, lon: lon, prefix: prefix))
    }

    /// Wisconsin: county, longitude zone, table, duck zone (also Lake Michigan's open water).
    private func describeWI(lat: Double, lon: Double, prefix: String) -> some View {
        let a = MapLookup.at(lat, lon)
        let w = a.w
        let z = LongitudeZone.at(lon: lon)
        let d = a.duck
        var t = Text(prefix).foregroundStyle(Theme.reed)
        if !w.inside && d == nil {
            t = t + Text("Outside the states this app knows.").foregroundStyle(Theme.lantern)
        } else {
            if let c = w.county { t = t + Text("\(c) Co.").bold().foregroundStyle(Theme.bone) + Text(" · ").foregroundStyle(Theme.reed) }
            t = t + Text("Zone ").foregroundStyle(Theme.reed) + Text(z.id).bold().foregroundStyle(Theme.bone)
                + Text(" (+\(z.minutes) min), \(w.area.rawValue)ern table").foregroundStyle(Theme.reed)
            if let d { t = t + Text(" · ").foregroundStyle(Theme.reed) + Text(d.zone.name).bold().foregroundStyle(Theme.bone) + Text(" duck zone").foregroundStyle(Theme.reed) }
        }
        return VStack(alignment: .leading, spacing: 4) {
            t.font(.mono(12))
            siteLines("WI", lat: lat, lon: lon)
            if d?.zone == .open {
                Text("Open Water starts 500 ft off the mainland shore, rooted vegetation included. Closer in is the southern zone.")
                    .font(.mono(11)).foregroundStyle(Theme.comment)
            } else if let km = d?.km, km < 1.5 {
                Text("Within \(km < 0.1 ? "100 m" : String(format: "%.1f km", km)) of the US 10 / US 41 line: check which side of the highway you're on.")
                    .font(.mono(11)).foregroundStyle(Theme.lantern)
            }
        }
    }

    /// Any other state: "Burleigh Co., ND · Bismarck's sun +2 min, Central time",
    /// then its zones: "High Plains duck unit · crane Unit 2".
    private func describeState(_ st: String, _ w: Whereabouts, lat: Double, lon: Double, prefix: String) -> some View {
        let info = Rulebook.states[st]
        var t = Text(prefix).foregroundStyle(Theme.reed)
        if let c = w.county { t = t + Text("\(Rulebook.countyLabel(c, in: st)), \(st)").bold().foregroundStyle(Theme.bone) }
        else { t = t + Text(Rulebook.name(st)).bold().foregroundStyle(Theme.bone) }
        if w.snapped { t = t + Text(" (nearest)").foregroundStyle(Theme.reed) }
        t = t + Text(" · " + MapLookup.memo("how:\(st):\(lat),\(lon)") { Self.how(info, county: w.county, lat: lat, lon: lon) }).foregroundStyle(Theme.reed)
        let zs = info == nil ? [] : MapLookup.zones(st, lat, lon)
        var zt: Text? = nil
        for (i, q) in zs.enumerated() {
            let one = q.unit == "crane" ? Text("crane ").foregroundStyle(Theme.reed) + Text(q.name).bold().foregroundStyle(Theme.bone)
                : Text(q.name).bold().foregroundStyle(Theme.bone) + Text(" " + q.unit).foregroundStyle(Theme.reed)
            zt = i == 0 ? one : zt! + Text(" · ").foregroundStyle(Theme.reed) + one
        }
        let onSite = !Locator.sitesAnyRule(st, lat: lat, lon: lon).isEmpty
        return VStack(alignment: .leading, spacing: 4) {
            t.font(.mono(12))
            if let zt { zt.font(.mono(12)) }
            siteLines(st, lat: lat, lon: lon)
            if st == "IL" && info != nil && !onSite {
                Text("State sites set their own, earlier closes; the hatched ones are on the map.").font(.mono(11)).foregroundStyle(Theme.lantern)
            }
        }
    }

    /// The property a point is on and its own rule: "George W. Mead Wildlife
    /// Area: waterfowl hunting closes at 1:00 p.m. daily (rest period…)".
    @ViewBuilder private func siteLines(_ st: String, lat: Double, lon: Double) -> some View {
        ForEach(Array(Locator.sitesAnyRule(st, lat: lat, lon: lon).enumerated()), id: \.offset) { _, x in
            (Text(x.name).bold().foregroundStyle(Theme.lantern)
             + Text(": " + (x.unit.map { "if you're on \($0), " } ?? "")).foregroundStyle(Theme.reed)
             + Text(Describe.rich(x.text + ".")).foregroundStyle(Theme.bone))
                .font(.mono(11))
        }
    }

    /// How a state turns the sun into hours at this point, in a few words.
    private static func how(_ info: StateRules?, county: String?, lat: Double, lon: Double) -> String {
        guard let info else { return "not a state this app knows yet" }
        switch info.method {
        case .bismarck:
            // the correction is the same for every rule: borrow the first with hours
            let r = info.rules.first { !$0.none } ?? info.rules[0]
            let c = LegalHours.make(info, r, Central.today(), lat: lat, lon: lon, area: .south, county: county)?.corr ?? 0
            return "Bismarck’s sun " + (c == 0 ? "as printed" : "\(c > 0 ? "+" : "−")\(abs(c)) min") + ", Central time"
        case .mitable:
            // the zone and its minutes are on the next line
            let tz = info.clockZone(county: county).name
            return "the DNR's printed table, \(tz) time"
        case .meridian:
            // Pennsylvania: the same step for every rule
            let r = info.rules.first { !$0.none } ?? info.rules[0]
            let c = LegalHours.make(info, r, Central.today(), lat: lat, lon: lon, area: .south, county: county)?.corr ?? 0
            return "the regulation’s Philadelphia table " + (c == 0 ? "as printed" : "+\(c) min") + ", Eastern time"
        case .table:
            let tz = info.clockZone(county: county, lat: lat, lon: lon).name
            return "the state’s printed table, \(tz) time"
        case .local, .wi:
            return "sunrise and sunset at this spot"
        }
    }

    /// What's on the map: the shaded layer's colours, the outlined ones' lines.
    @ViewBuilder private func legend(_ st: String, _ wi: WILayers, _ zls: [MapGeometry.Zones]) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            if st == "WI" {
                Flow(spacing: 14) {
                    if wi.front == "hours" { swatch(Theme.mallard.opacity(0.4), "zones A–F, +4 min per degree west") }
                    else if wi.hours { dashed(Theme.mallard, "zones A–F") }
                    if wi.hours { line(Theme.lantern, "northern / southern table") }
                    if wi.front == "duck" { swatch(Theme.duckNorth, "northern"); swatch(Theme.duckSouth, "southern"); swatch(Theme.openWater, "open water") }
                    else if wi.duck { line(Theme.bone, "US 10 / US 41 duck line") }
                }
            } else if let front = zls.last {
                // wraps: North Dakota's nonresident zones run to six
                // (a layer with dozens of zones, Alaska's game units, is named on the map itself: no key)
                if front.features.count > 12 { Text("\(front.label): \(front.features.count), named on the map as you zoom in").foregroundStyle(Theme.reed) }
                else { front.features.enumerated().reduce(Text(front.label + ": ").foregroundStyle(Theme.reed)) { t, e in
                    t + Text(Image(systemName: "square.fill")).foregroundStyle(MapGeometry.zoneColor(e.offset, alpha: 0.6)) + Text(" ")
                      + Text(e.element.name + (e.offset < front.features.count - 1 ? "   " : "")).foregroundStyle(Theme.reed)
                } }
                Flow(spacing: 14) {
                    ForEach(zls.dropLast(), id: \.id) { l in dashed(MapGeometry.layerInk(l.id, in: st), l.label.lowercased()) }
                }
            } else if st != "WI" {
                Flow(spacing: 14) { line(Theme.county, "county lines"); swatch(Theme.land, Rulebook.name(st).lowercased()) }
            }
            if (st == "WI" && wi.hours && wi.duck) || zls.count > 1 {
                dashed(Theme.reed, "more than one layer on: the last one you turned on is shaded, the rest are outlined")
            }
            if Self.geo.siteStates.contains(st) {
                HStack(spacing: 5) {
                    RoundedRectangle(cornerRadius: 2).fill(Theme.lantern.opacity(0.25))
                        .overlay(RoundedRectangle(cornerRadius: 2).strokeBorder(Theme.lantern, style: StrokeStyle(lineWidth: 1, dash: [2, 1.5])))
                        .frame(width: 10, height: 10)
                    Text("state property with its own hours")
                }
            }
        }
        .font(.mono(10)).foregroundStyle(Theme.reed)
    }
    private func dashed(_ c: Color, _ s: String) -> some View {
        HStack(spacing: 5) {
            Path { p in p.move(to: CGPoint(x: 0, y: 1.5)); p.addLine(to: CGPoint(x: 14, y: 1.5)) }
                .stroke(c, style: StrokeStyle(lineWidth: 2, dash: [3, 2])).frame(width: 14, height: 3)
            Text(s)
        }
    }
    private func swatch(_ c: Color, _ s: String) -> some View {
        HStack(spacing: 5) { RoundedRectangle(cornerRadius: 2).fill(c).frame(width: 10, height: 10); Text(s) }
    }
    private func line(_ c: Color, _ s: String) -> some View {
        HStack(spacing: 5) { Rectangle().fill(c).frame(width: 14, height: 2.5); Text(s) }
    }
}

/// Everything the canvas draws besides where it's looking.
/// Wisconsin's two layers: which are on, and which is shaded.
struct WILayers: Equatable {
    var hours: Bool, duck: Bool
    var front: String?
    var hoursShaded: Bool { hours && front == "hours" }
    var duckShaded: Bool { duck && front == "duck" }
}

struct MapScene {
    let spot: Spot
    let ctx: String
    let wi: WILayers
    /// The official layers on (other states), the shaded one last.
    let zls: [MapGeometry.Zones]
    let pick: (lat: Double, lon: Double)?
    let busy: Bool
}

/// The canvas and your dot. Animatable in (log zoom, centre), so a new state,
/// the buttons and double-taps fly the map instead of jumping it.
private struct MapPaint: View, Animatable {
    var lz: CGFloat, cx: CGFloat, cy: CGFloat
    let s0: CGFloat, size: CGSize, pulse: Bool
    let scene: MapScene

    var animatableData: AnimatablePair<CGFloat, AnimatablePair<CGFloat, CGFloat>> {
        get { AnimatablePair(lz, AnimatablePair(cx, cy)) }
        set { lz = newValue.first; cx = newValue.second.first; cy = newValue.second.second }
    }

    var body: some View {
        let v = ZoneMap.ViewXf(zoom: exp(lz), center: CGPoint(x: cx, y: cy), s0: s0, size: size)
        let p = v.point(lat: scene.spot.lat, lon: scene.spot.lon)
        ZStack(alignment: .topLeading) {
            Canvas { ctx, _ in scene.draw(&ctx, v) }
            // your dot, with the web page's pulse ring (a real view, so it
            // animates without redrawing the whole map)
            ZStack {
                Circle().stroke(Theme.lantern, lineWidth: 2)
                    .frame(width: 14, height: 14)
                    .scaleEffect(pulse ? 2.6 : 1).opacity(pulse ? 0 : 0.9)
                    .animation(.easeOut(duration: 2).repeatForever(autoreverses: false), value: pulse)
                Circle().fill(Theme.lantern).frame(width: 12, height: 12)
                    .overlay(Circle().stroke(Theme.ink, lineWidth: 2))
            }
            .position(p)
            .allowsHitTesting(false)
        }
    }
}

// MARK: drawing

extension MapScene {
    private var isWI: Bool { ctx == "WI" }

    func draw(_ ctx: inout GraphicsContext, _ v: ZoneMap.ViewXf) {
        let g = MapGeometry.shared, t = v.affine, vis = v.visible
        ctx.fill(g.beyond.applying(t), with: .color(Theme.neighbor))
        // every other state, dimmed
        for o in g.outlines where o.code != self.ctx && o.box.intersects(vis) {
            let p = o.path.applying(t)
            ctx.fill(p, with: .color(Theme.neighbor))
            ctx.stroke(p, with: .color(Theme.neighborEdge), lineWidth: 1)
        }
        if isWI && wi.duck {
            let ow = g.openWater.applying(t)
            if wi.duckShaded { ctx.fill(ow, with: .color(Theme.openWater)) }
            ctx.stroke(ow, with: .color(Theme.openWaterEdge), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
        }
        let wi = g.wi.applying(t)
        if isWI {
            ctx.fill(wi, with: .color(Theme.land))
        } else if let o = g.outline[self.ctx] {
            // the state in use, lit
            let p = o.path.applying(t)
            ctx.fill(p, with: .color(Theme.land))
            ctx.stroke(p, with: .color(MapGeometry.ctxEdge), lineWidth: 1.4)
        }
        // the shaded official layer, under the county lines
        if !isWI, let zl = zls.last {
            for (i, f) in zl.features.enumerated() where f.box.intersects(vis) {
                ctx.fill(f.path.applying(t), with: .color(MapGeometry.zoneColor(i)), style: FillStyle(eoFill: true))
            }
        }
        // county lines: the state in use always, its neighbours once you're near
        for o in g.outlines where o.box.intersects(vis) && !(isWI && o.code == "WI") && (o.code == self.ctx || v.zoom >= 1.8) {
            guard let co = g.county(o.code) else { continue }
            ctx.stroke(co.path.applying(t), with: .color(co.code == self.ctx ? Theme.county : MapGeometry.farCounty), lineWidth: 0.7)
        }
        // the others outlined, each in its own ink, then the shaded one's border on top
        if !isWI {
            for l in zls.dropLast() {
                ctx.stroke(l.border.applying(t), with: .color(MapGeometry.layerInk(l.id, in: self.ctx)),
                           style: StrokeStyle(lineWidth: 1.8, lineJoin: .round, dash: [6, 3]))
            }
        }
        if !isWI, let zl = zls.last {
            ctx.stroke(zl.border.applying(t), with: .color(Theme.bone.opacity(0.75)), style: StrokeStyle(lineWidth: 1.6, lineJoin: .round))
        }

        if isWI {
            if self.wi.hours {
                ctx.drawLayer { c in
                    c.clip(to: wi)
                    if self.wi.hoursShaded {
                        for (i, band) in g.bands.enumerated() {
                            c.fill(Path(band).applying(t), with: .color(Theme.mallard.opacity(0.03 + 0.04 * Double(i))))
                        }
                    }
                    c.stroke(g.meridians.applying(t), with: .color(Theme.mallard.opacity(self.wi.hoursShaded ? 0.7 : 0.9)),
                             style: StrokeStyle(lineWidth: self.wi.hoursShaded ? 1.2 : 1.4, dash: [5, 4]))
                }
            }
            if self.wi.duckShaded {
                ctx.fill(wi, with: .color(Theme.duckSouth))
                ctx.drawLayer { c in
                    c.clip(to: g.northClip.applying(t))
                    c.fill(wi, with: .color(Theme.duckNorth))
                }
            }
            ctx.stroke(wi, with: .color(Theme.county), lineWidth: 0.7)
            if self.wi.hours {
                ctx.stroke(g.areaLine.applying(t), with: .color(Theme.lantern), lineWidth: 2.2)
            }
            if self.wi.duck {
                let dl = g.duckLine.applying(t)
                ctx.stroke(dl, with: .color(Theme.night), style: StrokeStyle(lineWidth: 5, lineJoin: .round))
                ctx.stroke(dl, with: .color(Theme.bone), style: StrokeStyle(lineWidth: 2.2, lineJoin: .round))
            }
        }
        drawSites(&ctx, v)
        if let pick {
            let q = v.point(lat: pick.lat, lon: pick.lon)
            var cross = Path()
            cross.move(to: CGPoint(x: q.x - 9, y: q.y)); cross.addLine(to: CGPoint(x: q.x - 3, y: q.y))
            cross.move(to: CGPoint(x: q.x + 3, y: q.y)); cross.addLine(to: CGPoint(x: q.x + 9, y: q.y))
            cross.move(to: CGPoint(x: q.x, y: q.y - 9)); cross.addLine(to: CGPoint(x: q.x, y: q.y - 3))
            cross.move(to: CGPoint(x: q.x, y: q.y + 3)); cross.addLine(to: CGPoint(x: q.x, y: q.y + 9))
            ctx.stroke(cross, with: .color(Theme.bone), lineWidth: 2)
            ctx.fill(Path(ellipseIn: CGRect(x: q.x - 2.5, y: q.y - 2.5, width: 5, height: 5)), with: .color(Theme.bone))
        }
        drawLabels(&ctx, v)
    }

    /// Land with its own hours, hatched amber with a dashed edge: the state in
    /// use bright, its neighbours' faint. One clip and one set of hatch lines
    /// for everything on screen, so it costs the same however many there are.
    private func drawSites(_ ctx: inout GraphicsContext, _ v: ZoneMap.ViewXf) {
        let g = MapGeometry.shared, t = v.affine, vis = v.visible
        for o in g.outlines where g.siteStates.contains(o.code) && o.box.intersects(vis) {
            let st = o.code, list = g.sites(st)
            let on = st == self.ctx
            var all = Path()
            for x in list where x.box.intersects(vis) { all.addPath(x.path.applying(t)) }
            guard !all.isEmpty else { continue }
            ctx.drawLayer { c in
                c.clip(to: all)
                c.fill(all, with: .color(Theme.lantern.opacity(on ? 0.10 : 0.05)))
                var hatch = Path()
                let w = v.size.width, h = v.size.height, step: CGFloat = 6
                var x0: CGFloat = -h
                while x0 < w { hatch.move(to: CGPoint(x: x0, y: h)); hatch.addLine(to: CGPoint(x: x0 + h, y: 0)); x0 += step }
                c.stroke(hatch, with: .color(Theme.lantern.opacity(on ? 0.55 : 0.25)), lineWidth: 1.2)
            }
            ctx.stroke(all, with: .color(Theme.lantern.opacity(on ? 0.9 : 0.4)), style: StrokeStyle(lineWidth: 1.1, dash: [3, 2]))
        }
    }

    /// Where each state's name goes while zoomed out (the web page's), and a
    /// second spot near Wisconsin for when the first is off screen.
    private static let stateLabel: [String: (Double, Double)] = [
        "WI": (44.6, -89.8), "MN": (46.3, -94.4), "ND": (47.45, -100.45), "IL": (40.0, -89.2), "MI": (43.7, -84.7),
        "IA": (42.0, -93.4), "SD": (44.4, -100.2), "IN": (40.0, -86.2), "MT": (47.0, -108.5), "OH": (40.3, -82.8),
        "NE": (41.5, -99.8), "MO": (38.6, -92.5), "KY": (37.6, -85.3), "WV": (38.7, -80.8), "PA": (41.0, -78.4), "WY": (43.0, -107.5),
        "CO": (39.0, -105.5), "KS": (38.5, -98.4), "OK": (35.6, -97.4), "AR": (34.9, -92.4), "TN": (35.85, -86.4), "VA": (37.5, -78.8),
        "MD": (39.45, -77.0), "DE": (38.95, -75.45), "NJ": (40.1, -74.6), "NY": (42.8, -75.6),
    ]
    private static let nearWI: [String: (Double, Double)] = ["MN": (46.1, -93.2), "IA": (43.15, -91.75), "IL": (42.3, -89.6), "MI": (46.15, -88.15)]

    /// Labels in screen pixels, first come first served so they never overlap
    /// (the web page's `room()` logic).
    private func drawLabels(_ ctx: inout GraphicsContext, _ v: ZoneMap.ViewXf) {
        var placed: [CGRect] = [CGRect(x: v.size.width - 48, y: v.size.height - 170, width: 48, height: 170)]
        let p = v.point(lat: spot.lat, lon: spot.lon)
        // 18 pt, as on the web: at 20 the name's own box overlapped it on every
        // side and "you" was never drawn
        placed.append(CGRect(x: p.x - 9, y: p.y - 9, width: 18, height: 18))
        if let pick {
            let q = v.point(lat: pick.lat, lon: pick.lon)
            placed.append(CGRect(x: q.x - 10, y: q.y - 10, width: 20, height: 20))
        }

        func label(_ s: String, _ at: CGPoint, size: CGFloat, color: Color, anchor: UnitPoint = .center,
                   pixel: Bool = false, bold: Bool = false, kern: CGFloat = 0, halo: Bool = true) -> Bool {
            let w = CGFloat(s.count) * size * (pixel ? 0.78 : 0.62) + 4 + CGFloat(s.count) * kern, h = size + 4
            let x = anchor == .leading ? at.x - 2 : anchor == .trailing ? at.x - w + 2 : at.x - w / 2
            let r = CGRect(x: x, y: at.y - h / 2, width: w, height: h)
            guard r.minX > 2, r.minY > 2, r.maxX < v.size.width - 2, r.maxY < v.size.height - 2,
                  !placed.contains(where: { $0.intersects(r) }) else { return false }
            placed.append(r)
            let font: Font = pixel ? .pixel(size, bold: bold) : .mono(size, bold ? .bold : .regular)
            if halo {   // laid out once, stamped four times
                let shadow = ctx.resolve(Text(s).font(font).kerning(kern).foregroundStyle(Theme.night))
                for d in [CGSize(width: -1, height: 0), CGSize(width: 1, height: 0), CGSize(width: 0, height: -1), CGSize(width: 0, height: 1)] {
                    ctx.draw(shadow, at: CGPoint(x: at.x + d.width, y: at.y + d.height), anchor: anchor)
                }
            }
            ctx.draw(ctx.resolve(Text(s).font(font).kerning(kern).foregroundStyle(color)), at: at, anchor: anchor)
            return true
        }
        func town(_ name: String, _ lat: Double, _ lon: Double, above: Bool, dotAnyway: Bool) {
            let q = v.point(lat: lat, lon: lon)
            guard q.x > 0, q.x < v.size.width, q.y > 0, q.y < v.size.height else { return }
            let ok = label(name, CGPoint(x: q.x + 5, y: q.y), size: 11, color: Theme.reed, anchor: .leading)
                || label(name, CGPoint(x: q.x - 5, y: q.y), size: 11, color: Theme.reed, anchor: .trailing)
                || (above && label(name, CGPoint(x: q.x, y: q.y - 9), size: 11, color: Theme.reed))
            if ok || dotAnyway {
                ctx.fill(Path(ellipseIn: CGRect(x: q.x - 2.2, y: q.y - 2.2, width: 4.4, height: 4.4)), with: .color(Theme.reed))
            }
        }

        // you
        let name = spot.name ?? "you"
        _ = label(name, CGPoint(x: p.x + 11, y: p.y), size: 12, color: Theme.lantern, anchor: .leading, bold: true)
            || label(name, CGPoint(x: p.x - 11, y: p.y), size: 12, color: Theme.lantern, anchor: .trailing, bold: true)
            || label(name, CGPoint(x: p.x, y: p.y - 14), size: 12, color: Theme.lantern, bold: true)

        if isWI {
            let me = MapLookup.at(spot.lat, spot.lon)
            let myZone = LongitudeZone.at(lon: spot.lon).id
            let myDuck = me.duck?.zone
            let myArea = spot.areaOverride ?? me.w.area
            // zone headlines pinned to the top edge
            if wi.hours {
                for (k, b) in MapGeometry.bandLons.enumerated() {
                    let x0 = max(4, MapGeometry.px(b.1) * v.s + v.tx), x1 = min(v.size.width - 4, MapGeometry.px(b.0) * v.s + v.tx)
                    guard x1 - x0 >= 34 else { continue }
                    let z = LongitudeZone.all[k]
                    _ = label("\(z.id) +\(z.minutes)", CGPoint(x: (x0 + x1) / 2, y: 14), size: 12,
                              color: z.id == myZone ? Theme.lantern : Theme.mallard, bold: true)
                }
            }
            // big area labels: the first candidate spot with room wins
            typealias Big = (String, Bool, [(Double, Double)], String?)
            let big: [Big] = wi.front == nil ? [] : wi.front == "duck" ? [
                ("NORTHERN ZONE", myDuck == .north, [(45.75, -90.25), (46.1, -89.5)], nil),
                ("SOUTHERN ZONE", myDuck == .south, [(43.35, -89.85), (42.85, -90.6), (43.7, -88.9)], nil),
                ("OPEN WATER", myDuck == .open, [(43.75, -87.35), (44.3, -87.25)], nil),
            ] : [
                ("NORTHERN TABLE", myArea == .north, [(45.95, -90.3), (46.2, -89.6)], "Powers, MI times"),
                ("SOUTHERN TABLE", myArea == .south, [(43.3, -90.45), (42.85, -90.6), (43.65, -88.95)], "Sheboygan times"),
            ]
            for b in big {
                for c in b.2 {
                    let q = v.point(lat: c.0, lon: c.1)
                    let water = b.0 == "OPEN WATER"
                    let col = b.1 ? Theme.lantern : water ? Color(hex: 0x8fc0f0) : Theme.bone
                    if label(b.0, q, size: v.zoom < 2 ? 11 : 12, color: col, bold: true, kern: 1.5) {
                        if let sub = b.3, v.zoom < 2.2 { _ = label(sub, CGPoint(x: q.x, y: q.y + 15), size: 10, color: Theme.reed) }
                        break
                    }
                }
            }
            if wi.duck {
                let g = MapGeometry.shared
                for (pt, n) in [(g.shield10, "10"), (g.shield41, "41")] {
                    let q = v.point(lat: pt.y, lon: pt.x)
                    let r = CGRect(x: q.x - 11, y: q.y - 9, width: 22, height: 18)
                    if !placed.contains(where: { $0.intersects(r) }) {
                        placed.append(r)
                        ctx.fill(Path(roundedRect: r, cornerRadius: 4), with: .color(Theme.bone))
                        ctx.stroke(Path(roundedRect: r, cornerRadius: 4), with: .color(Theme.night), lineWidth: 1.5)
                        ctx.draw(Text(n).font(.mono(11, .bold)).foregroundStyle(Theme.ink), at: q)
                    }
                }
            }
        } else if let zl = zls.last {
            // the shaded layer's names; a narrow zone's label point can sit under
            // the marker, so try above and below it too
            let here = MapLookup.zones(self.ctx, spot.lat, spot.lon)
            let mine = here.first { $0.layer == zl.id }?.name
            // a layer with dozens of zones (Alaska's game units) names your own zone first, then
            // only the ones wide enough on screen to carry a name; the rest appear as you zoom in
            let dense = zl.features.count > 12
            for f in zl.features.sorted(by: { a, _ in a.name == mine }) {
                if dense && f.name != mine && f.box.width * v.s < 96 { continue }
                let q = CGPoint(x: f.at.x * v.s + v.tx, y: f.at.y * v.s + v.ty)
                let s = f.name.uppercased(), col = f.name == mine ? Theme.lantern : Theme.bone, fs: CGFloat = v.zoom < 2 ? 11 : 12
                for dy in [0, -26, 28, -52, 54] as [CGFloat] {
                    if label(s, CGPoint(x: q.x, y: q.y + dy), size: fs, color: col, bold: true, kern: 1.5) { break }
                }
            }
            for l in zls.dropLast() {
                let ink = MapGeometry.layerInk(l.id, in: self.ctx)
                let mineHere = here.first { $0.layer == l.id }?.name
                for f in l.features {
                    let q = CGPoint(x: f.at.x * v.s + v.tx, y: f.at.y * v.s + v.ty)
                    for dy in [16, -16, 40] as [CGFloat] {
                        if label(f.name, CGPoint(x: q.x, y: q.y + dy), size: 10, color: ink, bold: f.name == mineHere) { break }
                    }
                }
            }
        }
        if busy { return }
        for (lat, lon, n) in [(46.95, -90.2, "LAKE SUPERIOR"), (43.05, -87.35, "LAKE MICHIGAN"), (45.05, -87.55, "GREEN BAY")] {
            if isWI && wi.duck && n == "LAKE MICHIGAN" { continue }
            _ = label(n, v.point(lat: lat, lon: lon), size: 10, color: Theme.waterLabel, kern: 1.5, halo: false)
        }
        // the state in use by name (when no zone layer names its parts), the rest by abbreviation
        if !isWI && zls.isEmpty && v.zoom < 2.4, let c = Self.stateLabel[self.ctx] {
            let q = v.point(lat: c.0, lon: c.1), n = Rulebook.name(self.ctx).uppercased()
            for dy in [0, -26, 28, -52, 54] as [CGFloat] {
                if label(n, CGPoint(x: q.x, y: q.y + dy), size: 12, color: Theme.lantern, bold: true, kern: 1.5) { break }
            }
        }
        // land with its own hours, by name, once zoomed in on its state
        if v.zoom >= 2.4 {
            let mine = Set(Locator.sitesAnyRule(self.ctx, lat: spot.lat, lon: spot.lon).map(\.name))
            for x in MapGeometry.shared.sites(self.ctx) {
                let q = CGPoint(x: x.mid.x * v.s + v.tx, y: x.mid.y * v.s + v.ty)
                guard q.x > -40, q.x < v.size.width + 40, q.y > -20, q.y < v.size.height + 20 else { continue }
                let c = mine.contains(x.name) ? Theme.lantern : Theme.lantern.opacity(0.8)
                _ = label(x.short, q, size: 10, color: c, bold: mine.contains(x.name))
                    || label(x.short, CGPoint(x: q.x, y: q.y + 14), size: 10, color: c, bold: mine.contains(x.name))
            }
        }
        if v.zoom < 3 {
            for st in Rulebook.region.order where st != self.ctx {
                for c in [Self.stateLabel[st], Self.nearWI[st]].compactMap({ $0 }) {
                    if label(st, v.point(lat: c.0, lon: c.1), size: 11, color: Theme.stateLabel, kern: 2, halo: false) { break }
                }
            }
        }
        if isWI {
            // towns: county seats from 1.8x, everything from 3.5x
            if v.zoom >= 1.8 {
                for t in Bundled.geo.places where t.seat || v.zoom >= 3.5 {
                    town(t.name, t.lat, t.lon, above: true, dotAnyway: v.zoom >= 2.6)
                }
            }
            if v.zoom >= 2.6 {
                for c in Bundled.map.countyLabels {
                    let q = v.point(lat: c.lat, lon: c.lon)
                    guard q.x > -50, q.x < v.size.width + 50, q.y > -20, q.y < v.size.height + 20 else { continue }
                    _ = label(c.name.uppercased(), q, size: 10, color: Theme.countyLabel, kern: 1, halo: false)
                }
            }
        } else {
            // the bigger towns from 1.6x, everything from 3.5x
            if v.zoom >= 1.6 {
                for t in Rulebook.region.places[self.ctx] ?? [] where t.big || v.zoom >= 3.5 {
                    town(t.name, t.lat, t.lon, above: false, dotAnyway: false)
                }
            }
            if v.zoom >= 2.6 {
                for c in Rulebook.region.counties[self.ctx] ?? [] where c.at.count == 2 {
                    let q = v.point(lat: c.at[1], lon: c.at[0])
                    guard q.x > -50, q.x < v.size.width + 50, q.y > -20, q.y < v.size.height + 20 else { continue }
                    _ = label(c.name.uppercased(), q, size: 10, color: Theme.countyLabel, kern: 1, halo: false)
                }
            }
        }
    }
}

/// The segmented control from the web page: marsh-line track, lantern selection.
/// The map's layers as toggles: tap on, tap off, any number at once. Two looks
/// only, on and off (Jason, 2026-12-01: a third "on but outlined" look read as
/// a different state). Which one the map shades, the last turned on, is the
/// map's business and the legend's.
struct LayerToggles: View {
    let items: [(id: String, label: String)]
    let on: [String]
    let toggle: (String) -> Void
    var body: some View {
        Flow(spacing: 6) {
            ForEach(items, id: \.id) { it in
                let isOn = on.contains(it.id)
                Button { toggle(it.id) } label: {
                    Text(it.label).font(.mono(13, isOn ? .bold : .regular)).lineLimit(1)
                        .foregroundStyle(isOn ? Theme.ink : Theme.bone)
                        .padding(.horizontal, 12).frame(minHeight: 36)
                        .background(isOn ? Theme.lantern : Theme.night, in: RoundedRectangle(cornerRadius: 7))
                        .overlay(RoundedRectangle(cornerRadius: 7).stroke(isOn ? .clear : Theme.line))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(it.label)
                // VoiceOver still hears which one the map shades
                .accessibilityValue(isOn ? (on.count > 1 && on.last == it.id ? "on, shaded" : on.count > 1 ? "on, outlined" : "on, shaded") : "off")
                .accessibilityAddTraits(isOn ? .isSelected : [])
            }
        }
        .sensoryFeedback(.selection, trigger: on)
    }
}

struct Segmented: View {
    let items: [(id: String, label: String)]
    let selected: String
    let pick: (String) -> Void
    var body: some View {
        HStack(spacing: 2) {
            ForEach(items, id: \.id) { it in
                let on = it.id == selected
                Button { pick(it.id) } label: {
                    Text(it.label)
                        .font(.mono(13, on ? .bold : .regular))
                        .foregroundStyle(on ? Theme.ink : Theme.reed)
                        .lineLimit(1).minimumScaleFactor(0.75)
                        .frame(maxWidth: .infinity, minHeight: 36)
                        .background(on ? Theme.lantern : Theme.night, in: RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .padding(2)
        .background(Theme.line, in: RoundedRectangle(cornerRadius: 8))
        .sensoryFeedback(.selection, trigger: selected)
    }
}

/// Static geometry in kilometres, built once.
final class MapGeometry {
    static let shared = MapGeometry()

    /// Mercator, scaled so that a unit is a kilometre at mid-Wisconsin. Every state keeps its true
    /// shape with north up, from Hawaii to Alaska; only its size on the page changes with latitude,
    /// and the map fits each state to the screen anyway. Around Wisconsin it is within a few percent
    /// of the flat kilometre grid the map used when it stopped at the Midwest.
    static let lat0 = 44.75, lon0 = -89.85, ky = 111.32
    static let kx = ky * cos(lat0 * .pi / 180)
    private static let kr = kx * 180 / .pi
    private static func merc(_ lat: Double) -> Double { asinh(tan(max(-80, min(80, lat)) * .pi / 180)) }
    private static let m0 = merc(lat0)
    /// The Aleutians west of the 180th meridian carry positive longitudes: they sit left of Alaska, not right of Maine.
    static func px(_ lon: Double) -> CGFloat { CGFloat(((lon > 0 ? lon - 360 : lon) - lon0) * kx) }
    static func py(_ lat: Double) -> CGFloat { CGFloat((m0 - merc(lat)) * kr) }
    static func unproject(x: CGFloat, y: CGFloat) -> (lat: Double, lon: Double) {
        let lon = Double(x) / kx + lon0
        return (atan(sinh(m0 - Double(y) / kr)) * 180 / .pi, lon < -180 ? lon + 360 : lon)
    }
    /// (east, west) longitude edges of zones A…F.
    static let bandLons: [(Double, Double)] = [(-86.0, -88), (-88, -89), (-89, -90), (-90, -91), (-91, -92), (-92, -93.8)]

    // the web page's colours: .m-st.is-ctx edge, far .m-cos, .m-zf0…5
    static let ctxEdge = Color(hex: 0x3a5c4d)
    static let farCounty = Color(hex: 0x22382f)
    private static let zonePalette: [(Double, Double, Double, Double)] = [
        (43, 217, 142, 0.16), (255, 180, 84, 0.14), (96, 170, 255, 0.18),
        (200, 140, 255, 0.15), (255, 120, 120, 0.13), (230, 230, 120, 0.12),
    ]
    /// An outlined layer's line colour: its place in the state's list, so a
    /// layer keeps its colour whatever else is on.
    static func layerInk(_ id: String, in st: String) -> Color {
        let inks: [UInt32] = [0x5fe0a8, 0xffb454, 0x7fb8ff, 0xd0a0ff, 0xff8a8a, 0xe8e07a]
        let i = shared.zones(st).firstIndex { $0.id == id } ?? 0
        return Color(hex: inks[i % inks.count])
    }
    static func zoneColor(_ i: Int, alpha: Double? = nil) -> Color {
        let c = zonePalette[i % zonePalette.count]
        return Color(red: c.0 / 255, green: c.1 / 255, blue: c.2 / 255).opacity(alpha ?? c.3)
    }

    /// A path in km and its bounding box (for culling what's off screen).
    struct Shape { let code: String; let path: Path; let box: CGRect }
    struct Zones {
        struct Feature { let name: String; let path: Path; let box: CGRect; let at: CGPoint }
        let id: String, label: String, unit: String
        let rules: [String]
        let features: [Feature]
        let border: Path
        /// For the picker: "Hours zones" → "Hours", "Canada goose zones" → "Goose".
        var short: String {
            var s = label
            for suf in [" zones", " units"] where s.hasSuffix(suf) { s = String(s.dropLast(suf.count)) }
            if s.hasPrefix("Canada ") { s = String(s.dropFirst(7)).capitalized }
            return s
        }
    }

    /// Land past the region file's states (Missouri, Canada…), so it doesn't
    /// read as lake: boxes kept clear of the Great Lakes, under everything.
    let beyond: Path
    let wi: Path, openWater: Path, northClip: Path, duckLine: Path, areaLine: Path, meridians: Path
    let bands: [CGRect]
    /// Wisconsin from its counties: zoom levels count from it filling the box.
    let bounds: CGRect
    let shield10: CGPoint, shield41: CGPoint   // (lon, lat)
    /// Every state outline in the region file (Wisconsin's too, for when it's next door).
    let outlines: [Shape]
    let outline: [String: Shape]
    /// County lines per state, Wisconsin's included.
    /// County lines and land with its own hours are built a state at a time, the first time that
    /// state comes on screen: with forty states there is far too much to trace up front.
    private let lock = NSLock()
    private var countyCache: [String: Shape?] = [:]
    private var siteCache: [String: [Site]] = [:]
    func county(_ st: String) -> Shape? {
        lock.lock(); defer { lock.unlock() }
        if let hit = countyCache[st] { return hit }
        var s: Shape?
        if st == "WI" { s = Shape(code: "WI", path: wi, box: bounds) }
        else if let list = Rulebook.region.counties[st] { let p = Self.polys(list.flatMap { $0.polys }); s = Shape(code: st, path: p, box: p.boundingRect) }
        countyCache[st] = .some(s)
        return s
    }
    /// The states with land of their own on file.
    let siteStates: Set<String> = Set(Rulebook.sites.codes)
    func sites(_ st: String) -> [Site] {
        guard siteStates.contains(st) else { return [] }
        lock.lock(); defer { lock.unlock() }
        if let hit = siteCache[st] { return hit }
        // one outline and one label per property: Indiana lists a property once per rule it has
        var seen = Set<String>()
        let out = (Rulebook.sites[st] ?? []).filter { seen.insert($0.name).inserted }.map { x in
            let p = Self.polys(x.polys), b = p.boundingRect
            return Site(name: x.name, short: Self.siteShort(x.name), path: p, box: b, mid: CGPoint(x: b.midX, y: b.midY))
        }
        siteCache[st] = out
        return out
    }
    private let boxes: [String: CGRect]
    /// The states with rules: where the middle of the screen may go.
    let region: CGRect
    /// Official zone layers outside Wisconsin, Michigan's hours zones first.
    private var zoneCache: [String: [Zones]] = [:]
    func zones(_ st: String) -> [Zones] {
        lock.lock(); defer { lock.unlock() }
        if let hit = zoneCache[st] { return hit }
        let z = buildZones(st); zoneCache[st] = z
        return z
    }
    /// Land with its own hours (WI DNR properties, IL DNR sites), per state.
    struct Site { let name: String; let short: String; let path: Path; let box: CGRect; let mid: CGPoint }

    /// "Horseshoe Lake SFWA": a site's name, short enough for the map.
    static func siteShort(_ n: String) -> String {
        var s = String(n.split(separator: ",").first ?? Substring(n))
        s = s.replacingOccurrences(of: " (Alexander Co.)", with: "").replacingOccurrences(of: " (Madison Co.)", with: "")
        for (a, b) in [("State Fish and Wildlife Management Area", "SFWMA"), ("State Fish and Wildlife Area", "SFWA"),
                       ("State Wildlife Management Area", "SWMA"), ("State Natural Area", "SNA"), ("State Recreation Area", "SRA"),
                       ("State Habitat Area", "SHA"), ("State Conservation Area", "SCA"), ("Fish and Wildlife Area", "FWA"),
                       ("Wetland Conservation Area", "WCA"), ("Wildlife Management Area", "WMA"), ("Public Fishing Area", "PFA"),
                       ("National Wildlife Refuge", "NWR"), ("Wildlife Area", "WA"), ("State Park", "SP"), (" Project Lands and Waters", "")] {
            s = s.replacingOccurrences(of: a, with: b)
        }
        return s
    }

    func box(_ st: String) -> CGRect { boxes[st] ?? bounds }

    private static func ring(_ r: Ring, into p: inout Path, close: Bool = true) {
        for (i, v) in r.enumerated() {
            let pt = CGPoint(x: px(v[0]), y: py(v[1]))
            if i == 0 { p.move(to: pt) } else { p.addLine(to: pt) }
        }
        if close { p.closeSubpath() }
    }
    private static func polys(_ ps: [[Ring]]) -> Path {
        var p = Path()
        for poly in ps { for r in poly { ring(r, into: &p) } }
        return p
    }
    private static func km(_ at: [Double]) -> CGPoint { at.count == 2 ? CGPoint(x: px(at[0]), y: py(at[1])) : .zero }

    init() {
        let geo = Bundled.geo, md = Bundled.map, ducks = Bundled.ducks, R = Rulebook.region
        wi = Self.polys(geo.counties.flatMap { $0.polys })
        var bd = Path()
        // (west, east, south, north): land beyond the states, which all carry outlines of their own now.
        // Western Canada; Quebec and the Maritimes above New York and New England; Mexico. Ontario
        // stays the water colour, as on the web page: a box there would draw a straight fake shore
        // next to Lake Superior. The oceans and the Gulf are left as water.
        for b in [(-141.0, -95.15, 48.9, 75.0), (-79.0, -64.0, 45.0, 52.0), (-117.1, -97.2, 22.0, 32.75)] {
            bd.addRect(CGRect(x: Self.px(b.0), y: Self.py(b.3), width: Self.px(b.1) - Self.px(b.0), height: Self.py(b.2) - Self.py(b.3)))
        }
        beyond = bd
        openWater = Self.polys(ducks.openWater)
        let L = ducks.duckLine
        var nc = Path(); Self.ring(L + [[L[L.count - 1][0], 48], [-94, 48], [-94, L[0][1]]], into: &nc); northClip = nc
        var dl = Path(); Self.ring(L, into: &dl, close: false); duckLine = dl
        var al = Path(); for l in md.areaLine { Self.ring(l, into: &al, close: false) }; areaLine = al
        let yTop = Self.py(47.6), yBot = Self.py(42.0)
        bands = Self.bandLons.map { b in CGRect(x: Self.px(b.1), y: yTop, width: Self.px(b.0) - Self.px(b.1), height: yBot - yTop) }
        var m = Path()
        for lon in [-88.0, -89, -90, -91, -92] { m.move(to: CGPoint(x: Self.px(lon), y: yTop)); m.addLine(to: CGPoint(x: Self.px(lon), y: yBot)) }
        meridians = m
        var outer = Path(); for c in geo.counties { for poly in c.polys { Self.ring(poly[0], into: &outer) } }
        bounds = outer.boundingRect
        let near10 = L.min { abs($0[0] + 91.25) < abs($1[0] + 91.25) }!
        let near41 = L.filter { $0[0] > -88.3 }.min { abs($0[1] - 44.72) < abs($1[1] - 44.72) }!
        shield10 = CGPoint(x: near10[0], y: near10[1]); shield41 = CGPoint(x: near41[0], y: near41[1])

        // the region: outlines, boxes (outer rings), county lines
        var bx: [String: CGRect] = ["WI": bounds]
        var os: [Shape] = []
        for st in R.order {
            guard let o = R.states[st] else { continue }
            let p = Self.polys(o.polys)
            os.append(Shape(code: st, path: p, box: p.boundingRect))
            if st != "WI" { var ob = Path(); for poly in o.polys { Self.ring(poly[0], into: &ob) }; bx[st] = ob.boundingRect }
        }
        outlines = os
        outline = Dictionary(uniqueKeysWithValues: os.map { ($0.code, $0) })
        boxes = bx
        region = Rulebook.order.compactMap { bx[$0] }.reduce(CGRect.null) { $0.union($1) }

    }

    /// A state's zone layers, built the first time the state is shown (Alaska's game units alone are 25,000 points).
    private func buildZones(_ st: String) -> [Zones] {
        // official zone layers; Michigan's hours zones A-D are built from its
        // counties (the web page's deriveZones), their border from the union of
        // each zone's counties so the county lines inside a zone stay quiet
        func feature(_ name: String, _ p: Path, _ at: CGPoint) -> Zones.Feature {
            Zones.Feature(name: name, path: p, box: p.boundingRect, at: at)
        }
        var zl: [Zones] = (Rulebook.zones[st] ?? []).map { l in
            let fs = l.features.map { feature($0.name, Self.polys($0.polys), Self.km($0.at)) }
            var b = Path(); for f in fs { b.addPath(f.path) }
            return Zones(id: l.id, label: l.label, unit: l.unit, rules: l.rules ?? [], features: fs, border: b)
        }
        if st == "MI", let mi = Rulebook.states["MI"], let list = Rulebook.region.counties["MI"] {
            var fs: [Zones.Feature] = []
            var border = Path()
            for z in ["A", "B", "C", "D"] {
                let mine = list.filter { mi.miZone($0.name)?.id == z }
                guard !mine.isEmpty else { continue }
                // the counties don't share vertices (simplified one by one), so a
                // plain union leaves slivers: grow each by w/2, union, shrink back
                let w: CGFloat = 1.5
                var union: CGPath? = nil
                var all = Path()
                for c in mine {
                    let p = Self.polys(c.polys)
                    all.addPath(p)
                    let grown = p.cgPath.union(p.cgPath.copy(strokingWithWidth: w, lineCap: .round, lineJoin: .round, miterLimit: 2), using: .winding)
                    union = union.map { $0.union(grown, using: .winding) } ?? grown
                }
                if let u = union {
                    let shrunk = u.subtracting(u.copy(strokingWithWidth: w, lineCap: .round, lineJoin: .round, miterLimit: 2), using: .winding)
                    border.addPath(Path(shrunk))
                }
                // label at the county nearest the zone's middle (the middle itself
                // can be out in Lake Michigan)
                let n = CGFloat(mine.count)
                let mid = mine.reduce(CGPoint.zero) { a, c in let k = Self.km(c.at); return CGPoint(x: a.x + k.x / n, y: a.y + k.y / n) }
                let at = mine.map { Self.km($0.at) }.min { hypot($0.x - mid.x, $0.y - mid.y) < hypot($1.x - mid.x, $1.y - mid.y) }!
                fs.append(feature("\(z) +\(mi.miZone(mine[0].name)?.minutes ?? 0)", all, at))
            }
            if !fs.isEmpty {
                zl = [Zones(id: "mi_hours", label: "Hours zones", unit: "min hours zone", rules: mi.rules.map(\.id),
                              features: fs, border: border)] + zl
            }
        }
        return zl
    }
}

/// County, area and duck zone for a point, memoised. The map's body and canvas
/// run on every pinch frame, and these scan every county outline and the
/// whole duck line; the answers only change when the point does.
enum MapLookup {
    struct Answer { let w: Locate.Where; let duck: (zone: Locate.DuckZone, km: Double?)? }
    nonisolated(unsafe) private static var cache: [String: Answer] = [:]
    nonisolated(unsafe) private static var zoneCache: [String: [Locator.ZoneHit]] = [:]
    nonisolated(unsafe) private static var textCache: [String: String] = [:]

    /// A string worked out once per key (the readout's "Bismarck's sun −8 min…").
    static func memo(_ key: String, _ make: () -> String) -> String {
        if let s = textCache[key] { return s }
        let s = make()
        if textCache.count > 64 { textCache.removeAll() }
        textCache[key] = s
        return s
    }

    static func at(_ lat: Double, _ lon: Double) -> Answer {
        let key = "\(lat),\(lon)"
        if let a = cache[key] { return a }
        let w = Locate.county(lat: lat, lon: lon)
        let a = Answer(w: w, duck: Locate.duckZone(lat: lat, lon: lon, where: w))
        if cache.count > 64 { cache.removeAll() }
        cache[key] = a
        return a
    }

    /// The official zones at a point outside Wisconsin (Michigan's hours zone first).
    static func zones(_ st: String, _ lat: Double, _ lon: Double) -> [Locator.ZoneHit] {
        let key = "\(st):\(lat),\(lon)"
        if let z = zoneCache[key] { return z }
        let z = Locator.zones(st, lat: lat, lon: lon)
        if zoneCache.count > 64 { zoneCache.removeAll() }
        zoneCache[key] = z
        return z
    }
}

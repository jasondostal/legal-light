import SwiftUI
import HoursCore

struct HomeView: View {
    @Environment(AppModel.self) private var model
    @State private var picking = false
    @State private var settings = false
    @AppStorage("icon.followRules") private var followIcon = false
    @AppStorage("seenDisclaimer") private var seenDisclaimer = false
    /// 1.2's "eight more states" card, for people who had an earlier version.
    @AppStorage("seenWhatsNew.1.3") private var seenWhatsNew = false
    @AppStorage(StateList.favoritesKey) private var favoriteStates = ""
    /// The dropdown open now (state or game), drawn over everything.
    @State private var menu: DropKind? = nil

    var body: some View {
        ScrollViewReader { proxy in
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                header
                if let s = model.spot.stateRules, Describe.behind(s, now: Clock.now) { OutOfDateCard(state: s) }
                if !seenDisclaimer {
                    FirstRunNote { withAnimation(.snappy) { seenDisclaimer = true; seenWhatsNew = true } }
                } else if !seenWhatsNew {
                    WhatsNewCard { withAnimation(.snappy) { seenWhatsNew = true } }
                }
                CountdownCard(spot: model.spot, isDefault: model.isDefaultSpot) { picking = true }
                if model.spot.status(at: Clock.now) != nil || HuntLive.isRunning { HuntButton(spot: model.spot) }
                if let s = model.spot.stateRules, let r = model.spot.rule {
                    RulePicker(state: s, selection: r, open: menu == .rule, today: model.spot.today(Clock.now), season: model.spot.seasonClaim(on: model.spot.today(Clock.now)), question: model.spot.question(),
                               answer: { id, v in withAnimation(.snappy(duration: 0.2)) { model.setAnswer(id, v) } }) { withAnimation(.snappy(duration: 0.22)) { menu = .rule } }
                        .id("rule")
                }
                DayBar(spot: model.spot).id("daybar")
                ZoneMap(spot: model.spot) { lat, lon in model.setCoordinates(lat: lat, lon: lon) }
                    .id("map")
                WeekCard(spot: model.spot).id("week")
                SunCard(spot: model.spot)
                Disclaimer(spot: model.spot)
                FeedbackCard(spot: model.spot).id("feedback")
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 32)
        }
        .scrollIndicators(.hidden)
        .onAppear {
            #if DEBUG
            // screenshot aid: simctl launch ... -scroll rule|daybar|map|week
            if let i = CommandLine.arguments.firstIndex(of: "-scroll"), i + 1 < CommandLine.arguments.count {
                let target = CommandLine.arguments[i + 1]
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { proxy.scrollTo(target, anchor: .top) }
            }
            if CommandLine.arguments.contains("-settings") { settings = true }
            if CommandLine.arguments.contains("-picker") { picking = true }
            if CommandLine.arguments.contains("-statemenu") { DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { menu = .state } }
            if CommandLine.arguments.contains("-rulemenu") { DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { menu = .rule } }
            if CommandLine.arguments.contains("-store") { Task { await HuntLive.endAll() } }
            if CommandLine.arguments.contains("-hunttest") { Task { try? await HuntLive.startTest(model.spot) } }
            if CommandLine.arguments.contains("-whatsnew") { seenDisclaimer = true; seenWhatsNew = false }
            // -icon mallard: switch the app icon a second in (checks the toast, and iOS's own alert)
            if let i = CommandLine.arguments.firstIndex(of: "-icon"), i + 1 < CommandLine.arguments.count,
               let c = AppIconChoice(rawValue: CommandLine.arguments[i + 1]) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { IconSwitch.shared.apply(c) }
            }
            #endif
        }
        }
        .background(Theme.night.ignoresSafeArea())
        // the dropdowns: positioned from their triggers, over everything
        .overlayPreferenceValue(DropAnchorKey.self) { anchors in
            GeometryReader { g in
                if let m = menu, let a = anchors[m] {
                    DropOverlay(anchor: g[a], size: g.size, width: m == .rule ? g[a].width : 280,
                                items: dropItems(m), selected: dropSelected(m),
                                heading: m == .state ? "JUMP TO" : nil, oneLine: m == .state) { id in
                        withAnimation(.snappy(duration: 0.2)) { menu = nil }
                        if let id { choose(m, id) }
                    }
                }
            }
        }
        .sheet(isPresented: $picking) { LocationSheet().environment(model) }
        .sheet(isPresented: $settings) { SettingsSheet().environment(model) }
    }

    private func dropItems(_ m: DropKind) -> [DropItem] {
        switch m {
        case .state:
            let list = StateList.ordered(favoriteStates)
            return (list.favorites + list.rest).enumerated().map { i, st in
                DropItem(id: st, title: Rulebook.name(st), detail: LastSpots.place(in: st)?.name ?? Rulebook.states[st]?.home, star: i < list.favorites.count)
            }
        case .rule:
            return (model.spot.stateRules?.rules ?? []).map { r in
                DropItem(id: r.id, title: r.short, detail: r.none ? "No shooting hours" : Describe.ruleLine(r.rule.prefix(1).uppercased() + r.rule.dropFirst()))
            }
        }
    }
    private func dropSelected(_ m: DropKind) -> String? { m == .state ? model.spot.stateRules?.code : model.spot.rule?.id }
    private func choose(_ m: DropKind, _ id: String) {
        switch m {
        case .state:
            if id != model.spot.stateRules?.code { model.goTo(state: id) }
        case .rule:
            guard let r = model.spot.stateRules?.rules.first(where: { $0.id == id }), r.id != model.spot.rule?.id else { return }
            model.setRule(r)
            if followIcon, let c = AppIconChoice.forRule(r) { IconSwitch.shared.follow(c) }
        }
    }

    private var header: some View {
        let code = model.spot.stateRules?.code
        return VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("// ~/\((code ?? "map").lowercased())/shooting-hours").font(.pixel(11)).foregroundStyle(Theme.mallard)
                Spacer()
                Button { settings = true } label: {
                    Image(systemName: "gearshape").font(.system(size: 21)).foregroundStyle(Theme.reed)
                        .frame(width: 44, height: 44)          // Apple's minimum tap target
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.trailing, -10)                        // keep the icon aligned to the margin
                .accessibilityLabel("Settings")
            }
            HStack(alignment: .firstTextBaseline) {
                Text("Legal Light").font(.mono(26, .bold)).foregroundStyle(Theme.bone)
                Spacer()
                Button { picking = true } label: {
                    HStack(spacing: 5) {
                        Image(systemName: model.spot.gps ? "location.fill" : "mappin")
                        Text(model.spot.name ?? "Your spot").lineLimit(1)
                    }
                    .font(.mono(13, .medium))
                    .foregroundStyle(Theme.ink)
                    .padding(.horizontal, 11).padding(.vertical, 7)
                    .background(Theme.mallard, in: RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("spotButton")
            }
            // its own row, so a long town on the spot button can't squeeze it into two lines
            StateMenu(current: code, open: menu == .state) { withAnimation(.snappy(duration: 0.22)) { menu = .state } }
        }
        .padding(.top, 8)
    }
}

// MARK: - notes at the top, each shown once

/// An amber-barred note, the web page's callout.
struct Callout<Content: View>: View {
    var color: Color = Theme.lantern
    @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 10) { content }
            .padding(.vertical, 12).padding(.horizontal, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(color.opacity(0.06))
            .overlay(alignment: .leading) { Rectangle().fill(color).frame(width: 3) }
            .clipShape(RoundedRectangle(cornerRadius: 6))
    }
}

struct CalloutButton: View {
    let title: String
    var color: Color = Theme.lantern
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title).font(.mono(13, .bold)).foregroundStyle(Theme.ink)
                .padding(.horizontal, 14).padding(.vertical, 7)
                .background(color, in: RoundedRectangle(cornerRadius: 7))
        }
        .buttonStyle(.plain)
    }
}

/// "More ›": opens the whole text (FinePrint). The page keeps a lead line or two of each long
/// note (Jason, 2026-12-09: the notes ran screens long, too small to read).
struct MoreLink: View {
    var title = "More"
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(title).font(.mono(12, .bold))
                Image(systemName: "chevron.right").font(.system(size: 11, weight: .bold))
            }
            .foregroundStyle(Theme.lantern)
            .padding(.vertical, 6).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

/// The whole text behind a More link, at reading size, in a sheet with an X to close.
struct FinePrint: View {
    struct Part: Identifiable { let id = UUID(); let head: String; let lines: [String] }
    let title: String
    let parts: [Part]
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .firstTextBaseline) {
                Text(title.uppercased()).font(.pixel(13)).kerning(1.5).foregroundStyle(Theme.lantern)
                Spacer()
                Button { dismiss() } label: {
                    Image(systemName: "xmark").font(.system(size: 15, weight: .bold)).foregroundStyle(Theme.bone)
                        .frame(width: 40, height: 40).background(Theme.panel, in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close")
            }
            .padding(.horizontal, 20).padding(.top, 18).padding(.bottom, 8)
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    ForEach(parts) { part in
                        VStack(alignment: .leading, spacing: 12) {
                            if !part.head.isEmpty { SectionHead(text: part.head) }
                            ForEach(part.lines.indices, id: \.self) { i in
                                Text(Describe.rich(part.lines[i])).font(.mono(14)).lineSpacing(5).foregroundStyle(Theme.bone)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20).padding(.bottom, 40)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .background(Theme.night.ignoresSafeArea())
        .presentationDragIndicator(.visible)
    }
}

/// The app is behind: today is past the regulation year its rules came from.
/// Not dismissable; an update is what clears it.
struct OutOfDateCard: View {
    let state: StateRules
    @Environment(\.openURL) private var openURL
    var body: some View {
        Callout(color: Theme.rust) {
            (Text("These rules are out of date. ").bold().foregroundStyle(Theme.rust)
             + Text("This version of Legal Light carries \(state.name)'s \(state.regs.label) regulations, which ran through \(Fmt.date(state.regs.lastDay)). Until you update, the times are \(Describe.generalOnly). Check \(Describe.agency(state.code))'s current regulations before you hunt."))
                .font(.mono(12)).foregroundStyle(Theme.bone)
            CalloutButton(title: "Update Legal Light", color: Theme.rust) {
                if let url = URL(string: "https://apps.apple.com/app/id6832333458") { openURL(url) }
            }
        }
        .accessibilityIdentifier("outOfDate")
    }
}

struct FirstRunNote: View {
    /// Where to say so when the app is wrong: on both first-time notes.
    static let ask = "See something wrong? There's an Email us button at the bottom of this page."
    let dismiss: () -> Void
    var body: some View {
        Callout {
            (Text("Heads up. ").bold().foregroundStyle(Theme.lantern)
             + Text("Legal Light reads each state's published shooting hours rules and tables, but it isn't the law. Check the regulations and season dates, and give yourself a margin."))
                .font(.mono(12)).foregroundStyle(Theme.bone)
            Text(Self.ask).font(.mono(12)).foregroundStyle(Theme.reed)
            CalloutButton(title: "Got it", action: dismiss)
        }
    }
}

struct WhatsNewCard: View {
    let dismiss: () -> Void
    var body: some View {
        Callout(color: Theme.mallard) {
            // (counted, not typed: the card reads right whichever states the build carries)
            Text("NEW: \(max(0, Rulebook.order.count - 13)) MORE STATES").font(.pixel(11)).kerning(1).foregroundStyle(Theme.mallard)
            Text("Legal Light now covers \(StateList.count), Alaska and Hawaii included. Times read on the clock at your spot, in every U.S. time zone, and in Arizona and Hawaii, which never change theirs.")
                .font(.mono(12)).foregroundStyle(Theme.bone)
            Text("Also new: zone maps in the new states, public land with its own hours or hunt days drawn on the map, a question where the hours turn on something the app can't know, and a warning on tribal land that the tribe sets the rules there. Text is bigger, with each rule's full dates and details a tap away.")
                .font(.mono(12)).foregroundStyle(Theme.reed)
            Text(FirstRunNote.ask).font(.mono(12)).foregroundStyle(Theme.bone)
            CalloutButton(title: "Nice", color: Theme.mallard, action: dismiss)
        }
    }
}

// MARK: - the Live Activity

struct HuntButton: View {
    let spot: Spot
    @State private var running = HuntLive.isRunning
    @State private var error: String?

    var body: some View {
        let st = spot.status(at: Clock.now)
        VStack(alignment: .leading, spacing: 6) {
            Button {
                Task {
                    if running { await HuntLive.endAll() } else {
                        do { try await HuntLive.start(spot); error = nil } catch { self.error = error.localizedDescription }
                    }
                    running = HuntLive.isRunning
                }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: running ? "stop.fill" : "play.fill")
                    Text(running ? "End hunt countdown" : "Start hunt countdown").lineLimit(1).layoutPriority(1)
                    Spacer(minLength: 6)
                    Text(running ? runningNote(st) : "Island + lock screen").font(.mono(11)).opacity(0.75)
                        .lineLimit(2).multilineTextAlignment(.trailing).minimumScaleFactor(0.8)
                }
                .font(.mono(14, .bold))
                .foregroundStyle(running ? Theme.bone : Theme.ink)
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(running ? Theme.panel : Theme.mallard, in: RoundedRectangle(cornerRadius: 8))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(running ? Theme.mallardDim : .clear))
            }
            .buttonStyle(.plain)
            .disabled(st == nil && !running)
            .opacity(st == nil && !running ? 0.4 : 1)
            .sensoryFeedback(.success, trigger: running)
            if let error { Text(error).font(.mono(11)).foregroundStyle(Theme.lantern) }
            else if !running, let st, st.state != .open, st.target.timeIntervalSince(Clock.now) > 8 * 3600 {
                Text("Live Activities last 8 hours, so start it when you head out.").font(.mono(11)).foregroundStyle(Theme.comment)
            }
        }
        .onAppear { running = HuntLive.isRunning }
    }

    /// While a hunt runs, say what it's counting to rather than where it shows.
    private func runningNote(_ st: HoursStatus?) -> String {
        guard let st else { return "" }
        let day = st.dayWord(from: Clock.now)
        return st.state == .open ? "until close at \(Fmt.time(st.target, st.hours))" : "legal light at \(Fmt.time(st.target, st.hours))\(day.isEmpty || day == "tomorrow" ? "" : " \(day)")"
    }
}

// MARK: - which state, which game: dropdowns in the app's own look
// (Jason, 2026-12-01: the stock iOS menus shifted the checked row's text over
// and didn't look like the app)

enum DropKind: Hashable { case state, rule }

/// Where each dropdown's trigger is, so the panel can open from it.
struct DropAnchorKey: PreferenceKey {
    static var defaultValue: [DropKind: Anchor<CGRect>] = [:]
    static func reduce(value: inout [DropKind: Anchor<CGRect>], nextValue: () -> [DropKind: Anchor<CGRect>]) {
        value.merge(nextValue()) { $1 }
    }
}

struct DropItem: Identifiable { let id: String; let title: String; let detail: String?; var star = false }

/// "Wisconsin shooting hours ⌄": the state the app is in, and the way to another.
struct StateMenu: View {
    let current: String?
    let open: Bool
    let tap: () -> Void
    var body: some View {
        Button(action: tap) {
            HStack(spacing: 6) {
                Text(current.map { "\(Rulebook.name($0)) shooting hours" } ?? "Shooting hours")
                    .lineLimit(1).minimumScaleFactor(0.85)
                Image(systemName: "chevron.down").font(.system(size: 11, weight: .bold))
                    .rotationEffect(.degrees(open ? 180 : 0))
            }
            .font(.mono(14, .medium)).foregroundStyle(Theme.lantern)
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .anchorPreference(key: DropAnchorKey.self, value: .bounds) { [.state: $0] }
        .accessibilityLabel("State: \(current.map(Rulebook.name) ?? "none")")
        .accessibilityHint("Choose another state")
        .accessibilityIdentifier("stateMenu")
    }
}

/// "HUNTING  Waterfowl ⌄" and what the rule covers: one row instead of up to
/// seven chips (Jason, 2026-12-01: "the buttons are getting a little cluttery").
struct RulePicker: View {
    let state: StateRules
    let selection: HuntRule
    let open: Bool
    /// The calendar day at the spot, and whether the rule's season is open there (`inSeason`
    /// nil: no season claimed), from the state or from the land the spot is on.
    let today: YMD
    let season: Locator.SeasonClaim?
    /// What this rule asks the hunter (public or private land), and the answer in force.
    var question: (id: String, choice: StateRules.Choice, answer: StateRules.Answer)? = nil
    var answer: (String, String) -> Void = { _, _ in }
    let tap: () -> Void
    @State private var fine = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button(action: tap) {
                HStack(spacing: 10) {
                    Text("HUNTING").font(.pixel(10)).kerning(1).foregroundStyle(Theme.ink.opacity(0.6))
                    Text(selection.short).font(.mono(16, .bold)).foregroundStyle(Theme.ink).lineLimit(1).minimumScaleFactor(0.75)
                    Spacer(minLength: 6)
                    Image(systemName: "chevron.down").font(.system(size: 13, weight: .bold)).foregroundStyle(Theme.ink)
                        .rotationEffect(.degrees(open ? 180 : 0))
                }
                .padding(.horizontal, 14).frame(minHeight: 46)
                .background(Theme.lantern, in: RoundedRectangle(cornerRadius: 8))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .anchorPreference(key: DropAnchorKey.self, value: .bounds) { [.rule: $0] }
            .accessibilityLabel("Hunting: \(selection.short)")
            .accessibilityHint("Choose what you're hunting")
            .accessibilityIdentifier("ruleMenu")
            if let q = question { AnswerRow(id: q.id, choice: q.choice, answer: q.answer, pick: answer) }
            Group {
                if let n = selection.note {
                    if let l = Describe.lead(n, max: 180) {
                        Text(Describe.rich(l))
                        MoreLink(title: "Dates and details") { fine = true }
                    } else {
                        Text(Describe.rich(n))
                    }
                }
                if let land = season?.site {
                    // land that sets its own dates decides it here, named as its own line is
                    Text(Describe.rich("<b>\(land.name):</b> " + (season?.inSeason == nil
                        ? land.text + (land.text.hasSuffix(".") || land.text.hasSuffix(".</b>") ? "" : ".")
                        : "in season here today.")))
                } else if season?.inSeason == false {
                    Text("Today is outside that season.").foregroundStyle(Theme.lantern)
                }
                if state.regs.standing(today) != .current {
                    Text("Season dates and day rules here are from the \(state.regs.label) regulations.").foregroundStyle(Theme.lantern)
                }
            }
            .font(.mono(12)).foregroundStyle(Theme.comment)
        }
        .sensoryFeedback(.selection, trigger: selection.id)
        .animation(.snappy, value: selection.id)
        #if DEBUG
        .onAppear { if CommandLine.arguments.contains("-rulefine") { fine = true } }
        #endif
        .sheet(isPresented: $fine) {
            FinePrint(title: "\(Rulebook.name(state.code)) · \(selection.short)", parts: [.init(head: "", lines: Describe.paragraphs(selection.note ?? ""))])
        }
    }
}

/// The one thing the app can't know and a rule turns on: which land you're on.
/// Two buttons in the app's own look. Until one is tapped the first, always
/// the stricter, is the one counted, and the row says so.
struct AnswerRow: View {
    let id: String
    let choice: StateRules.Choice
    let answer: StateRules.Answer
    let pick: (String, String) -> Void

    /// three or more answers, or a long one, go one under the other
    private var stacked: Bool { choice.options.count > 2 || choice.options.contains { $0.label.count > 24 } }

    @ViewBuilder private var chips: some View {
            ForEach(choice.options) { o in
                let on = answer.value == o.id, sure = on && !answer.assumed
                Button { pick(id, o.id) } label: {
                    Text(o.label).font(.mono(13, on ? .bold : .regular))
                        .lineLimit(stacked ? 3 : 2).multilineTextAlignment(.center).minimumScaleFactor(0.8)
                        .fixedSize(horizontal: false, vertical: true)
                        .foregroundStyle(sure ? Theme.ink : on ? Theme.lantern : Theme.reed)
                        .padding(.horizontal, 8).frame(maxWidth: .infinity, minHeight: 44)
                        .background(sure ? Theme.mallard : Theme.panel, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8)
                            .stroke(sure ? .clear : on ? Theme.lantern : Theme.line, style: StrokeStyle(lineWidth: 1, dash: on && !sure ? [4, 3] : [])))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(o.label)
                .accessibilityValue(sure ? "selected" : on ? "assumed" : "")
                .accessibilityIdentifier("answer.\(o.id)")
            }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            // side by side when they fit; stacked when the answers are long (Connecticut's goose units
            // pushed the whole page wider than the screen: simulator pass 2026-12-09)
            if stacked { VStack(spacing: 6) { chips } } else { HStack(spacing: 6) { chips } }
            if answer.assumed, let first = choice.options.first {
                Text("Not set: counting \(Describe.midSentence(first.label)), the stricter. Tap the one you're on.")
                    .font(.mono(11)).foregroundStyle(Theme.lantern)
            }
        }
        .sensoryFeedback(.selection, trigger: answer)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(choice.label)
    }
}

/// The dropdown: a marsh panel under its trigger (or over it, near the bottom
/// of the screen), every row aligned the same; the current one marked with an
/// amber bar and amber text, not a checkmark that shoves it over. Tap outside
/// to close.
struct DropOverlay: View {
    let anchor: CGRect
    let size: CGSize
    let width: CGFloat
    let items: [DropItem]
    let selected: String?
    /// A small label over the rows ("JUMP TO").
    var heading: String? = nil
    /// Title left, detail right, one line a row: the state list, which keeps growing.
    var oneLine = false
    let done: (String?) -> Void

    var body: some View {
        let below = anchor.maxY < size.height * 0.58
        // the room the panel has; a list longer than that scrolls inside it
        let room = room(below)
        let x = min(max(12, anchor.minX), size.width - width - 12)
        ZStack(alignment: .topLeading) {
            Color.black.opacity(0.35).ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { done(nil) }
                .accessibilityLabel("Close")
                .accessibilityAddTraits(.isButton)
            Group {
                if below {
                    panel(room, edge: .top).offset(x: x, y: anchor.maxY + 6)
                } else {
                    // opening upward: the panel's foot rests on the trigger, not the top of the room
                    // (it floated to the top of the screen, a hunt button away; Jason, 2026-12-05)
                    VStack(spacing: 0) { Spacer(minLength: 0); panel(room, edge: .bottom) }
                        .frame(height: max(0, anchor.minY - 6))
                        .offset(x: x)
                }
            }
            .transition(.opacity.combined(with: .scale(scale: 0.96, anchor: below ? .top : .bottom)))
        }
    }

    /// The room the panel has under (or over) its trigger.
    private func room(_ below: Bool) -> CGFloat {
        let r = max(120, below ? size.height - anchor.maxY - 6 - 28 : anchor.minY - 6 - 8)
        #if DEBUG
        // screenshot aid: -droproom 300 shows what a list too long for the screen does
        if let i = CommandLine.arguments.firstIndex(of: "-droproom"), i + 1 < CommandLine.arguments.count, let v = Double(CommandLine.arguments[i + 1]) { return min(r, v) }
        #endif
        return r
    }

    /// Rows at their own height when they fit the room, a scrolling list
    /// opened at the current row when they don't.
    private func panel(_ room: CGFloat, edge: Alignment) -> some View {
        ViewThatFits(in: .vertical) {
            rows
            ScrollViewReader { proxy in
                ScrollView { rows }
                    .scrollIndicators(.visible)
                    .onAppear { if let selected { proxy.scrollTo(selected, anchor: .center) } }
            }
        }
        .frame(width: width)
        .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).stroke(Theme.line))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .shadow(color: .black.opacity(0.5), radius: 18, y: 8)
        .frame(maxHeight: room, alignment: edge)
    }

    private var rows: some View {
        VStack(spacing: 0) {
            if let heading {
                Text(heading).font(.pixel(9)).kerning(1.5).foregroundStyle(Theme.comment)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 17).padding(.top, 10).padding(.bottom, 6)
                Rectangle().fill(Theme.line).frame(height: 1)
            }
            ForEach(Array(items.enumerated()), id: \.element.id) { i, it in
                let on = it.id == selected
                Button { done(it.id) } label: {
                    HStack(spacing: 0) {
                        Rectangle().fill(on ? Theme.lantern : .clear).frame(width: 3)
                        if oneLine {
                            Text(it.title).font(.mono(15, on ? .bold : .medium))
                                .foregroundStyle(on ? Theme.lantern : Theme.bone).lineLimit(1)
                                .padding(.leading, 14)
                            if it.star {
                                Image(systemName: "star.fill").font(.system(size: 9)).foregroundStyle(Theme.lantern.opacity(0.8))
                                    .padding(.leading, 7).accessibilityHidden(true)
                            }
                            Spacer(minLength: 8)
                            if let d = it.detail {
                                Text(d).font(.mono(11)).foregroundStyle(Theme.comment).lineLimit(1)
                                    .padding(.trailing, 14)
                            }
                        } else {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(it.title).font(.mono(15, on ? .bold : .medium))
                                    .foregroundStyle(on ? Theme.lantern : Theme.bone)
                                    .lineLimit(1).minimumScaleFactor(0.8)
                                // one line each, so every row is the same height and a long list stays short
                                if let d = it.detail {
                                    Text(d).font(.mono(11)).foregroundStyle(Theme.comment)
                                        .lineLimit(1).minimumScaleFactor(0.85)
                                }
                            }
                            .padding(.horizontal, 14).padding(.vertical, 8)
                            Spacer(minLength: 0)
                        }
                    }
                    .frame(maxWidth: .infinity, minHeight: oneLine ? 44 : nil, alignment: .leading)
                    .background(on ? Theme.lantern.opacity(0.08) : .clear)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(it.title)
                .accessibilityHint(oneLine ? (it.detail.map { "Jumps to \($0)" } ?? "") : "")
                .accessibilityValue(on ? "selected" : "")
                .accessibilityAddTraits(on ? .isSelected : [])
                .accessibilityIdentifier("drop-\(it.id)")
                .id(it.id)
                // a heavier rule under the last favorite
                if i < items.count - 1 {
                    let lastStar = it.star && !items[i + 1].star
                    Rectangle().fill(lastStar ? Theme.mallardDim : Theme.line).frame(height: lastStar ? 2 : 1)
                }
            }
        }
        .fixedSize(horizontal: false, vertical: true)   // rows at their own height, not the screen's
    }
}

/// Left-to-right, wrapping to the next line when a row fills.
struct Flow: Layout {
    var spacing: CGFloat = 6
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        rows(proposal.width ?? .infinity, subviews).size
    }
    func placeSubviews(in b: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (i, p) in rows(b.width, subviews).points.enumerated() {
            subviews[i].place(at: CGPoint(x: b.minX + p.x, y: b.minY + p.y), proposal: .unspecified)
        }
    }
    private func rows(_ width: CGFloat, _ subviews: Subviews) -> (points: [CGPoint], size: CGSize) {
        var pts: [CGPoint] = [], x: CGFloat = 0, y: CGFloat = 0, rowH: CGFloat = 0, maxX: CGFloat = 0
        for v in subviews {
            let s = v.sizeThatFits(.unspecified)
            if x > 0 && x + s.width > width { x = 0; y += rowH + spacing; rowH = 0 }
            pts.append(CGPoint(x: x, y: y))
            x += s.width + spacing; rowH = max(rowH, s.height); maxX = max(maxX, x - spacing)
        }
        return (pts, CGSize(width: maxX, height: y + rowH))
    }
}

// MARK: - the countdown

struct CountdownCard: View {
    let spot: Spot
    let isDefault: Bool
    let setSpot: () -> Void
    @AppStorage(HeroStyle.key) private var heroRaw = HeroStyle.countdown.rawValue
    @State private var fine = false

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { ctx in
            let now = Clock.adjust(ctx.date)
            let st = spot.status(at: now)
            VStack(spacing: 0) {
                context(now)
                    .padding(.bottom, 10)
                    .frame(maxWidth: .infinity)
                    .overlay(alignment: .bottom) { Rectangle().fill(Theme.line).frame(height: 1) }
                if let st { counting(st, now) }
                else if let s = spot.standstill(on: spot.today(now)) { still(s) }
                else { offMap }
            }
            .padding(16)
            .frame(maxWidth: .infinity)
            .background(Theme.panel, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(Theme.line))
        }
    }

    /// Which game and which spot these times are for, on top of the board, so
    /// nobody has to scroll down to trust the big number.
    @ViewBuilder private func context(_ now: Date) -> some View {
        let w = spot.whereabouts
        VStack(spacing: 4) {
            Text(([Rulebook.name(w.state)] + (spot.rule.map { [$0.short] } ?? [])).joined(separator: " · ").uppercased())
                .font(.pixel(11)).kerning(1.5).foregroundStyle(Theme.bone).multilineTextAlignment(.center)
            if isDefault {
                Button(action: setSpot) {
                    Text("\(spot.name ?? "Stevens Point"), the default. Set your spot").font(.mono(12)).foregroundStyle(Theme.lantern)
                }.buttonStyle(.plain)
            } else {
                let place = [spot.name ?? "Your spot", w.county.map { Rulebook.countyLabel($0, in: w.state) }].compactMap { $0 }.joined(separator: " · ")
                if spot.gps, let at = spot.fixedAt {
                    let age = now.timeIntervalSince(at)
                    (Text(place) + Text(" · GPS \(Self.ago(age))").foregroundStyle(age > 6 * 3600 ? Theme.lantern : Theme.reed))
                        .font(.mono(12)).foregroundStyle(Theme.reed)
                } else {
                    Text(place).font(.mono(12)).foregroundStyle(Theme.reed)
                }
                if w.snapped { Text("On the water: hours from the nearest county").font(.mono(11)).foregroundStyle(Theme.comment) }
            }
        }
    }

    static func ago(_ t: TimeInterval) -> String {
        let m = Int(t / 60)
        return m < 1 ? "just now" : m < 60 ? "\(m) min ago" : m < 1440 ? "\(m / 60) hr ago" : "\(m / 1440) d ago"
    }

    @ViewBuilder private func counting(_ st: HoursStatus, _ now: Date) -> some View {
        let h = st.hours
        Hero(st: st, now: now, style: HeroStyle.stored(heroRaw))

        let notes = Describe.notes(spot: spot, h: h, shut: st.shut, areas: false)
        let area = Describe.areaNote(spot: spot, h: h)
        let leads = notes.map { Describe.lead($0) }
        if !notes.isEmpty || area != nil {
            Callout {
                ForEach(notes.indices, id: \.self) { i in Text(Describe.rich(leads[i] ?? notes[i])).font(.mono(12)).foregroundStyle(Theme.bone) }
                if area != nil {
                    Text(Describe.rich("<b>Public areas:</b> some areas and refuges have their own days, hours or closures for this."))
                        .font(.mono(12)).foregroundStyle(Theme.bone)
                }
                if area != nil || leads.contains(where: { $0 != nil }) {
                    MoreLink(title: area != nil ? "Read the area rules" : "More") { fine = true }
                }
            }
            .padding(.top, 12)
            #if DEBUG
            .onAppear { if CommandLine.arguments.contains("-fine") { fine = true } }
            #endif
            .sheet(isPresented: $fine) {
                FinePrint(title: "\(Rulebook.name(h.state)) · \(h.rule.short)",
                          parts: [.init(head: "Today here", lines: notes)] + (area.map { [.init(head: "Public areas", lines: Describe.paragraphs($0))] } ?? []))
            }
        }

        let how = Describe.how(h)
        VStack(spacing: 2) {
            Text(how.method).font(.mono(11)).foregroundStyle(Theme.reed)
            if !how.source.isEmpty {
                Text(how.source).font(.mono(10))
                    .foregroundStyle(h.source == .computed || h.source == .reference ? Theme.lantern : Theme.comment)
            }
        }
        .multilineTextAlignment(.center)
        .padding(.top, 10)
    }

    /// A day with nothing to count: no hours for this game, a shut day of such a rule, or
    /// a day the sun gives nothing to measure from.
    private func still(_ s: Standstill) -> some View {
        let w = Describe.standstill(s)
        let tribal = Describe.tribalLine(lat: spot.lat, lon: spot.lon, state: spot.whereabouts.state)
        return VStack(spacing: 6) {
            Text(w.head).font(.pixel(13)).kerning(2).foregroundStyle(w.shut ? Theme.rust : Theme.mallard).padding(.top, 14)
            Text(w.big).font(.mono(56, .bold)).kerning(-2).foregroundStyle(Theme.bone).minimumScaleFactor(0.5).lineLimit(1)
            Group {
                if s.kind == .anyTime {
                    Text("day or night, with the exceptions under the buttons below")
                    // a day with words of its own (a check-station day) says them
                    if let why = s.why { Text(Describe.rich(why)) }
                } else if s.kind == .closed, let why = s.why {
                    Text(Describe.rich(why))
                } else {
                    Text(w.sub)
                }
                if let tribal { Text(Describe.rich(tribal)).padding(.top, 4) }
            }
            .font(.mono(13)).foregroundStyle(Theme.reed).multilineTextAlignment(.center)
        }
        .padding(.bottom, 6)
    }

    private var offMap: some View {
        VStack(spacing: 8) {
            Text("OUTSIDE THE MAP").font(.pixel(13)).kerning(2).foregroundStyle(Theme.lantern).padding(.top, 14)
            Text("—").font(.mono(56, .bold)).foregroundStyle(Theme.reed)
            Text(StateList.coverage)
                .font(.mono(13)).foregroundStyle(Theme.reed).multilineTextAlignment(.center)
            CalloutButton(title: "Set your spot", action: setSpot).padding(.top, 4)
        }
        .padding(.bottom, 6)
    }
}

// MARK: - today, as a bar: night, twilight, legal, sun up, now

struct DayBar: View {
    let spot: Spot

    var body: some View {
        TimelineView(.periodic(from: .now, by: 30)) { ctx in
            let today = spot.today(Clock.adjust(ctx.date))
            if let h = spot.hours(on: today) {
                bar(h, today, Clock.adjust(ctx.date))
            }
        }
    }

    private func bar(_ h: LegalHours, _ today: YMD, _ now: Date) -> some View {
        let sun = h.localSun
        let t0 = h.open.addingTimeInterval(-75 * 60), t1 = h.close.addingTimeInterval(75 * 60)
        return VStack(alignment: .leading, spacing: 8) {
            SectionHead(text: "Today, \(Fmt.day(today))")
            GeometryReader { g in
                let W = g.size.width
                let x = { (d: Date?) -> CGFloat in
                    guard let d else { return 0 }
                    return max(0, min(W, CGFloat(d.timeIntervalSince(t0) / t1.timeIntervalSince(t0)) * W))
                }
                ZStack(alignment: .topLeading) {
                    Rectangle().fill(Theme.darkFill).frame(height: 22).offset(y: 18)
                    Rectangle().fill(Theme.twilight)
                        .frame(width: x(sun.civilDusk) - x(sun.civilDawn), height: 22).offset(x: x(sun.civilDawn), y: 18)
                    Rectangle().fill(Theme.dayFill)
                        .frame(width: x(sun.sunset) - x(sun.sunrise), height: 22).offset(x: x(sun.sunrise), y: 18)
                    if h.closed {
                        // a shut day: the sun still comes up, but there is no legal stretch to draw
                        Text("closed today").font(.mono(11, .bold)).foregroundStyle(Theme.lantern)
                            .fixedSize().position(x: W / 2, y: 7)
                    } else {
                        Rectangle().fill(Theme.mallard)
                            .frame(width: x(h.close) - x(h.open), height: 6).offset(x: x(h.open), y: 26)
                        Text(Fmt.time(h.open, h, bare: true)).font(.mono(11, .bold)).foregroundStyle(Theme.bone)
                            .fixedSize().position(x: x(h.open), y: 7)
                        Text(Fmt.time(h.close, h, bare: true)).font(.mono(11, .bold)).foregroundStyle(Theme.bone)
                            .fixedSize().position(x: x(h.close), y: 7)
                    }
                    if now > t0 && now < t1 {
                        Rectangle().fill(Theme.lantern).frame(width: 2, height: 30).offset(x: x(now) - 1, y: 14)
                    }
                    ForEach(ticks(t0, t1, h.tz), id: \.self) { t in
                        Text(hourLabel(t, h.tz)).font(.mono(9)).foregroundStyle(Theme.comment)
                            .fixedSize().position(x: x(t), y: 52)
                    }
                }
            }
            .frame(height: 60)
            HStack(spacing: 12) {
                key(Theme.mallard, "legal"); key(Theme.dayFill, "sun up"); key(Theme.twilight, "civil twilight"); key(Theme.lantern, "now")
            }
            .font(.mono(10)).foregroundStyle(Theme.reed)
        }
        .panel()
    }

    private func cal(_ tz: TimeZone) -> Calendar { var c = Calendar(identifier: .gregorian); c.timeZone = tz; return c }
    private func ticks(_ a: Date, _ b: Date, _ tz: TimeZone) -> [Date] {
        let cal = cal(tz)
        var t = cal.nextDate(after: a, matching: DateComponents(minute: 0), matchingPolicy: .nextTime)!
        var out: [Date] = []
        while t < b { if cal.component(.hour, from: t) % 2 == 1 { out.append(t) }; t = t.addingTimeInterval(3600) }
        return out
    }
    private func hourLabel(_ d: Date, _ tz: TimeZone) -> String {
        let h = cal(tz).component(.hour, from: d)
        return "\(h % 12 == 0 ? 12 : h % 12)\(h < 12 ? "a" : "p")"
    }
    private func key(_ c: Color, _ s: String) -> some View {
        HStack(spacing: 4) { RoundedRectangle(cornerRadius: 2).fill(c).frame(width: 9, height: 9); Text(s) }
    }
}

// MARK: - the week, any week

struct WeekCard: View {
    let spot: Spot
    /// First day shown; nil = today (follows the date as it rolls over).
    @State private var start: YMD? = nil
    /// The month grid is open (tap the date).
    @State private var picking = false
    /// The month the open grid shows; nil = the month of the week on show.
    @State private var month: YMD? = nil

    private var today: YMD { spot.today(Clock.now) }
    private var first: YMD { start ?? today }

    var body: some View {
        let days = (0..<7).map { first.adding(days: $0) }
        let rows = days.map { d in spot.hours(on: d).map(Row.hours) ?? spot.standstill(on: d).map(Row.still) }
        // a week of nothing but "any time" (game with no hours) has no table to show
        if !rows.contains(where: { $0 == nil }), rows.contains(where: { if case .still(let s)? = $0 { return s.kind != .anyTime }; return true }) {
            card(days, rows.compactMap { $0 })
        }
    }

    /// A day in the table: its hours, or what stands in for them (shut, no sunrise, no hours set).
    enum Row: Equatable {
        case hours(LegalHours), still(Standstill)
        var hours: LegalHours? { if case .hours(let h) = self { return h }; return nil }
    }
    static func stillWords(_ s: Standstill) -> (String, Color) {
        switch s.kind {
        case .closed: return ("closed", Theme.rust)
        case .noSunrise: return ("no sunrise", Theme.rust)
        case .sunUp: return ("sun up all day", Theme.reed)
        case .anyTime: return ("no set hours", Theme.reed)
        }
    }

    private func card(_ days: [YMD], _ rows: [Row]) -> some View {
        let hours = rows.compactMap(\.hours)
        let stillWhy = rows.lazy.compactMap { r -> String? in if case .still(let s) = r, s.kind == .closed { return s.why }; return nil }.first
        let estimated = hours.filter { $0.source == .computed || $0.source == .reference || ($0.method == .mitable && $0.source == .local) }
        let anyFixed = hours.contains { !$0.closed && ($0.fixedOpen || $0.fixedClose) }
        let shut = hours.first { $0.closed }
        // days outside the regulation year the rules came from, marked †
        let undated = hours.first { $0.reg != .current }
        return VStack(alignment: .leading, spacing: 0) {
            HStack {
                SectionHead(text: first == today ? "This week" : "Week of \(Fmt.day(first))")
                Spacer()
                if first != today {
                    Button { withAnimation(.snappy) { start = nil } } label: {
                        Text("Today").font(.mono(12, .bold)).foregroundStyle(Theme.mallard)
                    }.buttonStyle(.plain)
                }
            }
            .padding(.bottom, 10)
            controls.padding(.bottom, 12)
            HStack {
                Text("Day"); Spacer()
                Text("Opens").frame(width: 84, alignment: .leading)
                Text("Closes").frame(width: 84, alignment: .leading)
            }
            .font(.mono(11)).foregroundStyle(Theme.reed).padding(.horizontal, 6).padding(.bottom, 6)
            ForEach(Array(zip(days, rows).enumerated()), id: \.offset) { i, pair in
                let (d, row) = pair
                let isToday = d == today
                VStack(alignment: .trailing, spacing: 3) {
                    HStack {
                        (Text(isToday ? "Today" : Fmt.day(d)).foregroundStyle(isToday ? Theme.lantern : Theme.bone)
                         + Text(row.hours.map { $0.reg != .current } ?? false ? " †" : "").foregroundStyle(Theme.rust))
                        Spacer()
                        switch row {
                        case .still(let s):
                            let w = Self.stillWords(s)
                            Text(w.0).frame(width: 174, alignment: .leading).foregroundStyle(w.1)
                        case .hours(let h) where h.closed:
                            Text("closed").frame(width: 174, alignment: .leading).foregroundStyle(Theme.rust)
                        case .hours(let h):
                            Text(Fmt.time(h.open, h) + (estimated.contains(h) ? "*" : " ")).frame(width: 84, alignment: .leading)
                                .foregroundStyle(h.fixedOpen ? Theme.lantern : Theme.bone)
                            Text(Fmt.time(h.close, h)).frame(width: 84, alignment: .leading)
                                .foregroundStyle(h.fixedClose ? Theme.lantern : Theme.bone)
                        }
                    }
                    // a day shut through the middle (a Sunday morning in North Carolina)
                    if let h = row.hours, h.splits, let g = h.gap {
                        Text("shut \(Fmt.time(g.from, h)) to \(Fmt.time(g.to, h))")
                            .font(.mono(10)).foregroundStyle(Theme.lantern).frame(width: 174, alignment: .leading)
                    }
                }
                .font(.mono(13, isToday ? .bold : .regular)).monospacedDigit()
                .padding(.vertical, 8).padding(.horizontal, 6)
                .background(isToday ? Theme.lantern.opacity(0.07) : .clear, in: RoundedRectangle(cornerRadius: 4))
                .overlay(alignment: .bottom) { if i < 6 { Rectangle().fill(Theme.line).frame(height: 1) } }
            }
            if anyFixed {
                Text("Amber: a fixed clock time that day (an opener, a 2 p.m. close).")
                    .font(.mono(10)).foregroundStyle(Theme.comment).padding(.top, 8)
            }
            if let why = shut?.why ?? stillWhy {
                (Text("Closed: ").foregroundStyle(Theme.rust) + Text(Describe.rich(why))).font(.mono(10)).foregroundStyle(Theme.comment).padding(.top, 8)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let e = estimated.first {
                Text(Self.estimateNote(e)).font(.mono(10)).foregroundStyle(Theme.lantern).padding(.top, 8)
            }
            if let u = undated, let line = Describe.regsLine(u) {
                (Text("† ") + Text(Describe.rich(line))).font(.mono(10)).foregroundStyle(Theme.rust).padding(.top, 8)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .panel()
        .sensoryFeedback(.selection, trigger: first)
    }

    static func estimateNote(_ h: LegalHours) -> String {
        switch h.method {
        case .wi: return "* Computed the DNR's way: the app has no \(String(h.date.y)) table yet. Check the official one before you hunt."
        case .bismarck: return "* Outside NDGF's printed Bismarck table: computed from Bismarck's sun, can differ by 1-3 min."
        case .meridian: return "* Outside the regulation's printed table: computed from Philadelphia's sun, can differ by a few minutes."
        case .table:
            if h.source == .reference { return "* Outside the printed table: computed from \(h.refName ?? "the reference point")'s sun, can differ by 1-2 min." }
            return "* Outside the printed table: sunrise and sunset at your spot."
        default: return "* No printed table for these dates: sunrise and sunset at your spot, as the digest says."
        }
    }

    /// ‹ week · the date, which opens a month to pick from · week ›
    /// (the system date capsule looked stock; Jason, 2026-12-05)
    private var controls: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                stepButton("chevron.left") { start = first.adding(days: -7) }
                Button { withAnimation(.snappy(duration: 0.2)) { month = nil; picking.toggle() } } label: {
                    HStack(spacing: 10) {
                        Text("FROM").font(.pixel(10)).kerning(1.5).foregroundStyle(Theme.comment)
                        Text(Fmt.day(first) + (first.y != today.y ? ", \(String(first.y))" : ""))
                            .font(.mono(15, .bold)).foregroundStyle(Theme.lantern).lineLimit(1).minimumScaleFactor(0.75)
                        Spacer(minLength: 4)
                        Image(systemName: "chevron.down").font(.system(size: 11, weight: .bold)).foregroundStyle(Theme.lantern)
                            .rotationEffect(.degrees(picking ? 180 : 0))
                    }
                    .padding(.horizontal, 12).frame(maxWidth: .infinity, minHeight: 40)
                    .background(Theme.night, in: RoundedRectangle(cornerRadius: 8))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(picking ? Theme.mallardDim : Theme.line))
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Week from \(Fmt.day(first))")
                .accessibilityHint(picking ? "Close the calendar" : "Pick another date")
                .accessibilityIdentifier("weekDate")
                stepButton("chevron.right") { start = first.adding(days: 7) }
            }
            if picking {
                MonthGrid(shown: first, today: today,
                          month: Binding(get: { month ?? YMD(first.y, first.m, 1) }, set: { month = $0 })) { day in
                    withAnimation(.snappy(duration: 0.2)) { start = day == today ? nil : day; picking = false }
                }
                .transition(.opacity)
            }
        }
        #if DEBUG
        // stills: -weekpick opens the month grid
        .onAppear { if CommandLine.arguments.contains("-weekpick") { picking = true } }
        #endif
    }

    private func stepButton(_ icon: String, _ act: @escaping () -> Void) -> some View {
        Button { withAnimation(.snappy) { act() } } label: {
            Image(systemName: icon).font(.system(size: 14, weight: .bold))
                .frame(width: 44, height: 40)
                .foregroundStyle(Theme.bone)
                .background(Theme.night, in: RoundedRectangle(cornerRadius: 8))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Theme.line))
        }
        .buttonStyle(.plain)
    }
}

/// A month to pick a day from, in the app's own look: the week on show is
/// tinted, its first day filled, today ringed. Tap a day and the week starts there.
struct MonthGrid: View {
    let shown: YMD
    let today: YMD
    @Binding var month: YMD
    let pick: (YMD) -> Void
    private static let names = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
    private static let days = ["S", "M", "T", "W", "T", "F", "S"]
    private let cols = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)

    private func step(_ n: Int) -> YMD {
        let i = month.y * 12 + (month.m - 1) + n
        return YMD(i / 12, i % 12 + 1, 1)
    }

    var body: some View {
        let first = YMD(month.y, month.m, 1)
        let count = step(1).adding(days: -1).d
        VStack(spacing: 8) {
            HStack {
                arrow("chevron.left", "Earlier month") { month = step(-1) }
                Spacer()
                Text("\(Self.names[month.m - 1]) \(String(month.y))".uppercased())
                    .font(.pixel(10)).kerning(1.5).foregroundStyle(Theme.bone)
                Spacer()
                arrow("chevron.right", "Later month") { month = step(1) }
            }
            LazyVGrid(columns: cols, spacing: 4) {
                // every cell gets an id of its own (head, blank, day): three loops
                // over plain numbers shared ids, and the grid dropped the 1st to the 6th
                ForEach(0..<7, id: \.self) { i in
                    Text(Self.days[i]).font(.pixel(9)).foregroundStyle(Theme.reed).accessibilityHidden(true)
                }
                ForEach((0..<first.weekday).map { "blank\($0)" }, id: \.self) { _ in Color.clear.frame(height: 40) }
                ForEach((1...count).map { "day\($0)" }, id: \.self) { key in
                    let d = Int(key.dropFirst(3)) ?? 1
                    let day = YMD(month.y, month.m, d)
                    let isStart = day == shown, inWeek = day >= shown && day < shown.adding(days: 7), isToday = day == today
                    Button { pick(day) } label: {
                        Text(String(d)).font(.mono(14, isStart || isToday ? .bold : .regular)).monospacedDigit()
                            .foregroundStyle(isStart ? Theme.ink : isToday ? Theme.lantern : Theme.bone)
                            .frame(maxWidth: .infinity, minHeight: 40)
                            .background(isStart ? Theme.lantern : inWeek ? Theme.lantern.opacity(0.12) : .clear, in: RoundedRectangle(cornerRadius: 6))
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(isToday && !isStart ? Theme.lantern.opacity(0.7) : .clear))
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Fmt.day(day) + (isToday ? ", today" : ""))
                    .accessibilityAddTraits(isStart ? .isSelected : [])
                }
            }
        }
        .padding(10)
        .background(Theme.night, in: RoundedRectangle(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Theme.line))
    }

    private func arrow(_ icon: String, _ label: String, _ act: @escaping () -> Void) -> some View {
        Button { withAnimation(.snappy(duration: 0.15)) { act() } } label: {
            Image(systemName: icon).font(.system(size: 12, weight: .bold)).foregroundStyle(Theme.bone)
                .frame(width: 44, height: 36).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

// MARK: - the true sun at your spot, for interest

struct SunCard: View {
    let spot: Spot

    var body: some View {
        let today = spot.today(Clock.now)
        let h = spot.hours(on: today)
        let tz = h?.tz ?? spot.stateRules?.displayZone(county: spot.whereabouts.county, split: spot.splitClock, lat: spot.lat, lon: spot.lon) ?? Central.zone
        let s = h?.localSun ?? Sun.times(today, lat: spot.lat, lon: spot.lon)
        let moon = Moon.phase(Clock.now)
        VStack(alignment: .leading, spacing: 8) {
            SectionHead(text: "Sun and moon here")
            Grid(alignment: .leading, verticalSpacing: 6) {
                row("Civil dawn", Fmt.time(s.civilDawn, tz: tz))
                row("Sunrise", Fmt.time(s.sunrise, tz: tz))
                row("Sunset", Fmt.time(s.sunset, tz: tz))
                row("Civil dusk", Fmt.time(s.civilDusk, tz: tz))
                row("Moon", "\(moon.name), \(Int((moon.lit * 100).rounded()))% lit")
            }
            if let h { Text(Self.note(h)).font(.mono(10)).foregroundStyle(Theme.comment) }
        }
        .panel()
    }

    static func note(_ h: LegalHours) -> String {
        if h.method == .local { return "This state uses the sun at your own spot: these are the same sunrise and sunset the legal times start from." }
        guard let lo = h.localOpen else { return "" }
        let diff = Int((h.open.timeIntervalSince(lo) / 60).rounded())
        let why: String
        switch h.method {
        case .bismarck: why = "it uses Bismarck's sun and a distance correction"
        case .mitable: why = "it uses one printed table for all of Zone A and whole-zone minutes"
        case .meridian: why = "it uses Philadelphia's weekly table and whole-meridian minutes"
        case .table: why = h.stricter ? "it takes the stricter of the state's printed table and local sun" : "it uses the state's printed table"
        default: why = "it uses a reference town and whole-degree zones"
        }
        return "Measured from the sun at your exact spot. The legal time opens \(diff == 0 ? "the same minute" : "\(abs(diff)) min \(diff > 0 ? "later" : "earlier")"), because \(why)."
    }

    @ViewBuilder private func row(_ k: String, _ v: String) -> some View {
        GridRow {
            Text(k).foregroundStyle(Theme.reed)
            Text(v).foregroundStyle(Theme.bone).gridColumnAlignment(.trailing).frame(maxWidth: .infinity, alignment: .trailing)
        }
        .font(.mono(13)).monospacedDigit()
    }
}

/// Cheap moon phase (same as the web page).
enum Moon {
    static func phase(_ d: Date) -> (name: String, lit: Double) {
        let syn = 29.530588853
        let ref = Date(timeIntervalSince1970: 947_182_440) // 2000-01-06 18:14 UTC, a new moon
        var age = (d.timeIntervalSince(ref) / 86400).truncatingRemainder(dividingBy: syn)
        if age < 0 { age += syn }
        let f = age / syn
        let names = ["New moon", "Waxing crescent", "First quarter", "Waxing gibbous", "Full moon", "Waning gibbous", "Last quarter", "Waning crescent"]
        return (names[Int((f * 8).rounded()) % 8], (1 - cos(2 * .pi * f)) / 2)
    }
}

// MARK: - the fine print, and where it all comes from

struct Disclaimer: View {
    let spot: Spot
    var body: some View {
        let s = spot.stateRules
        Callout {
            (Text("Not the law. ").bold().foregroundStyle(Theme.lantern)
             + Text("\(Describe.agency(s?.code).prefix(1).uppercased() + Describe.agency(s?.code).dropFirst())'s regulations govern. This app reads their published rules and tables; check the season dates and rules before you shoot, and allow yourself the margin."))
                .font(.mono(12)).foregroundStyle(Theme.bone)
            if let s {
                VStack(alignment: .leading, spacing: 6) {
                    Text("HOW THESE TIMES ARE MADE").font(.pixel(9)).kerning(1).foregroundStyle(Theme.reed)
                    ForEach(Describe.fidelity(s), id: \.self) { line in
                        Text(Describe.rich(line)).font(.mono(11)).foregroundStyle(Theme.reed)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            if let s, !s.sources.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    Text("SOURCES").font(.pixel(9)).kerning(1).foregroundStyle(Theme.reed)
                    ForEach(s.sources.indices, id: \.self) { i in
                        let src = s.sources[i]
                        if src.count == 2, let url = URL(string: src[1]) {
                            Link(destination: url) {
                                HStack(alignment: .firstTextBaseline, spacing: 6) {
                                    Image(systemName: "arrow.up.right.square").font(.system(size: 11))
                                    Text(src[0]).multilineTextAlignment(.leading)
                                }
                                .font(.mono(11)).foregroundStyle(Theme.mallard)
                            }
                        }
                    }
                }
            }
        }
    }
}

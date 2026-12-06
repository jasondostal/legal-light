import Foundation

/// One thing a hunter can set for a state. The list is built from the
/// rulebook: a state gets a setting by declaring it there (a question its
/// rules ask, a county the time-zone line splits), never by app code that
/// names the state. So a new state's settings appear with its rules, and a
/// state with nothing to set shows nothing.
public struct StateSetting: Identifiable, Hashable, Sendable {
    public enum Kind: String, Sendable {
        /// A question some rules ask (public or private land). Unset = the first option, the stricter, assumed.
        case answer
        /// The clock to read a split county on. Unset = the state's own.
        case clock
    }
    public struct Option: Identifiable, Hashable, Sendable { public let id: String; public let label: String }
    /// "answer.land", "clock".
    public let id: String
    public let kind: Kind
    /// The question's id, for an answer.
    public let key: String
    public let title: String
    /// What it changes, in a sentence or two. May hold <b>.
    public let detail: String
    public let options: [Option]
    /// The option in force until the hunter picks one.
    public let fallback: String
}

extension StateRules {
    /// Everything that can be set for this state, in a fixed order.
    public var settings: [StateSetting] {
        var out: [StateSetting] = []
        for id in choices.keys.sorted() {
            guard let c = choices[id], let first = c.options.first else { continue }
            let asking = rules.filter { $0.choice == id }.map(\.short)
            guard !asking.isEmpty else { continue }
            let who = ListFormatter.localizedString(byJoining: asking)
            out.append(StateSetting(id: "answer.\(id)", kind: .answer, key: id, title: c.label,
                                    detail: "\(who) hours turn on this. Until you pick, the app counts <b>\(first.label)</b>, the stricter.",
                                    options: c.options.map { .init(id: $0.id, label: $0.label) }, fallback: first.id))
        }
        if !tzSplit.isEmpty {
            let counties = ListFormatter.localizedString(byJoining: splitCounties)
            out.append(StateSetting(id: "clock", kind: .clock, key: "clock", title: "\(counties) County clock",
                                    detail: (tzSplitNote.map { $0 + " " } ?? "") + "Pick the clock you keep there. It only changes how the times read: the legal moment is the same either way.",
                                    options: keptZones.map { .init(id: $0.rawValue, label: $0.name) }, fallback: tz.rawValue))
        }
        return out
    }
}

extension Spot {
    /// What the hunter set, or nil if they haven't (or it is no longer one of the options).
    public func value(of s: StateSetting, in code: String) -> String? {
        let v: String?
        switch s.kind {
        case .answer: v = choices[code]?[s.key]
        case .clock: v = splitClocks[code]?.rawValue
        }
        return v.flatMap { x in s.options.contains { $0.id == x } ? x : nil }
    }

    /// Set it, or clear it with nil. Picking a clock's own default clears it: that is not a change.
    public mutating func set(_ value: String?, for s: StateSetting, in code: String) {
        switch s.kind {
        case .answer:
            choices[code, default: [:]][s.key] = value
            if choices[code]?.isEmpty ?? false { choices[code] = nil }
        case .clock:
            splitClocks[code] = value == s.fallback ? nil : value.flatMap(ClockZone.init(rawValue:))
        }
    }

    /// Has the hunter set anything for this state?
    public func isCustomized(_ code: String) -> Bool {
        guard let st = Rulebook.states[code] else { return false }
        return st.settings.contains { value(of: $0, in: code) != nil }
    }
    public var customizedStates: Set<String> { Set(Rulebook.order.filter(isCustomized)) }

    /// Back to how the state comes.
    public mutating func resetSettings(in code: String) {
        guard let st = Rulebook.states[code] else { return }
        for s in st.settings { set(nil, for: s, in: code) }
    }
}

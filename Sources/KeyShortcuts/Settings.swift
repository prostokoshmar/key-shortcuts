import Cocoa

enum TriggerMode: String, CaseIterable {
    case hold = "hold"
    case doublePress = "doublePress"

    var displayName: String {
        switch self {
        case .hold:        return "Hold"
        case .doublePress: return "Double Press"
        }
    }
}

enum TriggerKey: String, CaseIterable {
    case command = "command"
    case option  = "option"
    case control = "control"
    case shift   = "shift"

    var displayName: String {
        switch self {
        case .command: return "⌘ Command"
        case .option:  return "⌥ Option"
        case .control: return "⌃ Control"
        case .shift:   return "⇧ Shift"
        }
    }

    var symbol: String {
        switch self {
        case .command: return "⌘"
        case .option:  return "⌥"
        case .control: return "⌃"
        case .shift:   return "⇧"
        }
    }

    var flagMask: CGEventFlags {
        switch self {
        case .command: return .maskCommand
        case .option:  return .maskAlternate
        case .control: return .maskControl
        case .shift:   return .maskShift
        }
    }

    /// All modifier masks that must NOT be active when this key is the sole trigger.
    var otherMasks: [CGEventFlags] {
        switch self {
        case .command: return [.maskShift, .maskAlternate, .maskControl]
        case .option:  return [.maskShift, .maskCommand,   .maskControl]
        case .control: return [.maskShift, .maskAlternate, .maskCommand]
        case .shift:   return [.maskCommand, .maskAlternate, .maskControl]
        }
    }
}

class AppSettings: ObservableObject {
    static let shared = AppSettings()

    @Published var triggerMode: TriggerMode {
        didSet { UserDefaults.standard.set(triggerMode.rawValue, forKey: "triggerMode") }
    }

    @Published var holdDelay: Double {
        didSet { UserDefaults.standard.set(holdDelay, forKey: "holdDelay") }
    }

    @Published var doublePressInterval: Double {
        didSet { UserDefaults.standard.set(doublePressInterval, forKey: "doublePressInterval") }
    }

    @Published var triggerKey: TriggerKey {
        didSet { UserDefaults.standard.set(triggerKey.rawValue, forKey: "triggerKey") }
    }

    private init() {
        let modeRaw = UserDefaults.standard.string(forKey: "triggerMode") ?? ""
        triggerMode = TriggerMode(rawValue: modeRaw) ?? .hold

        let delay = UserDefaults.standard.double(forKey: "holdDelay")
        holdDelay = delay > 0 ? delay : 0.5

        let interval = UserDefaults.standard.double(forKey: "doublePressInterval")
        doublePressInterval = interval > 0 ? interval : 0.3

        let keyRaw = UserDefaults.standard.string(forKey: "triggerKey") ?? ""
        triggerKey = TriggerKey(rawValue: keyRaw) ?? .command
    }
}

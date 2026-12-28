import Foundation

enum RestReminderLevel {
    case gentle
    case strong
}

/// Uses elapsed work time so delayed timer ticks never replay a queue of alerts.
struct RestReminderSchedule {
    static let defaultGentleMinutes = 30
    static let defaultStrongMinutes = 60
    static let minGentleMinutes = 1
    static let maxGentleMinutes = 179
    static let minStrongMinutes = 2
    static let maxStrongMinutes = 180

    static let gentleThreshold: TimeInterval = TimeInterval(defaultGentleMinutes * 60)
    static let strongThreshold: TimeInterval = TimeInterval(defaultStrongMinutes * 60)
    static let repeatInterval: TimeInterval = 15 * 60
    static let snoozeInterval: TimeInterval = 10 * 60

    private(set) var gentleMinutes: Int
    private(set) var strongMinutes: Int

    var gentleThreshold: TimeInterval { TimeInterval(gentleMinutes * 60) }
    var strongThreshold: TimeInterval { TimeInterval(strongMinutes * 60) }

    private(set) var gentleDelivered = false
    private(set) var lastStrongElapsed: TimeInterval?
    private(set) var snoozedUntilElapsed: TimeInterval?

    init(gentleMinutes: Int = defaultGentleMinutes, strongMinutes: Int = defaultStrongMinutes) {
        let normalized = Self.normalizedMinutes(gentle: gentleMinutes, strong: strongMinutes)
        self.gentleMinutes = normalized.gentle
        self.strongMinutes = normalized.strong
    }

    static func normalizedMinutes(gentle: Int, strong: Int) -> (gentle: Int, strong: Int) {
        let clampedGentle = min(max(gentle, minGentleMinutes), maxGentleMinutes)
        let clampedStrong = min(max(strong, clampedGentle + 1), maxStrongMinutes)
        return (clampedGentle, clampedStrong)
    }

    mutating func updateThresholds(gentleMinutes: Int, strongMinutes: Int) {
        let normalized = Self.normalizedMinutes(gentle: gentleMinutes, strong: strongMinutes)
        self.gentleMinutes = normalized.gentle
        self.strongMinutes = normalized.strong
        if let last = lastStrongElapsed, last < strongThreshold {
            lastStrongElapsed = nil
        }
        if let until = snoozedUntilElapsed, until < strongThreshold {
            snoozedUntilElapsed = nil
        }
    }

    mutating func nextReminder(elapsed: TimeInterval, enabled: Bool, isWorking: Bool) -> RestReminderLevel? {
        guard enabled, isWorking else {
            reset()
            return nil
        }
        guard elapsed.isFinite, elapsed >= 0 else { return nil }
        if elapsed < gentleThreshold {
            reset()
            return nil
        }
        if let until = snoozedUntilElapsed {
            guard elapsed >= until else { return nil }
            snoozedUntilElapsed = nil
            lastStrongElapsed = elapsed
            return .strong
        }
        if elapsed >= strongThreshold {
            if let previous = lastStrongElapsed, elapsed - previous < Self.repeatInterval { return nil }
            lastStrongElapsed = elapsed
            return .strong
        }
        guard !gentleDelivered else { return nil }
        gentleDelivered = true
        return .gentle
    }

    mutating func snooze(elapsed: TimeInterval) {
        snoozedUntilElapsed = elapsed + Self.snoozeInterval
    }

    func nextThreshold(elapsed: TimeInterval) -> TimeInterval {
        if let until = snoozedUntilElapsed { return until }
        if elapsed < gentleThreshold && !gentleDelivered { return gentleThreshold }
        if elapsed >= strongThreshold, let last = lastStrongElapsed {
            return last + Self.repeatInterval
        }
        return strongThreshold
    }

    mutating func reset() {
        gentleDelivered = false
        lastStrongElapsed = nil
        snoozedUntilElapsed = nil
    }
}

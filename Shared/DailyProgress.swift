import Foundation

/// Günlük hedef: uygulamadan ve quiz widget'ından verilen cevaplar sayılır (App Group).
enum DailyProgress {
    private static let countsKey = "dailyCounts.v1"
    private static let goalKey = "dailyGoal.v1"
    static let defaultGoal = 20
    static let goalRange = 5...100

    static var goal: Int {
        get {
            let value = AppGroup.defaults.integer(forKey: goalKey)
            return value == 0 ? defaultGoal : min(max(value, goalRange.lowerBound), goalRange.upperBound)
        }
        set { AppGroup.defaults.set(newValue, forKey: goalKey) }
    }

    static func dayKey(_ date: Date) -> String {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    private static var counts: [String: Int] {
        AppGroup.defaults.dictionary(forKey: countsKey) as? [String: Int] ?? [:]
    }

    static func count(on date: Date = Date()) -> Int { counts[dayKey(date)] ?? 0 }
    static var today: Int { count() }
    static var remainingToday: Int { max(0, goal - today) }
    static var isGoalMetToday: Bool { today >= goal }

    static func recordAnswer() {
        var all = counts
        all[dayKey(Date()), default: 0] += 1
        // Sadece son 90 günü tut.
        if all.count > 90 {
            for key in all.keys.sorted().prefix(all.count - 90) { all.removeValue(forKey: key) }
        }
        AppGroup.defaults.set(all, forKey: countsKey)
    }

    /// Hedefin art arda tutturulduğu gün sayısı. Bugün henüz tutmadıysa dünden geriye sayılır.
    static var dayStreak: Int {
        let all = counts
        let target = goal
        let calendar = Calendar.current
        var day = Date()
        if (all[dayKey(day)] ?? 0) < target {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: day) else { return 0 }
            day = yesterday
        }
        var streak = 0
        while (all[dayKey(day)] ?? 0) >= target {
            streak += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return streak
    }
}

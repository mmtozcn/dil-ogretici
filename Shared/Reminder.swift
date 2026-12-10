import Foundation
import UserNotifications

/// Akşam hatırlatıcısı. Tekrarlayan bildirim yerine önümüzdeki 7 gün için tek seferlik bildirimler
/// kurulur; böylece bugünün metni ilerlemeye göre yazılır ve hedef tutunca bugünkü silinir.
enum Reminder {
    private static let enabledKey = "reminderEnabled.v1"
    private static let minutesKey = "reminderMinutes.v1"
    private static let idPrefix = "dailyGoal-"
    private static let daysAhead = 7

    static var isEnabled: Bool {
        get { AppGroup.defaults.object(forKey: enabledKey) as? Bool ?? true }
        set { AppGroup.defaults.set(newValue, forKey: enabledKey) }
    }

    /// Gün içindeki dakika (varsayılan 20:00).
    static var minuteOfDay: Int {
        get { AppGroup.defaults.object(forKey: minutesKey) as? Int ?? 20 * 60 }
        set { AppGroup.defaults.set(newValue, forKey: minutesKey) }
    }

    static func requestPermission() async -> Bool {
        (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])) ?? false
    }

    static func reschedule() {
        let center = UNUserNotificationCenter.current()
        let ids = (0..<daysAhead).map { "\(idPrefix)\($0)" }
        center.removePendingNotificationRequests(withIdentifiers: ids)
        guard isEnabled else { return }

        let calendar = Calendar.current
        let now = Date()
        let goal = DailyProgress.goal
        for offset in 0..<daysAhead {
            guard let day = calendar.date(byAdding: .day, value: offset, to: now) else { continue }
            var components = calendar.dateComponents([.year, .month, .day], from: day)
            components.hour = minuteOfDay / 60
            components.minute = minuteOfDay % 60
            guard let fireDate = calendar.date(from: components), fireDate > now else { continue }

            let content = UNMutableNotificationContent()
            content.title = "Dil Öğretici"
            if offset == 0 {
                if DailyProgress.isGoalMetToday { continue }
                content.body = "Bugünkü hedefine \(DailyProgress.remainingToday) soru kaldı 🎯"
            } else {
                content.body = "Bugünkü \(goal) soruluk hedefini unutma 🎯"
            }
            content.sound = .default
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
            center.add(UNNotificationRequest(identifier: "\(idPrefix)\(offset)", content: content, trigger: trigger))
        }
    }
}

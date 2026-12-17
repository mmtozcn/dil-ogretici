import SwiftUI
import AppKit
import ServiceManagement

/// Menü çubuğu kelimesi, ayarlar ve kendiliğinden çıkan quiz'in zamanlaması.
@MainActor
final class MacAppState: ObservableObject {
    static let shared = MacAppState()

    enum MenuBarMode: Int, CaseIterable, Identifiable {
        case iconOnly = 0, word = 1, wordAndMeaning = 2
        var id: Int { rawValue }
        var title: String {
            switch self {
            case .iconOnly: return "Sadece simge"
            case .word: return "Kelime"
            case .wordAndMeaning: return "Kelime + Türkçesi"
            }
        }
    }

    private let defaults = UserDefaults.standard

    /// Menü çubuğunda şu an duran kelime.
    @Published private(set) var menuWord: Word

    @Published var menuBarMode: MenuBarMode {
        didSet { defaults.set(menuBarMode.rawValue, forKey: "mac.menuBarMode") }
    }
    /// Menü çubuğundaki kelimenin kaç dakikada bir değişeceği.
    @Published var rotateMinutes: Int {
        didSet { defaults.set(rotateMinutes, forKey: "mac.rotateMinutes"); scheduleRotation() }
    }
    /// Kendiliğinden çıkan quiz aralığı (dakika). 0 = kapalı.
    @Published var popupMinutes: Int {
        didSet { defaults.set(popupMinutes, forKey: "mac.popupMinutes"); resetPopupSchedule() }
    }
    /// Rahatsız etme: açıkken quiz kendiliğinden çıkmaz.
    @Published var doNotDisturb: Bool {
        didSet { defaults.set(doNotDisturb, forKey: "mac.doNotDisturb"); resetPopupSchedule() }
    }
    /// Soru türü (Karışık / Kelime / Kalıp / Cümle): quiz, açılır pencere ve menü çubuğu kelimesi.
    @Published var quizMode: QuizMode {
        didSet {
            guard quizMode != oldValue else { return }
            QuizMode.current = quizMode
            nextMenuWord()
        }
    }
    /// Seviye (Karışık ya da Elementary A2 … Advanced C1): quiz, açılır pencere ve menü çubuğu kelimesi.
    @Published var quizLevel: QuizLevel {
        didSet {
            guard quizLevel != oldValue else { return }
            QuizLevel.current = quizLevel
            nextMenuWord()
        }
    }
    @Published private(set) var launchAtLogin = SMAppService.mainApp.status == .enabled
    @Published private(set) var launchAtLoginError: String?
    @Published private(set) var nextPopupAt: Date?

    /// Bugünkü sayaçlar (panel başlığı için).
    @Published private(set) var todayCount = DailyProgress.today
    @Published private(set) var dailyGoal = DailyProgress.goal
    @Published private(set) var dayStreak = DailyProgress.dayStreak

    private var rotationTimer: Timer?
    private var popupTimer: Timer?
    private var screensAsleep = false

    static let rotateOptions = [1, 2, 5, 10, 15, 30]
    static let popupOptions = [0, 15, 30, 60]

    private init() {
        menuWord = WordPicker.next()
        let d = UserDefaults.standard
        menuBarMode = MenuBarMode(rawValue: d.object(forKey: "mac.menuBarMode") as? Int ?? 2) ?? .wordAndMeaning
        rotateMinutes = d.object(forKey: "mac.rotateMinutes") as? Int ?? 5
        popupMinutes = d.object(forKey: "mac.popupMinutes") as? Int ?? 30
        doNotDisturb = d.bool(forKey: "mac.doNotDisturb")
        quizMode = QuizMode.current
        quizLevel = QuizLevel.current

        scheduleRotation()
        resetPopupSchedule()
        observeSystem()
        macLog.notice("launched, word=\(self.menuWord.english, privacy: .public) popupEvery=\(self.popupMinutes, privacy: .public)")

        Snapshot.runIfRequested()
        if CommandLine.arguments.contains("--popup-now") {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) { PopupController.shared.show() }
        }
    }

    // MARK: Menü çubuğu kelimesi

    var menuBarText: String? {
        switch menuBarMode {
        case .iconOnly: return nil
        case .word: return Self.truncate(menuWord.english, 22)
        case .wordAndMeaning:
            let meaning = menuWord.turkish.split(separator: ",").first.map(String.init) ?? menuWord.turkish
            return Self.truncate("\(menuWord.english) · \(meaning.trimmingCharacters(in: .whitespaces))", 34)
        }
    }

    private static func truncate(_ s: String, _ n: Int) -> String {
        s.count <= n ? s : String(s.prefix(n - 1)) + "…"
    }

    func nextMenuWord() {
        menuWord = WordPicker.next()
        scheduleRotation()
    }

    private func scheduleRotation() {
        rotationTimer?.invalidate()
        let interval = TimeInterval(max(1, rotateMinutes) * 60)
        rotationTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            Task { @MainActor in MacAppState.shared.menuWord = WordPicker.next() }
        }
        rotationTimer?.tolerance = 5
    }

    // MARK: Sayaçlar

    func refreshDaily() {
        todayCount = DailyProgress.today
        dailyGoal = DailyProgress.goal
        dayStreak = DailyProgress.dayStreak
    }

    func setDailyGoal(_ goal: Int) {
        DailyProgress.goal = goal
        refreshDaily()
    }

    // MARK: Kendiliğinden çıkan quiz

    func resetPopupSchedule() {
        nextPopupAt = (popupMinutes > 0 && !doNotDisturb)
            ? Date().addingTimeInterval(TimeInterval(popupMinutes * 60)) : nil
        popupTimer?.invalidate()
        popupTimer = Timer.scheduledTimer(withTimeInterval: 20, repeats: true) { _ in
            Task { @MainActor in MacAppState.shared.popupTick() }
        }
        popupTimer?.tolerance = 5
    }

    private func popupTick() {
        guard let due = nextPopupAt, Date() >= due else { return }
        if let reason = SystemActivity.reasonToSkip(screensAsleep: screensAsleep) {
            // Şu an uygun değil; 2 dakika sonra tekrar dene.
            macLog.notice("popup skipped: \(reason, privacy: .public)")
            nextPopupAt = Date().addingTimeInterval(120)
            return
        }
        PopupController.shared.show()
        nextPopupAt = Date().addingTimeInterval(TimeInterval(popupMinutes * 60))
    }

    private func observeSystem() {
        let center = NSWorkspace.shared.notificationCenter
        center.addObserver(forName: NSWorkspace.screensDidSleepNotification, object: nil, queue: .main) { _ in
            Task { @MainActor in MacAppState.shared.screensAsleep = true }
        }
        center.addObserver(forName: NSWorkspace.screensDidWakeNotification, object: nil, queue: .main) { _ in
            Task { @MainActor in
                let s = MacAppState.shared
                s.screensAsleep = false
                s.menuWord = WordPicker.next()
                s.refreshDaily()
                // Uyanınca hemen soru patlatma; biraz nefes payı.
                if let due = s.nextPopupAt, due < Date().addingTimeInterval(120) {
                    s.nextPopupAt = Date().addingTimeInterval(120)
                }
            }
        }
    }

    // MARK: Girişte başlat

    func setLaunchAtLogin(_ on: Bool) {
        do {
            if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
            launchAtLoginError = nil
        } catch {
            launchAtLoginError = "Açılamadı: \(error.localizedDescription)"
        }
        launchAtLogin = SMAppService.mainApp.status == .enabled
        if SMAppService.mainApp.status == .requiresApproval {
            launchAtLoginError = "Sistem Ayarları › Genel › Giriş Öğeleri'nden onay ver."
        }
    }
}

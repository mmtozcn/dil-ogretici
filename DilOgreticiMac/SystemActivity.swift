import AppKit
import CoreGraphics

/// Kendiliğinden çıkan quiz'in "şimdi uygun mu?" kontrolleri (en iyi çabayla).
enum SystemActivity {
    /// Bu kadar saniyedir klavye/fare kullanılmıyorsa kullanıcı başında değil sayılır.
    static let idleLimit: TimeInterval = 180

    static func reasonToSkip(screensAsleep: Bool) -> String? {
        if screensAsleep { return "ekran uykuda" }
        if isScreenLocked { return "ekran kilitli" }
        if idleSeconds > idleLimit { return "kullanıcı başında değil" }
        if isFrontAppFullScreen { return "tam ekran uygulama" }
        return nil
    }

    static var idleSeconds: TimeInterval {
        guard let any = CGEventType(rawValue: ~0) else { return 0 }
        return CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: any)
    }

    static var isScreenLocked: Bool {
        guard let dict = CGSessionCopyCurrentDictionary() as? [String: Any] else { return false }
        return (dict["CGSSessionScreenIsLocked"] as? Bool) == true
            || (dict["CGSSessionScreenIsLocked"] as? Int) == 1
    }

    /// Öndeki uygulamanın ekranı tamamen kaplayan bir penceresi varsa (oyun, video, sunum) rahatsız etme.
    static var isFrontAppFullScreen: Bool {
        guard let front = NSWorkspace.shared.frontmostApplication else { return false }
        let pid = front.processIdentifier
        guard let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements],
                                                    kCGNullWindowID) as? [[String: Any]] else { return false }
        let screens = NSScreen.screens.map { $0.frame.size }
        for info in list {
            guard (info[kCGWindowOwnerPID as String] as? pid_t) == pid,
                  (info[kCGWindowLayer as String] as? Int) == 0,
                  let boundsDict = info[kCGWindowBounds as String] as? NSDictionary,
                  let bounds = CGRect(dictionaryRepresentation: boundsDict) else { continue }
            if screens.contains(where: { abs($0.width - bounds.width) < 1 && abs($0.height - bounds.height) < 1 }) {
                return true
            }
        }
        return false
    }
}

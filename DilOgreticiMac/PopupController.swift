import SwiftUI
import AppKit

/// Ekranın sağ üstünde, menü çubuğunun hemen altında beliren küçük quiz penceresi.
/// Odağı çalmaz (yazdığın uygulama önde kalır), tüm masaüstlerinde görünür.
@MainActor
final class PopupController {
    static let shared = PopupController()

    private var panel: PopupPanel?
    private var controller: NSHostingController<PopupView>?
    private var quiz: MacQuiz?
    private var dismissWork: DispatchWorkItem?
    private var hovering = false

    /// Cevaplanmazsa bu kadar saniye sonra kendiliğinden kaybolur.
    private let ignoreTimeout: TimeInterval = 25
    /// Cevaptan sonra kapanma gecikmesi.
    private let afterAnswerDelay: TimeInterval = 2.5

    private init() {
        let nc = NotificationCenter.default
        nc.addObserver(forName: MacSpeaker.didStart, object: nil, queue: .main) { _ in
            Task { @MainActor in PopupController.shared.speechStarted() }
        }
        nc.addObserver(forName: MacSpeaker.didFinish, object: nil, queue: .main) { _ in
            Task { @MainActor in PopupController.shared.speechFinished() }
        }
    }

    private var speaking = false

    /// Konuşurken pencere kapanmasın.
    private func speechStarted() {
        guard panel != nil else { return }
        speaking = true
        dismissWork?.cancel()
    }

    /// Konuşma bitince olağan süreyle kapanmaya devam et.
    private func speechFinished() {
        guard panel != nil, speaking else { return }
        speaking = false
        if hovering { return }
        if quiz?.isAnswered == true { scheduleDismiss(after: afterAnswerDelay, force: true) }
        else { scheduleDismiss(after: ignoreTimeout) }
    }

    func show() {
        if panel != nil { scheduleDismiss(after: ignoreTimeout); return }

        let quiz = MacQuiz()
        quiz.onAnswer = { [weak self] _ in
            guard let self else { return }
            // Cevap açıklaması görünsün diye pencereyi aşağı doğru büyüt (üst kenar sabit).
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { self.fitToContent() }
            self.scheduleDismiss(after: self.afterAnswerDelay, force: true)
        }
        self.quiz = quiz

        let root = PopupView(quiz: quiz,
                             onClose: { [weak self] in self?.close() },
                             onHover: { [weak self] in self?.setHover($0) })
        let controller = NSHostingController(rootView: root)
        controller.sizingOptions = []
        self.controller = controller
        let size = measure()
        let panel = PopupPanel(contentRect: NSRect(origin: .zero, size: size))
        panel.contentViewController = controller
        position(panel, size: size)
        panel.alphaValue = 0
        panel.orderFrontRegardless()
        NSAnimationContext.runAnimationGroup { ctx in
            ctx.duration = 0.25
            panel.animator().alphaValue = 1
        }
        self.panel = panel
        macLog.notice("popup shown frame=\(NSStringFromRect(panel.frame), privacy: .public) visible=\(panel.isVisible, privacy: .public)")
        scheduleDismiss(after: ignoreTimeout)
    }

    func close() {
        dismissWork?.cancel()
        guard let panel else { return }
        self.panel = nil
        quiz = nil
        controller = nil
        speaking = false
        macLog.notice("popup closed")
        hovering = false
        NSAnimationContext.runAnimationGroup({ ctx in
            ctx.duration = 0.3
            panel.animator().alphaValue = 0
        }, completionHandler: {
            panel.orderOut(nil)
        })
    }

    private func fitToContent() {
        guard let panel else { return }
        let size = measure()
        var frame = panel.frame
        frame.origin.y = frame.maxY - size.height
        frame.size = size
        panel.setFrame(frame, display: true, animate: true)
    }

    private func measure() -> NSSize {
        let fit = controller?.sizeThatFits(in: NSSize(width: 340, height: 1000)) ?? .zero
        return NSSize(width: max(fit.width, 322), height: max(fit.height, 150))
    }

    private func setHover(_ on: Bool) {
        hovering = on
        // Fare üstündeyken kapanmasın; çıkınca süre yeniden başlasın.
        if on || speaking { dismissWork?.cancel() }
        else if quiz?.isAnswered == true { scheduleDismiss(after: afterAnswerDelay, force: true) }
        else { scheduleDismiss(after: ignoreTimeout) }
    }

    private func scheduleDismiss(after delay: TimeInterval, force: Bool = false) {
        dismissWork?.cancel()
        let work = DispatchWorkItem { [weak self] in
            guard let self else { return }
            if self.hovering && !force { return }
            if self.speaking { return } // bitince speechFinished yeniden kurar
            self.close()
        }
        dismissWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: work)
    }

    private func position(_ panel: NSPanel, size: NSSize) {
        // Menü çubuğunun bulunduğu ana ekran.
        let screen = NSScreen.screens.first ?? NSScreen.main
        guard let visible = screen?.visibleFrame else { return }
        let frame = NSRect(x: visible.maxX - size.width - 12, y: visible.maxY - size.height - 10,
                           width: size.width, height: size.height)
        panel.setFrame(frame, display: true)
    }
}

final class PopupPanel: NSPanel {
    init(contentRect: NSRect) {
        super.init(contentRect: contentRect, styleMask: [.borderless, .nonactivatingPanel],
                   backing: .buffered, defer: false)
        isFloatingPanel = true
        level = .floating
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        isOpaque = false
        backgroundColor = .clear
        hasShadow = true
        hidesOnDeactivate = false
        becomesKeyOnlyIfNeeded = true
        isMovableByWindowBackground = true
    }
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { false }
}

struct PopupView: View {
    @ObservedObject var quiz: MacQuiz
    let onClose: () -> Void
    let onHover: (Bool) -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "character.bubble.fill").foregroundStyle(Theme.primary)
                Text("Kısa bir soru").font(.system(size: 12, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark").font(.system(size: 10, weight: .bold))
                        .foregroundStyle(Theme.text3)
                        .padding(5)
                        .background(Circle().fill(Theme.cardSoft))
                }
                .buttonStyle(.plain)
                .help("Kapat")
            }
            QuizCardView(quiz: quiz, showNextButton: false)
        }
        .padding(12)
        .frame(width: 320)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Theme.background)
                .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(Theme.hairline))
        )
        .padding(1)
        .onHover(perform: onHover)
    }
}

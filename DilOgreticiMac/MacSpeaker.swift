import AVFoundation

/// İngilizce telaffuz (Mac'te arka plan kısıtı yok, doğrudan konuşur).
final class MacSpeaker: NSObject, AVSpeechSynthesizerDelegate {
    static let shared = MacSpeaker()
    /// Konuşma başlayınca / bitince gönderilir (açılır quiz konuşurken kapanmasın diye).
    static let didStart = Notification.Name("MacSpeakerDidStart")
    static let didFinish = Notification.Name("MacSpeakerDidFinish")

    private let synth = AVSpeechSynthesizer()

    override init() {
        super.init()
        synth.delegate = self
    }

    var isSpeaking: Bool { synth.isSpeaking }

    func speak(_ text: String) {
        if synth.isSpeaking { synth.stopSpeaking(at: .immediate) }
        let u = AVSpeechUtterance(string: text)
        u.voice = AVSpeechSynthesisVoice(language: "en-US")
        u.rate = 0.45
        NotificationCenter.default.post(name: Self.didStart, object: nil)
        synth.speak(u)
    }

    func speechSynthesizer(_ s: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        DispatchQueue.main.async { NotificationCenter.default.post(name: Self.didFinish, object: nil) }
    }

    func speechSynthesizer(_ s: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        DispatchQueue.main.async {
            // Yeni bir konuşma başlatıldıysa bitmiş sayma.
            if !self.synth.isSpeaking { NotificationCenter.default.post(name: Self.didFinish, object: nil) }
        }
    }
}

import SwiftUI

/// Örnek cümlenin yanındaki küçük dinle düğmesi.
struct SpeakSentenceButton: View {
    let text: String
    var body: some View {
        Button { MacSpeaker.shared.speak(text) } label: {
            Image(systemName: "speaker.wave.2.fill")
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(Theme.primary)
                .padding(4)
                .background(Circle().fill(Theme.primary.opacity(0.12)))
        }
        .buttonStyle(.plain)
        .help("Örnek cümleyi dinle")
    }
}

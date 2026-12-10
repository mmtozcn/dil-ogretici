import AVFoundation

/// İngilizce telaffuz (uygulama içindeki 🔊 ve widget'tan gelen dilogretici://speak bağlantısı).
/// Metin ses verisine çevrilip (write) AVAudioEngine ile uygulamanın kendi içinde çalınır.
@MainActor
final class Speaker {
    static let shared = Speaker()
    private var current: SpeechJob?

    /// Okumaya başla ve hemen dön (uygulama içi düğme).
    func speak(_ text: String) {
        _ = start(text)
    }

    /// Oku ve bitene kadar bekle (widget düğmesi). Takılı kalmasın diye en fazla birkaç saniye bekler.
    func speakAndWait(_ text: String) async {
        let job = start(text)
        let timeout = min(8, 2 + Double(text.count) * 0.15)
        await job.wait(timeout: timeout)
        if current === job { current = nil }
    }

    private func start(_ text: String) -> SpeechJob {
        current?.stop()
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? session.setActive(true)
        let job = SpeechJob(text: text)
        current = job
        job.begin()
        return job
    }
}

/// Tek bir okuma: metni ses verisine çevirip uygulama içinde çalar; bitince (ya da durdurulunca /
/// zaman aşımında) bir kez haber verir.
@MainActor
final class SpeechJob {
    private let synthesizer = AVSpeechSynthesizer()
    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()
    private let text: String
    private var outputFormat: AVAudioFormat?
    private var converter: AVAudioConverter?
    private var scheduled = 0
    private var played = 0
    private var renderingDone = false
    private var isDone = false
    private var waiters: [CheckedContinuation<Void, Never>] = []

    init(text: String) {
        self.text = text
        engine.attach(player)
    }

    func begin() {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = 0.45
        synthesizer.write(utterance) { [weak self] buffer in
            guard let pcm = buffer as? AVAudioPCMBuffer else { return }
            // Sıra bozulmasın diye hepsi ana kuyrukta, geldiği sırayla işlenir.
            DispatchQueue.main.async {
                MainActor.assumeIsolated { self?.handle(pcm) }
            }
        }
    }

    private func handle(_ buffer: AVAudioPCMBuffer) {
        guard !isDone else { return }
        if buffer.frameLength == 0 {
            renderingDone = true
            checkFinished()
            return
        }
        guard let playable = convert(buffer) else { return }
        if !engine.isRunning {
            engine.connect(player, to: engine.mainMixerNode, format: playable.format)
            do {
                try engine.start()
            } catch {
                finish()
                return
            }
            player.play()
        }
        scheduled += 1
        player.scheduleBuffer(playable, completionCallbackType: .dataPlayedBack) { [weak self] _ in
            DispatchQueue.main.async {
                MainActor.assumeIsolated {
                    guard let self else { return }
                    self.played += 1
                    self.checkFinished()
                }
            }
        }
    }

    /// Sentezleyicinin verdiği biçimi (çoğu zaman 16 bit tamsayı) çalınabilir float biçime çevirir.
    private func convert(_ buffer: AVAudioPCMBuffer) -> AVAudioPCMBuffer? {
        let input = buffer.format
        if input.commonFormat == .pcmFormatFloat32 && !input.isInterleaved { return buffer }
        if outputFormat == nil {
            outputFormat = AVAudioFormat(standardFormatWithSampleRate: input.sampleRate, channels: input.channelCount)
        }
        guard let outputFormat else { return nil }
        if converter == nil { converter = AVAudioConverter(from: input, to: outputFormat) }
        guard let converter,
              let output = AVAudioPCMBuffer(pcmFormat: outputFormat, frameCapacity: buffer.frameLength) else { return nil }
        do {
            try converter.convert(to: output, from: buffer)
        } catch {
            return nil
        }
        return output
    }

    private func checkFinished() {
        if renderingDone && played >= scheduled { finish() }
    }

    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        finish()
    }

    func wait(timeout: TimeInterval) async {
        if isDone { return }
        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(timeout * 1_000_000_000))
            self?.finish()
        }
        await withCheckedContinuation { continuation in
            if isDone { continuation.resume() } else { waiters.append(continuation) }
        }
    }

    private func finish() {
        guard !isDone else { return }
        isDone = true
        player.stop()
        engine.stop()
        let pending = waiters
        waiters = []
        pending.forEach { $0.resume() }
    }
}

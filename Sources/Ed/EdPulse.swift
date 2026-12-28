import Foundation

/// Onde Pulse: anonymous counts of what runs on devices, shown at
/// <https://pulse.ondeinference.com>. On by default.
///
/// A report holds the model's Hugging Face id, reply and load counts, timings,
/// token counts, the country from the device's region setting, the SDK version,
/// the operating system and two random ids. It holds no text, file paths or
/// account data.
public enum EdPulse {
    /// Turn Pulse on or off. Turning it off deletes what is queued.
    ///
    /// The choice is not saved. Call this on every start, before loading a model.
    public static func setSending(_ sending: Bool) {
        setPulseSending(sending: sending)
    }

    /// File later reports under the app that owns this publishable key
    /// (`onde_pk_…`). `nil` reports anonymously. Never pass an inference API key.
    public static func setKey(_ key: String?) {
        setPulseKey(key: key)
    }

    /// Keep the queue in `url`, a directory private to this app.
    public static func setDataDirectory(_ url: URL) {
        setPulseDataDir(path: url.path)
    }

    /// Write the queue to disk, without using the network.
    public static func flush() {
        flushPulse()
    }
}

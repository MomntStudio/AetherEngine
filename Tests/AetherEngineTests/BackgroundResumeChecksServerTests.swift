import Testing
@testable import AetherEngine

/// A receiver's remote (or the lock screen) resuming a suspended app wakes it in the background, with
/// no `willEnterForeground`. The loopback listener iOS reclaimed in the suspension was then never bound
/// again, and the receiver asked a dead port.
@Suite
struct BackgroundResumeChecksServerTests {

    @Test("A resume in the background checks the loopback server")
    func resumeInTheBackgroundChecksTheServer() {
        #expect(AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: false, isPlaying: true))
    }

    @Test("A resume in the foreground leaves it to willEnterForeground")
    func resumeInTheForegroundDoesNot() {
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: false, wasPlaying: false, isPlaying: true))
    }

    @Test("A transport already rolling, or pausing, is not a resume")
    func noResumeNoCheck() {
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: true, isPlaying: true))
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: true, isPlaying: false))
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: false, isPlaying: false))
    }
}

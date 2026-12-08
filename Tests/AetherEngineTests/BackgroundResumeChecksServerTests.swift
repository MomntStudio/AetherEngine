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

    @Test("A seek in the background checks the loopback server, one in the foreground does not")
    func backgroundSeekChecksTheServer() {
        #expect(AetherEngine.seekChecksServer(isBackgrounded: true))
        #expect(!AetherEngine.seekChecksServer(isBackgrounded: false))
    }

    @Test("A dead subtitle-proxy server reloads even when the session's own listens")
    func deadProxyReloads() {
        #expect(AetherEngine.restoreReloads(sessionListens: true, proxyListens: false, reloadInFlight: false))
        #expect(AetherEngine.restoreReloads(sessionListens: false, proxyListens: true, reloadInFlight: false))
        #expect(!AetherEngine.restoreReloads(sessionListens: true, proxyListens: true, reloadInFlight: false))
    }

    @Test("A second check while the reload runs starts no second reload")
    func oneReloadAtATime() {
        #expect(!AetherEngine.restoreReloads(sessionListens: false, proxyListens: false, reloadInFlight: true))
    }

    @Test("A transport already rolling, or pausing, is not a resume")
    func noResumeNoCheck() {
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: true, isPlaying: true))
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: true, isPlaying: false))
        #expect(!AetherEngine.resumeChecksServer(isBackgrounded: true, wasPlaying: false, isPlaying: false))
    }
}

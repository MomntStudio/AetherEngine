import Testing
@testable import AetherEngine

/// The address an AirPlay receiver is sent to. It was looked for on `en*` alone, so a receiver that had
/// joined the phone's own hotspot was handed 127.0.0.1 and showed nothing.
@Suite
struct ReceiverFacingAddressTests {

    @Test("Wi-Fi wins, whatever else is up")
    func wifiFirst() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: [
            "en5": "10.0.0.7", "en0": "192.168.1.20", "bridge100": "172.20.10.1", "utun3": "10.8.0.2",
        ]) == "192.168.1.20")
    }

    @Test("A phone sharing its connection answers on the hotspot's bridge")
    func hotspot() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: [
            "pdp_ip0": "10.171.3.9", "bridge100": "172.20.10.1", "utun3": "10.8.0.2",
        ]) == "172.20.10.1")
    }

    @Test("A cable to a computer does not hide the hotspot")
    func selfAssignedAddressYields() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: [
            "en2": "169.254.12.8", "bridge100": "172.20.10.1",
        ]) == "172.20.10.1")
    }

    @Test("Ethernet wins over a Mac's bridge for its virtual machines")
    func ethernetBeforeBridge() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: [
            "bridge100": "192.168.64.1", "en7": "10.0.0.8", "en5": "10.0.0.7",
        ]) == "10.0.0.7")
    }

    @Test("A network without addresses of its own still works")
    func selfAssignedAloneIsUsed() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: ["en0": "169.254.3.4"]) == "169.254.3.4")
    }

    @Test("Cellular and a VPN are no way to a receiver")
    func nothingReachable() {
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: ["pdp_ip0": "10.1.1.1", "utun3": "10.8.0.2"]) == nil)
        #expect(HLSLocalServer.receiverFacingAddress(byInterface: [:]) == nil)
    }
}

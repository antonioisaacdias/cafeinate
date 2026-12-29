import IOKit.pwr_mgt

final class WakeLock {
    private var assertionID: IOPMAssertionID = 0
    private(set) var mode = WakeMode.off

    var isActive: Bool {
        mode != .off
    }

    func setMode(_ newMode: WakeMode) {
        if newMode == mode {
            return
        }
        var newID: IOPMAssertionID = 0
        if let type = assertionType(for: newMode) {
            let result = IOPMAssertionCreateWithName(
                type as CFString,
                IOPMAssertionLevel(kIOPMAssertionLevelOn),
                "Cafeinate" as CFString,
                &newID
            )
            if result != kIOReturnSuccess {
                return
            }
        }
        if isActive {
            IOPMAssertionRelease(assertionID)
        }
        assertionID = newID
        mode = newMode
    }

    private func assertionType(for mode: WakeMode) -> String? {
        switch mode {
        case .off:
            return nil
        case .half:
            return kIOPMAssertionTypePreventUserIdleSystemSleep
        case .full:
            return kIOPMAssertionTypePreventUserIdleDisplaySleep
        }
    }
}

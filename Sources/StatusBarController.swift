import AppKit

final class StatusBarController: NSObject {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    private let fullItem = NSMenuItem(title: "", action: #selector(selectFull), keyEquivalent: "")
    private let halfItem = NSMenuItem(title: "", action: #selector(selectHalf), keyEquivalent: "")
    private let settingsItem = NSMenuItem(title: "", action: #selector(openSettings), keyEquivalent: ",")
    private let quitItem = NSMenuItem(title: "", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
    private let wakeLock: WakeLock
    private let preferences: Preferences
    private let onOpenSettings: () -> Void
    private let onSelect: (WakeMode) -> Void

    init(wakeLock: WakeLock, preferences: Preferences, onOpenSettings: @escaping () -> Void, onSelect: @escaping (WakeMode) -> Void) {
        self.wakeLock = wakeLock
        self.preferences = preferences
        self.onOpenSettings = onOpenSettings
        self.onSelect = onSelect
        super.init()

        fullItem.target = self
        halfItem.target = self
        settingsItem.target = self

        let menu = NSMenu()
        menu.addItem(fullItem)
        menu.addItem(halfItem)
        menu.addItem(.separator())
        menu.addItem(settingsItem)
        menu.addItem(quitItem)
        statusItem.menu = menu

        refresh()
    }

    func refresh() {
        let mode = wakeLock.mode
        let strings = preferences.strings
        let description = tooltip(for: mode, strings: strings)
        statusItem.button?.image = CupIcon.image(for: mode, description: description)
        statusItem.button?.toolTip = description
        fullItem.title = strings.keepDisplayOn
        fullItem.state = mode == .full ? .on : .off
        halfItem.title = strings.allowDisplaySleep
        halfItem.state = mode == .half ? .on : .off
        settingsItem.title = strings.settings
        quitItem.title = strings.quit
    }

    func setVisible(_ visible: Bool) {
        statusItem.isVisible = visible
    }

    private func tooltip(for mode: WakeMode, strings: Strings) -> String {
        switch mode {
        case .off:
            return strings.tooltipInactive
        case .half:
            return strings.tooltipHalf
        case .full:
            return strings.tooltipFull
        }
    }

    @objc private func selectFull() {
        onSelect(.full)
    }

    @objc private func selectHalf() {
        onSelect(.half)
    }

    @objc private func openSettings() {
        onOpenSettings()
    }
}

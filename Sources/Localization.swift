import Foundation

enum Language: String, CaseIterable {
    case portuguese = "pt-BR"
    case english = "en"

    var displayName: String {
        switch self {
        case .portuguese:
            return "Português (Brasil)"
        case .english:
            return "English"
        }
    }

    static var systemDefault: Language {
        let preferred = Locale.preferredLanguages.first ?? ""
        return preferred.hasPrefix("pt") ? .portuguese : .english
    }
}

struct Strings {
    let keepDisplayOn: String
    let allowDisplaySleep: String
    let settings: String
    let quit: String
    let tooltipFull: String
    let tooltipHalf: String
    let tooltipInactive: String
    let settingsTitle: String
    let launchAtLogin: String
    let restoreState: String
    let hideWhenInControlCenter: String
    let modeWhenOn: String
    let language: String

    static func of(_ language: Language) -> Strings {
        switch language {
        case .portuguese:
            return Strings(
                keepDisplayOn: "Tela sempre ligada",
                allowDisplaySleep: "Tela pode apagar",
                settings: "Configurações…",
                quit: "Sair",
                tooltipFull: "Tela sempre ligada",
                tooltipHalf: "Mac acordado, tela pode apagar",
                tooltipInactive: "Comportamento normal",
                settingsTitle: "Configurações",
                launchAtLogin: "Abrir automaticamente no login",
                restoreState: "Manter o último estado ao reiniciar",
                hideWhenInControlCenter: "Esconder da barra quando estiver na Central de Controle",
                modeWhenOn: "Ao ligar:",
                language: "Idioma:"
            )
        case .english:
            return Strings(
                keepDisplayOn: "Display stays on",
                allowDisplaySleep: "Display can sleep",
                settings: "Settings…",
                quit: "Quit",
                tooltipFull: "Display always on",
                tooltipHalf: "Mac awake, display can sleep",
                tooltipInactive: "Normal behavior",
                settingsTitle: "Settings",
                launchAtLogin: "Launch at login",
                restoreState: "Keep last state after restart",
                hideWhenInControlCenter: "Hide from menu bar when added to Control Center",
                modeWhenOn: "When on:",
                language: "Language:"
            )
        }
    }
}

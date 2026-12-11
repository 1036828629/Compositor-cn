import Foundation

/// Localization helper for String-context APIs that don't accept LocalizedStringKey.
/// Usage: `.help(L10n.help("Some English text"))` or `.accessibilityLabel(L10n.ax("Some text"))`
enum L10n {
    /// For `.help()`, `.accessibilityHelp()` and other String-based tooltips.
    static func help(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }
    /// For `.accessibilityLabel()`, `.accessibilityValue()` etc.
    static func ax(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }
    /// For `NSMenu(title:)`, `NSMenuItem(title:)` etc.
    static func menu(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }
    /// For `NSTextField(label:)`, `NSButton(title:)` etc.
    static func label(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }
    /// For alert/error messages.
    static func msg(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }
    /// For dynamic strings that need format arguments.
    static func format(_ key: String, _ args: CVarArg...) -> String {
        String(format: NSLocalizedString(key, comment: ""), locale: Locale.current, arguments: args)
    }
}

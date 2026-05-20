import SwiftUI
import UniformTypeIdentifiers

enum AppTheme: String, CaseIterable {
    case system
    case light
    case dark
}

final class EditorViewModel: ObservableObject {
    @Published var documents: [MarkdownDocument] = []
    @Published var activeDocumentID: UUID?
    @Published var theme: AppTheme = .system {
        didSet { UserDefaults.standard.set(theme.rawValue, forKey: "themePreference") }
    }

    var activeDocument: MarkdownDocument? {
        documents.first { $0.id == activeDocumentID }
    }

    var colorScheme: ColorScheme? {
        switch theme {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }

    init() {
        if let raw = UserDefaults.standard.string(forKey: "themePreference"),
           let saved = AppTheme(rawValue: raw) {
            theme = saved
        }
    }

    func openFile() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.allowedContentTypes = [UTType(filenameExtension: "md") ?? .plainText, .plainText]

        guard panel.runModal() == .OK else { return }

        for url in panel.urls {
            guard !documents.contains(where: { $0.url == url }) else {
                selectDocument(documents.first(where: { $0.url == url })!.id)
                continue
            }
            let doc = MarkdownDocument(url: url)
            documents.append(doc)
            activeDocumentID = doc.id
        }
    }

    func selectDocument(_ id: UUID) {
        activeDocumentID = id
    }

    func closeDocument(_ id: UUID) {
        guard let idx = documents.firstIndex(where: { $0.id == id }) else { return }
        documents.remove(at: idx)
        if activeDocumentID == id {
            activeDocumentID = documents.first?.id
        }
    }

    func updateSource(_ source: String, for id: UUID) {
        guard let idx = documents.firstIndex(where: { $0.id == id }) else { return }
        documents[idx].source = source
    }
}

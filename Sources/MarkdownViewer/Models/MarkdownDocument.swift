import Foundation

struct MarkdownDocument: Identifiable, Hashable {
    let id: UUID
    let url: URL?
    var filename: String {
        url?.lastPathComponent ?? "Untitled"
    }
    var source: String

    init(url: URL?) {
        self.id = UUID()
        self.url = url
        if let url {
            self.source = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
        } else {
            self.source = ""
        }
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: MarkdownDocument, rhs: MarkdownDocument) -> Bool {
        lhs.id == rhs.id
    }
}

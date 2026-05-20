import Foundation

enum MarkdownParser {
    static func parseHeadings(from markdown: String) -> [TocItem] {
        let lines = markdown.components(separatedBy: .newlines)
        var items: [TocItem] = []

        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard trimmed.hasPrefix("#") else { continue }

            let level = trimmed.prefix(while: { $0 == "#" }).count
            guard level >= 1, level <= 6 else { continue }

            let text = trimmed.dropFirst(level).trimmingCharacters(in: .whitespaces)
            guard !text.isEmpty else { continue }

            let anchor = text
                .lowercased()
                .filter { $0.isLetter || $0.isNumber || $0 == " " || $0 == "-" }
                .replacingOccurrences(of: " ", with: "-")
                .replacingOccurrences(of: "--+", with: "-", options: .regularExpression)
                .trimmingCharacters(in: CharacterSet(charactersIn: "-"))

            items.append(TocItem(level: level, text: String(text), anchor: anchor))
        }

        return items
    }
}

import Foundation

struct TocItem: Identifiable {
    let id = UUID()
    let level: Int
    let text: String
    let anchor: String
}

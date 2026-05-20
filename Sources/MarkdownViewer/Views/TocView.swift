import SwiftUI

struct TocView: View {
    @EnvironmentObject var viewModel: EditorViewModel
    var onClose: (() -> Void)?

    private var items: [TocItem] {
        guard let source = viewModel.activeDocument?.source else { return [] }
        return MarkdownParser.parseHeadings(from: source)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Image(systemName: "list.bullet.indent")
                Text("Table of Contents")
                    .font(.headline)
                Spacer()
                if let onClose {
                    Button(action: onClose) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                    .help("Close TOC sidebar")
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)

            Divider()

            if items.isEmpty {
                VStack(spacing: 4) {
                    Text("No headings found")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.vertical, 12)
            } else {
                List(items) { item in
                    HStack(spacing: 2) {
                        ForEach(1..<min(item.level, 6), id: \.self) { _ in
                            Rectangle()
                                .fill(Color.clear)
                                .frame(width: 10)
                        }
                        Text(item.text)
                            .font(.system(size: 11 + max(0, CGFloat(6 - item.level))))
                            .fontWeight(item.level <= 2 ? .semibold : .regular)
                            .lineLimit(1)
                            .truncationMode(.tail)
                    }
                }
                .listStyle(.plain)
            }
        }
        .background(Color(nsColor: .controlBackgroundColor))
    }
}

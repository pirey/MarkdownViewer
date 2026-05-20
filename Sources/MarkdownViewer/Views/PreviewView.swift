import SwiftUI
import MarkdownUI

struct PreviewView: View {
    @EnvironmentObject var viewModel: EditorViewModel
    @Binding var showTOC: Bool

    init(showTOC: Binding<Bool>) {
        _showTOC = showTOC
    }

    var body: some View {
        VStack(spacing: 0) {
            tocBar

            if showTOC {
                Divider()
                TocView()
                    .frame(maxHeight: 250)
                Divider()
            }

            ScrollView {
                if let source = viewModel.activeDocument?.source {
                    Markdown(source)
                        .markdownTheme(.gitHub)
                        .padding()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(nsColor: .textBackgroundColor))
        }
    }

    private var tocBar: some View {
        HStack {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showTOC.toggle()
                }
            }) {
                HStack(spacing: 4) {
                    Image(systemName: "list.bullet.indent")
                    Text("Table of Contents")
                        .font(.headline)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(showTOC ? 180 : 0))
                        .font(.caption)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .help(showTOC ? "Hide Table of Contents" : "Show Table of Contents")
        }
        .padding(.horizontal)
        .padding(.vertical, 6)
        .background(Color(nsColor: .controlBackgroundColor))
    }
}

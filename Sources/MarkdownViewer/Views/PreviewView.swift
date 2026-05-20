import SwiftUI
import MarkdownUI

struct PreviewView: View {
    @EnvironmentObject var viewModel: EditorViewModel

    var body: some View {
        ScrollView {
            if let source = viewModel.activeDocument?.source {
                Markdown(source)
                    .markdownTheme(.gitHub)
                    .padding()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .textBackgroundColor))
        .overlay(alignment: .topLeading) {
            Text("  Preview")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 2)
        }
    }
}

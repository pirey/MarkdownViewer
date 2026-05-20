import SwiftUI

struct EditorView: View {
    @EnvironmentObject var viewModel: EditorViewModel

    var body: some View {
        HSplitView {
            SourceEditorView()
                .frame(minWidth: 280, idealWidth: 400)

            VSplitView {
                TocView()
                    .frame(minHeight: 80, idealHeight: 150, maxHeight: 250)

                PreviewView()
            }
            .frame(minWidth: 320, idealWidth: 450)
        }
        .navigationTitle(viewModel.activeDocument?.filename ?? "")
    }
}

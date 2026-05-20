import SwiftUI

enum LayoutMode: String, CaseIterable {
    case split
    case sourceOnly
    case previewOnly
}

struct EditorView: View {
    @EnvironmentObject var viewModel: EditorViewModel
    @State private var layoutMode: LayoutMode = .split
    @State private var showTOC = false

    var body: some View {
        Group {
            switch layoutMode {
            case .split:
                HSplitView {
                    SourceEditorView()
                        .frame(minWidth: 280, idealWidth: 400)

                    PreviewView(showTOC: $showTOC)
                        .frame(minWidth: 320, idealWidth: 450)
                }
            case .sourceOnly:
                SourceEditorView()
            case .previewOnly:
                PreviewView(showTOC: $showTOC)
            }
        }
        .toolbar {
            ToolbarItem {
                Picker("Layout", selection: $layoutMode) {
                    Image(systemName: "rectangle.split2x1").tag(LayoutMode.split)
                    Image(systemName: "doc.text").tag(LayoutMode.sourceOnly)
                    Image(systemName: "eye").tag(LayoutMode.previewOnly)
                }
                .pickerStyle(.segmented)
                .help("Editor Layout: Split / Source / Preview")
            }
        }
        .navigationTitle(viewModel.activeDocument?.filename ?? "")
    }
}

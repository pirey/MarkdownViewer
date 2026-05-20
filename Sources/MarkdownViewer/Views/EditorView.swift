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
                        .frame(minWidth: 200, idealWidth: 350)
                    PreviewView()
                        .frame(minWidth: 200, idealWidth: 350)
                    if showTOC {
                        TocView(onClose: { showTOC = false })
                            .frame(minWidth: 200, idealWidth: 250, maxWidth: 400)
                    }
                }
            case .sourceOnly:
                SourceEditorView()
            case .previewOnly:
                HSplitView {
                    PreviewView()
                    if showTOC {
                        TocView(onClose: { showTOC = false })
                            .frame(minWidth: 200, idealWidth: 250, maxWidth: 400)
                    }
                }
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
            ToolbarItem {
                Button(action: { showTOC.toggle() }) {
                    Image(systemName: "list.bullet.indent")
                }
                .help(showTOC ? "Hide Table of Contents" : "Show Table of Contents")
            }
        }
        .navigationTitle(viewModel.activeDocument?.filename ?? "")
    }
}

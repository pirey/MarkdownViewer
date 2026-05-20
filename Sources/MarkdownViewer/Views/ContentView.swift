import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: EditorViewModel

    var body: some View {
        NavigationSplitView {
            SidebarView()
                .navigationSplitViewColumnWidth(min: 200, ideal: 250, max: 350)
        } detail: {
            if viewModel.activeDocument != nil {
                EditorView()
            } else {
                ContentUnavailableView(
                    "No File Selected",
                    systemImage: "doc.text",
                    description: Text("Open a markdown file to start editing")
                )
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Picker("Theme", selection: $viewModel.theme) {
                    Image(systemName: "circle.lefthalf.filled").tag(AppTheme.system)
                    Image(systemName: "sun.max.fill").tag(AppTheme.light)
                    Image(systemName: "moon.fill").tag(AppTheme.dark)
                }
                .pickerStyle(.segmented)
                .help("Theme")
            }
        }
    }
}

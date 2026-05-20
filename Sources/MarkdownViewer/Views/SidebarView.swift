import SwiftUI

struct SidebarView: View {
    @EnvironmentObject var viewModel: EditorViewModel

    var body: some View {
        List(selection: $viewModel.activeDocumentID) {
            ForEach(viewModel.documents) { doc in
                HStack {
                    Image(systemName: "doc.text")
                        .foregroundStyle(.tint)
                    Text(doc.filename)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
                .contextMenu {
                    Button("Close", role: .destructive) {
                        viewModel.closeDocument(doc.id)
                    }
                }
            }
            .onDelete { indexSet in
                for index in indexSet {
                    viewModel.closeDocument(viewModel.documents[index].id)
                }
            }
        }
        .listStyle(.sidebar)
        .navigationTitle("Files")
        .overlay {
            if viewModel.documents.isEmpty {
                ContentUnavailableView(
                    "No Files",
                    systemImage: "doc.text",
                    description: Text("Open a markdown file to begin")
                )
            }
        }
        .toolbar {
            ToolbarItem {
                Button(action: { viewModel.openFile() }) {
                    Label("Open", systemImage: "plus")
                }
            }
        }
        .onDeleteCommand {
            if let id = viewModel.activeDocumentID {
                viewModel.closeDocument(id)
            }
        }
    }
}

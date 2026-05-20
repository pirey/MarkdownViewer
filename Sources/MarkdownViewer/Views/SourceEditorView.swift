import SwiftUI
import AppKit

struct SourceEditorView: View {
    @EnvironmentObject var viewModel: EditorViewModel

    var body: some View {
        if let doc = viewModel.activeDocument {
            SourceTextEditor(
                text: Binding(
                    get: { doc.source },
                    set: { viewModel.updateSource($0, for: doc.id) }
                )
            )
            .id(doc.id)
            .overlay(alignment: .topLeading) {
                Text("  Editor")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.top, 2)
            }
        }
    }
}

struct SourceTextEditor: NSViewRepresentable {
    @Binding var text: String

    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSTextView.scrollableTextView()
        let textView = scrollView.documentView as! NSTextView
        textView.delegate = context.coordinator
        textView.isRichText = false
        textView.font = NSFont.monospacedSystemFont(ofSize: 13, weight: .regular)
        textView.autoresizingMask = [.width, .height]
        textView.isEditable = true
        textView.isSelectable = true
        textView.allowsUndo = true
        textView.textColor = NSColor.textColor
        textView.backgroundColor = NSColor.textBackgroundColor
        return scrollView
    }

    func updateNSView(_ nsView: NSScrollView, context: Context) {
        let textView = nsView.documentView as! NSTextView
        if textView.string != text {
            let selectedRange = textView.selectedRange
            textView.string = text
            textView.selectedRange = NSIntersectionRange(
                selectedRange,
                NSRange(location: 0, length: text.utf16.count)
            )
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, NSTextViewDelegate {
        var parent: SourceTextEditor

        init(_ parent: SourceTextEditor) {
            self.parent = parent
        }

        func textDidChange(_ notification: Notification) {
            guard let textView = notification.object as? NSTextView else { return }
            parent.text = textView.string
        }
    }
}

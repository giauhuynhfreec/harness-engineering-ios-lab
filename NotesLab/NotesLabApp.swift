import NotesCore
import OSLog
import SwiftUI

@main
struct NotesLabApp: App {
    var body: some Scene {
        WindowGroup { NotesView() }
    }
}

struct NotesView: View {
    private static let pipelineLog = Logger(subsystem: "com.harnesslab.notes", category: "NotePipeline")
    @State private var notes: [Note] = []
    @State private var query = ""
    @State private var importFailed = false

    var body: some View {
        TabView {
            Tab("Ghi chú", systemImage: "note.text") {
                NavigationStack {
                    List {
                        Button("Import ghi chú mẫu", action: importFixtures)
                            .accessibilityIdentifier("import-fixtures")
                        ForEach(notes) { note in
                            NavigationLink { detail(note) } label: { Text(note.title) }
                        }
                    }
                    .navigationTitle("Ghi chú")
                    .alert("Không đọc được ghi chú mẫu", isPresented: $importFailed) {
                        Button("OK", role: .cancel) {}
                    }
                }
            }
            Tab("Tìm kiếm", systemImage: "magnifyingglass") {
                NavigationStack {
                    List {
                        TextField("Tìm trong ghi chú", text: $query)
                            .accessibilityIdentifier("search-query")
                            .onSubmit {
                                let count = NotesSearch.matches(query, in: notes).count
                                Self.pipelineLog.notice("event=search_submit resultCount=\(count, privacy: .public)")
                            }
                        ForEach(NotesSearch.matches(query, in: notes)) { match in
                            if let note = notes.first(where: { $0.id == match.noteID }) {
                                VStack(alignment: .leading) {
                                    Text(match.passage)
                                    NavigationLink("Mở nguồn") { detail(note) }
                                        .accessibilityIdentifier("open-source-\(match.id)")
                                }
                            }
                        }
                    }
                    .navigationTitle("Tìm kiếm")
                }
            }
        }
    }

    private func detail(_ note: Note) -> some View {
        ScrollView {
            Text(note.markdown)
                .accessibilityIdentifier("note-detail-\(note.id)")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
        }
        .navigationTitle(note.title)
    }

    private func importFixtures() {
        do {
            notes = try ["simulator", "testing"].map { id in
                guard let url = Bundle.main.url(forResource: id, withExtension: "txt") else {
                    throw CocoaError(.fileNoSuchFile)
                }
                let text = try String(contentsOf: url, encoding: .utf8)
                let note = NoteFixture.parse(id: id, text: text)
                let inputCount = text.components(separatedBy: "\n\n").count - 1
                let storedCount = note.markdown.isEmpty ? 0 : note.markdown.components(separatedBy: "\n\n").count
                Self.pipelineLog.notice("event=import_parse fixture=\(id, privacy: .public) inputParagraphs=\(inputCount, privacy: .public) outputParagraphs=\(storedCount, privacy: .public)")
                return note
            }
        } catch {
            importFailed = true
        }
    }
}

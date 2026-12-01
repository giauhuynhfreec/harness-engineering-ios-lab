import Foundation

public struct Note: Identifiable, Sendable {
    public let id: String
    public let title: String
    public let markdown: String

    public init(id: String, title: String, markdown: String) {
        self.id = id
        self.title = title
        self.markdown = markdown
    }
}

public struct SearchMatch: Identifiable, Sendable {
    public let noteID: String
    public let paragraph: Int
    public let passage: String
    public var id: String { "\(noteID):\(paragraph)" }
}

public enum NotesSearch {
    public static func matches(_ query: String, in notes: [Note]) -> [SearchMatch] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return [] }
        return notes.flatMap { note in
            let bodyMatches: [SearchMatch] = note.markdown.components(separatedBy: "\n\n").enumerated().compactMap { index, passage in
                guard passage.localizedCaseInsensitiveContains(term) else { return nil }
                return SearchMatch(noteID: note.id, paragraph: index, passage: passage)
            }
            if bodyMatches.isEmpty && note.title.localizedCaseInsensitiveContains(term) {
                return [SearchMatch(noteID: note.id, paragraph: 0, passage: note.title)]
            }
            return bodyMatches
        }
    }
}

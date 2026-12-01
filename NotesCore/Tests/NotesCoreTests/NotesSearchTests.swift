import Testing
@testable import NotesCore

@Test func searchReturnsMatchingPassageAndSource() {
    let note = Note(id: "simulator", title: "Simulator", markdown: "First paragraph.\n\nBoot with simctl.")
    let result = NotesSearch.matches("SIMCTL", in: [note])
    #expect(result.map(\.passage) == ["Boot with simctl."])
    #expect(result.map(\.noteID) == ["simulator"])
}

@Test func blankQueryHasNoResults() {
    let note = Note(id: "simulator", title: "Simulator", markdown: "Boot with simctl.")
    #expect(NotesSearch.matches("  ", in: [note]).isEmpty)
}

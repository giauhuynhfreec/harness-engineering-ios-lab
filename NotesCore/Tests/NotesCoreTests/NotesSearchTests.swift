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

@Test func titleOnlyMatchReturnsTitleAndSource() {
    let note = Note(id: "simulator", title: "Simulator", markdown: "Boot with simctl.")
    let result = NotesSearch.matches("SIMULATOR", in: [note])
    #expect(result.map(\.noteID) == ["simulator"])
    #expect(result.map(\.passage) == ["Simulator"])
}

@Test func titleAndBodyMatchKeepsOnlyMatchingBodyPassages() {
    let note = Note(id: "simulator", title: "Simulator", markdown: "Intro.\n\nUse Simulator.")
    let result = NotesSearch.matches("simulator", in: [note])
    #expect(result.map(\.paragraph) == [1])
    #expect(result.map(\.passage) == ["Use Simulator."])
}

@Test func fixtureParserPreservesTailParagraph() {
    let note = NoteFixture.parse(
        id: "simulator",
        text: "Simulator\n\nFirst\n\nSecond\n\ntailmarker"
    )
    #expect(note.title == "Simulator")
    #expect(note.markdown == "First\n\nSecond\n\ntailmarker")
    let matches = NotesSearch.matches("tailmarker", in: [note])
    #expect(matches.map(\.noteID) == ["simulator"])
    #expect(matches.map(\.paragraph) == [2])
}

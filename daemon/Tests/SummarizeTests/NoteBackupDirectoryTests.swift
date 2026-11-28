import EarsCore
import Testing

@testable import summarize

/// `[summarize] note_backup_dir` moves where an overwritten note is copied;
/// no value of it switches the copy off.
@Suite("NoteBackupDirectory")
struct NoteBackupDirectoryTests {
  @Test("a configured directory is used as given")
  func configuredDirectory() {
    let root = ConfigValue.table([
      "summarize": .table(["note_backup_dir": .string("/tmp/fixture/backups")])
    ])
    #expect(SummarizeRuntime.noteBackupDirectory(root) == "/tmp/fixture/backups")
  }

  @Test("an empty or absent value falls back to the default rather than disabling backups")
  func emptyFallsBack() {
    let empty = ConfigValue.table(["summarize": .table(["note_backup_dir": .string("")])])
    #expect(SummarizeRuntime.noteBackupDirectory(empty) == NoteBackup.defaultDirectory)
    #expect(SummarizeRuntime.noteBackupDirectory(.table([:])) == NoteBackup.defaultDirectory)
  }
}

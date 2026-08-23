# meetings

> Transcribed speech folded into your record: your daily log first, and a structured note when a
> discrete meeting earns one.

**Contract:** Signal (owns the transcript drop spot and its registry, and folds the day's speech into your record)
**You provide:** a way to capture speech as text. The recorder is your choice: an always-on
lifelog device, a phone recorder, a meeting transcriber, a bot that joins your calls, anything
that produces a transcript. The vault only ever needs the text.
**Depends on:** core only. Pairs with `tasks` and `calendar`.

## What your agent builds

- A **drop spot** for transcripts (a watched folder, or a fetch from wherever your recorder puts
  them), so a raw transcript becomes the starting point, and the raw text is always kept
  alongside anything derived from it. **Register each capture the moment it lands** (a row that
  marks it not-yet-processed), and have the status reconcile the drop folder against that registry
  rather than trusting the derived store's own count. Otherwise a transcript that arrives after the
  last rebuild is invisible: the status reads "all processed" while it sits unread on disk. If the
  fetch is something you trigger by hand rather than on a schedule, that is fine, but then the
  status is also where you see whether a pull is owed (this is the execution model's Signal-plus-
  manual-Trigger shape, `governance/execution-model.md`).
- The **default path: into the daily log.** Most captured speech is not a formal meeting, it is
  your day. The agent reads the day's transcripts and folds what matters into that day's note
  (what happened, who you spoke with, what you committed to), so your record is a running log,
  not a pile of meeting minutes.
- A **structured meeting note when one is warranted**: for a discrete meeting, an optional note
  with attendees, decisions, and action items, on the project it belongs to or under a
  `Meetings/` folder. This is the exception, not the shape of every entry.
- **People linked** to their entity notes when recognized, left as plain names when not, and
  action items **drafted, not filed** (you approve which become real tasks).

## The command

`/meetings` - process new transcripts: fold the day's speech into today's log, and draft a
structured note for any real meeting it finds.

> Worked example, not a rule: the notes below are real corrections, settled for this module and
> written down the moment they surfaced. Copy the pattern (write the correction down when you
> make it), not the specifics; yours will differ.

## Notes

- Which recorder or transcription service you use is deliberately left open. Some people wear an
  always-on device; others record only the occasional call. Pick what fits you; the guide only
  cares that the text lands in the vault. Any transcription key stays in `config.yml`
  (git-ignored), never committed.
- The transcript is a hint, not gospel. Speaker labels are often wrong, so attribute from what
  was actually said, and never lift dialogue from a TV or a podcast playing in the background as
  if it were you.
- One recording can hold more than one meeting, or a meeting plus an errand plus a phone call.
  Split on the natural boundaries.

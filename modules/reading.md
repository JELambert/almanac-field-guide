# reading

> A Signal (with a small Surface of its own): what you are reading right now, pulled from wherever
> you already track it and mirrored into your vault and your daily note. Where `bookshelf` is what
> you OWN, `reading` is what you are in the middle of.

**Contract:** Signal + Surface (what you are reading now lands in your vault, mirrored from the feed you already keep, with a daily-note block over it)
**You provide:** a feed of what you are currently reading, for example a public Goodreads
"currently reading" shelf, or any reading app you can export from.
**Depends on:** core only.

## What your agent builds

- A step that reads your "currently reading" feed on a schedule and mirrors it into a markdown
  note in the vault (say `Reference/Reading.md`): what you are reading now, and what you recently
  finished.
- A daily-note `## Reading` block drawn from that note, which quietly omits itself on days there
  is nothing to show.
- A gentle staleness flag: a title that has sat untouched too long is surfaced, so a book you
  quietly set down stops silently reading as "in progress" forever.
- Optionally a tiny table of finished books with the date you finished each, if you want to count
  "books read this year": reach for it only if you want the number, since the note alone is enough
  otherwise.

## The command

`/reading` - refresh what you are reading from your feed, update the daily-note block, and answer
what you are reading now or recently finished.

## Notes

- `reading` and `bookshelf` are deliberately separate, because they answer different questions.
  `bookshelf` catalogs what you OWN (a durable store of editions you query standing in a shop);
  `reading` tracks what you are reading NOW (a light mirror of a list you keep elsewhere, that
  changes week to week). Different question, different lifetime. If you only want one, keep
  `bookshelf` and let reading-progress live as a plain note.
- This mirrors a service you keep elsewhere (Goodreads and the like), so it is only ever as
  private as that shelf. Mirror only what you are comfortable keeping as plain files on your own
  disk.

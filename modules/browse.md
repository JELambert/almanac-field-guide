# browse

> Your browsing and search history pulled in, so what you looked into is part of the record.

**Contract:** Signal (owns the browsing-history store, read from your browser and never synced anywhere)
**You provide:** access to your browser history (a local read or export).
**Depends on:** core only.

## What your agent builds

- A small local **SQLite table** of pages and searches on your disk, browsable with the
  `datasette` module.
- A light **daily line** in the day's note (what you were reading about), linked to the projects
  it touched.
- **Plain-English answers**: "what was I researching when I started that project", "that article
  I found last Tuesday".

## The command

`/browse` - pull the latest history and answer questions about what you looked into.

## Notes

- The most revealing of the quiet signals. It reads only, never syncs anywhere, and the redact
  path (the same one the `messages` and `location` modules use) applies here too: scrub a day or a
  site in one move.
- Any source key lives in `config.yml` (git-ignored).

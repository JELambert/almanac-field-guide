# music

> What you have been listening to, as a quiet daily signal.

**Contract:** Signal (owns the store of what you played and when, pulled from your listening source)
**You provide:** a listening source (a scrobbler like Last.fm, or a now-playing log your machine
keeps).
**Depends on:** core only.

## What your agent builds

- A small local **SQLite table** of what you played and when, pulled from your listening source
  and browsable with the `datasette` module.
- A light **daily line** in the day's note (what you had on), so music sits alongside the rest of
  the day without becoming a project.
- **Plain-English answers**: "what did I listen to most this month", "what was I playing the week
  I wrote that essay".

## The command

`/music` - pull the latest plays and answer listening questions from your own history.

## Notes

- Reads only. Any scrobbler key lives in `config.yml` (git-ignored).
- Music playing in the background is not a claim about your attention. Treat it as ambient, not as
  something you deliberately chose.

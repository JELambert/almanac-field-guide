# location

> A quiet background log of where you were, woven into your daily record.

**Contract:** Signal (owns the store of timestamped places; it logs quietly, and never alerts or shares)
**You provide:** a location source. The same axis as `health` sets the effort: a source with a personal API token is an easy pull, a takeout-style export is a periodic manual step, and a live phone-tracking app needs an always-on receiver you host and keep running, the most setup of the three.
**Depends on:** core only, plus a location source.

## What your agent builds

- A small local SQLite table of timestamped places (time, latitude, longitude, and a label
  when one is known), the durable store for everything below.
- An adapter that pulls from whatever source you chose and appends new points, skipping
  duplicates so re-running it is safe.
- A short "where I was" line folded into each daily note in the vault, so location reads
  alongside the rest of your day without you opening anything.
- A light naming pass that turns raw coordinates into familiar labels (home, work, the gym)
  using a list of named places you keep in `config.yml`.
- Where a table is involved, the `datasette` module gives you a browsable window over it.

## The command

`/location` - pull any new points from your source, name what can be named, and add the day's
places to today's note.

## Notes

- Your agent will ask what you already have and tell you which of the three (token, export, or receiver) it is, rather than defaulting you into the hardest one.
- Keys and the source URL live in `config.yml` (git-ignored), never in a note or in git.
- This is meant to be quiet: it logs, it does not alert or share. Nothing about your location
  ever leaves your machine unless you personally send it.
- Coordinates are sensitive. The agent proposes what to log and how to label it; deleting a
  point, purging a range, or exporting the table is yours to do.

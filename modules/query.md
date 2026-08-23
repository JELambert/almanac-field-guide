# query

> One place to ask your vault and your day questions: what happened when, what is still open, where
> you were.

**Contract:** Surface (reads the vault and the stores, owns no data)
**You provide:** nothing
**Depends on:** the vault and the `location` Signal

## What your agent builds

- A **timeline read**: a chronological, multi-source merge of what happened on a date or across a
  range (activities, visits, notes), answered from the stores and the vault.
- A **discovery read**: aggregate the open follow-ups scattered across the vault ("what threads are
  still open"), plus a smart contextual grep that returns paragraph-sized windows, not raw line
  hits.
- A **forensic read**: the raw signal behind a day when you need to verify it (for example, the raw
  location pings for a date).

## The command

`/query` - "what happened on Tuesday", "what is still open", "where was I at 3pm".

## Notes

- The four reads above (`timeline`, `threads`, `grep-vault`, `pings-day`) are the mature shape this
  module settles into. Build them as one `query` surface from the start, rather than letting them
  accrete one at a time in whatever folder is nearest: a read that spans the vault and the stores is
  a surface of its own, not something tucked inside another module.
- Read-only. It answers; it never writes or acts.

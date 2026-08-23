# backup

> A standing habit that keeps the data you cannot rebuild from ever living in only one place.

**Contract:** Governance (it declares which stores are source-of-truth and keeps the snapshots that guarantee they survive; the sibling of `freshness`, which watches that data keeps arriving where this watches that it survives)
**You provide:** nothing (a private git remote, from the `repos` module, makes the backup off-machine rather than only on-disk).
**Depends on:** at least one Signal module (there has to be a store to protect), and it is only load-bearing once you have a Signal you enter by hand.

## What your agent builds

- A **source-of-truth declaration**, kept in `governance/` beside the freshness cadences: which
  stores REBUILD from a source (a pulled store your bank refills, a derived lookup regenerated from
  your notes) and which are BORN by hand and live nowhere else (your book catalog, your wardrobe,
  your home inventory, your coach's program, the health you log by hand). Only the second kind must
  be backed up; the first is safe to drop and rebuild.
- A **snapshot step** for every source-of-truth store: not a copy of the live `.db` (a syncing
  service corrupts an open database, which is exactly why the store is kept local and unsynced), but
  a periodic SQL `.dump`, a plain-text export that versions cleanly and restores the store on any
  machine.
- A **home for the snapshots that is itself backed up**: committed to git alongside your vault (in
  the vault, or a dedicated backed-up path), never inside `store/`, so one `git push` carries both
  your markdown and your hand-entered tables off the machine at once.
- A **restore you have actually run**: a step that rebuilds a store from its latest dump into a
  scratch location and checks that it opens, so "I have a backup" is a fact you verified, not a hope
  you never tested.

## The command

`/backup` - snapshot every source-of-truth store to a committed text dump, and report which stores
are protected, which rebuild, and when each was last captured. (A maturing Almanac tends to fold
this into the same `doctor` verb as `freshness`, so one check answers both "did it arrive" and "will
it survive.")

## Notes

- **The off-machine copy is yours to send.** Writing the dump and committing it locally is safe and
  automatic; pushing it to a private remote leaves your machine, so the push is proposed and you run
  it, the same gate as any outward action.
- This is the module that makes "you own your data, and it survives" literally true rather than
  aspirational. Your vault is plain text and already rides your normal git backup; this extends the
  same guarantee to the hand-entered tables, the one part of the data plane a rebuild cannot recover.
- A dump is knowledge you guard; the live database is scratch that rebuilds around it. Keep the two
  apart: dumps live where you back things up, never in `store/`, which is local and unsynced by
  design.

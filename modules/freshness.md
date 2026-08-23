# freshness

> A standing check that tells you when a signal has quietly stopped arriving, before you notice
> the hard way.

**Contract:** Governance (read before the agent trusts a quiet source; it only reads and reports, and fixes nothing)
**You provide:** nothing.
**Depends on:** at least one signal module (there has to be something to watch).

## What your agent builds

- A tiny **declaration on each signal**, kept in `governance/` (hand-authored, read before the
  agent trusts a quiet source - that is what makes it governance and not vault knowledge): how
  often it should update (your calendar is pulled hourly, your book catalog only when you add a
  shelf), and whether it is machine-fed or something you enter by hand.
- A **check** you can run any time (and, if you like, on a schedule) that reads each signal's last
  update and flags anything that has gone quiet past its own cadence.
- **Coverage, not just arrival**, for any signal that lands raw and then derives something from it
  (a transcript that arrives, then gets extracted; a photo that lands, then gets tagged). Arriving
  is not the same as being processed: a raw file can sit on disk, registered by nothing, while a
  status that counts only the derived rows reads "all caught up." So the check also asks "did the
  processing keep up," and reconciles the drop folder against the derived store rather than trusting
  the store's own count. It flags on *age* (a capture untouched for days), not on a fresh arrival
  that has simply not been processed yet.
- A **clear read**: not "everything is configured" but "this actually arrived, that one has been
  silent for six days, and these three arrived but were never processed," so a dead sync, a revoked
  key, or a stalled processing step each surface as a line you can act on.

## The command

`/freshness` - check every signal against its cadence and report anything that has gone dark. (The
name is yours: a maturing Almanac tends to fold this into a single `doctor` health-check verb, the
established idiom, rather than a command of its own.)

## Notes

- This is the piece most home-grown systems skip, and it is the one that saves you. A pulled
  signal can stop arriving silently: the key expired, the sync died, the source moved. A check
  that only proves the *configuration* is fine will stay green while the *data* goes dark for
  weeks. This checks arrival, and processing, not setup.
- Distinguish an outage from a habit. A machine-fed signal going quiet is a problem to fix; a
  signal you enter by hand going quiet may just mean a slow week. Flag the first loudly; do not
  cry wolf about the second.
- It only reads and reports. Fixing a dead feed (re-authorizing, restarting a sync) is yours to
  do, with the agent's help.
- Where the per-signal declaration lives is a choice. A plain `governance/` file is the simplest
  start. Once your signals are typed objects, the stronger form is to declare the cadence + SLA on
  the signal itself as import-validated code, so an invalid declaration fails at build time instead
  of sitting unnoticed in prose; a scheduler and this monitor then read the one declaration rather
  than forking it. Both are governance (read before the agent trusts a quiet source); pick the one
  your system has grown into.

# 0008. Graduate co-authored writing to a collaboration repo, with the vault canonical

**Status:** accepted
**Module:** writing (with repos)

## Decision

A long-form piece lives as a solo draft in the vault (`writing` module). It graduates to a standalone
private repo under `repos/<slug>/` (a `repos` peer) on **one trigger**: a named outsider needs
sustained, back-and-forth write access to the piece and must not see the rest of the vault.
Accumulating assets or wanting version history are not triggers, because the vault provides both (it
is a git repo with binary assets); a single async editor pass is handled by folding pasted edits back
by hand. The graduated repo is a **time-boxed collaboration surface, not a new home**: the vault copy
stays canonical, the repo is authoritative only while co-editing is active, and the finished text is
folded back into the vault and the repo archived when it ends, tracked by a task that closes only on
fold-back. The repo carries a `README.md`, the manuscript (prose plus footnotes and a short sources
list as the portable citation source), and optional raw material; the rendered HTML, exported images,
and any generated bibliography are gitignored build outputs. No new module, store, verb, or automated
"publish a repo" action is added; graduation runs through the person's ordinary gated git operations
and the writing subagent.

## Why

The one thing a single-owner vault cannot do is give an outsider scoped write access to a single
file, so a co-author is the only reason to leave the vault, and per-piece repos (not one writing
monorepo) are what scope a collaborator to just their piece. Keeping the vault canonical preserves
durability: the finished piece always has a git-backed home and never ends up living only on the
publishing platform behind a stale pointer. Making the return the completion criterion, tracked as an
open task, is what makes "fold it back" actually happen, since publishing occurs outside the system
and nothing observes it. Reusing `repos` and `writing` rather than building a new module keeps this a
convention plus a lean template, in the spirit of the peer-folder `repos` shape (decision to keep
`repos` a folder, not automate it) rather than reviving a gated repo action.

## Stopping rule

Revisit if co-authoring becomes routine enough that the per-piece ceremony should be automated (then
weigh a minimal helper against the cost), or if it stays rare enough that fewer than a couple of
pieces ever graduate and the folded-back copies are missing (then demote this to a one-line note on
the writing card). It has been violated rather than outgrown if a graduated piece's finished text is
found living only in its repo or only on the publishing platform with no folded-back copy in the
vault, or if a store, a verb, or an automated repo-create action is built to run graduation instead
of the generic gated git operations.

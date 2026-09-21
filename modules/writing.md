# writing

> A place to draft long-form work in the vault, with your own record as raw material. A Signal
> (drafts land in your own vault) and an Action (publishing anywhere is proposed, never
> automatic).

**Contract:** Signal + Action (drafts land in your own vault; publishing anywhere is proposed, never automatic)
**You provide:** nothing (an optional publishing target if you want one).
**Depends on:** core only.

## What your agent builds

- A **drafting home** in the vault (for example `Reference/Writing/` or a `Writing/` folder), one
  markdown file per piece, so essays and posts live next to the notes they draw on.
- A **draft-and-edit loop**: the agent turns your notes and shorthand into prose, you revise, and
  it keeps your voice rather than flattening it into generic copy.
- A **review-as-you-go** step: a clean HTML render of a draft you can read on your phone before it
  goes anywhere.
- Optional **export** to a publishing target you name (a blog, a newsletter), prepared by the
  agent and posted by you.

## The command

`/writing` - start or continue a draft, or turn a set of notes into a first pass you can edit.

## Graduating a piece to a collaboration repo

Most writing is solo and stays a draft in your vault. Once in a while a piece gets **co-authored**,
and a co-author cannot be handed one file inside your private, single-owner vault. That, and only
that, is when a piece **graduates** to a standalone private repo under `repos/<slug>/` (a `repos`
peer, the same shape as any code project), joined back to the vault by its
`vault/Entities/Projects/<slug>.md` entity.

- **One trigger.** Graduate only when a named outsider needs sustained back-and-forth write access to
  the piece and must not see the rest of your vault. Accumulating images or wanting version history
  are NOT triggers: the vault already holds assets and, being a git repo, already has full history. A
  single editor who pastes edits back for you to fold in needs no repo at all.
- **The vault stays canonical.** Your `vault/Writing/<slug>.md` (and its `.html` render) is the
  durable record before and after. The repo is authoritative only while co-editing is active, then
  the finished text is folded back into the vault and the repo is archived. One writer at a time, so
  there is never a live conflict between the two copies.
- **The return is the completion criterion, and it is tracked.** Publishing happens on your
  destination (a Substack, say), outside the almanac, so nothing observes "done" for you. Open a task
  when the piece graduates that closes only when it is folded back and the repo archived, so a
  finished piece never ends up living only on the publishing platform.
- **The repo is lean.** A `README.md`, the `manuscript.md` (prose plus footnotes and a short sources
  list, which render anywhere and travel without a citation tool), and optional raw material. The
  rendered HTML, exported images, and any generated bibliography file are build outputs: regenerated
  on demand, never committed as sources.
- **No new machinery.** Creating the repo, committing, and opening pull requests run through the
  agent's ordinary gated git operations, and the drafting runs through this module's own subagent.
  Nothing here becomes an automated "publish a repo" action; the person creates and shares the repo.

## Notes

- Publishing is yours. The agent drafts, renders, and prepares; you personally decide what goes
  public and press the button. Nothing here posts on its own.
- Any publishing key lives in `config.yml` (git-ignored).

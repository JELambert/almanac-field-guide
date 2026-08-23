# notes

> A Surface: a comfortable app for reading and navigating your vault, without moving your data out
> of it or owning any of its own. Obsidian is the recommended starting point; any editor that opens
> a folder of markdown works.

**Contract:** Surface + Governance (a reader over the vault, and the owner of the vault's structure conventions: the folder taxonomy and the note-type schema, kept in `governance/`)
**You provide:** nothing (the recommended app, Obsidian, is free; you can pick another).
**Depends on:** core only.

## What your agent builds

- **A reader over your existing vault folder**, with no import and no second copy of your data. The
  recommendation is **Obsidian** (free, fully local, and the strongest at the markdown, wikilink, and
  graph-view model this vault is built for); the agent installs it and points it at your folder.
- **Or a different tool if you prefer one.** Because the vault is plain markdown, any editor reads the
  same files: Logseq, VS Code with a markdown and wikilink extension, iA Writer, or simply the editor
  you already use. You are choosing a window, not a new home for your data.
- **Sensible defaults you can change:** the daily note pointed at `Daily/`, `[[wikilinks]]` on, and
  the folders you care about surfaced first.
- **A light conventions pass** so the vault reads well: consistent frontmatter and cross-links between
  related notes. This pays off in any reader, and lights up the graph view in the tools that have one.
- **A small, curated set of free, local plugins** only where one earns its place (a calendar view, a
  cleaner daily-note switcher), each one you approve, none of them required.
- **Nothing changes about where your data lives.** The app is a lens onto the folder, not a home for
  it, so if you ever uninstall it your notes are untouched, because they were only ever markdown.

## The command

`/notes` - open (or set up) the vault in your reader and tidy the settings, links, and daily-note
wiring so it reads well.

## Notes

- We push you toward Obsidian because it is free, fully local, and the best fit for how this vault is
  built, but the module is the **capability** (a good window onto your files), not the vendor. If
  Obsidian ever changes its terms, or you simply prefer something else, you swap the reader and lose
  nothing, because the data never lived inside it.
- Keep whatever you pick a **local** reader over your files. Anything that syncs to or publishes from
  a third-party service (paid sync, web publishing) is your call to make, never a default; the vault's
  own backup is the git repo you control.
- **Renaming a hub note is safe with an alias.** A note carrying many `[[backlinks]]` (a top-level
  MOC, a heavily-referenced entity) can be renamed with `git mv` plus a frontmatter `aliases: [OldName]`,
  so every existing `[[OldName]]` link keeps resolving and no hand-written note has to be edited. Flip
  new references to the new name going forward and keep the alias as back-compat. This is the module's
  job because it owns the vault's link and naming conventions.

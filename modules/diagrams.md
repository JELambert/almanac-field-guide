# diagrams

> A Surface: turns a system, a process, or a tangle of notes into a clear picture. Your agent drafts
> diagrams (architecture, flow, entity-relationship, timeline) from what is already in your vault
> and other modules' stores, and keeps them as editable source, not screenshots. A diagram is a
> rendering of structure that already exists elsewhere, so this module owns no data of its own.

**Contract:** Surface (renders structure that already exists elsewhere, and owns no data of its own)
**You provide:** nothing (draw.io is free; a local export tool is optional).
**Depends on:** core only, and reads `aesthetic` for its house style. It reads best with `nouns` (to
diagram how your entities relate) and `verbs` (to draw the bridges between modules), but needs
neither to start.

## What your agent builds

- A habit of **drawing from your own material**: point it at a set of notes, a store's schema, or a
  process you described out loud, and it produces a diagram of it rather than making you sketch it,
  whether an architecture map, a flowchart, an entity-relationship graph, or a timeline.
- Diagrams kept as **editable source, not images**: a `.drawio` (draw.io) file or a fenced Mermaid
  block, so the picture is versioned, diff-able, and re-openable, with a rendered `.svg` or `.png`
  beside it for reading. It lives with whatever it describes: a module's own architecture diagram in
  `modules/<name>/docs/`, colocated with that module; a system-level picture in
  `vault/Reference/diagrams/`; a diagram that illustrates one note next to that note.
- A **local render step** so a diagram can be exported headlessly and dropped straight into a note
  or the `web` surface, with no manual screenshotting.
- A **house style** you set once (palette, fonts, box shapes) so every diagram in your vault looks
  like one system instead of a pile of one-offs. **The gate lives in the skill, not in memory:** the
  `/diagrams` skill reads `governance/aesthetic.md` as its first step, loading that style before it
  draws anything, so a diagram inherits the palette and box shapes without you or the agent ever
  having to say "follow the aesthetic."
- Diagrams that **stay honest**: when the thing they describe changes, the agent edits the source and
  re-exports, so a diagram is a live view of the system rather than a stale drawing from months ago.

## The command

`/diagrams` - draw a new diagram from notes, data, or a description, or update an existing one and
re-export it.

## Notes

- Source first, image second. The `.drawio` or Mermaid text is the artifact you keep; the `.svg` is
  only the readable copy. That is what makes a diagram maintainable instead of a dead screenshot.
- It draws only structure it can actually see. A diagram of your architecture comes from the modules
  and files that exist, so it stays a description of the system rather than an aspiration.
- This is the same practice the field guide itself runs on:
  `vault/Reference/diagrams/architecture.drawio` exported to SVG next to
  `vault/Reference/ALMANAC.md`, so you are adopting a habit the project already uses on itself.

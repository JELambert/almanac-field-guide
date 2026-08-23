# aesthetic

> One governed place for how everything looks (palette, type, spacing, diagram style), so every
> visual surface renders like one system instead of picking its own colors.

**Contract:** Governance (read before any visual renders; it governs look, not pixels, and renders nothing itself)
**You provide:** nothing.
**Depends on:** core only.

## What your agent builds

- An **`aesthetic.md`** in `governance/` (hand-authored, read before any visual renders - that is
  what makes it governance and not vault knowledge), grown from the seed that ships at
  `governance/aesthetic.md`, next to `semantic.yml` and `MODULE_SPEC.md`. It names, in one place, the
  **color palette** (light and dark), the **typography** (fonts and a small scale), the **spacing**
  rhythm, and the **diagram house style** (box shapes, the color family, fonts, separators), so
  nothing is invented fresh per surface.
- **The gate lives in the skill, not in anyone's memory.** The `/web` and `/diagrams` skills read
  `aesthetic.md` as their *first step*, which loads automatically the moment the skill runs, so a page
  or a diagram inherits the palette, type, and box style without you or the agent ever saying "follow
  the aesthetic." Where a rule can be checked mechanically (a hook that flags a visual whose colors
  fall outside the palette, the way the no-em-dash hook blocks em dashes on every write), that hook is
  the enforcement; the prose here is only the fallback.
- A short **chart and dataviz note**: whatever a surface plots draws from the same accent family the
  diagrams use, so a bar chart and an architecture box read as one system, not two.
- The standing **aesthetic direction** ("want to read, not have to") kept in one place, so a new
  surface starts from the same intent as the old ones instead of relearning it from scratch.
- A **write-back loop**: your reactions ("too busy", "wrong blue", "that chart's too loud") become
  recorded preferences here, the same way a settled metric gets written to `semantic.yml`.

## The command (optional)

A Governance module computes and mutates nothing, so it rarely needs a command of its own: the file
is read directly by the gating skills (`web`, `diagrams`) and grown by a `semantic.yml`-style
write-back. If you want one anyway, `/aesthetic` can show the governed palette, type, and diagram
style, add or correct a preference, or check that a surface you just built reads from here before
rendering, but treat it as convenience, not the gate. The gate is the skills reading this file.

## Notes

- It renders nothing itself. It governs *look*, not pixels: `web` and `diagrams`, and any agent
  drawing a chart, are what actually paint something, and they do it by reading this file first.
- It is `semantic`'s visual sibling, and `principles`'s: `semantic` governs what your data means,
  `principles` governs how the agent behaves, `aesthetic` governs how things look. Same shape,
  different facet, same reason it exists: one governed answer instead of a fresh guess every time.
- Most modules only have dependencies pointing away from them. This one is depended on: `web` and
  `diagrams` both read it before they render, and any module you add later that produces a visual
  should too.
- Start tiny, the way `semantic.yml` does. The seed already documents this field guide's own house
  style (its palette, its diagram conventions), so you have a working example before you tailor a
  single value to your own taste.

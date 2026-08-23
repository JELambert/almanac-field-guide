# aesthetic.md - the governed design system

One place that says what your almanac's visuals look like: the palette, the type, the spacing, and
the diagram house style, so `web`, `diagrams`, and any agent-drawn chart render as one system
instead of each guessing its own blue. This file is read before a visual renders, never after; it
does not transform or interpret your data.

This is a starter, and it is not invented. It documents the field guide's **own** house style, taken
straight from the two visual artifacts that already exist here: `vault/Reference/guide.html` (the
palette, type, and spacing) and `vault/Reference/diagrams/architecture.drawio` (the diagram house
style). Grow it the same way `semantic.yml` grows: when something looks wrong ("too busy", "wrong
blue"), settle the correction and write it back here.

## Color palette

**The field guide author's own starting palette.** The hex values below (light and dark alike)
are mine, pulled straight from `guide.html`, not a neutral default. Your agent replaces these
during setup with yours: three short questions in `SETUP.md` (warm or cool, light-first or
dark-first, one accent color), then the values below get rewritten to match.

### Light (the field guide's actual palette, from `guide.html`)

| Token | Hex | Role |
|---|---|---|
| `--paper` | `#F2E9D3` | Page background |
| `--paper-deep` | `#E7DAB8` | Recessed background: code chips, callout fill |
| `--card` | `#FAF5E6` | Elevated surface: figures, spec cards |
| `--ink` | `#2A2013` | Body text (foreground) |
| `--ink-soft` | `#6E5D45` | Secondary text: captions, the lede, muted labels |
| `--rule` | `#CBBA90` | Borders, dividers, underlines |
| `--green` | `#3E5B37` | Primary accent: links, headings, the eyebrow, numbered steps |
| `--rust` | `#93402C` | Secondary accent: callouts, emphasis inside `<strong>` |

### Dark (a first companion, not yet built anywhere)

`guide.html` only defines the light palette above; nothing in this repo has a dark mode yet. The
values below are a first pass in the same hue family (warm paper, the same green and rust accents,
lightened for contrast on a dark background), the way this file is meant to grow: treat it as a
draft until a real `web` build exercises it and you report back what looks wrong.

| Token | Hex | Role |
|---|---|---|
| `--paper` | `#1B160E` | Page background |
| `--paper-deep` | `#14100A` | Recessed background: code chips, callout fill |
| `--card` | `#241D12` | Elevated surface: figures, spec cards |
| `--ink` | `#EDE4CC` | Body text (foreground) |
| `--ink-soft` | `#B3A386` | Secondary text |
| `--rule` | `#4A3C26` | Borders, dividers |
| `--green` | `#7FA872` | Primary accent (lightened for dark-background contrast) |
| `--rust` | `#D68562` | Secondary accent (lightened for dark-background contrast) |

## Typography

Two font stacks, both system-first (no web font to load):

- **Serif** (body copy): `"Iowan Old Style", "Palatino Linotype", Palatino, "Book Antiqua", Georgia, serif`
- **Mono** (labels, code, the eyebrow, numbered-step badges): `ui-monospace, "SF Mono", "Cascadia Mono", "Segoe UI Mono", Consolas, "Liberation Mono", monospace`

A small scale, not a sprawling one:

| Use | Size | Notes |
|---|---|---|
| Body text | 18px / 1.68 line-height | Serif, `--ink` |
| `h1` | 2.35rem (1.9rem under 480px) | Weight 600, tight letter-spacing |
| Lede / dek | 1.22rem, italic | `--ink-soft` |
| `h2` | 1.32rem | Weight 600, preceded by a short 38x3px `--green` rule |
| Eyebrow / small caps | 0.72rem, mono | Uppercase, letter-spacing 0.16em, `--green` |
| Captions, fine print | 0.72-0.95rem | `--ink-soft`, often italic |

## Spacing

- Content column: max-width 700px, centered, padding 64px top / 24px sides / 96px bottom (tightens
  to 44/18/72 under 480px).
- Paragraph rhythm: 16px bottom margin.
- Section rhythm: 52px above an `h2`, so a new section reads as a clean break, not a crowded one.
- Card and figure padding: 16-18px, with a 6-8px border radius.
- Component gaps (a grid of cards): 12px.

## Diagram house style (from `vault/Reference/diagrams/architecture.drawio`)

- **Shape:** rounded rectangles by default (`rounded=1;whiteSpace=wrap;html=1`). A cluster of related
  boxes sits inside a `swimlane` container with a plain gray header, not a second nested box style.
- **Color family:** a pastel fill paired with a darker stroke of the same hue, one hue per category
  so a reader tells categories apart at a glance:
  - Blue: fill `#dae8fc`, stroke `#6c8ebf`
  - Green: fill `#d5e8d4`, stroke `#82b366`
  - Purple: fill `#e1d5e7`, stroke `#9673a6`
  - Orange: fill `#ffe6cc`, stroke `#d79b00`
  - Yellow: fill `#fff2cc`, stroke `#d6b656`
  - Gray (neutral or annotation, sometimes dashed): fill `#f4f4f4` / `#f5f5f5` / `#f8f8f8` / `#eeeeee`,
    stroke `#666666` / `#999999` / `#cccccc`
  - Plain framing box: fill `#ffffff`, stroke `#666666`
- **Fonts:** Helvetica (drawio's default; no `fontFamily` override in use). Sizes run small: 18 for a
  diagram title, 13 for a swimlane header, 11-12 for a node's body text, 10 for a small edge label.
  Label color is a dark gray (`#333333`-`#666666`), never pure black; a highlighted annotation can
  take a matching-hue label color (for example `#6a4a86` on a purple note).
- **Separators:** within a label, related items are joined with a middot (`·`) rather than a comma
  list - for example `SIGNAL · data in` or `gmail · calendar · tasks`.
- **Edges:** orthogonal routing (`edgeStyle=orthogonalEdgeStyle;rounded=1`), a white label background
  so text never fights the line it crosses, and a dashed gray stroke for a looser or optional
  relationship rather than a solid one.

## Chart and dataviz

When a surface plots a chart (a bar, a trend line, a stat tile), it draws its categorical color from
the same family the diagrams use above (blue, green, purple, orange, yellow), not a fresh palette
invented per chart, and it stays legible in both the light and dark palettes above. This is the same
principle the `dataviz` skill teaches generally: one consistent system, swapped for your own hues
rather than a generic default; here, "your own hues" already means the family above.

## The standing aesthetic direction

**Want to read, not have to.** A visual earns attention instead of demanding it: a calm palette, one
accent doing the pointing rather than five competing ones, generous whitespace, real content over
decoration. This is the standard `guide.html` already holds itself to, and it is the standard every
surface built from this file should meet, not a higher bar reserved for the guide alone.

## How this grows

Add to this file the same way `semantic.yml` grows: one settled preference at a time, written down
the moment you say "too busy" or "wrong blue" and the two of you settle on the fix, so the next
surface starts from the correction instead of repeating the mistake.

# 0004. The four-plane file layout

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** CLAUDE.md

## Decision

Every file lives in exactly one of four planes, by location: `vault/` (knowledge), `modules/`
(capability), `governance/` (rules), `store/` (data). This is literal in the skeleton repo, real
top-level folders, not a metaphor. Location is classified separately from the four contracts that
say what a module does: where a file lives and what its module does are answered independently. When
it is not obvious which plane a file belongs to, ADR 0005's read-to-act versus read-to-know test
settles it: governance if the agent reads the file before acting, vault if the file is read to know.

## Why

Without a separate location classification, "what a module does" and "where its files sit" would collapse into one
decision, and a module that spans multiple concerns (its code, its data, its notes, its rules)
would have no principled way to distribute its own files; every project would improvise a
slightly different folder shape. Making the plane literal, four real folders, one artifact one
home, means a new file always has an obvious address, and that rule is enforceable just by
looking at which folder something landed in.

## Stopping rule

Revisit if a file genuinely needs to live in two planes at once, not merely be referenced from
two places, or a fifth kind of file recurs that does not fit knowledge, capability, rules, or
data. If that happens, either accept a documented exception in the plane table in `CLAUDE.md`, or
add a fifth plane there and in `vault/Reference/ALMANAC.md`.

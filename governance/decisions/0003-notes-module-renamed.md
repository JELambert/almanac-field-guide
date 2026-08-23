# 0003. The obsidian module renamed to notes

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** notes

## Decision

The module is named for the capability it gives you, a comfortable reader over your vault, not
for the vendor: `notes`. Obsidian is the recommended default; any tool that opens a folder of
markdown is a valid substitute.

## Why

Naming the module `obsidian` would tie a core capability's identity to one company's product. If
Obsidian changed its terms, its pricing, or simply stopped being the best fit, every reference to
the module, the `/obsidian` command, the catalog entry, the folder, would either be wrong or need
a rename that ripples through the guide. Naming it for the job it does keeps the capability's name
stable even when the recommended tool underneath it changes.

## Stopping rule

Revisit if a different local, free, markdown-native reader clearly overtakes Obsidian as the best
default, or Obsidian stops being free and local. If that happens, swap the recommendation inside
`modules/notes.md` and `SETUP.md`; the module name itself does not need to change, that is the
point of naming it for the capability rather than the vendor.

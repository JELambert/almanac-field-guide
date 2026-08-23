# 0001. The four-contract model

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** MODULE_SPEC

## Decision

A module is classified by what it DOES, not by what kind of data it holds. There are four
contracts, and a module can fulfill more than one: Signal (owns a store, lands data in it),
Surface (reads the stores, shows or reaches your vault, owns nothing), Action (an effect out in
the world that also writes its result back into a store), and Governance (read before the agent
acts; does not transform or interpret your data). Email, for example, is a Signal and an Action.

## Why

The earlier scheme sorted modules into content buckets, Signals, Domains, Surfaces, grouped by
what kind of data a module held. That forced every module into one bucket even when its real
behavior spanned more than one: an email module both ingests (a Signal) and sends (an Action), and
the bucket scheme had no honest place to say both at once. It also had nowhere to put a module
like `semantic` or `principles`, which holds no data at all. Classifying by behavior instead of
content lets a module declare every contract it actually fulfills, and gives governance modules a
home in the same scheme rather than a bolted-on exception.

## Stopping rule

Revisit if a real module needs a fifth contract that Signal, Surface, Action, and Governance
cannot express, or if two contracts turn out to always travel together, making the split
cosmetic rather than load-bearing. If that happens, either add the fifth contract to
`governance/MODULE_SPEC.md` and the catalog table in `README.md`, or fold the always-paired
contracts into one.

### Addendum, 2026-08-17

Checked the stopping rule's always-paired clause against the catalog: across every module in it,
Action never appears alone, it is always paired with Signal. That pairing is not a coincidence to fold
away, it is structural. Action's own definition, an effect out that also writes its result back
into a store, requires a store to write into, which is what Signal is. The contracts stay four.

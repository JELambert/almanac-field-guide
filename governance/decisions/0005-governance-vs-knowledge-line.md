# 0005. The governance-vs-knowledge line

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** MODULE_SPEC
**Amended by:** the live almanac's ADR 0004 (ADRs live in the governance plane), which ratified this placement.

## Decision

`governance/` holds only what the agent reads BEFORE it acts: self-documenting operative rules
(`semantic`, `principles`, `verbs/`, `MODULE_SPEC.md`). `vault/` holds what you read to KNOW
(daily notes, entities, diagrams, guides). The test is read-to-act versus read-to-know.
A process like `process-day` is three separate artifacts under this rule, never one write-up: its
recipe lives in `governance/verbs/`, a diagram of it lives in `vault/Reference/diagrams/`, and the
decision to build it lives in `governance/decisions/`.

The decisions register is the one deliberate governance-plane member among what might read as
knowledge: an ADR carries a dated stopping rule that is consulted before acting, to decide whether
a rule still holds and, if not, exactly what to unwind. So the short record and its stopping rule
live in governance/decisions/, beside MODULE_SPEC and principles; a decision's long narrative why
can still live in vault/Reference/ when it is worth writing at length.

## Why

Without this line, "governance" tempts you to also dump the human-readable explanation of a rule
next to the rule itself, producing either a governance file bloated with prose the agent does not
need in order to act, or a vault note that quietly becomes the operative source of truth and
breaks the promise that governance is read before acting. Splitting on the read-to-act versus
read-to-know test keeps governance files short and machine-actionable, and keeps the vault the
place for narrative and the why, with no duplicated write-up between the two.

## Stopping rule

Revisit if a governance file grows so much explanatory prose that it stops being something the
agent can read fast before acting, or a vault decision or diagram starts being the thing the
agent actually consults mid-action rather than a record it reads to know. If that happens, split
the offending file along the same test: move the acted-on part into `governance/` and the
explanatory part into `vault/Reference/`.

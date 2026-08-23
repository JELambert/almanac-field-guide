# Module shape

This is governance: read it before building a module, not after. It gives the exact form every
module takes. The why behind that form lives in `vault/Reference/ALMANAC.md`: a module's
**contract** is what it DOES (Signal, Surface, Action, Governance), and its **plane** is where its
files LIVE (`vault/`, `modules/`, `governance/`, `store/`). This file is the operational half: how
to write the card, and which contract to declare.

Every module starts as **one short markdown file**, the blueprint card at `modules/<name>.md` in
this guide's catalog. When someone builds it, that card seeds a **self-contained folder in the
capability plane**, `modules/<name>/`: the module's adapter code, a copy of the card, and its own
`/<name>` skill, together, so the whole capability can be found, read, and removed in one place.
Keep the card itself a blueprint, not an implementation: enough for a capable agent to build it for
the person, no more. Same five parts every time.

```markdown
# <name>

> One sentence on what this module gives you.

**Contract:** Signal | Surface | Action | Governance (name every contract it fulfills).
**You provide:** the account, key, or input the person needs to supply (or "nothing").
**Depends on:** other modules this needs first (or "core only").

## What your agent builds

Three to six short bullets describing what Claude Code sets up when the person adds this module.
Describe intent, not code. The person's own agent fills in the specifics for their machine,
their keys, and their preferences.

## The command

`/<name>` - one line on what running it does day to day.

## Notes

Optional. Any decision the person should make, or anything the agent must never do without
asking (send, delete, spend, publish).
```

Rules for every module:

- **Say which contract it fulfills.** A module is classified by what it DOES, not by where it
  lives. Every module is a **Signal** (owns a store and lands data in it: a Signal lands new
  information from outside, and a store that is only a derived lookup rebuilt from existing notes
  or data does not make its module a Signal), a **Surface** (reads the stores and shows or reaches
  them, owning no data and writing nothing), an **Action** (an effect out in the world that also
  writes its result back into a store, with anything irreversible proposed then confirmed), a
  **Governance** module (read before the agent acts, and does not transform or interpret your
  data), or a combination. Most are a Signal. Make it clear in the one-line summary, and name the
  second contract when a module fulfills more than one (email is a Signal and an Action).
- **One card, one folder.** The card lives in this catalog at `modules/<name>.md`. The built module
  lives in the capability plane as one self-contained folder per module, `modules/<name>/`, holding
  its adapter code, a copy of this card, and its own `/<name>` skill together. Never split a
  module's code from its card, and if the module is (also) a Governance module, its operative rules
  still live in the governance plane, not buried in the card alone.
- **Blueprint, not build.** Short. The recipient's agent does the real work.
- **Plain files first.** Prose and links land in the vault, the knowledge plane, as markdown;
  tabular data lands in a small local SQLite table in the data plane, `store/`, that the `datasette`
  module can browse. Nothing lives in a service you cannot read from disk.
- **Define metrics once.** If your module reports a number over a period (a weekly total, a
  monthly average, a category sum), define that metric and the window it covers in the governance
  plane's `governance/semantic.yml` rather than computing it ad hoc in prose. That is what keeps
  "this week" the same Monday-to-Sunday dates no matter which module or session answers, and it is
  why the `semantic` module exists.
- **The person owns the irreversible.** Anything that sends, deletes, spends, or publishes is
  proposed by the agent and done by the person. Say so where it applies.
- **Keys in config, and only for data.** Secrets go in `config.yml` (git-ignored, at the almanac
  root). A key unlocks a data source (mail, bank, calendar), never a model. No module embeds a model
  SDK or calls a model itself; the intelligence is the agent in the session, which is what makes a
  module something the person can hand off and still understand.
- **No real personal data** in the blueprint. Examples are generic.

## Where a new artifact goes

"One artifact, one home." Place a thing by what it IS, not by the folder you happen to be standing
in. The four planes answer the top-level question (`vault/` knowledge, `modules/` capability,
`governance/` rules, `store/` data); inside the governance plane, route by the KIND of rule.

**The line test.** A plane, a folder, or any split earns its nesting cost only if the two sides
differ on a real axis: durability (survives forever vs regenerable), trust (you-authored vs
agent-generated), churn (stable vs hourly), audience (read to KNOW vs read to ACT), or sync
(portable and backed up vs local scratch). A split that separates same-from-same is dead weight:
collapse it. This is why the planes are what they are, and it is the test for any new folder or
nesting layer. In particular the vault itself takes no extra nesting layer: its top level IS the
knowledge, because a subdir that separates content from content passes none of these axes.

The durable-vs-staging split (a real axis: churn and lifecycle) is enforced at WRITE time, not by
cleanup after: a module's machine working-output (run scratch, `_pending/` queues, first drafts)
is written to a working area under `store/`, never into the vault, so the knowledge plane stays
durable knowledge only. `vault/Inbox/` is a bounded promotion queue, never a permanent home.

| What you are adding | Where it goes |
|---|---|
| A module's own capability (a Signal, Surface, or Action) | `modules/<name>/` (adapter code + card together) |
| A module's own architecture diagram | `modules/<name>/docs/` (draw.io source + exported SVG), colocated with the module |
| Durable prose or knowledge (a guide, a spec, a note) | `vault/` |
| Tabular data a module owns | `store/<name>.db` (one table, or a small justified cluster) |
| A behavior rule (how the agent acts) | `governance/principles.md`, as a row indexing the rule to its mechanism |
| A cross-module process or contract (a bridge that joins modules on a key) | `governance/verbs/<name>.md` |
| A metric or a period (a counted or aggregated number over a window) | `governance/semantic.yml` |
| A look rule (palette, type, spacing, diagram style) | `governance/aesthetic.md` |
| A load-bearing decision (why the shape is this way, with a dated stopping rule) | `governance/decisions/`, one dated record plus its registry row |

A thing that is really two things lands in both homes: a behavior rule indexes into `principles.md`
AND its process is written as a `verbs/` contract. Place by this table, not by whatever file is
nearest; matching the neighbors is how a divergence propagates. This table is kept identical in
concept in a built almanac's own `governance/MODULE_SPEC.md`; a change to the plane or
governance-routing model lands in both, never one alone.

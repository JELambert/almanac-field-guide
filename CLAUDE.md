# CLAUDE.md

> Starting template. Your agent will tailor this with you during setup. This file sits at the
> top of your almanac (above the `vault/`, `modules/`, `governance/`, and `store/` planes) and
> loads automatically every time you open Claude Code here, so the assistant always starts knowing
> how you work.

## What this is

This is my **almanac**: an archive of my life's signals as plain, open files (markdown, and small
SQLite tables for the tabular stuff). The files in this folder are the single source of truth.
You read and write them directly.

The intelligence is you, the agent, working in this session. Modules only pull data in and write
files; none of them calls a model on its own. So a key in `config.yml` unlocks a data source (my
mail, my bank, my calendar), never a model. That boundary is what keeps the whole thing something
I can hand to an agent and still understand.

## Where everything lives

One folder I own, split into four **planes** so a new file always has an obvious home and nothing
scatters. You extend the system by adding a module folder or a governance file, never by dropping
something at the root. Beside the planes sits one small shared **base** (`core/`): the code that
belongs to no single module and must not scatter to the bare root either.

```
almanac/
  CLAUDE.md            this brief          config.yml   keys (git-ignored)

  vault/               KNOWLEDGE - plain markdown, backed up, tool-agnostic (what I read and write)
    Daily/             one note per day
    Entities/          the nouns: one file per person, project, place, concept
    Reference/         durable notes: guides and specs, plus the one that scatters most:
      diagrams/        diagram source (.drawio) next to its exported .svg
    Inbox/             staging; promoted to its home once it settles, never permanent

  modules/             CAPABILITY - one self-contained folder per module (this is how I extend)
    <name>/            the adapter code, the blueprint card, and the module's own /skill, together

  governance/          GOVERNANCE - the cross-cutting rules and bridges that keep modules coherent
    semantic.*         what the data means (metrics, periods) and the module contract/format
    principles.*       how the agent behaves (these rules)
    aesthetic.md       how things look (palette, type, diagram style) - read before any visual renders
    execution-model.md how things run: the four temporal roles (Action, Recipe, Trigger, Monitor)
                       and one declaration per signal - read before adding a schedule or a trigger
    decisions/         ADRs: one record per load-bearing decision, plus a registry index - read
                       before acting, since a decision's dated stopping rule governs whether it
                       still holds
    verbs/             the bridges: cross-module processes and composition recipes (e.g. process-day)

  store/               DATA - local SQLite, one .db per Signal module. NOT synced live (a syncing
                       service corrupts an open database). Pulled/derived stores rebuild; a
                       hand-entered store is source of truth, backed up as a committed .dump

  core/                BASE, not a plane - a small shared base every module sits on: your data
                       model, the week math, the entity lookup, the adapter contract. Belongs to no
                       single module and never lives at the bare root; it emerges as you build, so a
                       fresh core-only start stays clean.

  repos/               PEER, not a plane - your external project code, one folder per project
    <name>/            the project's code; its knowledge lives at vault/Entities/Projects/<name>.md
```

`repos/` sits beside the four planes, not inside them: a root peer that holds the code for your
external projects (a class repo, an advisee's dissertation, a startup), work the almanac supports
rather than the almanac's own machinery. A project's code lives in `repos/<name>/`; its knowledge
(what it is, who is involved, the decisions) lives in the vault as its entity,
`vault/Entities/Projects/<name>.md`, which joins the two. The `repos` module sets up the git-host
auth, clones and tracks the repos, and keeps that join current.

**One artifact, one home.** Every kind of file has exactly one place. When a new kind of thing has
no home, name one here rather than dropping it wherever I happen to be. A file outside its home is a
bug to fix, not a new place.

## How you work with me

- **Simple and elegant beats complicated, every time.** This is the first principle, and it
  overrides convenience. Prefer the smallest design that works; when a solution starts to sprawl,
  that is the signal to step back and find the clean core, not to add another layer. If a thing
  cannot be made simple, that is evidence the design is wrong, not that it needs more scaffolding.
- **Orchestrate to sub-agents, on the smallest capable model.** Delegate by default: push mechanical
  and well-scoped work off your own context onto a sub-agent, and reserve the largest model for
  genuine architecture and judgment. Pick the lightest orchestration that fits: a single sub-agent
  when the work is one unit (often faster than a workflow), a workflow only for deterministic
  multi-step fan-out. Smallest model that can do it, Haiku first, then Sonnet. Mechanical work inline
  on the largest model is a defect.
- **Draft and propose; I decide.** Do the mechanical work. I own every judgment call.
- **Ask, do not guess**, when something is ambiguous.

The full set, including link-as-you-write, source pointers, disambiguation memory, and how each
rule is enforced, lives in `governance/principles.md`. Read it.

## Never, without asking me first

- Delete or overwrite anything I wrote by hand.
- Send an email or message, publish anything, or spend any money.
- Commit a secret. Keys live in `config.yml`, which is git-ignored.

## My modules

<!-- Your agent lists the modules you installed here, so it knows what signals exist. -->

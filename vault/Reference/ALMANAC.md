# ALMANAC.md - the architecture

This is the shape of the whole thing, on one page. The root `README.md` tells you how to use it and
`governance/MODULE_SPEC.md` gives the exact form a module takes. This file is the why: the small set
of pieces, and the reason they compose into something powerful without turning into a tangle.

## The one idea

Your data lives as plain, open files in a folder you control: markdown for prose and the links
between people and projects, small SQLite tables for the signals that want to be counted and
filtered, and ordinary YAML, JSON, and HTML for the rest. Not inside an app, not behind
someone's export button, and every one a format you can open without these tools. Because it is
plain files on your disk, an AI assistant reads and writes them directly, with no connector and
nothing to sync. If every tool in this guide vanished tomorrow, you would still have all of it,
because it was only ever open files you own. Everything below is in service of that.

## Planes and contracts

**The plane: where does a file live?** Four of them, and every file has exactly one.

- `vault/` - knowledge: your markdown record.
- `modules/` - capability: one self-contained folder per module.
- `governance/` - rules: the cross-cutting definitions everything else reads.
- `store/` - data: local SQLite, one `.db` per Signal module.

Beside the four planes, and not one of them, sits one small shared **base**, `core/`: the code every
module rests on but no single module owns (the data model, the week and period math, the entity
lookup, the adapter contract). It never lives at the bare root and never inside a module, and it
emerges as you build rather than being laid down up front.

**The contract: what is a module allowed to do?** Four of them, and a module can fulfill more
than one.

- **Signal**: owns a store and writes to it.
- **Surface**: reads the stores; never writes.
- **Action**: acts on the world, behind a confirm-gate for anything irreversible.
- **Governance**: read before the agent acts; mutates nothing.

A single module's pieces can span every plane while it fulfills one contract: its blueprint card
and code sit in `modules/`, the data it lands sits in `store/`, the notes and diagrams about it
sit in `vault/`, and any rule it obeys sits in `governance/`.

## How you build it

You do not build all of this at once. You start with the **core**: a `CLAUDE.md` at the root, the
knowledge plane (`vault/`: a folder of `.md` files that is the single source of truth), and a
governance seed (`governance/`: starter `semantic.yml`, `principles.md`, and `aesthetic.md`, each
grown into a full system later by its own module). You already have a working, AI-queryable record
of your life at that point. The other two planes, `modules/` and `store/`, come alive as you add
modules. And you do not run an installer: you hand this repo to your own
agent and describe what you want in plain English, and it reads the brief, interviews you, and
assembles your core and chosen modules for your machine, your keys, your preferences. Letting it
run your own setup is the first turn of the loop you use forever after: describe, review, approve.

## The four contracts

Every module is the same blueprint card, and what classifies it is the **contract** it fulfills.
There are four, and a module can fulfill more than one:

- A **Signal** owns one store and lands data in it. It reads from a source and writes the result
  where it belongs: prose and links as markdown, tabular data as a small local table, with any key
  kept in `config.yml` (git-ignored). The source can be a connected feed (a key pulls your mail) or
  your own hand (you photograph a shelf); the contract is identical, and how the store gets filled
  is just a property of the signal, not a different kind of module.
- A **Surface** reads the stores and shows or reaches your vault. It owns no data and writes
  nothing, which is exactly why a surface can never corrupt what a signal owns.
- An **Action** produces an effect out in the world (a drafted or sent email, a created calendar
  event, an added task, a published post) and writes the result back into a store, so the almanac
  records its own actions and not only the world it observes: the sent mail lands in the mail store,
  the new event in the calendar store. It rarely stands alone; it rides on a signal module (your
  email both ingests and sends, and the send becomes a new row). Its one hard rule is the stance
  below: anything irreversible is proposed by the agent and done by you.
- A **Governance** module is read before the agent acts, and governs meaning, structure, rules,
  look, and freshness. It does not transform or interpret your data.

Same move every time, and the reason ten modules stay ten simple modules: each is just a
declaration of which of the four contracts it fulfills.

## Why the uniform shape stays simple as it grows

Adding a capability is always the same move: one more blueprint card of the same five parts, one
more adapter that lands its signal the same way, one more `/command`. Ten modules are not ten
times as complex as one, because none of them special-cases the others; they meet in the vault
as files, and their tables can be queried together when you want a cross-source answer, through a
small shared lookup rather than by one module reaching into another. This is also the test. If some new thing cannot be expressed as a clean
module of this shape, that is the signal that the design has drifted toward complexity, and the
fix is to reshape it until it can, not to bolt on an exception.

## The data model

Two kinds of store, chosen by what the data is. Prose, decisions, and the links between people
and projects live as **markdown** in the vault, the knowledge plane, because that is what reads
well and links naturally. Tabular signals (transactions, health metrics, a book catalog,
timestamped places) live in **local SQLite tables** in the data plane, `store/`, one `.db` per
Signal module, because rows want to be counted, filtered, and summed. Both sit on your own disk,
and both are open formats you can read without any of these tools: the `datasette` module gives
you a browsable window over the tables, and the markdown opens in any editor or through the
`notes` or `web` surfaces. The code that fills a table, a module's adapter, lives with the rest of
that module in the capability plane, `modules/<name>/`, next to its blueprint card and its own
`/skill`.

One rule keeps the tables from tangling as they multiply: **one module, one table, and no module
reads another module's table directly.** When two signals need to meet (which person is behind
this phone number, this handle, this email), they meet through a small shared lookup, not by one
adapter reaching into another. That single rule is why ten modules stay ten simple modules
instead of one knot. The dependency direction is just as simple: the shared base sits beneath the
modules and imports nothing above it, and modules never import each other's code, meeting only
through that shared lookup (the nouns) or a named `verbs/` recipe.

Two smaller notes, because a real system grows them and a guide that omits them sets you up to be
surprised. Some tables are **derived**: a rebuildable projection of markdown or another table,
kept for fast analysis and safe to delete because it regenerates. And some work is **queued**:
when the agent has more to synthesize than one session holds, it leaves the job as a plain file
to finish later. Neither is a third source of truth; both are conveniences over the two real
stores.

**Name your metrics and periods once, in a governed file.** A number without a stated period is
not a number: "this week" has to mean the same Monday-to-Sunday dates every time, or a trailing
seven days reported as "the week" will quietly lie. The fix is a small **`semantic.yml`** that sits
in the governance plane, `governance/` (hand-authored, version-controlled with the rest of the
repo, not left in the disposable store) and says, in one place, what each metric means, how it is aggregated,
and what window it covers: define "this week" and "dining spend" once, and every session reads the same
definition instead of re-deriving it and drifting. Write it in the shape of the open semantic
standard **[Apache Ossie](https://ossie.apache.org/)** (metrics, dimensions, and the period each
metric covers, as plain YAML), so the file is a recognized, portable format rather than a private
scribble, and so it can graduate into the full `semantic` module (real governance, and a path into
any Ossie-aware tool) the day you want it. This is the whole of what heavyweight "semantic layers"
are for, kept as a small file you own: no runtime, no service, just a governed definition the agent
honors.

## Governance: the layers that keep it coherent

A few modules do a different job from the rest: they pull in no signal and open no surface, but
govern how everything else fits together, which is what lets the catalog grow without tangling.
Three govern the **data**. `semantic` is the `semantic.yml` above grown into a full catalog: the
shape and meaning of every module's data, and what each metric covers. `nouns` is the shared lookup
made first-class: every person, project, place, and concept as one canonical entity, with the
many-to-many links between them, the node a cross-module answer lands on. `verbs` is the named
recipes for joining two or more modules into one answer (a meeting from calendar, mail, and
messages), the joins no single module holds.

Two more govern the **system itself**. `decisions` records why the system is shaped the way it is,
each load-bearing choice carrying a dated stopping rule for when to revisit it and how to unwind it.
`principles` records how the agent should behave, preferring a mechanism over a memory wherever a
rule can be enforced rather than merely remembered; the stance below is its seed. One governs how it
**looks**: `aesthetic` is the design system, palette, type, spacing, and diagram house style, that
every surface and diagram reads before it renders, so a chart, a web page, and a diagram all look
like one thing instead of each guessing its own blue. And two watch the data plane from opposite ends of a
store's life: `freshness` watches that the signals keep arriving, alarming when a feed that should be
steady goes quiet, so a silent store is noticed rather than mistaken for an empty one; `backup`
watches that the data you cannot rebuild (everything you enter by hand) is snapshotted somewhere it
survives a lost disk, rather than left in a single local file. None of these governance modules
rewrites what a signal owns: they are read before the agent answers, writes, or renders (and where
`backup` copies a store out to keep it safe, it changes nothing in the original), so the same number,
the same person, the same look, and the same rule come out the same way every session.

## Where it all lives

Everything is one folder you own (`almanac/`, a git repo), split into four planes so every kind of
file has exactly one home, and you should always know where each piece is.

At the root: `CLAUDE.md` (the standing brief) and `config.yml` (your keys, git-ignored). Then the
four planes. The **knowledge plane**, `vault/`: your markdown, the part you back up and sync
across devices. The **capability plane**, `modules/`: one self-contained folder per module, its
adapter code, its blueprint card, and its own `/skill`, which is how you extend the system, by
adding a module folder rather than dropping files at the root. The **governance plane**,
`governance/`: the cross-cutting rules, `semantic` (what your metrics and periods mean),
`principles` (how the agent behaves), `aesthetic` (how things look), and `verbs` (the recipes that
bridge modules, like `process-day`); the documents you actually read, decisions and diagrams, live in
`vault/Reference/`, and the nouns live as entity files in `vault/Entities/`, so `governance/` holds
only the machine-read rules. And the **data plane**, `store/`: local SQLite, one `.db` per Signal
module, kept local and NOT synced, because a live database does not belong in a file-syncing
service.

Beside the four planes, and belonging to none of them, sits one small shared **base**, `core/`:
the code every module rests on but no single module owns, your data model, the week and period
math, the canonical entity lookup, and the adapter contract each Signal implements. It has no home
inside a module (they all depend on it) and no home at the bare root (that is where scatter starts),
so it earns its own root folder beside the planes. You do not lay it down up front: it emerges as
you add modules and they discover what they share, which is why a fresh core-only start stays clean.
The base sits beneath the modules and imports nothing above it.

One more root folder sits beside the four planes, not inside them: `repos/`, holding your
external project code (a class repo, an advisee's dissertation, a startup), work the almanac
supports rather than the almanac's own machinery. Each project's code lives in `repos/<name>/`;
its knowledge lives in the vault as its entity, `vault/Entities/Projects/<name>.md`, which joins
the two, and the `repos` module is what sets it up and keeps it current.

The vault and governance planes are what you guard: your record and your rules. The store needs a
sharper rule than "it rebuilds," because only part of it does. A **derived or pulled** store rebuilds
from its source (your bank re-pulls your transactions, the entity lookup regenerates from your
notes), so losing it costs only the time to refill it and it needs no backup of its own. A
**hand-entered** store has no upstream: your book catalog, your wardrobe, your home inventory, your
coach's program, the health you log by hand, live nowhere else, so that store is itself a thing you
guard. The rule "never sync a live database" still holds, so you guard it not by syncing the open
`.db` but by a periodic text snapshot: a SQL `.dump` committed to git alongside your vault, which
versions cleanly because it is text and restores on any machine. Making that a standing habit rather
than a thing you remember is the whole job of the `backup` module.

Two conveniences make the folder easy to live in. Put the whole folder under **version control**
(a private git repo) so your record has history and a backup you control. And set up a **shell
alias** so one word jumps you to the folder and opens your agent there, because a system is only
useful if reaching it is one keystroke, not a path you have to remember. Your agent sets both up
during setup and records in your CLAUDE.md exactly where each piece lives.

## The stance

- **Own your data.** It stays in a folder you control, in formats you can read without any of
  these tools. Nothing important lives in a service you cannot open from disk.
- **The agent drafts; you decide.** It does the mechanical work and proposes; every judgment call
  is yours.
- **Nothing irreversible is automated.** Anything that sends, deletes, spends, or publishes is
  proposed by the agent and done by you. No module is ever wired to do those on its own.

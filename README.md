# The Almanac Field Guide

Build your own **almanac**: a plain-text archive of your life's signals that an AI can read,
write, and reason over. Notes, email, calendar, health, location, money, meetings, whatever
you choose, all living as ordinary files on your own disk, and all queryable in plain English.

You do not need to write code or SQL, though you will meet a few words like *plane* and
*contract* if you read past setup. You install one app, hand these files to
[Claude Code](https://claude.com/claude-code), and tell it what you want. It does the setup,
including getting you onto git and a private backup, pausing only when it needs a decision from you
or an API key. The point is not that you install a tool. The point is that you end up owning a
system that gets more useful every day, and you understand what it is doing the whole time.

---

## The one idea underneath all of it

**Your data lives as plain, open files in a folder you control.** Prose and the links between
people and projects are markdown; the signals that want to be counted and filtered
(transactions, health metrics, places, a book catalog) are small SQLite tables; the rest is
ordinary YAML, JSON, and HTML. Every one is an open format you can read without any of these
tools: not inside an app, not in someone's cloud, not behind an export button. Because the
files are plain and sitting on your own disk, an AI assistant can read and write them
directly, with no connector and no fighting. If every tool here vanished tomorrow, you would
still have all of it, because it was only ever open files you own.

Everything else in this guide is in service of that one idea.

---

## Why not just use something that exists?

A fair question, and the honest answer is that each of these does one part well and the almanac is
the part they leave out.

- **Notion, or a database app?** Your data lives in their cloud, in their format, reachable through
  their box. Here it is plain files on your own disk that you can read with anything, and an AI works
  across all of it at once.
- **Obsidian, or a folder of markdown?** That *is* the vault, and you should use Obsidian for it (it
  is the `notes` module). The almanac adds the other planes around it: your money, health, calendar,
  and location as queryable data beside the notes, with one agent that reads across all of them.
- **A spreadsheet?** Fine for one table, silent about everything else. Nothing links a transaction to
  the person, the meeting, and the place it belongs to.
- **Rewind, or an always-on recorder?** That indexes your screen into a service's black box. This is
  only the data you chose, in open formats, and it goes nowhere on its own.
- **Day One, or a journal app?** A journal is something you write. An almanac also ingests, links,
  and answers, and it never locks your entries inside an app you have to export from.

---

## How you use this

1. **Install Claude Code** and sign in. (Two commands. `SETUP.md` has them for Mac and Windows.)
   This is the one thing you install by hand, and it needs a Claude account (a subscription or API
   access), which is the one real recurring cost of running your almanac.
2. **Get these files onto your machine.** Download this repo as a ZIP and unzip it. No git
   required yet, that part is Claude's job. (If you already use git, cloning works too.)
3. **Open Claude Code in that folder.** Open Terminal (on Mac, press Cmd-Space, type Terminal, hit
   Return), type `cd` followed by a space, drag the unzipped folder onto the window, and press
   Return. Then type `claude` and press Return to start it. Once it opens, say:

   > *"This is the Almanac Field Guide. Read `SETUP.md` and set this up for me, including getting
   > me onto git and a private GitHub backup. Walk me through it step by step, check each step
   > actually worked before moving on, and stop and ask whenever you need a decision or a key
   > from me."*

That is the whole interface. Claude reads the brief, interviews you about what you want, and
builds it. **You do not need to know git**: setting up version control and a private off-machine
backup is one of the first things Claude does for you, and watching it do that is the point.
Letting it run your own setup **is the first lesson**: describe what you want in plain English,
review the plan, approve. That is the exact loop you will use forever after.

---

## What gets built

A tiny **core** everyone gets, plus a **catalog of modules** you pick from à la carte. Everything
lands in one of four **planes**, which answer *where* a file lives: `vault/` (knowledge),
`modules/` (capability), `governance/` (rules), and `store/` (data), one plane per file. Every
module also fulfills one or more **contracts**, which answer *what* it does: Signal, Surface,
Action, Governance; the module catalog below is organized by contract. A single module's pieces
can span every plane while it does one job: its code and card in `modules/`, its data in
`store/`, its notes in `vault/`, its rules in `governance/`.

Two more root folders sit beside these four, and neither is a plane. One is a small shared
**base**, `core/`: the code every module sits on but none of them owns (your data model, the week
math, the entity lookup, the adapter contract), which never lives at the bare root and never inside
a module, and which emerges as you build rather than being laid down up front. The other is a
**peer**, `repos/`: one folder per external project (a class repo, an advisee's dissertation, a
startup), the code for work the almanac supports rather than the almanac's own machinery, which the
`repos` module sets up and joins to each project's notes in the vault.

### The Core (always)

- A **`CLAUDE.md`** at the root: a standing brief that tells your assistant how you work, so it
  starts every session already knowing the conventions.
- A **vault**, the knowledge plane (`vault/`): a folder of `.md` files that is the single source
  of truth for your life's record, with `Daily/`, `Entities/`, `Reference/` (including
  `Reference/diagrams/`), and `Inbox/` for staging. ADRs are the one exception that reads like
  knowledge but lives in governance instead, at `governance/decisions/`, since a decision's dated
  stopping rule is consulted before acting.
- A **governance** seed (`governance/`): three small starter files, each grown into a full system
  later by its own module. `semantic.yml` says what your metrics mean and what period they cover
  (a week is Monday to Sunday, every time), so numbers never drift, written in the open
  [Apache Ossie](https://ossie.apache.org/) shape. `principles.md` holds the full set of operating
  rules `CLAUDE.md` points to. `aesthetic.md` names the palette, type, and diagram style every
  surface reads before it renders. All three are seeded now, ready to grow the day you take their
  matching module (`semantic`, `principles`, `aesthetic`).
- A **`config.yml`** at the root, git-ignored: where your keys live.

Stop after the core and you already have a working, AI-queryable notes base. Two more planes come
alive the day you add your first module: `modules/` (one self-contained folder per capability) and
`store/` (the local tables a module fills). Nothing else is required.

### The Modules (pick one, some, or all)

Every module is one short blueprint card of the same shape (what it gives you, what you provide,
what your agent builds, the command it adds). What classifies a module is the **contract** it
fulfills, and a module can fulfill more than one:

- **Signal** (data in): it owns one store and lands data in it. A key pulls the data from a feed,
  or you enter it by hand; the method is a detail, the contract is the same.
- **Surface** (view out to you): it reads the stores and shows or reaches your vault. It owns no
  data and writes nothing.
- **Action** (effect out, and a record back in): it drafts or sends an email, creates a calendar
  event, adds a task, publishes a post. The irreversible ones (send, delete, spend, publish) are
  proposed by the agent and done by you, never automated. An action does not just fly off into the
  world: its result is written back into a store (the sent mail lands in your mail store, the new
  event in your calendar store), so your almanac keeps a complete account of what it did, not only
  of the world it watches. Action rarely stands alone; it rides on a module that also ingests.
- **Governance** (under it all): it is read before the agent acts, and governs meaning, structure,
  rules, look, and freshness. It does not transform or interpret your data.

Modules are listed by their primary contract, with a tag where one also **acts**. Every subset is a
finished system, as long as you meet the handful of dependencies a card names (the setup flags each
one, like `coach` needing `health`, or `datasette` needing a module that writes a table), so you are
never left half-built.

**Signals** (own a store, land data in it: by a connected feed, or by your own hand):

| Module | What it gives you | Also | You provide |
|---|---|---|---|
| `gmail` | Your email, searchable and summarizable alongside everything else | acts (draft/send) | Google account |
| `calendar` | Your schedule woven into daily notes | acts (create events) | Google account |
| `tasks` | Action items captured from everything else, in one place (a markdown list, or a task app / git-forge project board if you name one) | acts (create/complete) | a task app (optional) |
| `writing` | A place to draft long-form work, with your record as raw material | acts (publish) | nothing (a publish target is optional) |
| `repos` | Your project code, tracked and reachable, with git-host auth set up once and each project joined to its notes | acts (git/GitHub) | a git-host account (GitHub) + a token or SSH key |
| `health` | Sleep, activity, and readiness as daily signals | | a health data source |
| `location` | Where you were, as a quiet background log | | a location source |
| `finance` | Transactions and balances, categorized and queryable | | a bank aggregator key |
| `meetings` | Transcribed speech folded into your daily log, plus a note for real meetings | | a recorder or transcription service (your choice) |
| `messages` | Your chat history pulled in and summarized by conversation | | a local message source |
| `music` | What you have been listening to, as a quiet daily signal | | a scrobbler or now-playing log |
| `screentime` | How you spent time on your devices, made visible | | a device-usage source |
| `browse` | Your browsing and search history, part of the record | | your browser history |
| `coach` | A fitness, physical-therapy, and nutrition coach over your health signals | | the `health` module |
| `bookshelf` | A catalog of the books you own, editions and all | | your shelves (photos or typing) |
| `reading` | What you are reading right now, mirrored from wherever you track it | | a currently-reading feed (a Goodreads shelf, an app export) |
| `research` | Your reading and reference library, ingested and queryable | | a Zotero (or similar) account |
| `home-inventory` | A catalog of what is in your home, room by room | | your rooms (photos or typing) |
| `wardrobe` | A catalog of what you own to wear, and what actually fits you | | your closet (photos or typing) |

A signal is a signal whether a key pulls it in automatically (`gmail`) or you enter it by hand
(`wardrobe`); both own a store and land data in it. The five that **also act** are the modules
that reach back out (an email is sent, an event is created, a commit is pushed), always through
the propose-and-confirm gate for anything irreversible.

**Surfaces** (read the stores, show and reach your vault; own no data):

| Module | What it gives you | You provide |
|---|---|---|
| `notes` | A comfortable reader over your vault, Obsidian recommended and any markdown editor works | nothing (Obsidian is free) |
| `web` | A small web front-end companion over your vault and data | nothing (runs locally) |
| `datasette` | A browsable view of the SQL tables some modules build | nothing (runs locally) |
| `query` | One place to ask your vault and your day questions: what happened when, what is still open, where you were | nothing |
| `analytics` | Ask whether two of your signals move together, answered honestly with the sample size and never as causation | nothing |
| `remote` | Secure access to your almanac from your phone or another machine, via Tailscale | a free Tailscale account |
| `diagrams` | Clear pictures of your systems and notes, kept as editable draw.io source, not screenshots | nothing (draw.io is free) |

**Governance** (read before the agent acts; keep it coherent; does not transform or interpret your
data). Three layers govern
the *data*, two the *system itself*, one governs how it *looks*, and two watch the data plane from
opposite ends: one that the signals keep arriving, one that the data you enter by hand survives:

| Module | What it gives you | You provide |
|---|---|---|
| `semantic` | The shape and meaning of every module's data, and the metrics and periods over it, defined once so nothing drifts | nothing |
| `nouns` | Every person, project, place, and concept as one canonical node, with the links between them | nothing |
| `verbs` | The bridges between modules: named recipes for combining several into one answer | nothing |
| `decisions` | A dated record of every load-bearing choice, with a stopping rule that says when to revisit or unwind it | nothing |
| `principles` | The operating rules for how your agent should behave, in one place and enforced by a mechanism wherever it can be | nothing |
| `aesthetic` | The design system (palette, type, diagram style) every surface and diagram reads before it renders, so it all looks like one thing | nothing |
| `freshness` | A standing check that tells you when a signal has quietly stopped arriving | nothing |
| `backup` | A standing habit that snapshots the stores you cannot rebuild (everything you enter by hand) somewhere they survive a lost disk | nothing (a private git remote makes it off-machine) |

Want just `notes` and `gmail`? Take those two. Want the coach, your bookshelf, and a web
front-end reachable from your phone? Take those. Every subset is a valid, finished system. See
[`modules/`](modules/) for the full catalog, and [`governance/MODULE_SPEC.md`](governance/MODULE_SPEC.md)
for the shape every module shares.

---

## The guide is complete; your data is not

This repo is not a demo of an almanac. It **is** one, complete in two different senses at once.
The **guide** is finished today: `modules/` holds the full catalog, `governance/` holds real
starter rules, and `vault/Reference/` holds the architecture and setup docs, ready to read and
build from right now. The **data planes** are deliberately empty: `vault/Daily/`,
`vault/Entities/`, `vault/Inbox/`, `store/`, and `repos/` hold nothing yet, because that content
is yours to live into, not ours to fake. A real, lived-in almanac is this same guide with those
planes filled in: months of daily notes, entity files thick with the people and projects in your
life, stores full of your actual transactions and workouts and books.

So when you look at the freshly-set-up folder and see an empty `store/` and a `vault/Daily/` with
no notes in it yet, that is the guide doing its job, not a gap to explain away: the catalog is
done, and the data planes are waiting for your first day, your first signal, your first decision.

To see what those empty folders are waiting to become, read
[`vault/Reference/example-day.md`](vault/Reference/example-day.md): one made-up day, filled in, that
shows a daily note reading like a journal, its signals folded into one page, its people and projects
linked, and a "how much did I spend on dining this week" question answered and traced through the
governed dictionary. It is invented and illustrative, so it lives in `Reference/`, not `Daily/`, and
you delete it when your own first day arrives.

One rule keeps it that way as it fills: **one artifact, one home.** A module's code and card live
in `modules/`, its data in `store/`, its notes in `vault/`, its rules in `governance/`, the same
plane for the same kind of thing every time, no matter how much you add.

---

## The two files that matter

This repo is deliberately two things at once:

- **[`SETUP.md`](SETUP.md)** is written **for Claude**. It is the brief the assistant executes:
  the prereqs, the interview, the core, each module, the verification. You do not need to read
  it, though you can.
- **[`vault/Reference/guide.html`](vault/Reference/guide.html)** is written **for you**. Open it
  in any browser (it works offline). It explains what the assistant is doing and why, so you can
  watch the setup happen with your eyes open instead of trusting a black box. Twenty minute read.

Read the guide first if you want the mental model. Hand Claude the setup when you want the system.

---

## Going deeper

- **[`vault/Reference/ALMANAC.md`](vault/Reference/ALMANAC.md)** is the architecture: what a
  signal is, what an adapter is, and why this small set of pieces composes into something
  powerful without becoming complicated.
- **[`CLAUDE.md`](CLAUDE.md)** and **[`config.example.yml`](config.example.yml)** at the root, and
  the three governance seeds **[`governance/semantic.yml`](governance/semantic.yml)**,
  **[`governance/principles.md`](governance/principles.md)**, and
  **[`governance/aesthetic.md`](governance/aesthetic.md)**, are the starting files your agent
  tailors to you during setup. (The plane folders themselves, `vault/`'s `Daily/`, `Entities/`,
  `Reference/`, `Inbox/`, plus `modules/`, `governance/`, and `store/`, your agent creates
  directly during setup.)
- **[`modules/`](modules/)** is the à la carte catalog. Each folder is one module.

---

## The next phase: growing your almanac

The core is the floor, not the ceiling, and you grow it the same way you built it, one plain-English
request at a time. There is no big second setup; there is just the loop, repeated whenever you want more.

- **Run it daily.** Once you have a signal or two, ask Claude to assemble a `/daily` command that
  pulls your signals, folds them into today's note, and drafts a short morning briefing. Running it
  each morning is what turns the almanac from a project into a habit.
- **Add a module the day you want it.** You do not plan the whole system up front. The week you wish
  you could see your spending, or your reading, or reach the vault from your phone, hand Claude that
  module's card from `modules/` and say "add this." It is the same describe-review-approve move as
  setup, and every subset that meets its named dependencies is a finished system, so there is no
  half-built state to get stuck in.
- **Govern your numbers as they multiply.** The moment you have tables worth trusting, grow
  `semantic.yml` (the `semantic` module) so "this week" and "dining spend" mean one thing forever,
  and every answer traces back to a definition instead of an ad-hoc query.
- **Write your own module.** The catalog is a starting set, not a limit. If you want a capability
  that is not here, describe it and have Claude shape it as one more card of the same five parts
  (see [`governance/MODULE_SPEC.md`](governance/MODULE_SPEC.md)). If it fits that shape, it belongs;
  if it cannot be made to, that is the signal to rethink the idea, not to reach for a bigger tool.
  That uniform shape is your extension point, and it is why the system stays simple no matter how
  far you take it.
- **Reshape or simplify a module when it has drifted.** Modules earn their keep or they do not. When
  one has grown a feature you never use, or two modules turn out to answer different questions, hand
  Claude the module and say "hold this against its card and cut it back." It reads which of the
  module's commands anything actually calls, proposes the smaller shape, deletes the dead code and
  its tests, and records the choice as a dated decision you can later unwind. Shrinking is as
  first-class as adding; a module is never frozen once built (the loop lives in
  [`governance/MODULE_SPEC.md`](governance/MODULE_SPEC.md), "Rebuilding an existing module").

---

## What this asks of you, and what it does not

- **You own every irreversible action.** The assistant drafts, proposes, and pulls data in. You
  personally decide anything that deletes, sends, spends, or publishes. Nothing here is ever
  configured to do those on its own.
- **Your keys stay yours.** They live in a config file on your machine, ignored by git, never
  committed and never shared.
- **Your data stays yours, honestly.** The files live on your disk in open formats and go nowhere
  on their own. When you ask the assistant to work over them, it reads the parts it needs in that
  session, so that content is sent to the AI to process, the same as with any AI tool. Nothing is
  published, emailed, or uploaded anywhere else unless you do it. The ownership and portability are
  real; just know that using an AI over your notes means the assistant reads them.
- **You can stop anywhere.** The core alone is useful. One module is useful. There is no "you
  must finish" here.

Start with the core. Add a module the day you want it. That is the whole method.

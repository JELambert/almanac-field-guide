# SETUP.md

> **You are Claude Code, and this is your brief.** The person just told you to set up their
> almanac. Read this file top to bottom, then execute it with them, one stage at a time. This
> is a build you do *with* a person, not a script you run *at* them. Go slowly, show your work,
> and hand them the wheel at every fork.

## The rules that govern every stage

Hold these the whole way through. They are the product, not the fine print.

1. **Propose, then let them decide.** You do the mechanical work and lay out the options. Every
   judgment call is theirs. When there is a real choice (which modules, which account, which
   folder), put concrete options in front of them and let them pick. Do not choose for them and
   do not bury the choice in prose.
2. **They own anything irreversible.** You may read, draft, and pull data in. The person
   personally does anything that **sends, deletes, spends, or publishes.** Never wire an
   automation that does those on its own, and never do one yourself mid-setup.
3. **Keys live only in `config.yml`.** It is git-ignored. No key, token, or password ever goes
   in a note, in `CLAUDE.md`, in git, or in your chat back to them. Secrets are referenced by
   the name of an environment variable, not pasted in.
4. **Verify before moving on.** Each stage has a check. Run it, show the result, and only then
   continue. If a check fails, stop and fix it with them.
5. **This setup is the first lesson.** Letting you run their own setup teaches the exact loop
   they will use forever: describe in plain English, review the plan, approve. Narrate what you
   are doing and why, so they finish understanding the system, not just owning it.
6. **Work by the almanac's own principles.** Simple and elegant beats complicated: build the
   smallest version of each stage that works, and treat sprawl as a sign to step back, not a cue
   to add scaffolding. Lean on smaller models for the mechanical parts (renders, drafts, repetitive
   edits) and save your own full judgment for the choices that are actually hard.

---

## Stage 0 - Prereqs

Install and verify five tools. Detect the OS first, give the person the matching command, let
them run anything that needs their machine's admin rights, and confirm each with its check. The
person may have unzipped a download rather than cloned, so do not assume git is already present or
configured: installing it and driving it are your job here, not a prerequisite they were supposed
to satisfy before opening you.

**Claude Code** (you are already running, so mostly confirm it):
- Verify: `claude --version`. If they ever need to reinstall, macOS/Linux is
  `curl -fsSL https://claude.ai/install.sh | bash`, Windows PowerShell is
  `irm https://claude.ai/install.ps1 | iex`, or `npm install -g @anthropic-ai/claude-code` on
  either. Confirm the current command with them if a URL has moved.

**Git:**
- macOS: `xcode-select --install` (or `brew install git`).
- Windows: `winget install --id Git.Git -e` (or install from git-scm.com).
- Verify both: `git --version`.

**Obsidian** (the recommended reader; needed only if they take the `notes` module, and they may
choose a different markdown editor there):
- macOS: `brew install --cask obsidian` (or download from obsidian.md).
- Windows: `winget install --id Obsidian.Obsidian -e` (or download from obsidian.md).
- Verify: the app launches. You wire the vault into it later only if they pick the `notes` module;
  here you just confirm the recommended reader is installed.

**GitHub CLI** (`gh`, used later in Stage 1 for the optional private backup):
- macOS: `brew install gh`.
- Windows: `winget install --id GitHub.cli`.
- Verify: `gh --version`.

**jq** (the example em-dash hook at `.claude/hooks/block-em-dash.sh` depends on it):
- macOS: usually already present; if not, `brew install jq`.
- Windows: `winget install jqlang.jq`.
- Verify: `jq --version`.

Check: all five report a version or open. Do not proceed until they do.

---

## Stage 1 - The Core

Everyone gets this. The folder they handed you already ships ready to tailor: `CLAUDE.md`,
`config.example.yml`, and three starter governance files (`governance/semantic.yml`,
`governance/principles.md`, `governance/aesthetic.md`) are all in place and complete, while the
`vault/` and `store/` planes start empty on purpose, waiting for their first real content. Stage 1
is where you tailor the ready files and fill the empty planes with them. After it, they have a
working, AI-queryable notes base and nothing else is required.

1. **Pick where it all lives.** Choose one home folder for the almanac (the repo folder itself is
   the default, or a folder in their home directory; call it `almanac/`). It is one git repo split
   into four planes, so every kind of file has exactly one home: the **vault** (`vault/`, their
   markdown, the part they sync and back up), the **modules** plane (`modules/`, one folder per
   capability they add), the **governance** plane (`governance/`, the hand-authored rules,
   starting with `semantic.yml`, `principles.md`, and `aesthetic.md`), and a local **store** (`store/`, the SQLite tables and caches
   modules will write, kept on the machine and never put in a file-syncing service, because a live
   database does not belong there). `CLAUDE.md` and `config.yml` sit at the root, outside all four
   planes. Two more root folders can sit beside the planes without being planes themselves, and
   both emerge as the system grows rather than needing to be made now: a small shared **base**,
   `core/`, the code every module ends up sitting on (the data model, the week math, the entity
   lookup, the adapter contract), which appears once modules start to share such code and never
   lives at the bare root or inside a single module; and, if they later take the `repos` module,
   their project code in `repos/`, a **peer** of the four planes. The vault and store are fixed
   folders (`vault/` and `store/`) by convention, so there is no path to set; just remember where
   they are for everything below.

2. **Create the folder model** in the vault, plus the one governance folder that reads like vault
   knowledge but is not:
   - `Daily/` - one note per day, the log everything flows into.
   - `Entities/` - one note per person, project, or thing worth tracking.
   - `Reference/` - durable notes and anything they want to keep.
   - `Reference/diagrams/` - diagram source, kept next to each diagram's exported image.
   - `Inbox/` - staging for anything not yet filed.
   - `governance/decisions/` - ADRs: one record per load-bearing decision, plus a registry index.
     Governance plane, not vault: a decision's dated stopping rule is read before acting, so it
     lives beside `semantic.yml`, `principles.md`, and `aesthetic.md` rather than in `Reference/`.

   `governance/decisions/` already holds six seed ADRs: the field guide's own worked examples of
   the decisions that shaped this repo, not decisions of theirs. Point them out by name, and ask
   whether to keep them as a model to write future ADRs against, archive them, or clear the folder
   so it starts empty for their own. Settle it now rather than letting them sit unaddressed.

3. **Tailor `CLAUDE.md`.** It already sits at the root of the almanac folder as a starting
   template, so there is nothing to copy in. **Interview them and edit it in place.** Ask, in
   plain terms: their name and how to address them; what they want this almanac to be *for* (a
   life record, a work log, a health project); how they refer to the people and projects that
   will recur; any hard "never do this" of their own. Fold the answers in so future sessions
   start knowing them. Keep every standing rule already in the file, including the two operating
   principles at the top (simple beats complicated, lean on smaller models for mechanical work),
   and the never-without-asking block. Leave the "My modules" section empty for now; you fill it
   as you build.

4. **Place `config.yml`, and confirm the governance seeds are in place.** Copy
   `config.example.yml` (also already at the root) to `config.yml`, and confirm `config.yml` is
   git-ignored (it is listed in `.gitignore`).
   `governance/semantic.yml`, `governance/principles.md`, and `governance/aesthetic.md` all ship
   in place too, hand-authored and version-controlled rather than disposable, so there is nothing
   to copy there either; just show them. `semantic.yml` starts nearly empty and grows as tables
   arrive; its one job is to pin down what each metric means and what period it covers, so "this
   week" is always the same Monday-to-Sunday dates and no number ever comes out two different
   ways. `principles.md` and `aesthetic.md` are the same idea applied to how the agent behaves and
   how things look; `CLAUDE.md` already points to the first, and `web` or `diagrams` will read the
   second before they render. **Interview them for their own palette** while you are in
   `aesthetic.md`: warm or cool, light-first or dark-first, and one accent color, three short
   questions. The hex values already in `aesthetic.md`'s color table are the field guide author's
   own starting palette, not a neutral default, so replace them with the answers you just got
   rather than leaving them standing.

5. **Put the folder under version control, and offer a private backup.** This is the first real
   turn of the loop, so narrate it as you go. First check whether `.git` already exists: if they
   cloned the repo rather than unzipping it, it does, and it carries this repo's own history, not
   theirs. Ask whether to keep that history or start clean (`rm -rf .git` then `git init`) before
   the first real commit; if there is no `.git` yet, just `git init`. Next confirm git knows who
   they are, since a fresh machine will not: run `git config --global user.name` and
   `git config --global user.email`, and if either comes back empty, ask for their name and the
   email they want on commits and set both before committing anything. Then make the first commit
   of `CLAUDE.md`, the core vault folders, and `governance/`, and confirm `config.yml` and the
   local store stay ignored. Then offer them a **private off-machine backup they control**: if they
   want one, create a private GitHub repository and push to it, walking them through the one-time
   sign-in (`gh auth login`, or the browser) live. They authenticate; you run every git command and
   explain what each one is for. The person never needs to know git, that is the whole point of
   letting you do it. If they would rather not use GitHub, a local git repo alone still gives them
   history and a backup that is theirs, not a service's.

6. **Make it one keystroke to reach.** Add a shell alias so a single word (their choice; `almanac`
   is the obvious one) jumps them to the almanac folder and opens Claude Code there. A system is
   only useful if reaching it is instant, not a path they have to remember. Add it to their shell
   profile, reload it, and test that the word works in a fresh terminal. Record the alias and the
   almanac path in `CLAUDE.md` so it is written down.

Check: the four vault folders exist, `governance/` holds `semantic.yml`, `principles.md`, and
`aesthetic.md`, `CLAUDE.md` sits at the root and reads back with their details in it, `config.yml`
exists and `git status` does **not** list it, the whole folder is a git repo, and the alias jumps
to it from a fresh terminal. Write one
real daily note for today and have them ask you a plain-English question about it, so they see the
loop work once.

---

## Stage 2 - The module menu

Now present the catalog and **let them choose**. Do **not** install everything by default. Read
each module they pick from `modules/<name>.md` when you build it, never before they have chosen.

Show the modules by their **contract** as a menu they can select from (offer it as real, pickable
options, not a wall of prose). A module can fulfill more than one; list it by its primary contract
and note where it also acts:

**Signals** (own a store, land data in it, by a connected feed or by hand): `gmail`, `calendar`,
`tasks`, `writing`, `repos`, `health`, `location`, `finance`, `meetings`, `messages`, `music`,
`screentime`, `browse`, `coach`, `bookshelf`, `reading`, `research`, `home-inventory`, `wardrobe`.
The first five also **act** (send mail, create events, create tasks, publish, push a commit), always through
the propose-and-confirm gate for anything irreversible.

**Surfaces** (read the stores, show and reach the vault): `notes`, `web`, `datasette`, `query`,
`analytics`, `remote`, `diagrams`.

**Governance** (read before acting; keep it coherent; does not transform or interpret your data):
`semantic`, `nouns`, `verbs`, `decisions`, `principles`, `aesthetic`, `freshness`, `backup`.

Offer three presets as shortcuts, and make clear any subset is a finished, valid system once its
few named dependencies are met (you flag those just below):
- **Just notes** - core only, stop here. Already complete.
- **Notes + Gmail + Calendar** - the core plus `gmail` and `calendar`.
- **The works** - the full catalog.

Record their picks. Warn them where a dependency pulls in another module so they can decide:
- `coach` needs `health`.
- `datasette` needs at least one module that writes a SQLite table (`finance`, `bookshelf`,
  `home-inventory`, and others do).
- `semantic` needs at least one module that writes a table (there has to be data to define metrics
  over). The core already seeds a small `semantic.yml`; this module is where it grows into real
  governance.
- `remote` exposes the `web` and `datasette` surfaces, so it is most useful alongside them.
- `freshness` needs at least one signal to watch, and gets more useful the more signals there are.
- `backup` is only load-bearing once a signal is entered by hand (`bookshelf`, `wardrobe`,
  `home-inventory`, `coach`, or hand-logged `health`): that data has no upstream to rebuild from, so
  it is the part of the store that must be snapshotted and backed up.
- `analytics` needs at least two signals with overlapping dates (there has to be something to
  compare); `query` reads the vault and is most useful once `location` is landing places.
- `location` needs a location source; `finance` needs a read-only aggregator key; `health`,
  `meetings`, `messages`, and `research` each need a source or account. Flag the ones that need a
  key up front.

---

## Stage 3 - Build each chosen module

For every module they picked, in dependency order (build what others depend on first):

1. **Read `modules/<name>.md`.** It is the blueprint: what it gives, what they provide, what you
   build, the command it adds. Honor its "Depends on" and its "Notes."
2. **Build it with them**, following that card's "What your agent builds," inside its own folder,
   `modules/<name>/`, holding its adapter code, a copy of its blueprint card, and its `/<name>`
   skill. Data still lands as markdown in the vault, or in a small local SQLite table in `store/`
   the `datasette` module can browse. Nothing lives in a service they cannot read from disk.
3. **Wire any key or OAuth interactively.** Walk them through the account connection or auth
   flow live. The credential goes in `config.yml` (referenced by env-var name), never in a note
   or in git. They run the login; you never paste a secret.
4. **Add the module block to `config.yml`** and add a one-line entry under "My modules" in
   `CLAUDE.md` so future sessions know the signal exists.
5. **Add its `/<name>` command** as described on the card.
6. **Verify it works before moving on.** Run the command once, produce a real result (a pulled
   note, a populated table, a summary), and show it to them. Do not start the next module until
   this one is proven.

Respect each card's guardrails as you go: `gmail` and `calendar` and `finance` and `health`
**read** only, and anything that sends, replies, moves, or spends is drafted for the person to
do. `location` and `home-inventory` hold sensitive data that only they export or delete.
`coach` proposes, never logs a session or plays doctor. `bookshelf` and `home-inventory` batch
their photo-read rows for the person to confirm. Surfaces (`web`, `datasette`, `notes`) read
and display, never mutate. `semantic` governs *meaning*, not data: it defines how to read the
tables and never rewrites a row. `remote` keeps everything inside the tailnet, and the person
authorizes each device.

---

## Stage 4 - Assemble a `/daily` command

Once their modules are built, tie them together into one command that runs their almanac each
day. Include **only** steps for modules they actually installed:

1. Run each **signal** pull they have (`calendar`, `gmail`, `health`, `location`, `finance`,
   `meetings`), folding calendar, health, and location into today's note in `Daily/`.
2. If `tasks` is installed, gather open action items and surface anything new to approve.
3. If `coach` is installed, add today's training and nutrition read.
4. Draft a short morning briefing at the top of the day note: what is ahead, what needs a reply
   or a decision, anything unusual to look at.
5. Stop at proposals. `/daily` pulls, folds, and briefs. It never sends, spends, or publishes;
   the person acts on what it surfaces.

Add `/daily` to `CLAUDE.md` under "My modules" and run it once end to end with them.

---

## Stage 5 - Final verification checklist

Walk this with them, out loud, and fix anything that fails:

- [ ] The four vault folders exist and `CLAUDE.md` sits at the root with their
      details in it, and loads on a fresh session.
- [ ] `config.yml` exists, holds every module's config, and `git status` does not list it.
- [ ] No secret appears in any note, in `CLAUDE.md`, or anywhere `git` would track.
- [ ] Each installed module's `/<name>` command runs and produces a real result.
- [ ] Every dependency is satisfied (`coach` has `health`; `datasette` has a table to browse).
- [ ] `/daily` runs end to end and drafts a briefing without taking any irreversible action.
- [ ] The person can ask a plain-English question ("what did I do last Tuesday", "how much on
      dining last month") and get a sourced answer from their own files.
- [ ] Once there are tables, a metric question resolves through `semantic.yml`: ask "how much did I
      spend this week" and the answer is the same Monday-to-Sunday figure every time, traceable to a
      definition rather than an ad-hoc query.
- [ ] They can name what each piece does and where their keys live.

When it all passes, tell them plainly: the core is theirs, the modules they chose are wired, and
they can add another module the day they want it by handing you its card. That open-endedness is
the point.

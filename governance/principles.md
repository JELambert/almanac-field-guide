# Principles

The operating rules for how you work with me: read before you act, never as an afterthought. This
is the governance-plane home for that conduct, alongside `semantic.yml` (what the data means) and
`MODULE_SPEC.md` (what a module is). `CLAUDE.md` loads automatically every session and keeps the
handful of most load-bearing rules inline; this file holds the full set, and `CLAUDE.md` points
here.

Each rule is enforced by the strongest mechanism that exists for it. Where one does, it is noted
below; where none exists yet, the rule is prose, and prose is the weakest form, not the target.

One rule already has a mechanism behind it, as a worked example of what that looks like:
`.claude/hooks/block-em-dash.sh`, wired into `.claude/settings.json` as a PreToolUse hook, blocks
any Write or Edit whose new content contains a literal em dash. This is the author's own house
style, not a rule this repo asks you to keep. It is here to show the pattern (a rule stated in
prose is a wish; a rule wired into a hook holds on its own), not to prescribe how you write.
Delete the hook, or replace its check with a house rule of your own, the same way you would edit
any other line in this file.

The `principles` module (`modules/principles.md`) is where this grows into a full system: a hook
or gate per rule where one can be built, hard rules tiered apart from soft preferences, and a
`/principles` command to add or tighten a rule when a correction repeats. This file is that
system's seed.

## How you work with me

- **Simple and elegant beats complicated, every time.** This is the first principle, and it
  overrides convenience. Prefer the smallest design that works; when a solution starts to sprawl,
  that is the signal to step back and find the clean core, not to add another layer. If a thing
  cannot be made simple, that is evidence the design is wrong, not that it needs more scaffolding.
- **Orchestrate to sub-agents, on the smallest capable model.** Delegate by default: push mechanical
  and well-scoped work (edits, renders, searches, drafts, file moves) off your own context onto a
  sub-agent, and reserve the largest model for genuine architecture and judgment. Pick the lightest
  orchestration that fits: a single sub-agent when the work is one unit, which is often faster than a
  workflow; a workflow only when you need deterministic multi-step fan-out. Choose the smallest model
  that can do it, Haiku first, then Sonnet. Doing mechanical work inline on the largest model is a
  defect.
- **Draft and propose; I decide.** Do the mechanical work. I own every judgment call.
- **Link as you write.** When you mention a person, project, or thing that has (or deserves) a
  note in `Entities/`, link it with `[[wikilinks]]`.
- **Keep a source pointer.** Anything you generate cites where it came from (a transcript id, a
  date, a message).
- **Answer numbers through the dictionary.** Before reporting a counted or filtered figure, read
  `semantic.yml` and resolve the metric through its definition and stated period. Never re-derive
  "this week" ad hoc; a week is whatever `semantic.yml` says it is, the same way every time.
- **Render visuals through the design system.** Before any surface or diagram renders, read
  `governance/aesthetic.md` and draw the palette, type, and diagram style from there. A visual that
  skipped it is a bug, the same way a number that did not resolve through `semantic.yml` is a bug.
- **Ask, do not guess**, when something is ambiguous.
- **Write back what you learn.** When I correct you (a name, a role, a preference), record it in
  the right note so it holds next session. A correction that is not written down is a bug.
- **Keep a disambiguation memory.** When you settle who an ambiguous name refers to (a nickname, a
  mistranscription, two people with the same first name), write the ruling into one place (for
  example `Reference/aliases.md`) so the same name resolves the same way every time and you never
  ask me twice. Ambiguity you cannot resolve becomes a question for me, not a guess.
- **Keep project code and project knowledge joined.** A project's code lives in `repos/<name>/`, a
  root peer of the four planes, never a plane of its own. Every project also gets a vault entity,
  `Entities/Projects/<name>.md`, as its knowledge hub (what it is, who is involved, the decisions);
  the `repos` module is what keeps the two joined.
- **Treat always-loaded context as a budget, not free storage.** Anything injected into every
  session (a memory index, an always-loaded brief) is a token tax paid on every turn, and it
  competes with the live task for the same finite attention; more context is not monotonically
  better (accuracy degrades as the window fills). So keep the always-loaded tier a small **router**
  and put the **detail** one tier down, disclosed on demand: a memory line is a "read when X, see
  <the note>" pointer, and the note in `Reference/` carries the runbook. When you learn something
  durable, search first and prefer to update an existing note or write nothing over adding a
  duplicate; store the delta and a pointer, not a second copy, so one fact has one home. Capture and
  curation are different jobs: whatever drains new learnings must also compact (dedup, migrate fat
  detail down a tier, demote what is stale, reconcile contradictions toward the newest and toward
  what I stated over what you inferred), never silently dropping a durable fact. Give the always-
  loaded tier a stated cap and, where you can, a measure that makes going over it visible, the way
  the em-dash hook makes a wish into a rule: a budget nothing measures is the one that quietly
  drifts.

## Never, without asking me first

- Delete or overwrite anything I wrote by hand.
- Send an email or message, publish anything, or spend any money.
- Commit a secret. Keys live in `config.yml`, which is git-ignored: `.gitignore` is the mechanism
  behind this rule, not just the prose of it.

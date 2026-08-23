# principles

> The operating rules for your agent, in one governed place: how it should treat you, kept coherent
> across every file that could hold a rule, and enforced by a mechanism wherever "the agent should
> remember" is too weak.

**Contract:** Governance (read before the agent acts; it holds the operating rules and where each one is enforced)
**You provide:** nothing.
**Depends on:** core only. The Core's `CLAUDE.md` is the seed this grows from.

## What your agent builds

- A **`governance/principles.md`** (hand-authored, read before the agent acts - that is what makes
  it governance and not vault knowledge; grown from the Core's `CLAUDE.md`) that names each standing
  rule for how the agent should behave: ask with real options instead of guessing, check the
  almanac for context before answering, honor an entity's pronouns and role, never send or delete
  or spend without confirming. One place, so rules stop leaking and contradicting across
  `CLAUDE.md`, skills, and subagents.
- For each rule, **where it is enforced**: a deterministic **hook or gate** where the rule can be
  mechanized (no em dashes, verify-before-mutating), a **skill or subagent** instruction where it is
  contextual, and **`CLAUDE.md` prose** as the fallback. The strongest available mechanism wins;
  "remember to" is the last resort, never the first.
- **Tiers kept apart**: the non-negotiables (never fabricate a source, never act irreversibly without
  a confirm) held separately from the softer preferences (tone, default to brevity), so a hard rule
  is never quietly demoted to a suggestion.
- **A canonical place for everything.** The folder model in your `CLAUDE.md` gives each kind of file
  one home across four planes: knowledge in `vault/` (a day in `Daily/`, an entity in `Entities/`, a
  diagram's source in `vault/Reference/diagrams/`), a capability in its own `modules/<name>/` folder,
  a cross-cutting rule or bridge in `governance/` (an ADR in `governance/decisions/`), and
  data in `store/`. The rule this module holds is **one artifact, one home**: the agent files each
  thing where it belongs, extends by adding a module folder or a governance file rather than
  improvising a location, and when a new kind of thing has no home it names one rather than
  scattering. A standing check flags any file that landed outside its home, so scatter is caught
  rather than accumulated.
- A **grow-from-corrections habit**: when you correct the agent, it proposes the correction as a
  durable rule here, and, where it can be, as a hook, so the same mistake is not re-learned every
  session. This is the write-back loop that turns a one-time "no, ask me first" into a standing rule.
- A **periodic coherence pass**: the agent re-reads the set, flags rules that contradict each other
  or that a mechanism could now enforce better than the prose, and proposes tightening them.

## The command (optional)

`/principles` - show your agent's operating rules and where each is enforced, add or tighten a rule,
or turn a repeated correction into a standing rule (and a hook where it can be one).

This command is **optional, not part of what makes the module conformant.** A governance module is
*read* before the agent acts, not *invoked*: "show the rules" is opening the file, and "turn a
correction into a standing rule" is usually already the job of your write-back loop (a session-stop
hook plus a reflect skill), so a dedicated command can be pure ceremony over things that already
work. Build `/principles` only if it earns a job those do not. A governance or reference module that
ships no command, and points at its file and its existing loop instead, is the leaner, conformant
shape, not a gap. (In the reference almanac this exact command was declined for that reason.)

## Notes

- Prefer a mechanism to a memory. A rule a hook can enforce should be a hook; a rule a gate can
  enforce should be a gate. Prose is what you reach for when nothing stronger fits, not the default,
  because an agent that has to remember a rule will eventually forget it.
- Hard rules and soft preferences are different things and stay apart. Quietly demoting a
  non-negotiable to a preference is how a safety rule dies without anyone deciding to kill it.
- It pairs with `decisions`: `decisions` records why the system is shaped the way it is; `principles`
  records how the agent should act while working inside it. Both are written down so neither depends
  on anyone remembering.

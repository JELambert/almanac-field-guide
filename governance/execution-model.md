# The execution model

Read this before you add anything that runs on a schedule or a trigger. Your almanac is not only a
set of stores and surfaces; it is a set of things that *happen* (a feed is pulled, a note is
composed, a check runs), and those things need one model or they overlap. This file is that model,
so a scheduler, an orchestrator, and a freshness check do not each grow their own half of the story
and leave the seams between them leaking.

It is a second axis, orthogonal to the four contracts. A module's **contract** (`MODULE_SPEC.md`)
says what it *does* (Signal, Surface, Action, Governance). This says, for anything temporal, what
**fires** it, what **runs** it, and what **watches** it. A module has both: your freshness module is
a Governance contract AND the Monitor; your pipeline is an Action AND the Recipe runner.

## The four roles

| Role | The question | Where it lives |
|---|---|---|
| **Action** | what is the unit of work? | a verb in its owning module (`your-calendar-sync`, `compose-today`) |
| **Recipe** | how do units chain into an outcome? | your pipeline runs it; a governed recipe card names it |
| **Trigger** | what fires a unit, and when? | your machine's scheduler for unattended runs (launchd / cron / systemd); a scheduled agent run for anything that needs a model; a manual command for on-demand |
| **Monitor** | did it run, is the data fresh and complete? | your freshness module (it observes and reports; it never fires) |

## One declaration, read by two roles

Do not write a source's schedule in one place and its freshness expectation in another; they are two
readings of one fact and they will drift apart. Declare, once, on the signal: how often it should
run, whether it is machine-fed or hand-entered, and how stale is too stale. Your scheduler reads
that declaration to know when to fire; your Monitor reads the same declaration to know when to
alarm. When those two are separate copies, you get the failure this model exists to prevent: a
source whose freshness threshold has nothing to do with how often it actually runs, or a source
nothing schedules at all while its check quietly reads "fine."

## The boundary that keeps the roles apart

Your two core principles already say the agent's own runtime is the only place a model is called
(nothing in your code or your cron reaches for a model on its own). That same line is what divides
the Trigger role in two:

- **Unattended, no model** (a feed pull, a rebuild, a backup) is fired by the plain scheduler.
- **Needs a model** (extracting meaning from a transcript, composing the day) is *never* put on the
  plain scheduler. It is fired on demand, or by a scheduled run of the agent itself, which spins up
  a real session and keeps the human confirmation step your Action contract requires.

So the scheduler fires deterministic work; the pipeline runs the model-involving recipes; and no
scheduled job can quietly smuggle in a model call. Keeping that line is what lets you add a
scheduler later without it swallowing the daily agent run.

## Why this earns its keep

The story this model tells is small, and each role has exactly one home, so there is never a second
place for the same decision to live. The alternative, discovered the hard way, is that "things that
run on a schedule" end up spread across your recipe catalog, your pipeline, your hand-written
scheduler config, and your freshness checks, and the most important feed of all ends up with no
schedule, an alarm that cannot fire, and a status that reads green while data sits unprocessed on
disk. One model, four roles, one declaration: that is the whole of it.

See `decisions/0007-the-execution-model.md` for the decision and its stopping rule.

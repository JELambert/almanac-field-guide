# 0007. The execution model

**Status:** accepted
**Module:** execution-model

## Decision

Adopt one model for everything that runs on a schedule or a trigger, orthogonal to the four
contracts. Every temporal thing is one of four roles, each with a single home: **Action** (a unit of
work, a verb in its owning module), **Recipe** (units chained into an outcome, run by the pipeline
and named in a governed recipe card), **Trigger** (what fires a unit: the plain scheduler for
unattended deterministic work, a scheduled agent run for anything that needs a model, a manual
command on demand), and **Monitor** (the freshness module, which observes and reports and never
fires). A fed signal declares its cadence and freshness once, on the signal; the scheduler and the
Monitor both read that one declaration rather than keeping separate copies. The boundary that keeps
the roles apart is the core principle that a model is only ever called inside the agent's own
runtime: unattended schedules fire deterministic work only, and anything that needs a model is fired
on demand or by a scheduled agent run, never by the plain scheduler. Full statement in
`governance/execution-model.md`.

## Why

An almanac is not only stores and surfaces; it is things that happen. Without one model, "things
that run on a schedule" spread across the recipe catalog, the pipeline, the hand-written scheduler
config, and the freshness checks, and no one owns the whole. The failure that follows is concrete
and was observed: the most important feed ends up with nothing scheduling it, a freshness threshold
that has nothing to do with how often it actually runs, and a status that reads green while raw data
sits unprocessed on disk. Naming four roles with one home each, and one declaration read by two of
them, puts a single owner behind every temporal decision so those seams cannot leak.

## Stopping rule

Revisit if a fifth temporal home appears, or a role takes another role's job: a scheduler that
reimplements a unit of work instead of invoking it, a monitor that fires something, a recipe that
writes a schedule, or a source whose schedule is stored somewhere other than its own declaration. If
that happens, fold the drift back to the four roles, or, if the temporal shape genuinely needs a
fifth role, add it here explicitly rather than let the model erode by a role quietly growing a
second job.

# 0006. Two core principles adopted

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** principles

## Decision

Two rules sit at the top of `governance/principles.md` and `CLAUDE.md`, ahead of every other
rule: "Simple and elegant beats complicated, every time" (the first principle), and "Leverage
smaller models whenever possible" (push mechanical, well-scoped work to the smallest capable
model, orchestrated through sub-agents or a workflow, before reaching for the largest one).

## Why

The rest of the principles list governs how the agent treats the operator's data: link as you
write, keep a source pointer, ask rather than guess. None of the original rules said anything
about how the system itself should be built or which model should build it, so there was no
standing check against a module or a workflow quietly getting more complicated, or more
expensive, than the work required, until an operator noticed and rejected it after the fact.
Stating both as principles puts the check before the work instead of after it.

## Stopping rule

Revisit if the smaller-model default measurably produces worse output on mechanical work often
enough that routing to the largest model first would actually be cheaper once retries are
counted, or if "simple" and "correct" trade off often enough that the first principle needs a
named exception. If that happens, add the exception explicitly to `governance/principles.md`
rather than let the rule erode by being silently ignored.

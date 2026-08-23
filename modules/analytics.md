# analytics

> Ask whether two things in your life move together, and get an honest, simple answer instead of a
> guess.

**Contract:** Surface (reads the stores, computes, owns no data of its own)
**You provide:** nothing; it reads the SQLite stores other modules already write
**Depends on:** at least two Signal modules with overlapping dates (e.g. `health` + `finance`, or
training + sleep inside `health`)

## What your agent builds

- A tiny **cross-metric read**: given two named metrics over a shared window, report whether they
  move together (a correlation with its sample size), stated plainly and never as causation.
- A **"worth noting" line**: for a given day, surface the single most unusual number against its own
  recent baseline (a robust outlier, not a p-hacked story), so a daily surface can flag "your
  resting heart rate is unusually high today" without being asked.
- Deterministic only: real statistics in plain code (no model, no LLM), reproducible from the
  stores. It reports effect size and n, and stays silent when the sample is too small to mean
  anything.

## The command

`/analytics` - answer "do X and Y move together?" and "what is unusual about today?" over your own
data.

## Notes

- **Build it small and honest.** The trap here is a `correlate` / `regress` / `insights` suite that
  grows every statistic you might one day want and that, in practice, nobody runs. Start from the two
  reads above and add only what you actually reach for; one correlation you look at is worth more than
  ten you built and ignored.
- Never present a correlation as a cause. Always carry the sample size. Refuse to report on a window
  too small to support the claim. That discipline is the whole point of governing analysis rather
  than eyeballing it.

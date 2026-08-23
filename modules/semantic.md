# semantic

> One governed place that defines what your metrics mean, so every session answers the same
> question the same way instead of quietly drifting.

**Contract:** Governance (read before the agent answers any counted question; computes and mutates nothing)
**You provide:** nothing.
**Depends on:** at least one module that writes a SQLite table (there has to be data to define
metrics over): for example `finance`, `health`, `bookshelf`, `home-inventory`.

## What your agent builds

- A **`semantic.yml`** in `governance/` (hand-authored, read before the agent answers any counted
  question - that is what makes it governance and not vault knowledge), grown from the starter that
  ships at `governance/semantic.yml`, next to `MODULE_SPEC.md`. It names, in one place, each metric
  worth trusting: its dataset, how it aggregates, any filter, and, most importantly, the **period
  it covers**, so "dining spend" and "this week" get defined once. It is written in the shape of
  **[Apache Ossie](https://ossie.apache.org/)**, the open standard for semantic metadata (datasets,
  fields, dimensions, metrics), so the file stays portable rather than a private scribble.
- A habit where **the agent reads `semantic.yml` before answering any counted or filtered
  question**, and resolves the metric through the definition rather than re-deriving it from the
  raw columns and guessing at a name.
- A **write-back loop**: when you settle a definition ("a week is Monday to Sunday", "alcohol is
  logged in drinks, not ounces"), the agent records it here so the ruling holds next session and the
  same number never comes out two different ways.
- Optional **`ai_context` notes** on the metrics that are easy to get wrong, so the definition
  carries its own reporting instructions to any agent that reads it.

A metric is defined once and read the same way forever:

```yaml
dimensions:
  week: { grain: week, week_start: monday }   # Mon-Sun, always
metrics:
  dining_spend:
    dataset: transactions            # a finance store table
    agg: sum
    filter: category = 'dining'
    default_period: week
```

Now "how much on dining this week" resolves through `dining_spend` and the Monday-to-Sunday
`week` every time, instead of a fresh guess each session.

## The command

`/semantic` - show the governed metrics and periods, add or correct a definition, and check that a
number you just reported resolves through the dictionary rather than an ad-hoc query.

## Notes

- Start tiny. The core already keeps a small `governance/semantic.yml`; this module is where you
  grow it into real governance and, if you ever add a BI tool or dashboard, a definition layer they
  can read too. You are never forced past the small file.
- It governs *meaning*, not data. It never mutates a store table; the modules that own the tables
  still own the rows. `semantic.yml` only says how to read them.
- The point is drift prevention. The failure it exists to stop is the same metric ("this week")
  coming out as a trailing seven days one day and a calendar week the next. If a number cannot be
  traced to a definition here, treat that as the bug.
- **It can graduate into an index over a runtime model, and stay honest doing it.** As the module
  matures, the single `governance/semantic.yml` can become the hand-legible INDEX while a
  schema-validated runtime model (a real metric evaluator) becomes the source of truth a
  `/semantic`-style command actually evaluates. When you split them, keep a test that every metric
  named in both agrees on its window, so the index and the runtime model cannot silently disagree.
  The reference almanac did exactly this; the split is optional and you are never forced into it.

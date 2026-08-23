# decisions

> The record of why your system is the way it is: each load-bearing choice becomes a small dated
> record with a stopping rule, so a decision either still holds or tells you exactly how to unwind it.

**Contract:** Governance (read before acting, since a record's dated stopping rule says whether the decision still holds)
**You provide:** nothing.
**Depends on:** core only. Any module can add a record; it needs none of them to start.

## What your agent builds

- A **`governance/decisions/` folder of short records** (the register lives in the governance
  plane, read before acting, per ADR 0005's read-to-act vs read-to-know test; this module's own
  contract is still **Governance**), one per load-bearing choice, each **tagged to the module it governs** (`finance`,
  `semantic`, `nouns`, ...). A record names the decision, why it was
  made, the alternative it rejected, and, the part that matters most, a **dated stopping rule**: a
  revisit-by date plus the exact "if this is no longer true, here is what to delete or change."
- An **enforcing test named in the record** where one can exist: the check that goes red when the
  decision stops being true (the test that breaks if a schema drifts, a total double-counts, a week
  is measured as a trailing seven days). A violated decision then shows up as a failing test, not a
  forgotten paragraph.
- A **one-line registry index**, kept current, listing every record with its module, status
  (accepted, superseded), and its next stopping-rule date, so you can see at a glance which decisions
  are due for review.
- A **habit**: when a non-obvious, contested, or costly-to-reverse choice is made about a module, the
  agent proposes a record here. Trivial additions ("I turned on the gmail module") get nothing; a
  record has to earn its place.
- A **review pass on the dated stopping rules**: when a record comes due, the agent surfaces it and
  asks the one question it was written to ask, then either extends it or unwinds the decision along
  the path the record already spelled out.

## The command

`/decisions` - record a new decision, show the registry, or run the reviews that are due (the choices
that have hit their revisit date).

## Notes

- The stopping rule is the whole point. A decision without an expiry and an unwind path quietly
  becomes cargo-cult; here every record says when to re-check it and what to remove if it no longer
  holds, so the folder stays a live map of your reasoning rather than a graveyard of old paragraphs.
- **Reshaping a built module is exactly what this folder is for.** Dropping a feature, splitting one
  module into two, retiring a command: these are load-bearing, costly-to-reverse choices, so a
  rebuild that deletes code should always leave a record behind. The deletion then has a why and a
  dated stopping rule that can restore it, rather than being an unexplained gap someone re-litigates
  later. (See `governance/MODULE_SPEC.md`, "Rebuilding an existing module," for the loop that
  produces these records.)
- Not every module needs a record, and no trivial choice does. Reserve it for the decisions that
  would be expensive to get wrong or to reverse, and let the rest go unremarked.
- It records, it does not enforce. The named test is what actually holds the line; this module is the
  *why* and the *when to look again*, kept next to the *what* the rest of your modules already build.

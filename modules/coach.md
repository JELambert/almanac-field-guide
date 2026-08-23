# coach

> A fitness, physical-therapy, and nutrition coach persona that reads your health signals and programs your week.

**Contract:** Signal (owns the program-and-goals store over your health signals; it proposes a week, and you decide what you actually do)
**You provide:** nothing beyond the `health` module and your goals.
**Depends on:** the `health` module.

## What your agent builds

- A coach persona in your `CLAUDE.md`: a voice and a standing brief that reads your sleep, activity, readiness, and any injuries from the health signals, then coaches instead of just reporting numbers.
- A small local SQLite table for the moving parts a persona forgets between sessions: your current program, per-session targets, injuries, and goals (browsable with the `datasette` module).
- A weekly plan written as plain markdown in the vault, one note per week, so training, mobility, and nutrition guidance live next to the signals they came from.
- Progression logic: the coach compares this week to recent weeks, adjusts load or volume, and flags when readiness or an injury says to back off.
- A short daily read that turns today's signals into a concrete suggestion: what to train, what to eat toward, or when to rest.

## The command

`/coach` - proposes or updates your week's program, or answers "what should I train today" and "what should I eat" from your latest signals.

## Notes

- The coach only proposes. You decide what you actually do, and you log the outcome; it never edits your health data or logs a session on its own.
- Week-over-week comparisons lean on `semantic.yml` for what a "week" is (Monday to Sunday, always) and how a metric like weekly volume or drinks is totalled, so a trailing seven days is never quietly reported as "the week."
- It is not a doctor. Injury and pain guidance is conservative and always defers to a real clinician for anything acute.
- If you add a task app, let the coach draft reminders for you to approve, never auto-send them.

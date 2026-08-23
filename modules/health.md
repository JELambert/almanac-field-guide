# health

> Sleep, activity, and readiness from your device, plus what you log by hand: food,
> drinks, injuries, and weight.

**Contract:** Signal (owns the health store: what your device reports, plus what you log by hand)
**You provide:** a health data source. What decides the effort is not the brand but the access it offers: a personal API token is an easy pull, a periodic manual export is a recurring middle step, and a source with only an always-on receiver you host and keep running is the hardest of the three.
**Depends on:** core only.

## What your agent builds

- A connection to your health data source, with any key or token kept in `config.yml` (git-ignored), never in a note.
- A daily pull of the signals you care about: sleep (duration and quality), activity (steps, workouts, calories), and a readiness or recovery score if your device reports one.
- A short markdown summary for each day landing in the vault, one entry per day, so your health sits in plain view beside your notes and calendar.
- Optionally, a small local SQLite table of the daily metrics for trend questions ("how did I sleep this month"), browsable with the `datasette` module.
- A **quick log by voice or typing** for the signals a device cannot capture: what you ate (and its macros), drinks, an injury and what it rules out, your bodyweight. These land in the same daily summary and their own small tables, so the whole health picture is in one place. If you add the `coach` module, this hand-logged data is what it programs and eats toward.
- Sensible handling of gaps: a missed sync or an untracked day is left blank, not guessed.

## The command

`/health` - pull the latest signals, write today's summary into the vault, and flag anything unusual for you to look at.

## Notes

Your agent only reads from the source and writes summaries into your own vault; it never posts anything back to the device or acts on the numbers for you. Pick your source during setup by that same axis: token, export, or receiver, and your agent will tell you which one your device actually offers and what it takes to stand up.

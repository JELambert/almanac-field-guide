# screentime

> How you spent time on your devices, as a daily signal you can actually see.

**Contract:** Signal (owns the per-app usage store pulled from your device; a mirror, not a judge)
**You provide:** a device-usage source (for example iPhone Screen Time, read or exported locally).
**Depends on:** core only.

## What your agent builds

- A small local **SQLite table** of per-app and per-category time, pulled from your device and
  browsable with the `datasette` module.
- A short **daily rollup** in the day's note (top apps, total time), so the number is visible
  instead of buried in a settings screen.
- **Trends** on demand: "how much time on that app this week versus last", "which day was
  heaviest".

## The command

`/screentime` - pull the latest usage and answer questions about where your time went.

## Notes

- Reads only, and it is a mirror, not a judge: it reports the number, you decide what it means.
- Any source key lives in `config.yml` (git-ignored).

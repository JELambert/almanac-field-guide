# calendar

> Your schedule woven into the daily note. A Signal (events land in your own store) and an
> Action (creating, moving, or cancelling an event is proposed, never done on its own).

**Contract:** Signal + Action (events land in your own store; creating, moving, or cancelling one is proposed, never done on its own)
**You provide:** a Google account, plus a Google Cloud project and OAuth client (see Notes).
**Depends on:** core only.

## What your agent builds

- A read-only connection to your Google Calendar, with the credentials kept in `config.yml` (git-ignored, never committed).
- A pull step that fetches your events (time, title, attendees, location) into a small local **SQLite table (`calendar.db`), the canonical store**, refreshed over a rolling window so you can ask questions across time (how many meetings last week, who you see most), browsable via the `datasette` module.
- **Folded into the daily note as a Surface**: that day's events render into its note in `Daily/`, so your plans and your record read together, as a view of the table rather than a second copy.
- A morning habit: when you open the day, the agent lays out what is ahead and can flag conflicts or a suspiciously empty afternoon.
- Sensible defaults you can change: which calendars to include, how far ahead to look, and whether all-day items appear.

## The command

`/calendar` - pulls today's schedule into the daily note and shows you what is ahead; give it a date to do any other day.

## Notes

Setting this up takes more than a Google account: you create a Google Cloud project and an OAuth client for it before any credential exists for `config.yml`, with your agent walking you through the console live. If you already did this for `gmail`, the same project and client cover this module too, and there is nothing new to set up. Google will show a "Google has not verified this app" warning the first time you authorize; that's expected for an app you made for yourself, and safe to click through.

The connection is read-only by default, which is the safe choice. If you later want the agent to create, move, or cancel events, that is your call to make: it drafts the change and you confirm it, and it never writes to your calendar on its own.

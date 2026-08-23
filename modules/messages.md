# messages

> Your chat history pulled in and summarized by conversation, woven into the daily record.

**Contract:** Signal (owns the chat store, pulled from a local source; it reads and summarizes, and never sends a message)
**You provide:** access to a message source you can read locally (for example an iMessage database
on a Mac, or a WhatsApp export). Which sources you connect is your choice.
**Depends on:** core only. Pairs with `tasks` (it proposes action items it noticed).

## What your agent builds

- A **local pull** of your messages into a small SQLite table on your disk, from whatever chat
  source you point it at. Nothing is sent anywhere; it reads what is already on your machine.
- A **per-conversation synthesis**: rather than dumping raw threads, the agent writes a short,
  sourced summary of each day's conversation (topics, commitments, mood), so a day of chat becomes
  a few lines you can actually read.
- A **daily block** folded into the day's note, and links to the people involved in `Entities/`,
  so a conversation lives next to everything else that happened that day.
- A **redact path**, so you can scrub a person, a thread, or a bad day out of the record (and any
  derived summaries) in one move.

## The command

`/messages` - pull the latest, summarize each conversation, and fold today's into the daily note.

## Notes

- This is the most personal signal in the guide. It only ever **reads and summarizes**; it never
  sends a message and is never wired to. Decide deliberately which sources you connect, and treat
  the redact path as a first-class feature, not an afterthought.
- Speaker labels from a source are hints, not truth. The agent attributes from what was said and
  leaves a turn unattributed rather than guessing.
- Any source key lives in `config.yml` (git-ignored), never in a note.

# gmail

> Your email pulled into the vault, searchable and summarizable alongside everything else. A
> Signal (mail lands in your own store) and an Action (a reply or a mailbox change is proposed,
> never sent on its own).

**Contract:** Signal + Action (mail lands in your own store; a reply or a mailbox change is proposed, never sent on its own)
**You provide:** a Google account, plus a Google Cloud project and OAuth client (see Notes).
**Depends on:** core only.

## What your agent builds

- A read connection to your Gmail (the OAuth credential lives in `config.yml`, git-ignored, never in a note).
- A pull step that fetches the messages you care about (a search, a label, or a date range you choose) and lands them as rows in a small local **SQLite table (`gmail.db`), the canonical store**: sender, date, subject, labels, and body, pulled incrementally and browsable with the `datasette` module.
- An optional **markdown-note surface**: on request, a message (or a whole thread) renders to a plain note in the vault for reading and linking, as a view of the table rather than a second copy of the data.
- Threading: replies collapse into one note per conversation so a back-and-forth reads top to bottom.
- On request, a short digest note: what arrived this week, who is waiting on you, what looks like it needs a reply.

## The command (optional)

`/gmail` - pull new email since the last run into the vault, and offer a short summary of what came in.

Optional, not required. The pull can instead run embedded in your daily flow (the way the reference
Almanac folds a `## Mail` block into the daily note as part of its day-processing), with `/q` covering
ad hoc search and a separate triage skill turning actionable mail into tasks. Those three surfaces
together do the command's whole job, so build the standalone `/gmail` only if that daily fold plus
`/q` leave a gap you actually feel.

## Notes

- The real first step isn't just "having a Google account": you create a Google Cloud project and an OAuth client for it before any credential exists to put in `config.yml`, with your agent walking you through the console screens live. The same project and client also cover `calendar`, so you only do this once. Google will show a "Google has not verified this app" warning the first time you authorize; that's expected for an app you made for your own personal use, and safe to click through.
- The agent only reads and drafts. Anything that sends, replies, archives, labels, or deletes in your actual mailbox is proposed to you and done by you. Nothing here sends mail on its own.
- You decide the scope of the pull (which labels or searches). Leave newsletters and noise out unless you want them archived too.

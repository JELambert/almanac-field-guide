# web

> A Surface: a small web front-end that runs locally over your vault and data, reading what other
> modules already wrote and showing it back to you in the browser. It owns no data of its own.

**Contract:** Surface (reads what other modules already wrote and shows it back in your browser; it owns no data of its own)
**You provide:** nothing (it runs on your own machine).
**Depends on:** core only, and reads `aesthetic` for its look.

## What your agent builds

- A small **local web app** that reads your vault and serves it in your browser at an address on your own machine, so nothing you view ever leaves your disk.
- A **home view**: today's daily note, recent entries, and quick links into `Entities/`, `Reference/`, and `Inbox/`, with your markdown rendered for comfortable reading.
- **Search across the vault**, plus simple browse-by-folder and browse-by-entity, so you can find a note without opening a file tree.
- If any module has built a **SQLite table** (finance, gmail, health, and the like), a light read-only panel that lists and filters it. For real table work, the `datasette` module is the better browser, and the agent points you there.
- A **run step** the agent sets up so you can start and stop the app with one command, and a note in your `CLAUDE.md` recording how to launch it.
- **The gate lives in the skill, not in memory.** The `/web` skill reads `governance/aesthetic.md` as its first step, loading the palette, type, and spacing before a single page renders, so every page inherits the look without you or the agent ever having to say "follow the aesthetic."

## The command

`/web` - starts the local front-end and opens it in your browser, serving your vault and any module tables as read-only pages.

## Notes

- This surface **reads and displays**. It does not send, delete, spend, or publish, and it has no button that does. Editing your record still happens through your files or your agent, where you approve each change.
- It listens on your own machine only. If you want to reach it from your phone or another device, add the `remote` module rather than opening it to the wider internet.
- No key is required. If a view ever needs one, it lives in `config.yml` (git-ignored), never in a note and never committed.

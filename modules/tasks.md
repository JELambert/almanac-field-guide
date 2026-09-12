# tasks

> Action items captured from everything else, gathered in one place. A Signal (open items land
> in your own list) and an Action (syncing one to an outside task app is proposed, never
> automatic). The list serves two readers: you, and your agent, which keeps its own outstanding
> work here so nothing it owes you goes dark between sessions.

**Contract:** Signal + Action (open items land in your own list; syncing one to an outside task app is proposed, never automatic)
**You provide:** a task app (optional). Nothing is required; a plain markdown list works on its own.
If your project code already lives on a git forge, that forge's issues plus a project board are a
natural tracker: work items link to the commits and pull requests that resolve them.
**Depends on:** core only.

## What your agent builds

- One running list of open action items, kept as a markdown file in the vault (for example `Reference/tasks.md`), or a small local SQLite table when you want to sort and filter (browsable with the `datasette` module).
- A capture habit: as your agent reads daily notes, meetings, email, and the rest, it proposes new items it noticed ("I should...", "don't forget to...") and appends the ones you approve.
- A light shape per item: what it is, when it came up, where it came from, and whether it is open or done, so nothing is orphaned from its context.
- A dedupe pass, so a thing mentioned twice becomes one item that gets updated, not two.
- A place for your agent's own work: when it finds a bug, defers a build, or promises a follow-up,
  it records that as an item too, so the next session can pick it up cold from the note plus its
  comments. Before it starts substantive work, it reads the open list first, to extend an item
  instead of opening a second and to pick up context a prior run wrote down.
- Optional sync to your task app of choice, if you name one and supply its key in `config.yml`. A
  git-forge project board is one such choice: items tied to a repo become issues on that repo and
  join the board; items with no repo (a life task, or your agent's own outstanding work) become
  draft items on the same board. Which tracker holds an item is a detail; the capture, dedupe, and
  propose-not-automate habits below are the same either way.

## The command

`/tasks` - gather open action items across the vault, show the current list, and propose anything new it found for you to accept or drop.

## Notes

- The agent proposes items; you decide what makes the list, and marking something done, deleting it, or pushing it to an outside task app is your call, not automatic.
- Any task-app key lives in `config.yml` (git-ignored), never in a note or committed file.
- Keep it to committed actions. A link you want to read later is not a task; park those elsewhere.
- Moving from one tracker to another is done a few items at a time, by you, with the two running
  in parallel until the old one is empty. A bulk sweep loses the context each item carried; a
  hand-picked move keeps it. Your agent carries an item's origin as provenance on the new record.
- Pull before you push. Your agent reads the open list before starting substantive work, and writes
  its own outstanding work as an item, so what it owes you is visible instead of living only in a
  session that ends. This is a habit, not a lock: nothing forces the read, so it is worth stating.

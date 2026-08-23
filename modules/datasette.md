# datasette

> A Surface: a browsable, shareable view of the SQL tables some modules build, in your own browser.
> It owns no data itself; it only opens a window onto tables other modules already wrote.

**Contract:** Surface (a browsable window onto tables other modules already wrote; it only ever reads them)
**You provide:** nothing (a small local viewer that runs on your machine).
**Depends on:** a module that writes a SQLite table (for example `finance` or `bookshelf`).

## What your agent builds

- A small local **viewer** pointed at the SQLite tables your other modules already wrote (transactions, a book catalog, places, and so on): plain data on your disk, now with a window over it.
- A **browser page** you open locally where you can sort, filter, and page through each table without touching a spreadsheet or writing SQL.
- A **saved-query shelf**: the agent turns a plain-English question ("dining this year", "books I own by author") into a query you can bookmark and reopen, so the views you care about are one click away.
- A quiet **refresh**: when a source module adds rows, the viewer sees them next time you open it, so the picture stays current on its own.

## The command

`/datasette` - opens the local viewer over your tables and helps you build or reopen a saved view.

## Notes

- This viewer runs on your machine and is for your eyes by default. **Publishing or sharing a table beyond your machine is yours to do**: the agent can prepare a view, but you personally decide anything that puts your data on a network or in front of another person.
- It only ever **reads** the tables. Editing or deleting rows happens back in the module that owns them, never here.
- Nothing here needs a key. If a source module used one, that key stays in `config.yml` (git-ignored) and this module never touches it.

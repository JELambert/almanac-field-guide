# home-inventory

> A catalog of what is in your home, room by room: ask what you own and where it lives.

**Contract:** Signal (owns the belongings store, one row per item, filled from a room photo or a spoken list you confirm)
**You provide:** your rooms, as photos you take or items you type in.
**Depends on:** core only.

## What your agent builds

- A small local **SQLite table** of your belongings, one row per item, tagged by room and category (electronics, kitchen, tools, and so on). It is plain data on your disk, and the `datasette` module can browse it in your browser.
- An **intake pass**: hand it a room photo or a spoken list, and it proposes items with a room, category, and a short description; you confirm, and it adds the confirmed rows.
- Room notes written into the vault as markdown (for example one note per room under `Reference/`), so each space has a readable inventory next to everything else.
- Optional detail fields when you care to add them (serial number, purchase date, rough value, warranty), useful for insurance or a move.
- **Plain-English answers** on demand, so you can ask "what is in the garage" or "where did I put the spare cables" and get a sourced list back.

## The command

`/home-inventory` - logs new items from a photo or a spoken list, and answers what-you-own and where-it-lives questions from your own catalog.

## Notes

- The agent only proposes rows. You confirm each item before it is added, and you make any decision about what to keep, discard, or claim on insurance yourself.
- Photos you supply are read to draft items, then it is your call whether to keep the photo in the vault or delete it. It never deletes your files on its own.
- Do not type card numbers or passwords into item notes; the vault is plain text. Any key stays in `config.yml` (git-ignored).

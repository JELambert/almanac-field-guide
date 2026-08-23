# bookshelf

> A catalog of the books you own, editions and all, and the worked example of cataloging any area you care about.

**Contract:** Signal (owns the book catalog store, filled by ISBN or title you type, or from a shelf photo)
**You provide:** the books you own, as ISBNs or titles you type (or photos of your shelves).
**Depends on:** core only.

## What your agent builds

- A small local SQLite table of the books you own: title, author, and the edition details that matter (publisher, year, format, ISBN when you have it), the durable store for everything below and browsable with the `datasette` module.
- An intake step that turns your input into rows: you type or dictate a title or an ISBN and your agent fills in the edition details. A shelf-photo path is optional, for batch-cataloging a whole wall at once, where the agent reads the spines and proposes what it sees for your review.
- An edition pass, since owning a work and owning a particular printing are different things: your agent asks or infers which edition is on your shelf so the catalog reflects what you actually hold.
- A short markdown index in the vault (for example `Reference/bookshelf.md`), grouped how you like (by author, shelf, or subject), so the catalog reads like any other note.
- A lookup habit: standing in a bookstore you can ask "do I already own this," "which edition," "is mine the better printing," and get an answer from your own shelf.

## The command

`/bookshelf` - add books by ISBN or title (shelf-photo intake optional), and answer what you own and which edition when you ask.

## Notes

- Your agent proposes rows from a photo or a title; spine reading is imperfect, so you confirm the batch before it lands, and correcting, merging, or deleting an entry is your call.
- This is the pattern for cataloging anything you own or track (wine, tools, board games, a home library): the same table plus markdown index plus lookup shape works for any area, so treat this card as a template to copy.
- `bookshelf` is what you OWN; the sibling `reading` module is what you are reading NOW (a light mirror of a Goodreads-style shelf). Different question, different lifetime, so they are separate modules; take one or both.

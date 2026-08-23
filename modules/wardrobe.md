# wardrobe

> A catalog of what you own to wear, and which brands and cuts actually fit you.

**Contract:** Signal (owns the garment store, text-first and logged by hand; nothing here shops or spends)
**You provide:** your closet (photos or typing).
**Depends on:** core only. Same shape as `bookshelf`, a different area.

## What your agent builds

- A small local **SQLite table** of your garments (type, colour, brand, fit notes),
  browsable with the `datasette` module. Text-first: a photo is optional.
- A **"do I already own this"** answer, so shopping starts from your closet instead of
  a blank slate.
- A **packing helper**: name a trip and it builds a kit from what you actually own.
- A **fit picture**: which clothiers and which cuts work for your body, so "does this
  brand fit me" gets a grounded answer from what you have logged, not a guess.

## The command

`/wardrobe` - log a garment, ask what you own, build a trip kit, or check a brand's fit.

> Worked example, not a rule: the corrections below are real ones, settled for this module and
> written down the moment they surfaced. Copy the pattern (write the correction down when you
> make it), not the specifics; yours will differ.

## Notes

- Zero-chore by design: no wear log, no coverage score, nothing to tick off. It answers
  three questions (do I own this, what do I pack, what fits), and only those.
- Never assume a garment's colour, cut, or even ownership from a photo alone; confirm
  from your word. A thin catalog is not enough to generalise a verdict about a brand.
- Local only. Nothing here shops or spends.

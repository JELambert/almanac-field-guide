# research

> Your reading and reference library, ingested and queryable: papers, citations, and notes on
> what you have read, all next to the rest of your record.

**Contract:** Signal (owns the library index of what you have read, ingested from your reference manager)
**You provide:** a Zotero account (free), or any reference manager that exports plain files.
**Depends on:** core only. Pairs well with `notes`.

## What your agent builds

- An **ingest step**: hand it a paper (a PDF, a DOI, or a link) and it resolves the metadata,
  files the reference in your library, and keeps the citation key so you can cite it later.
- A **literature note** in the vault as markdown, one per source under `Reference/`, capturing the
  claim, the method, and why it mattered to you, linked to the people and projects it touches.
- A **library index**: a running note (or a small SQLite table the `datasette` module can browse)
  of what you own, so "what have I read on X" and "which paper said Y" get a sourced answer.
- Optional **corpus mode**: point it at a paper's whole bibliography or a reading list and it
  ingests the set at once, so a literature review starts from your own shelf, not a blank page.

## The command

`/research` - ingest a source into your library and write its note, or answer a question from
what you have already read.

## Notes

- Keep the reference manager as the system of record for citations; the vault holds your notes
  and the index. Both are plain files you own, and the manager exports open formats (BibTeX, RDF,
  JSON), so nothing is locked in if you leave it.
- Any account key lives in `config.yml` (git-ignored), never in a note.
- The agent drafts the literature note; the reading, and the judgment about what a source means,
  stays yours.

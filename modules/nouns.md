# nouns

> The layer that turns names into things: every person, project, place, and concept you mention
> becomes one canonical node, and the links between them become the graph the whole vault hangs on.
> A Governance module: read before the agent writes a name; it does not transform or interpret
> your data.

**Contract:** Governance (read before the agent writes a name; it does not transform or interpret your data)
**You provide:** nothing.
**Depends on:** core only. Every other module feeds it (a name in an email, a merchant on a
transaction, a speaker in a transcript all resolve to the same node), and it needs none of them to
start.

## What your agent builds

- A **`vault/Entities/` folder of plain-markdown notes**, one file per thing that matters: people,
  projects, places, organizations, and concepts. Each note is the canonical home for that entity,
  with a short frontmatter block (its aliases, role, any stable ids) and a body of dated, **sourced**
  facts. These files are the nodes of your vault's graph.
- An **alias dictionary** (one markdown file) that maps every surface form to a canonical node:
  nicknames, misspellings, and the way a transcription tool mangles a name, so "Augie", "Audrey",
  and "Adi" all resolve to one person instead of spawning three. New aliases are proposed to you,
  never invented silently.
- **Wikilinks as edges**: the agent links every mention in a note to `[[its-entity]]`, so the graph
  view and backlinks show the real relationships. These links are many-to-many and often symmetric
  (person to person, note to note, concept to concept), which is exactly the shape the `semantic`
  layer cannot express, and the reason this is its own layer.
- A small **`entity_map` SQLite table** the `datasette` module can browse, joining an outside
  identifier (an email address, a chat handle, a bank merchant string) to the canonical entity slug,
  so a mention buried in any module's data points at the same node as a mention in your notes. It
  is a derived lookup rebuilt from the entity notes above, not a Signal (see
  `governance/MODULE_SPEC.md`).
- A **resolve-before-write habit**: before writing a name, the agent resolves it to a canonical
  entity, and when it genuinely cannot tell two people apart it asks rather than guesses. When a new
  fact surfaces in conversation, it is written **back** to the entity note with a pointer to where it
  came from, so the graph gets denser over time instead of going stale.

Concepts are nouns too. A topic you keep returning to gets its own note and its own links, so the
graph holds your knowledge and your relationships in one shape, not just your contacts.

## The command

`/nouns` - resolve a name to its node, show an entity's facts, links, and backlinks, add an alias,
write a new fact back to an entity, or merge two nodes that turned out to be the same thing.

## Notes

- This is the **things** layer, and it sits under the other two. `semantic` governs the shape and
  meaning *inside* each module; `verbs` holds the bridges *between* modules; and a bridge almost
  always joins on a noun (a shared person, place, or day), so `verbs` is only as reliable as the
  nodes here are clean. `nouns` does not transform or interpret your data; it is read before
  the agent writes a name.
- Two rules the agent never breaks without asking: it never **merges** two entities (irreversible
  and easy to get wrong), and it never rewrites a note you authored by hand (it appends, with a
  source). Ambiguous resolution is a question, not a guess.
- Person resolution is the hardest part and the last to feel finished. Start with the handful of
  people you name most and let the graph earn its density from real mentions, rather than seeding
  every contact up front. An entity resting on one thin mention is a question, not yet a node.

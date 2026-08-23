# verbs

> The bridges between your modules: named recipes that say how to combine two or more of them into
> an answer no single module holds, like email plus calendar plus messages into what a meeting
> actually was, or a charge plus your tasks plus that day's transcript into why you paid it.

**Contract:** Governance (read before the agent composes an answer across modules; a bridge composes, and never mutates a module's data)
**You provide:** nothing.
**Depends on:** two or more other modules to connect (it is the layer that joins them), and it leans
on `nouns` for the thing most joins land on.

## What your agent builds

- A place, kept in **`governance/verbs/`** (one recipe per file, read before the agent composes an
  answer - governance, not vault knowledge), that declares the **cross-module bridges** as named
  recipes: which modules combine, on what key, and what the combination is good for. "A meeting is
  `calendar` + `gmail` + `messages` + the recording, joined on the time and the people." "A charge
  is categorized from `finance` + your open `tasks` + that day's transcript, joined on the date."
  These are the joins that make separate modules behave like one record.
- For each bridge, the **join key**, which is almost always a shared **noun** (a person, a place, a
  project) or a **day**. This is why `nouns` sits underneath: a bridge is only as good as its two
  sides landing on the same node.
- The reason this lives here and not in `semantic`: the semantic layer (Apache Ossie) can describe
  the joins *inside* one module, but it structurally cannot express a join *across* two modules. Those
  cross-module joins have nowhere else to be declared, so they live here, as documentation an agent
  reads before it composes an answer from more than one source.
- A **resolve habit**: a spoken request ("what actually happened in that meeting", "why did I pay
  this") maps to the bridge that answers it, and the agent runs that recipe rather than re-inventing
  the join every session.
- New bridges are added as you discover a useful combination, so the connective tissue grows from
  real questions rather than being designed up front.

## The command

`/verbs` - show the cross-module bridges you have, run one to compose an answer across several
modules, or declare a new bridge (which modules, on what key, for what question).

## Notes

- It is the **connections** layer. `nouns` holds the things, `semantic` governs each module's own
  shape and meaning, and `verbs` is how the modules reach across to each other. A bridge composes; it
  never mutates a module's data.
- A bridge is documentation, not a query engine. It names which modules join and on what key; the
  agent still reads the actual rows through each module, so every module stays the sole owner of its
  own data.
- Start from questions you actually ask that need more than one module to answer. A question a single
  module already answers does not need a bridge; the bridges are exactly the answers no island holds
  alone.

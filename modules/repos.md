# repos

> Where your code projects live and how the agent works with them: git-host auth set up once, your
> repos tracked and reachable, and each one joined to its notes in the vault. A Signal (it tracks
> your projects) and an Action (it runs gated git and GitHub operations).

**Contract:** fundamentally a peer folder (external code beside the four planes), with an **optional**
Signal + Action layer on top (a tracking store, and gated git and GitHub operations). The bare
peer-folder shape is the lean default; the store and the actions are worth building only if keeping
repo status by hand becomes a real recurring need.
**You provide:** a git-host account (GitHub by default; any host works), and a token or SSH key.
**Depends on:** core only (it uses the git the core already set up). Pairs with `nouns`, since each
project is an entity.

## What your agent builds

- **Git-host auth, set up once.** The agent authenticates you to your host (a `gh` CLI login, an SSH
  key, or a token kept in `config.yml`, git-ignored and never committed) a single time, and every repo
  uses it from then on. This is the one piece of setup that unblocks everything else.
- **A home for your project code: `repos/`.** Your project repositories live in `repos/<name>/`, a
  root **peer** of the four planes (this is external work the almanac supports, not the almanac's own
  machinery). The agent clones them here and keeps them current.
- **A track of what you are working on (the Signal).** A small local table records your projects:
  which repos exist, their branch and status, last activity, open PRs, so "what am I working on" and
  "what has gone stale" are answerable, and browsable with the `datasette` module.
- **Gated git and GitHub actions (the Action).** Commit, push, open a pull request, create a repo: the
  agent drafts and proposes, and anything that publishes or is otherwise irreversible is done by you,
  never automated.
- **The join to the vault.** Each project gets a `vault/Entities/Projects/<name>.md` entity, the
  knowledge hub for it (what it is, who is involved, the decisions, links to its emails and tasks),
  linked to its repo path. The entity is where the almanac's knowledge about the project lives; the
  code stays in `repos/<name>/`.

## The command

`/repos` - set up or refresh git-host auth, clone or start tracking a project, show what you are
working on and what has gone stale, or draft a commit or PR for your review.

## Notes

- `repos/` is a peer of the four planes, not a fifth plane. It holds work the almanac supports, and
  each project's code stays in its own git repo; the almanac only tracks it and links it to its
  knowledge. A project spans `repos/` (code) and `vault/` (knowledge), joined by its entity, the same
  way a module spans `modules/` (card) and `store/` (data).
- Auth is set up once and lives in `config.yml` (git-ignored) or your OS keychain, never in a note or
  a committed file.
- Anything that publishes (a push to a shared branch, a pull request, a new public repo) is proposed
  by the agent and done by you. No project is ever pushed or published on its own.
- A project's knowledge (people, decisions, emails) belongs in its vault entity; the repo holds only
  the code. One join, and one home for each.
- `repos/` is also where a co-authored piece of **writing** lives once it graduates from a solo vault
  draft (see the `writing` module): the manuscript becomes a `repos/<slug>/` peer for the duration of
  the collaboration, joined by its project entity, then folds back to the vault. Even then, repo
  creation and pull requests run through generic gated git operations, not a repos-specific action.
- The lean default is a bare peer folder with no tracking store and no repos-specific action, using
  the generic git the core set up. Build the optional Signal store and gated actions only when "which
  repos are stale" becomes a genuine recurring question the ad hoc answer cannot serve.

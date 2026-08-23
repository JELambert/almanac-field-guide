# finance

> Transactions and balances, categorized and queryable: a bookkeeper you can just ask.

**Contract:** Signal (owns the transactions-and-balances store; it reads, and never moves, sends, or spends money)
**You provide:** a bank aggregator key (a read-only connection to your accounts) - effort varies a lot by aggregator, see Notes.
**Depends on:** core only.

## What your agent builds

- A small local **SQLite table** of transactions and balances, pulled from your accounts through the aggregator and kept up to date. It is plain data on your disk, and the `datasette` module can browse it in your browser.
- A **categorization pass**: for each new transaction the agent proposes a category (groceries, rent, dining, and so on), you confirm, and it remembers the rule so similar charges categorize themselves next time.
- **Period summaries** written into the vault as markdown (for example a monthly note under `Reference/`): what you spent, where, and how balances moved.
- **Plain-English answers** on demand, so you can ask "how much did I spend on dining last month" or "what is my checking balance" and get a sourced number back.

## The command

`/finance` - pulls the latest transactions, walks you through categorizing anything new, and answers money questions from your own ledger.

## Notes

- This module **reads**. It never moves, sends, or spends money, and it is never wired to. It proposes categories and writes summaries; you approve them and you make every actual financial decision yourself.
- Define your money metrics in `semantic.yml`, not ad hoc. What "dining" covers and what "last month" means get pinned down once, so "how much on dining last month" returns the same figure every time you ask, from any module or session. The `semantic` module is where that lives.
- Aggregators are not interchangeable in effort. **SimpleFIN Bridge** is the one to reach for first: you paste a single token from their site into `config.yml` and you're pulling. **Plaid** is more capable but heavier: it needs a developer signup, and then an interactive "Link" login in a browser for each bank you connect, served from a small local web page your agent stands up. A "bank aggregator key" is not always a simple drop-in, and linking each institution is its own step regardless of which you pick.
- Your aggregator key lives in `config.yml` (git-ignored), never in a note and never committed.
- A read-only aggregator connection is the safe default: pick one that cannot initiate transfers.

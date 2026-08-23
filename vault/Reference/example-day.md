# What a lived-in day looks like

> **Illustrative sample, not your data.** The guide ships with `vault/Daily/`, `vault/Entities/`,
> and `store/` deliberately empty, because that content is yours to live into, not ours to fake. So
> here is one made-up day, filled in, to show the payoff a reader cannot see in an empty folder:
> what a daily note reads like once your signals are flowing, and what it feels like to ask your own
> files a question. Everyone and everything below is invented. This file lives in `Reference/` on
> purpose, so your knowledge plane stays truly empty until your first real day; delete it whenever
> you like.
>
> The modules in play here are `calendar`, `gmail`, `health`, `location`, `finance`, `tasks`,
> `meetings`, and `semantic`. Take fewer and you see fewer sections; the shape is the same.

---

Below is a single note from `vault/Daily/`, exactly as the agent composes it: a short briefing at the
top, then the day's signals folded in underneath, with people and projects linked to their entity
files as they come up.

```markdown
---
date: 2025-03-18
type: daily
weekday: Tuesday
---

# Tuesday, March 18

## Briefing

Three things today. The [[Q2 Roadmap]] review with [[Sam Rivera]] at 2pm is the one that needs
you sharp: Sam's email overnight pushed back on the March timeline, so read it before the call
(flagged below). Your readiness is down after a short night (5h42m), so the briefing keeps the
morning light. Nothing else is urgent; one reply is waiting and one invoice cleared.

## Calendar

- 09:30  Standup (15m)
- 14:00  [[Q2 Roadmap]] review with [[Sam Rivera]] (45m) - prep the timeline pushback
- 18:30  Dinner with [[Dana Okafor]] at [[Cafe Lisbon]]

## Needs a reply

- **[[Sam Rivera]]**, 06:41 - "Re: Q2 timeline." Wants to slip the roadmap two weeks and is asking
  whether engineering agrees. A reply is drafted in your mail for you to review and send; it does
  not go out on its own.

## Health

- Sleep 5h42m (readiness 61, below your 30-day baseline of 74)
- Resting HR 58, HRV 42
- Yesterday: 8,900 steps, one 32m strength session

## Where you were (yesterday)

- Home until 08:10, office 08:40 to 17:55, [[Cafe Lisbon]] 18:20 to 20:05, home after.

## Money

- Invoice from [[Northwind LLC]] cleared, +$2,400.
- Dining: $54 at [[Cafe Lisbon]] last night (category: dining).

## Log

- 11:00  Settled the [[Q2 Roadmap]] scope with [[Sam Rivera]] over chat: holding the April 1 date,
  cutting the reporting tab to make it. Wrote the decision into [[Q2 Roadmap]].
- 15:30  Call with [[Dana Okafor]] about the [[Community Garden]] permit. She is handling the city
  form; you owe her the site photos by Friday.
```

The links in double brackets are live. `[[Sam Rivera]]` opens a person's entity file with their role,
how to reach them, and every past mention pulled together; `[[Q2 Roadmap]]` opens a project note that
now carries the scope decision from 11:00; `[[Cafe Lisbon]]` is a place that also shows up in your
location log and your dining spend. That weave, the same names linked the same way across days, is
what turns a pile of notes into something you can actually ask questions of.

---

## Asking it a question

Because the numbers resolve through `governance/semantic.yml`, a plain-English money question comes
back the same way every time, and traceably:

> **You:** how much have I spent on dining this week?
>
> **Almanac:** $186 on dining this week (Monday March 17 to Sunday March 23, the Monday-to-Sunday
> window `semantic.yml` defines for "this week"). Four transactions: $54 at [[Cafe Lisbon]], $61 at
> [[Marumi]], $38 and $33 at two coffee shops. That is the `dining_spend` metric (sum of the
> `dining` category over the week dimension), so if you ask again on Friday you get the same window,
> not a rolling seven days that quietly moves.

Nothing here was computed ad hoc. "This week" is a definition, "dining" is a defined category, and
the answer names both, which is the whole reason a metric lives in `semantic.yml` instead of being
re-derived in prose each time.

---

## What made this possible

- **The briefing** read across `calendar`, `gmail`, `health`, and `tasks` at once, and none of it was
  sent anywhere: the Sam reply is a draft you approve, not a mail that went out.
- **The signals** each landed in their own store (`health`, `location`, `finance`) and were folded
  into one note, so the day reads as a day, not as five dashboards.
- **The links** joined this note to the people, projects, and places it mentions, so tomorrow's note
  and last month's both reach the same [[Sam Rivera]] and the same [[Q2 Roadmap]].
- **The number** resolved through the governed dictionary, so it means one thing and cites where it
  came from.

Multiply this by months and you have a lived-in almanac: an archive you can read like a journal and
query like a database, sitting in plain files you own. That is what the empty folders are waiting to
become.

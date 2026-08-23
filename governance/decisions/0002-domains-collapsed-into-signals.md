# 0002. Domains collapsed into Signals

> **Worked example:** the field guide's own design decision, illustrating the `decisions` module.
> Keep it, archive it, or replace it with your own during setup.

**Status:** accepted
**Module:** MODULE_SPEC

## Decision

There is no separate "Domains" category. A signal is a signal whether it is ingested by a
connected feed (`gmail`) or entered by hand (`wardrobe`, `bookshelf`, `home-inventory`): both own
one store and land data in it. How the store gets filled is a property of the signal, not a
different kind of module.

## Why

The old three-bucket scheme, Signals, Domains, Surfaces, treated hand-entered data as a separate
"Domains" kind from feed-pulled data, even though both do the identical job under the Signal
contract. That split forced every hand-entered module into a bucket that behaved exactly like
Signal but was named differently, duplicating a contract for no behavioral reason and doubling the
number of buckets a new module had to be sorted into.

## Stopping rule

Revisit if a hand-entered module needs behavior a fed module never does, something a plain Signal
cannot express, not just a different populate-method. Bookshelf's own photo-review pass already
lives inside the ordinary Signal contract without strain, so the bar is a genuine behavioral
divergence. If that happens, open a signal sub-kind for it rather than reviving a whole second
bucket.

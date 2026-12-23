---
# qou-kzrg
$schema: bean/1.0.0
title: State Theorem A of dgkmsv2009 in Lean as a cited result
status: todo
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T17:43:31Z
parent: qou-5vkl
---

**121 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:brunnian-property-of-borromean`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A` in `library/deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/knots-particles-confinement/brunnian-property-of-borromean.md:3`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

---
# qou-6ru0
$schema: bean/1.0.0
title: State Theorem 6.4 of baseilhac-benedetti2007 in Lean as a cited result
status: todo
type: task
priority: normal
tags:
    - cited-result
    - literature-only
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T18:19:36Z
parent: qou-5vkl
targets:
    - 'conj:binding-qbeta-complex-volume'
---

**33 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 19 are in the companion papers.

Blocks that cite it: `conj:binding-qbeta-complex-volume`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `agt-v7-n2-p13-s#theorem:6.4` in `library/agt-v7-n2-p13-s/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/mass-endomorphism/binding-qbeta-complex-volume.md:105`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `agt-v7-n2-p13-s#theorem:6.4`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.



2026-12-23 18:20Z (swarm manager, on the report of thread "Prove volume additivity over blocks"): parked as literature-only, not closed. The paper cites Baseilhac–Benedetti Thm 6.4 only as background literature (binding-qbeta-complex-volume.md). Stating it needs their whole theory of quantum hyperbolic partition functions. The use count of 33 in cited-120-ranked.tsv is an upper bound through uses[]; no block's proof depends on it. Reopen if a block comes to rest on it.

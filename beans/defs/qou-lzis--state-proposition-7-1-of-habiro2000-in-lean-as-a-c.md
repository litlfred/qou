---
# qou-lzis
$schema: bean/1.0.0
title: State Proposition 7.1 of habiro2000 in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T17:47:41Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:borromean-colored-jones-habiro-prior-art`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `1172-3#proposition:7.1` in `library/1172-3/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/mass-theory/borromean-colored-jones-habiro-prior-art.md:1`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `1172-3#proposition:7.1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23T17:47:41Z, claimed by "Prove cited information and knot results in Lean" (lane R5-N7).

Reading of the source. The extracted text sets R'_n = R_n/[n]!. With that normalisation Prop 7.1 is off by a power of a - 1/a. At l = m = n = 1 the bracket of the Borromean rings gives <R_1,R_1,R_1> = (a - 1/a)^4 [3]!, and the printed value is (a - 1/a)^n [2n+1]!/[n]!. The two agree when R'_n = R_n/((a - 1/a)^n [n]!). The same normalisation is the one that makes Prop 6.2 (the twist by omega) true at x = z^2, and it matches the trefoil computation in section 9 and the Borromean sum in section 3. So the Lean statement uses R'_n = R_n/{n}! with {n}! = (a - 1/a)^n [n]!, written without fractions: <R_l,R_m,R_n> = 0 unless l = m = n, and <R_n,R_n,R_n> = (a - 1/a)^(4n) [n]!^2 [2n+1]!. Checked by hand at n = 1 only so far.

2026-12-23T17:50:09Z, lane R5-N7: the statement is written and compiles: `QOU.HeckeTemperleyLieb.TLRect.HabiroProp71` (HeckeTemperleyLieb/HabiroBorromean.lean, copy in /mnt/project-files/milestone-drain-2026-12-22/round5/habiro-7-1/). The bracket is computed in the Temperley-Lieb category over any commutative ring with a unit A, for the closed braid (s1 s2^-1)^3 with cabled strands. chk.py there evaluates it modulo a prime at one random A: it agrees for all 27 triples (l, m, n) with entries at most 2, and for (3,1,2) and (3,2,1). That is a check, not a proof. Waiting for a second reader; the proof has not started.

2026-12-23 17:50Z, second reader: swarm manager (session https://claude.ai/code/session_01Qmmkt6wxLZCtkHgqTCa6rg), against the extracted text and its section 9 cross-check; not against the printed page 41. The proof has started (lane R5-N7).

2026-12-23T18:45Z, lane R5-N7: **proved**. `QOU.HeckeTemperleyLieb.TLRect.habiroProp71 : HabiroProp71 A hδ` (HeckeTemperleyLieb/HabiroProp71.lean), over any commutative ring K with a unit A, no sorry, only the standard axioms. The citation tag now sits on this proof. Route: <R_l,R_m,R_n> is cyclic in its colours and vanishes when the third colour exceeds the second; for equal colours two of the R_n are replaced by z^n, each clasp of cables contributes an R-matrix entry prod (1 - a^(-+2k)), and the closure of R_n on 2n strands is a product over its eigenvalues. Lean-only; it goes in a pull request of its own after PR 18468 merges.

2026-12-23: PR 18496 (issue 18495), Lean only.

2026-12-23T20:07Z: PR 18496 merged into main (eb95b75240). Done.

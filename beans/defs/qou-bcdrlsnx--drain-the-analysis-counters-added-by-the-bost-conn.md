---
# qou-bcdrlsnx
$schema: bean/1.0.0
title: Drain the analysis counters added by the Bost-Connes and type III_1 proofs
status: in-progress
type: task
priority: high
created_at: 2026-12-23T05:05:36Z
updated_at: 2026-12-23T05:21:49Z
---

Drain the real-analysis counters that the Bost-Connes, Kohno and type III_1 proofs add (issue #17946, branch claude/project-thread-7qhxct).

Expected growth against main at bf165c071f: `transcendental-per-theorem` about +590 (`QOU/Transcendental/MathlibExt/BostConnes` 464, `TypeThree` 79, `Tauberian` 25, `HeckeTemperleyLieb/KZHolonomy/BraidRep.lean` 23), and `coev-routing` +3 (`smoothSum`, `gibbs`, `partition`, which are infinite sums). The exact numbers go here when the ratchet has run on the final head.

Owner ruling 2026-12-19: "Not permanent admit on strangulations. Need to fix once others land."

Drain:
- [ ] Restate the algebraic parts over a generic ring and move them out of `Transcendental`: the Hecke relations and monomials, roots of unity and waves, the sieve sums, the bookkeeping of `Toeplitz.lean`.
- [ ] `TypeThree/Transport.lean`: state `Eig`, `IsProj`, `Indep`, `IsPair` for a `*`-algebra with a positive functional; only the last estimate needs `exp`.
- [ ] `KZHolonomy/BraidRep.lean`: replace the real binders by a generic field where the statement allows it.
- [ ] Run `--shrink` on both baselines.
- [ ] What is left concerns Hilbert spaces, real temperatures and strip functions, which the theorem itself speaks of. List it with reasons and ask the owner about it on a card. Do not write a permanent exception without that answer.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: measured against main at 9d6d81c4fc: transcendental-per-theorem +566 or slightly more (BostConnes 464, TypeThree 77, Tauberian 25; three files are listed without a number), coev-routing +3. KZHolonomy/BraidRep.lean is NOT changed by the branch and does not count: drop that item from the list above.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: measured against main at 9d6d81c4fc: transcendental-per-theorem +566 or slightly more (BostConnes 464, TypeThree 77, Tauberian 25; three files are listed without a number), coev-routing +3. KZHolonomy/BraidRep.lean is NOT changed by the branch and does not count: drop that item from the list above.

---
# qou-31mb
$schema: bean/1.0.0
title: Formalise the Gröbner–Shirshov filtration J^•(q) of H_n(q) with its graded Markov trace, residues and GS masses
status: in-progress
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-14T23:39:20Z
parent: qou-rtxm
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean of these conjectures was vacuous because the filtration is not defined (free class fields, a tautological cardinality theorem, an inconsistent carrier, a carrier that assumed its claim); the empty encodings are in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjectures stay.

Blocks (mass-theory): `conj:gs-graded-markov-trace-existence`, `conj:gs-spectral-decomposition-existence`, `conj:gs-spectral-sum-finite`, `conj:graded-hecke-energy-truncation-bound`, `conj:curvature-rank-gb-stratification`, `conj:crossing-graded-mass-expansion`.

Missing objects: the GS filtration J^l(q) of H_n(q) as a FilteredAlgebra (the curvature-rank lemmas in mass-theory/curvature-rank-gb-stratification.lean are ready for it); the descended functionals tr_{M,l} on J^l/J^{l+1} (markovTrace is still opaque); the residues at roots of unity and the confinement level l(K, q_0) tied to them; the GS masses m_GB^(n) and the per-crossing depth scalar xi(q).

Done when: each conjecture is a named Prop on these objects, or the work is split into smaller work items.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)".

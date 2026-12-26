---
# qou-mbl2
$schema: bean/1.0.0
title: 'Mathas, Chapter 2: homomorphisms, simple modules and blocks of a cellular algebra (2.10-2.13, 2.20, 2.21)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T18:05:00Z
updated_at: 2026-12-26T18:05:00Z
parent: qou-5vkl
---

Claims `hecke-alg#proposition:2.10`, `corollary:2.11`, `lemma:2.12`, `theorem:2.13`, `lemma:2.20`, `theorem:2.21`. The paper's Lean cites Theorem 2.21 (`BraidKnotOctonion/MurphyCellularIdealBasis.lean`); it is not in Lean. Builds on `MathlibExt/CellularAlgebra.lean` (2.3, 2.7, 2.9).

Plan, over every commutative ring where the statement survives:
- 2.13: simple modules correspond to pairs (cell, maximal ideal of `R`) on which the form does not vanish.
- 2.21: two cells are linked when their cell modules share a simple subquotient; linked iff the same primitive central idempotent fixes both. No projective modules: unlinked cells have coprime annihilators, which gives the idempotent.

Next, same owner: 2.14-2.19 (decomposition and Cartan matrices).

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] The six results compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.
- [ ] Merged (owner card).

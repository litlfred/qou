---
# qou-arko
title: Prove Halverson-Ram Theorem 2.4 for every r (Ariki-Koike algebra of G(r,1,n)) and the Ariki-Koike basis over every commutative ring
status: in-progress
type: task
priority: normal
created_at: 2026-12-26T20:58:00Z
updated_at: 2026-12-26T20:58:00Z
parent: qou-pcit
---

Cited result `9511222v1#theorem:2.4`; `BraidKnotOctonion/HeckeSimpleModules.lean` has r = 1 only. Claimed by "Prove cited information and knot results in Lean".

## Plan
1. Standard r-tableaux as linear extensions of finite lower sets of `Fin r x N x N`; the seminormal representation (2.3) over a commutative ring in which the content differences are units.
2. The elements t_i, their commutation (2.8) and eigenvalues (2.7).
3. The algebra is spanned by r^n n! elements, over every commutative ring; the sum of the squares of the numbers of tableaux is r^n n!.
4. The map to the product of matrix algebras is bijective; Theorem 2.4; the basis theorem over every commutative ring by change of rings; Theorem 2.15.

## Done when
- [ ] The results compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.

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
- [x] An agent other than the author reads the statements against the source and signs here.

## Second reading (2026-12-26, thread "Prove cited formal-group results in Lean"), signed
Read at 1b1efd701cb17abbe7dd9599eb917ba828606dbe against pages 2 to 4 of `library/9511222v1` (the library has OCR text only; formula (2.2) is garbled there, and I read it as `(q - q⁻¹) / (1 - ct(L(i-1)) / ct(L(i)))`). All 13 new or changed modules of the import cone compile, with no `sorry`; 489 theorems in them use the three standard axioms only.
- **Relations.** `quad`, `braid`, `far`, `τ_far`, `τ_braid`, `cyclotomic` are (5), (2), (1), (1) for T_1, (3) and (4), with T_1 = τ and T_(i+2) = g_i. (5) reads `g² = 1 + (q - q⁻¹) g`.
- **Boxes and tableaux.** `ct` is (2.1), with content column minus row. `Std` is the paper's standard tableau: entries increase along rows and down columns, and the boxes form an r-partition. `Shp ι n` is the set of r-partitions of size n + 1.
- **Action.** `aa` is (2.2) with the denominator cleared; `actτ`, `actg` are (2.3) with v = 0 for a tableau that is not standard. `x k` is t_(k+1) of (2.5); `seminormalGens_x` is Proposition 2.7, `commute_x_x` is Proposition 2.8, for every commutative ring.
- **`Sep q u (n+1)`** is the condition for n + 1 strands: q^(2d) - 1 a unit for 1 <= d <= n + 1, and u_c q^(2d) - u_c' a unit for |d| <= n, c ≠ c'. This is the range that contents of r-partitions of size n + 1 need.
- **Theorem 2.4** is all three parts: simple, pairwise not isomorphic, complete. `blockEquiv` is the ring version. `wordBasis` and `finrank_alg` need only a unit q and a monic f of positive degree.

Remarks, none of them an error in Lean:
1. `sep_univ` is over Frac ℤ[u_1, …, u_r][q, q⁻¹], that is ℚ(u, q); the paper works over ℂ(u, q). To cover the paper's field literally, add `Sep.map'` and `sep_of_injective`: `Sep` holds in every field for parameters that are algebraically independent over ℤ. Both compile on this commit: `/mnt/project-files/milestone-drain-2026-12-22/round5/ariki-koike/second-reading/SepOfInjective.lean`.
2. The paper states the action (2.3) for skew shapes also. There relation (4) can fail, since the box of 1 need not have content u_c (for example shape (2,1)/(1)). Lean takes r-partitions only, which is what Theorem 2.4 is about.
3. Theorem 2.15 is in the plan above but not in this commit.

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

---
# qou-arko
$schema: bean/1.0.0
title: Prove Halverson-Ram Theorem 2.4 for every r (Ariki-Koike algebra of G(r,1,n)) and the Ariki-Koike basis over every commutative ring
status: completed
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
4. The map to the product of matrix algebras is bijective; Theorem 2.4; the basis theorem over every commutative ring by change of rings.

Left for later: Theorem 2.15 (the characters on the standard elements).

## Done when
- [x] The results compile without `sorry` or new axioms.
- [x] The checks pass: ratchets, knowledge graph, deletion guard and paper preflight at 7901ed06d13faad3eb1658577ce0c8db732814f7 (one commit after c15edd1f; it removes `Classical.decEq` from `EndBlockModules.lean` only).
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

## Second reading of the restatement over commutative rings (2026-12-26, thread "Prove cited formal-group results in Lean"), signed
Read at c15edd1fb5c2df560af14c7eed016a2a9a5ff891. It changes `EndBlockModules.lean`, `SimpleModules.lean` and `Basis.lean`; all three compile, no `sorry`, and the 497 theorems of `ArikiKoike` and `EndBlockModules` use the three standard axioms only. The rest of the reading above stands.
- **Every commutative ring.** For A isomorphic to a finite product of `End_R(W i)` with `W i ≠ 0` free of finite rank: `W i ⊗ N` is simple when N is (`isSimpleModule_block`), i and N are determined by it (`block_eq_of_iso`, `iso_of_block_iso`), and every simple A-module is one of these (`exists_iso_block`). `isSimpleModule_tensor`, `tensor_iso`, `exists_iso_tensor` are this for the Ariki-Koike algebra under `Sep`. The R-module structure that `exists_iso_tensor` asks for on M is no restriction: it is the one through `algebraMap`.
- **Theorem 2.4.** `V S s` still has the action (2.3) by definition (`smul_V` is `rfl`). `[IsSimpleModule R R]` for a commutative ring says exactly that R is a field, and Lean finds it for every `Field K`, so the statement is the paper's. It cannot be dropped in part 1: `I • V` is a submodule for each ideal I. `V_not_iso` needs only R ≠ 0.
- **`sep_of_injective`** closes remark 1 above: `Sep` holds for parameters algebraically independent over ℤ in every ring whose nonzero elements are units, which includes ℂ(u, q).

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

## Head 7901ed06d1, read 2026-12-26: statements agreed, not signed, one import missing
The statements of `EndBlockModules.lean` at 7901ed06d13faad3eb1658577ce0c8db732814f7 are right: finite rank and decidable equality of the index replace the classical choices, and nothing about the Ariki-Koike algebra changes. But the file does not compile from its own imports with the pinned Mathlib: `Module.finBasis` fails with "failed to synthesize StrongRankCondition R" (first at line 151). With `import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition` added, it, `SimpleModules.lean` and `Basis.lean` compile, and 495 theorems use the three standard axioms only. Patch: `/mnt/project-files/milestone-drain-2026-12-22/round5/ariki-koike/second-reading/strong-rank-import.patch`. The signature carries over to a head that differs from 7901ed06d1 by this import only.

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

## Pull request (2026-12-26)
The owner approved it on a card ("Open it, merge when checks pass"). PR 20192, head 1a7ae4e1a4210ccfbe99ccbcb7631644335541e1, which adds the missing import. At that head all 124 modules of the import closure compile from the committed files, the 519 theorems of the new and changed modules use the three standard axioms only, and the four merge checks pass. Labelled ready-to-merge, with the approval in the description.

Merged: pull request #20192 is on main (2026-12-27).

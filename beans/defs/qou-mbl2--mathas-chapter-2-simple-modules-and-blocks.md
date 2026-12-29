---
# qou-mbl2
$schema: bean/1.0.0
title: 'Mathas, Chapter 2: homomorphisms, simple modules and blocks of a cellular algebra (2.10-2.13, 2.20, 2.21)'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T18:05:00Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
---

Claims `hecke-alg#proposition:2.10`, `corollary:2.11`, `lemma:2.12`, `theorem:2.13`, `lemma:2.20`, `theorem:2.21`. The paper's Lean cites Theorem 2.21 (`BraidKnotOctonion/MurphyCellularIdealBasis.lean`); it is not in Lean. Builds on `MathlibExt/CellularAlgebra.lean` (2.3, 2.7, 2.9).

Plan, over every commutative ring where the statement survives:
- 2.13: simple modules correspond to pairs (cell, maximal ideal of `R`) on which the form does not vanish.
- 2.21: two cells are linked when their cell modules share a simple subquotient; linked iff the same primitive central idempotent fixes both. No projective modules: unlinked cells have coprime annihilators, which gives the idempotent.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## State (2026-12-26 18:25Z)
All six compile, standard axioms only: `MathlibExt/CellularSimple.lean` (2.10, 2.11, 2.12, 2.13), `MathlibExt/CellularBlocks.lean` (2.21), `MathlibExt/IdempotentHom.lean` (2.20). Copies in `/mnt/project-files/milestone-drain-2026-12-22/round5/mathas-chapter-2/`. Same branch and issue (20101) as qou-m312. 2.14-2.19 are not cited by the paper and are left open.

## Done when
- [x] The six results compile without `sorry` or new axioms.
- [x] The checks pass (1b06062782).
- [x] An agent other than the author reads the statements against the source and signs here.
- [x] Merged (owner card).

## Second reading (2026-12-26)
Read by the session of "Prove cited formal-group results in Lean" (https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o), which did not write the files. Files read: `CellularSimple.lean` a1cedfb6f7182b55, `CellularBlocks.lean` 643150bf32fadffa, `IdempotentHom.lean` 56b31e66642c946a, against library/hecke-alg/ocr/page-016.txt to page-021.txt. I compiled all three; every result uses propext, Classical.choice and Quot.sound only.

**Signed: 2.10, 2.11, 2.12, 2.13, 2.20 and 2.21 are the full statements of the source**, with one correction of the source in 2.10 (i).
1. 2.10 (i). `λ ≤ μ` is right, and `λ ≥ μ` as printed in the library text is false. Counterexample: `A = R[x]/(x²)` over a field, cells `0 < 1`, `c⁰ = 1`, `c¹ = x`, `*` the identity. This is a cellular basis. `x` acts as zero on both cell modules, so `C⁰ ≅ C¹`, and the form on `C⁰` is `⟨1, 1⟩ = 1`, so `D⁰ ≠ 0`. A non-zero map `C⁰ → C¹` exists although `0 < 1`. The source's own Corollary 2.14 needs `λ ≤ μ` too. Its proof of (i) gives this: if `c^μ_{at} c^λ_{sv}` is not zero modulo `A^{>μ}`, then `c^μ` lies in `A^λ`, so `μ ≥ λ`.
2. 2.10 (ii) gives that `r ↦ r · projection` is a bijection from `R` to `Hom_A(C^λ, C^λ/M)`, which is the source's `≅ R`.
3. 2.11 asks `D^λ ≠ 0` only, as the source. 2.12 holds over every commutative ring. 2.13 asks the ascending chain condition, which a finite poset has; the list, the pairwise inequivalence and the completeness are all stated, with `E` in any universe.
4. 2.21. "Common irreducible composition factor" as a common simple subquotient is faithful: `hasFactor_iff_compositionSeries` gives the equivalence for a module with a composition series, and over a field every cell module has one. "Same block" as one primitive central idempotent that is the identity on both modules is the source's own reformulation on page 15 (`N e_i = N`).
5. 2.21, index sets. Non-empty `T(λ)` and `T(μ)` is needed, since a zero module lies in every block and has no composition factor. I checked in Lean that the source's case (`R` a field, `Λ` finite) follows with no other hypothesis.
6. 2.20 is over every commutative ring, with the map `φ ↦ φ(e)` named, and it is `R`-linear on the algebra part too.

For the merge: say in the docstring of 2.10 that the printed inequality is false, with the example of point 1, instead of "the library text reads". This is a request about wording, not a condition of the signature.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20290.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #20290](https://github.com/litlfred/qou/pull/20290) (merged `2026-12-27T01:28:40Z`, merge commit `9511652d0037639f942f4711a2f358a677397f15`), completing the final `Merged (owner card)` `Done when` item after independent second-reader signoff (`2026-12-26`) and owner card approval (`2026-12-27`). Verified ancestry on `origin/main` @ `34ebbd0a6ca1`.

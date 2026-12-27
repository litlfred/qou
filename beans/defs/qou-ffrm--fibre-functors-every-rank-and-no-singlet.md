---
# qou-ffrm
$schema: bean/1.0.0
title: "Fibre functors of the Temperley-Lieb category: every rank, and no baryon singlet, without cited inputs"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:25:00Z
updated_at: 2026-12-27T09:25:00Z
parent: qou-5vkl
targets:
    - 'prop:fibre-functor-cube-no-singlet'
    - 'thm:channel-ranks'
    - 'prop:transcription-fibre-rank-two'
---

`prop:fibre-functor-cube-no-singlet` takes the fusion rules and their preservation from the literature, and it and `thm:channel-ranks` cite Bichon (2003) for functors of every rank. Issue #20496.

Now proved over every commutative ring, with no condition on the loop value: every invertible form gives a linear monoidal functor; every rank n >= 3 occurs; every direct summand of the third tensor power has rank rn or n^3 - rn, r <= 2. A unitary functor has n <= |delta|, which corrects a remark after `prop:transcription-fibre-rank-two`.

## Done when

- Lean without `sorry`; pages changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27. Lean: project files, round5/form-fibre/.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

**Signed, no condition.** I compared both statements and both proof pages with the Lean statements, and read the changed sentences on the other pages. I did not recompile the Lean files.

`prop:fibre-functors-from-forms`: items 1 to 4 agree with the Lean, with the shift of n by 2 or 3 (item 3: q² + (δ - n + 2)q + 1 for rank n; real case δ ≤ n - 4). The monoidal structure is Mathlib's `Functor.Monoidal`, with associativity and both unit laws proved. By hand: the inverse of the 3×3 form, its trace, the snake identities in the order used, and item 4. By a small program: the relations of the two generators for the 3×3 form with δ = 0, and the bound of item 4 on forms of rank 2, 3 and 4.

`prop:fibre-functor-cube-no-singlet`: agrees with `rank_summand` and `no_summand_of_rank_one`. The argument needs no unit: AB = mG ⊗ 1, and im e ≅ im (AB)².

The two places asked about:
- Remark after `prop:transcription-fibre-rank-two`. The old sentence was false without a condition on δ: the unit form of rank n is unitary with δ = n. The new one is right, and the bound is sharp.
- `thm:channel-ranks`, "Every rank n ≥ 2 occurs over an algebraically closed field". Right in every characteristic, since the quadratic equation always has a solution, and δ = -(a² + a⁻²) puts no further condition on n.

Advice, not a condition:
1. The remark can say more for odd rank. If E⁻¹ = ε Ē, then ε is real and εⁿ |det E|² = 1, so ε > 0 for odd n, and δ = εN > 0. So for δ = -(q + q⁻¹) with q > 0 there is no unitary functor of any odd rank, in particular none of rank three. For even n they exist: rank 4 with δ = -4. This is not in the Lean yet, so add it only with a proof.
2. Item 4 is stated for F_E and the remark speaks of any functor. One clause closes this: a functor with free fibre gives such an E by its values on the cap and the cup, and the bound uses only these two matrices.
3. Three Lean comments still call the functors of rank n ≥ 3 "non-unitary" with no condition: QOU/Core/FunctorialQOUModelsAndNaturality.lean (lines 68 and 1233) and QOU/StandardModel/KoideQVersion.lean (line 34).

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20506 opened.

- 2026-12-27: merged to main as #20506.

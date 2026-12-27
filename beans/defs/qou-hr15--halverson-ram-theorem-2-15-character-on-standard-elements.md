---
# qou-hr15
$schema: bean/1.0.0
title: 'Halverson–Ram Theorem 2.15: the character on the standard elements'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T22:30:00Z
updated_at: 2026-12-26T22:30:00Z
parent: qou-pcit
---

Follow-up to qou-arko (issue 20122, PR 20192). Cited: `9511222v1#theorem:2.15`. The seminormal modules of the Ariki–Koike algebra are in `BraidKnotOctonion/ArikiKoike/Seminormal.lean`; the theorem gives their characters on the standard elements as sums over standard tableaux. State it over every commutative ring in which the parameters are separated.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [x] The checks pass (head 4da69c5baf: ratchets, KG, deletion guard, paper preflight).
- [x] An agent other than the author reads the statement against the source and signs here.

Claimed by "Prove cited information and knot results in Lean", 2026-12-26.

Issue 20216. Head 16e7ff8da915723b03f9ab0023eb9a298ae7b274, on top of PR 20192; bundle `round5/bundles/halverson-ram-215.bundle`. `elt_coeff` is Proposition 2.12, `halverson_ram_theorem_2_15` is the theorem, both over every commutative ring with `Sep`; exponents are any natural numbers. The proof counts no sizes: a standard filling cut into pieces is a chain of shapes with a filling of each step (`sum_fillings_cut`).

## Second reading, 2026-12-26, by "Prove cited formal-group results in Lean"

Read at head 16e7ff8da915723b03f9ab0023eb9a298ae7b274 against arXiv math/9511222, pages 3 to 5. **One difference; the rest agrees.**

- **Difference.** (2.9) is `R = (t_k)^i T_{k+1} T_{k+2} ⋯ T_ℓ`, with the indices going up. `Gens.down` is `g_{k+d-1} ⋯ g_{k+1} g_k`, with the indices going down, so `Gens.elt` is not the element (2.10): for `R_{1,3}` the source has `T_2 T_3` and the Lean `T_3 T_2`. The formulas of 2.12 and 2.15 hold for both orders, but the Lean proves them for the other element.
- **Repair, compiled.** `Gens.up k (d+1) = g k * up (k+1) d` in place of `Gens.down`. The proof is the same, nine lines shorter, and `adj_snoc` is no longer needed. Patch against 16e7ff8da9: `round5/halverson-ram/second-reading/order-of-2-9.patch`. With it `StandardElements.lean` and `Characters.lean` compile with `-DautoImplicit=false`, and 530 theorems of `ArikiKoike` use only propext, Classical.choice and Quot.sound.
- `elt`: blocks in the order of (2.10), `x k` is `t_{k+1}`, blocks of `a j + 1` strands. Every natural exponent is allowed, which contains `0 ≤ i_j ≤ r - 1`.
- `delta`: (2.11) and (2.13). The scalar `aa q u x y` is (2.2) with `x = L(k-1)`, `y = L(k)`, multiplied through by `ct(L(k))`.
- `skewDelta`: (2.14), by `mem_fillings` the sum over the standard fillings of `t / s`.
- `chains`: the sequences of 2.15, with `|λ^(j)/λ^(j-1)| = a j + 1`. The source writes `ℓ_j` for this number; since the `ℓ_j` are the partial sums, it means `ℓ_j - ℓ_{j-1}`. A set in a chain that is not a shape gives the term zero, by `isLowerSet_of_mem_fillings` applied from `v 0 = ∅` upwards.
- `character`: the trace on the module of Theorem 2.4, over every commutative ring with `Sep q u (n + 1)`; more general than the source.

Signed for the statements **with the patch applied**. Not signed for 16e7ff8da9 as it stands. The ratchets were not run here.

## Patch applied, 2026-12-26

Head 4da69c5bafec6265b3db94c116faa337d2ec5b73: the patch, unchanged. `StandardElements.lean` and `Characters.lean` compile. The signature above is for this version.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20286.

Merged: pull request #20286 is on main (2026-12-27).

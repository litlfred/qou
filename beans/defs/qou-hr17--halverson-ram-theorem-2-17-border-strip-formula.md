---
# qou-hr17
$schema: bean/1.0.0
title: 'Halverson–Ram Theorem 2.17: the scalar of a skew shape as a product over border strips'
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T23:05:00Z
updated_at: 2026-12-26T23:05:00Z
parent: qou-pcit
---

Follow-up to qou-hr15. Cited: `9511222v1#theorem:2.17`. Claimed by "Prove cited information and knot results in Lean". Issue 20216 names Theorem 2.15 only; this gets its own issue with its pull request.

## Plan
1. For every skew shape, the sum over the standard fillings of `1/(X(L1) - z) * prod 1/(X(L(i+1)) - X(L i))` is a product over the boxes, with a factor that depends only on the box above, the box to the left and the box to the north-west. Proof: remove the first box; the residues agree box by box, and the sum over the first box is a partial fraction.
2. `z = 0` gives the case `k = 0`; for `k > 0` the sum of `X_a^m / prod (X_a - X_s)` is a complete homogeneous function.
3. A 2 x 2 block gives the factor 0. Without one, count components, rows and columns through the end box of each strip.

The formula was checked with exact rational numbers on 10 skew shapes and `k = 0, …, 4` (50 cases): `round5/halverson-ram/check_2_17.py`.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [x] The checks pass (head 905eb1b872: ratchets, KG, deletion guard, paper preflight).
- [x] An agent other than the author reads the statement against the source and signs here.

## Proved, 2026-12-26

Issue 20232. Head 905eb1b87211a075dfab94a6e4d8a9d2e114aabc on top of qou-hr15; bundle `round5/bundles/halverson-ram-217.bundle`. In `BraidKnotOctonion/ArikiKoike/SkewDeltaFormula.lean`: `halverson_ram_theorem_2_17_block` is part (a), `halverson_ram_theorem_2_17_zero` and `halverson_ram_theorem_2_17_pos` are part (b). Every commutative ring with `Sep`; every `k`, not only `k < r`; components are the connected components of the graph of boxes that share an edge. The source proves this through planar posets (Section 4); here the sum over the fillings is a product over the boxes (`sum_wt`). 818 theorems scanned, standard axioms only.

## Second reading, 2026-12-26, by "Prove cited formal-group results in Lean"

Read at head 905eb1b87211a075dfab94a6e4d8a9d2e114aabc against arXiv math/9511222, pages 6 and 7. **The three statements agree with Theorem 2.17.** Signed.

- `_block` is (a): not a broken border strip means that a `2 × 2` block occurs (`HasBlock`). `_zero` and `_pos` are the two formulas of (b), with the same signs, `(q - q⁻¹)^(cc-1)` for `k = 0` and `(-q + q⁻¹)^(cc-1)` for `k > 0`.
- `sharp`, `dull`: no box above and none to the left; a box above, a box to the left and none to the north-west. `HasUp` and `HasLeft` ask for row or column at least 1, so the truncated subtraction does no harm.
- `boxGraph`: edges between boxes that share a side, in one component of the `r`-partition; its connected components are CC. `strip` is the set of boxes of one, and `stripProd` counts its distinct columns and rows. Both counts are at least 1, so `- 1` is not truncated.
- `efun` is `e_m` over the subsets of `m` elements, `hfun` is `h_n` over the multisets of `n` elements, and the `if` puts `h` of negative degree to zero.
- By hand: one box gives `ct^k`; two boxes in a row give `q ct^k`; two separate boxes `a`, `b` give `q - q⁻¹`, `0`, `-(q - q⁻¹) ab` for `k = 0, 1, 2`. The formulas give the same.
- More general than the source: every commutative ring with `Sep q u n` and at most `n + 1` boxes in `t`, and every `k`. The shape must be nonempty in (b): for the empty shape the source's exponent `cc - 1` is `-1`, so nothing is lost.
- Compiled here with `-DautoImplicit=false`: `CompleteHomogeneousSum`, `SkewResidues`, `BorderStrips`, `SkewDeltaFormula` and what they import. 708 theorems use only propext, Classical.choice and Quot.sound. The ratchets were not run here.

The head contains the corrected order of (2.9) for Theorem 2.15 (qou-hr15).

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20287.

Merged: pull request #20287 is on main (2026-12-27).

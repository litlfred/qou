---
# qou-elvs
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (bend strip, figure-eight quartic, 5_2 angles, relabelling, colour point, content ladder, Reeb chart swap and others)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T08:30:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21250.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 7bcf5e1e6b, on 3 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7bcf5e1e6b: the ten page texts, the ten `…_every_item` theorems and the main definitions they use. All ten files were compiled here, with everything they import (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Seven pages are signed as they stand. `quartic_every_item`: the hypothesis is that `V` has complex derivative `−v/2` at every point near 0, so both functions are holomorphic there; the coefficients are iterated derivatives over factorials, and the shift by one place is right. The new sentence on the page says the same. `relabelling_every_item`: the three angles are cycled in the order the page gives, and the volume is the sum of the three Lobachevsky values for both shapes.

Signed on three clauses:

1. **Invariant forms and the lattice mode. The page is false as written.** It says that every transposition-invariant quadratic form `Q_c = ∑ c_ij x_i x_j` equals `(c₀₀ − c₀₁) ∑ x_i²` on `W₄`. With `c₀₁ = 1`, `c₁₀ = −1` and all other coefficients 0 the form is 0, hence invariant, and the formula fails (`symmetry_needed`). The Lean theorem asks that the coefficients be invariant, which the page does not say. With `c_ij = c_ji` the page's claim is true for an invariant form, over any commutative ring and in any number of variables (`invariant_form`). Add `c_ij = c_ji` to the page and use that theorem. This changes a statement, so it must be named on the owner's card. Two smaller points: the page says "all even power sums", the theorem has the second and fourth (`power_sums_neg` has all); and "any non-zero admixture of the growing branch is unbounded below by" should be a lower bound for the absolute value, true for both signs (`growing_branch`), where the theorem has `A > 0`, `B ≥ 0` only. File: `bring-isotropy-additions.lean`.
2. **Colour point.** The page states in italics that every Markov trace with parameter `z_N` is the normalised weighted trace of the Jimbo action, and that an element acting as zero is in its radical. Both are proved in `LevelTraceFactors.lean`, but not in the theorem the page names. `colour-level-trace.lean` states them with the parameter `wenzlZR q N` of the page. Add them.
3. **Chart swaps and the Reeb flow.** The paragraph "Orientation and dilations" is not in the theorem. The weights are proved in `QOU/Core/QuantumTorusWeights.lean`; that the real dilation is not in the torus for `t ≠ 0` I did not find proved. `reeb-orientation-dilations.lean` has both, for `O_q(SL₂)` itself. Add them.

The files are in the project folder `second-readings/`, with the same three axioms.

**Three clauses settled, read at 4275a0c0fa.** (1) The Bring page and its proof now ask `c_ij = c_ji`, and the theorem uses the general form, all even power sums and the bound for the absolute value. This change of statement still has to be named on the owner's card. (2) `colour_point_every_item` states the level trace and its radical. (3) `reeb_chart_swap_every_item` has the weights and the dilations. Compiled here; axioms propext, Classical.choice, Quot.sound.

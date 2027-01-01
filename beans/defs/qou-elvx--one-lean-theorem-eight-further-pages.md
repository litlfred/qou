---
# qou-elvx
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (site count, fusion rule, covariant operators, elliptic curve, Hopf element, transfer matrices, component vacuum, jets)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T09:34:36Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21255.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at fd1f1b487b, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at fd1f1b487b: the eight page texts, the eight theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Seven pages are signed as they stand. In the fusion rule the hypotheses of the theorem are the ones the page names. In the transfer matrices, `Ring.inverse` is the true inverse, by `isUnit_rCheck`.

Signed on one clause:

1. **Covariant operators, the paragraph on the `q`-Laplacian.** The page concludes that a symmetric left-covariant operator has an eigenvalue of multiplicity at least `2j + 1` for every `j`, and is not unitarily equivalent to an operator whose multiplicities are at most two. The theorem has items 1 and 2 only. `covariant-symmetric-multiplicity.lean` proves both conclusions over the reals, from the page's hypotheses: an inner product on the forms, `T` symmetric and covariant, and corepresentations of every size with linearly independent entries. The second is proved for every injective linear map that intertwines, not only a unitary one. Add it. If the model is taken over the complex numbers, state that part for the complexified operator.

The file is in the project folder `second-readings/`, with the same three axioms.

**Clause settled, read at 3b80f336e7.** `covariant_multiplicity_every_item` has the multiplicity of at least `2j + 1` for every `j` and the statement that no injective intertwiner goes to an operator with bounded multiplicities, also in the complex model. Compiled here; axioms propext, Classical.choice, Quot.sound.

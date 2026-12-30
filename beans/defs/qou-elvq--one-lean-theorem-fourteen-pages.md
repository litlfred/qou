---
# qou-elvq
$schema: bean/1.0.0
title: "One Lean theorem stating every item: thirteen pages (volume-form charges, surface state sum, Cole-Hopf, cell expansion and others)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T07:50:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21247.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 1a2778cd1c, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1a2778cd1c: the thirteen page texts, the thirteen `…_every_item` statements and the main definitions they use. All thirteen files were compiled here. Each theorem depends only on propext, Classical.choice and Quot.sound (the parity lemma without Classical.choice).

Eleven pages are signed as they stand.

Signed on one clause, for two pages:

1. **Joint and separate volume forms.** The pages say that a charge preserves `Λ³W` or `Λ⁵(V ⊕ W*)`. The theorems only state the sum of the weights: item 2 of `separate_forms_every_item` reads `c + c + c = 0 → 3c = 0`, and the joint form itself does not occur. The missing step is that a diagonal charge acts on the top form, by the Leibniz rule, as the sum of its weights. `volume-form-charge.lean` proves it over any commutative ring in any rank (`volume_charge`, `volume_preserved_iff`), with the cases of the pages (`colour_preserved_iff`, `joint_preserved`). Use them in the two theorems.

The file is in the project folder `second-readings/`, with the same three axioms.

**Clause settled, read at 7bcf5e1e6b.** `joint_forms_every_item` and `separate_forms_every_item` now state the Leibniz action of the charge on the volume form, the second as an equivalence with `3c = 0`. Compiled here; axioms propext, Classical.choice, Quot.sound.

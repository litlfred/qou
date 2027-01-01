---
# qou-elvu
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (action scale, Noetherian, bar and braid, Frobenius pairing, octet, word degree, product crossing, envelope)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T08:46:08Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21252.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 4275a0c0fa, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 4275a0c0fa: the eight page texts, the eight `…_every_item` theorems and the main definitions they use. All eight files were compiled here, with everything they import (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Seven pages are signed as they stand. `positive_word_every_item`: one integer polynomial serves every commutative ring and every Markov trace with `z (q² + 1) = q³`, such a trace exists, and the degree is taken in the rational functions over `ℚ`. `envelope_every_item`: the last part has no hypothesis left.

Signed on one clause:

1. **Bar and braid action on the figure-eight cell.** The page calls `ρ` a representation of `H₄(q)` with `(σ_i − q)(σ_i + q⁻¹) = 0`. In Lean `rho22`, `rho31` and `rho211` are homomorphisms from the free group, and the file says that the braid relations "are not used and not restated here". `hoefsmit-braid-relations.lean` proves for all three cells, over any commutative ring with the page's units, the two braid relations, the commutation of `σ₁` and `σ₃`, and the quadratic relation. Add it to the theorem, and correct that sentence of the file.

The file is in the project folder `second-readings/`, with the same three axioms.

**Clause settled, read at fd1f1b487b.** `bar_braid_every_item` has the relations of `H₄(q)` for the three cells, and the sentence at the top of the file is corrected. The added last item of `ballot_every_item` is also right: `x · ((k+d+1)! k!) = (d+1) n!` holds exactly when `x` is the ballot number, with `k = n/2 − j` and `k + d = n/2 + j`. Compiled here; axioms propext, Classical.choice, Quot.sound.

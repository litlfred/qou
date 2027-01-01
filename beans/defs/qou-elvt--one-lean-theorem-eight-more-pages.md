---
# qou-elvt
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (quantum pressure, 5_2 series, collision and constants, decuplet, flavour orders, photon depth, path action)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T08:31:45Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21251.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 4275a0c0fa, on 3 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 4275a0c0fa: the eight page texts, the eight `…_every_item` theorems and the main definitions they use. All eight files were compiled here, with everything they import (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Five pages are signed as they stand: saddle-pair collision, series recursion, constants from the index, middle flavour orders, photon filtration depth.

Signed on three clauses:

1. **Interacting quantum pressure, part (d), last sentence.** The page states the formula for `Z_N(V ∪ {v})` for any additive `A` that commutes with scalars, is self-adjoint and has a left inverse. The theorem states it only when `A` is a symmetric kernel with a two-sided inverse `G`. A left inverse does not give this: multiplication by 2 on `ℤ` is an example. The general formula is already proved in the same file, `interactingZ_step`. Add it to `pressure_every_item`.
2. **Decuplet, two flavours.** The page says that at `dim V = 2` the symmetric channel is 4-dimensional. The theorem has this only for classical polynomials of degree 3 in two variables, while for three flavours it has the `q`-channel itself. `symmetric-channel-two-letters.lean` proves it: the crossings preserve the span of the words in two letters, and the block `(3)` in it is free of rank 4 on the symmetrised words 000, 001, 011, 111, over any commutative ring in which `c` is a unit. Add it.
3. **Path action.** The page speaks of `H_n ⊂ H_{n+1}` and its conditional expectation. The theorem takes a map `E` with three properties as hypotheses, and does not say that the Hecke tower has one. It does: `condExp`, over any commutative ring and for every `z`. `hecke-path-action.lean` states this, with `E_n(σ_n) = z`, and with the action of the modes on every `H_n`-module, which the docstring claims but the theorem does not state. Add it.

Also read: the new proofs of `gaugeL_XL` and `XR_gaugeR` in `StokesIndexCount52.lean`. The statements are unchanged, both compile here within the standard limit, and both have the same three axioms. Signed.

The files are in the project folder `second-readings/`, with the same three axioms.

**Three clauses settled, read at fd1f1b487b.** (1) `pressure_every_item` has the one-site formula for every additive `A` with a left inverse. (2) `decuplet_every_item` has the symmetric channel in two letters. (3) `path_action_every_item` has the action on every `H_n`-module and the conditional expectation of the Hecke tower. Compiled here; axioms propext, Classical.choice, Quot.sound.

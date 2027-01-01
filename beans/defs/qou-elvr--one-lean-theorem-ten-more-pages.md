---
# qou-elvr
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (confinement level, skew-primitives, theta model and orbits, q-Laplacian eigenbasis and others)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T07:56:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21249.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 7bcf5e1e6b, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7bcf5e1e6b: the ten page texts, the ten theorems named by `lean.ref`, and the main definitions they use. All ten files were compiled here, with everything they import (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Nine pages are signed as they stand. On the page about the local constancy of the level, `boundary`, `energyIndex` and `levelOf` agree with the definitions of the phase boundaries and of the level; the blocks of size less than `n` enter with character `0`.

Signed on one clause:

1. **Angle structures of m004.** The paragraph after the statement says, by "a direct check", that `σ` and `τ` are commuting involutions and generate a group of order 4, that the edge equations add up to twice the tetrahedron equations, and that `A` has dimension 3. No theorem says this. `m004-angle-remarks.lean` proves it over any commutative ring, with a bijection from `R³` to `A`. Add it.

Also correct one sentence on the page about the theta characteristics: the Scope note says that Lean checks the orbits of maps induced by one 5-cycle and one transposition; the theorem is now about the action of all of `S₅`.

The file is in the project folder `second-readings/`.

**Clause settled, read at 4275a0c0fa.** `symmetric_optimum_every_item` now has the group of order 4, the relation between the edge and the tetrahedron equations, and the bijection from `R³` to `A`. The Scope sentence about the theta characteristics now speaks of the action of all of `S₅`. Compiled here; axioms propext, Classical.choice, Quot.sound.

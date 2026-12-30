---
# qou-elvp
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (Bring map, cup form, spanning trees, index five, hypercharge glue, strand count, flux, flat twist, nucleon characters, colour singlet)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T07:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21242.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 1a2778cd1c, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1a2778cd1c: the ten page texts, the ten `…_every_item` statements and the main definitions they use. All ten files were compiled here. Each theorem depends only on propext, Classical.choice and Quot.sound.

Nine pages are signed as they stand. For the spanning trees, the two counts were also computed separately from the coset description of the map in S₅; they agree.

Signed on one clause:

1. **Cup form of Bring's surface.** The page defines the triangulation as the fan from the least vertex of each pentagon. In Lean it is a packed table made by a script, and no theorem says that the table is this fan; the first item of `cup_form_every_item` only unfolds the definition of `cupZ`. The table is right: `bring-fan-triangulation.lean` proves it (`fan_cert` for triangles, vertex order and arcs, `edg_injective` for the 108 edges, `u_arc` for the sum along an arc). Add these to the file and `fan_cert` to the theorem.

The file is in the project folder `second-readings/`, compiled against this head.

**Clause settled, read at 7bcf5e1e6b.** The fan triangulation (triangles, vertex order, arcs), the injectivity on the 108 edges and the sum along an arc are now items of `cup_form_every_item`. Compiled here; axioms propext, Classical.choice, Quot.sound.

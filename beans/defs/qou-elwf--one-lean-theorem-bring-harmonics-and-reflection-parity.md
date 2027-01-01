---
# qou-elwf
$schema: bean/1.0.0
title: "One Lean theorem for every item: Bring harmonics by S5 type, reflection parity"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T13:09:45Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21277

Pages: bring-harmonic-types (any module over a commutative ring with 30 a unit); bring-reflection-parity (conformal and anticonformal maps of the curve proved, quotient surface, fourteen types).

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at f372c8d51f, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at f372c8d51f: the two page texts with their proofs, the two theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

The page on the harmonic types is signed as it stands. One remark, not a clause: the rank formula `d_H = ∑ dim ρ^H m_ρ` is the separate theorem `fixed_rank_eq`; it could be an item.

Signed on one clause:

1. **Reflection parity, the curve.** The page says that `S₅` permutes the coordinates and that `c̄` is their complex conjugation. In `bring_reflection_parity_every_item` the isomorphism `Φ` and the antiholomorphic involution `c` have no relation to the coordinates. `bring_conjugation` has both relations, for the embedding `F`. Take them into the item.

Beardon's result on isometries is now in a remark outside the statement, which is right.

**Clause settled, read at cf79d2d2b0.** `bring_reflection_parity_every_item` has the embedding `F`, with `Φ` as the permutation of the coordinates and `c` as their complex conjugation. Both pages are signed. Compiled here; axioms propext, Classical.choice, Quot.sound.

---
# qou-elwa
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (Laplace and Fourier transforms, heat series, Markov moves, photon ideal, Stokes area, Hoefsmit amplitude, torus Alexander, Bratteli walk, U(2))"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T10:28:20Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21258.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 3b80f336e7); owner card; merged.

The same head adds the four clauses of the second readings of qou-elvx, qou-elvy and qou-elvz.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3b80f336e7: the ten page texts, the ten theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

All ten pages are signed as they stand.

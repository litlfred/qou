---
# qou-elwc
$schema: bean/1.0.0
title: "One Lean theorem stating every item: neutral braid states on two and three strands, torus link genus table, generation twist trace, q-Fourier model spectrum"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T11:07:20Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7).

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 3b80f336e7); owner card; merged.

Issue: https://github.com/litlfred/qou/issues/21262

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 3b80f336e7: the four page texts, the four theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

All four pages are signed as they stand.

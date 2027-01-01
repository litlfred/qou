---
# qou-elvw
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (closed form, crossing average, Hopf trace, sigma squared, shape bounds, genus count, torus knots, ratio, weak duality, no scalar commutation)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T09:21:45Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21254.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at fd1f1b487b); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at fd1f1b487b: the ten page texts, the ten theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

All ten pages are signed as they stand, including the changed statement of the page on scalar commutation.

One remark, not a clause: the genus page counts torus knots with `r ∈ {2, 3}`. Say that they are non-trivial with `r < s`, so that `T(2,1)` and `T(3,2)` are not counted; the value `N(4) = 6` needs this.

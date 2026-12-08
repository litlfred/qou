---
# qou-sdx2
$schema: bean/1.0.0
title: '5_2 saddle-pair collision φ₀ as an algebraic number; discharge hcoll'
status: completed
type: task
priority: normal
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

FiveTwoEnvelopeInstance locates the collision φ₀ of the 5_2 saddle pair by IVT (exists_collision) and quotes c* = −0.7422176659 measured on a grid; uniqueness is carried as hypothesis hcoll in envelopeS_total_concrete_of_unique_collision. Pieces for an exact form exist: collQuartic t = t⁴ − 2t³ + 7t² − 6t + 1 on the real root path, strictMonoOn_collQuartic. Goal: cos φ₀ as a named root of an explicit Z-polynomial (resultant with the 5_2 cubic) with a root selector, and hcoll discharged.

2026-12-04: done on PR 11456. The quartic is w² + 6w + 1 in w = t² − t, so t* = (1 + √(8√2 − 11))/2 and cos φ₀ = (3 − (5 + 4√2)·√(8√2 − 11))/4 (root of 16c⁴ − 48c³ + 28c² + 12c − 31). hcoll was already discharged by pairDisc_eq_zero_unique. New QOU/Transcendental/Nuclear/FiveTwoCollisionExact.lean (lean-direct, sorry-free): cos_eq_collCos_of_pairDisc_eq_zero, collision_eq_arccos, pairDisc_arccos_collCos. Grid decimal removed.

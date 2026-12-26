---
# qou-kfjr
$schema: bean/1.0.0
title: Collect complexified-cartan-modular-double-hitchin into one block theorem; derive Gysin inputs and theta counts
status: completed
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:09:31Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
---

Owner ruling 2026-12-11 (Formalise now). Item 2 now proved from an abstract Gysin exact sequence in QOU/BringsSurface/BringUnitTangentGysin.lean (bring_unit_tangent_h1). Remaining: (a) one block theorem conjoining items 1-4 (blocked here only by the missing Mathlib.RingTheory.PowerSeries.Derivative olean needed by ComplexifiedCartanModularDoubleHitchinBridge); (b) the Gysin sequence, Euler class and H1(B)=Z^8 are cited; (c) theta characteristic counts 136/120 as Arf-invariant counts of quadratic refinements on F2^8 (a kernel decide over 256x256 ran out of memory; use the four-plane product decomposition); (d) Goldman component and Verlinde identifications are cited. Block: brings-surface/complexified-cartan-modular-double-hitchin.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## Fill-lean 2026-12-26 (qou PR #19890, W11)

(a) complexified_cartan_statement compiles (validation leanok); (c) ThetaArfCount.lean: 2^{g-1}(2^g±1) Arf refinements, 136/120 at g=4, joined via spinCounts_eq_arf_counts. (b),(d) cited (atiyah1971, johnson1980). R14 pass.

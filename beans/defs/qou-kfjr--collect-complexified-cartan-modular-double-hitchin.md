---
# qou-kfjr
$schema: bean/1.0.0
title: Collect complexified-cartan-modular-double-hitchin into one block theorem; derive Gysin inputs and theta counts
status: todo
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:09:31Z
updated_at: 2026-12-14T23:39:25Z
parent: b9cj
---

Owner ruling 2026-12-11 (Formalise now). Item 2 now proved from an abstract Gysin exact sequence in QOU/BringsSurface/BringUnitTangentGysin.lean (bring_unit_tangent_h1). Remaining: (a) one block theorem conjoining items 1-4 (blocked here only by the missing Mathlib.RingTheory.PowerSeries.Derivative olean needed by ComplexifiedCartanModularDoubleHitchinBridge); (b) the Gysin sequence, Euler class and H1(B)=Z^8 are cited; (c) theta characteristic counts 136/120 as Arf-invariant counts of quadratic refinements on F2^8 (a kernel decide over 256x256 ran out of memory; use the four-plane product decomposition); (d) Goldman component and Verlinde identifications are cited. Block: brings-surface/complexified-cartan-modular-double-hitchin.

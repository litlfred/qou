---
# qou-qrs1
$schema: bean/1.0.0
title: 'The quotient of a compact Riemann surface by a finite group of biholomorphic maps is a compact Riemann surface'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T08:40:00Z
updated_at: 2026-12-26T16:16:00Z
parent: qou-5vkl
---

Proposition 4.1 of Braden and Disney-Hogg (s40879-023-00706-0) is about the quotients of Bring's curve by cyclic groups. `RiemannSurfaceField.bring_fixed_points` (PR 18825, bean qou-br41) gives each quotient by its field of functions only. Missing: the quotient as a Riemann surface (charts `z ↦ z^n` at the fixed points), and that its field of meromorphic functions is the field of invariant functions.

Held by "Prove cited information and knot results in Lean" (lane R5-N7).

## Done when
- [ ] The quotient of a `CompactRiemannSurface` by a finite group of biholomorphic maps is constructed, with the holomorphic projection.
- [ ] Its field of functions is the field of invariant functions, and Proposition 4.1 uses it.
- [ ] An agent other than the author reads the statement and signs here; merged.

2026-12-26: proved as `RiemannSurfaceQuotient.exists_quotient_surface` (no `sorry`; axioms propext, Classical.choice, Quot.sound), on the branch of pull request 18825. Waiting for the build on today's main, a second reader and the owner's card.

---
# qou-mero
$schema: bean/1.0.0
title: 'One ring of meromorphic functions on a compact Riemann surface: rebuild RiemannSurfaceField on CompactSurface.Mero'
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - simplify
created_at: 2026-12-24T07:46:00Z
updated_at: 2026-12-26T16:55:00Z
parent: qou-5vkl
---

Two branches define the field of meromorphic functions on a compact Riemann surface.

- `RiemannSurfaceField.MeroFun` (PR 18783): for a surface with a holomorphic embedding in a projective space.
- `Mero` in `QOU/Transcendental/MathlibExt/CompactSurface` (branch claude/compact-surface-functions-17980785804814, thread "Prove hydrogen spectrum is complete"): for every compact surface, with `exists_functionField`. This one is more general.

When both are on main: state the theorems of `RiemannSurfaceField` and `SurfaceFunctionField` (points are the valuations, biholomorphic maps are the automorphisms, Bring's curve 2.8, 3.1, 3.3, 4.1, 5.10, 5.11, 5.12) for `Mero`, without the hypothesis of an embedding where it is not needed, and move the modules that are then unused to fsh-guts, with the owner's consent. It also completes the "missing" part of `FiniteAutomorphisms.lean`: every compact Riemann surface, not only an embedded one.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] One definition is used by both groups of theorems.
- [ ] The statements that lose the hypothesis of an embedding say so.
- [ ] Merged.

2026-12-26: both definitions are on main. In progress: `exists_mero_equiv` (the two fields are isomorphic, with the same orders), `exists_functionField_and_points` and `exists_biholo_equiv` for every compact Riemann surface, and `riemann_hurwitz_quotient` for every compact Riemann surface and every finite group.

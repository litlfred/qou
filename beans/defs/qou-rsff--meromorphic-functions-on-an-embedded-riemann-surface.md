---
# qou-rsff
$schema: bean/1.0.0
title: 'The meromorphic functions on the Riemann surface of Bring''s curve are its function field'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T06:45:00Z
updated_at: 2026-12-24T06:45:00Z
parent: qou-5vkl
---

Six cited results of Braden and Disney-Hogg (3.1, 3.3, 2.8, 5.10 to 5.12, 4.1, 3.4) are in Lean for the function field of Bring's curve, and are marked "part": the source speaks of the Riemann surface. What is missing is that the meromorphic functions on the surface are this field, and that its points are the normalised valuations of the field.

Plan, for any compact connected Riemann surface with a holomorphic embedding in a projective space:

- Algebra over any field: functions with poles bounded by D have dimension at most deg D + 1; the field is finite over k(x); a subfield that has local coordinates and separates the points is the whole field, by Riemann's inequality; every valuation comes from a point.
- Analysis: the field of meromorphic functions on X, its orders, the identity theorem, finiteness of poles, the maximum principle.
- Bring's curve: the coordinates satisfy `IsBring`, so the results apply to the field of meromorphic functions on X.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] The general theorem and the case of Bring's curve in Lean without `sorry` or new axioms.
- [ ] The six results stated for the Riemann surface.
- [ ] An agent other than the author reads the statements against the source and signs here.
- [ ] Merged.

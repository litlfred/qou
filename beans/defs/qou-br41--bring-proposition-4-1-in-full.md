---
# qou-br41
$schema: bean/1.0.0
title: 'Bring''s curve, Proposition 4.1 in full: normalisers, class sizes, names of the fixed points, genus of the quotients'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T08:05:00Z
updated_at: 2026-12-24T08:05:00Z
parent: qou-5vkl
---

`RiemannSurfaceField.bring_fixed_points` (PR 18783) has the columns of the fixed points and the genus of the formula of Riemann and Hurwitz. Missing from Proposition 4.1 of Braden and Disney-Hogg (s40879-023-00706-0): the class sizes 10, 20, 15, 30, 20, 24; the groups `N(⟨σ⟩)/⟨σ⟩` = S₃, V₄, V₄, C₂, C₂, C₄; that the fixed points are edges, vertices, vertices, face-centres (points with a stabiliser of order 2, 4, 4, 5); and that the number of the formula is the genus of the field of invariant functions. The source has genus 0 for the type (123)(45); the correct value is 1.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

Pull request 18825, commit c3d942671d. The quotient is given by its field of functions; the quotient Riemann surface is bean qou-qrs1.

## Done when
- [x] The whole table is one theorem for the Riemann surface, without `sorry` or new axioms.
- [ ] An agent other than the author reads the statement and signs here.
- [ ] Merged.

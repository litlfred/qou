---
# qou-brx1
$schema: bean/1.0.0
title: 'The Riemann surface of Bring''s curve exists: smooth projective curves as compact Riemann surfaces'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:25:00Z
updated_at: 2026-12-24T07:25:00Z
parent: qou-5vkl
---

The theorems of qou-rsff hold for every compact Riemann surface `X` with `IsCurve X bringEqs`. The second reader asks for the existence of such an `X`: without it nothing in Lean excludes that the theorems are empty. `WeierstrassTheory.bring_exists` in `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean` is the same statement as a hypothesis.

Plan:

- General: the common zeros in `ℙⁿ` of `n - 1` homogeneous polynomials, with a tangent space of dimension at most 2 at every zero, form a compact Hausdorff complex curve, by the inverse function theorem. Its homogeneous coordinates satisfy `IsCurve`, when the set is connected.
- Smoothness of Bring's curve is in `BringJacobianSmooth.lean`.
- Connectedness: in the coordinates `u₁, …, u₄` of the 5-cycle, `f = u₁² / (u₃ u₄)` has its only pole at `[1 : 0 : 0 : 0]` and has finite fibres. An open and closed part without this point is compact, so `f` is constant near a point of it by the maximum principle, and a fibre is infinite.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [ ] `∃ X, IsCurve X bringEqs` in Lean without `sorry` or new axioms.
- [ ] The theorems of qou-rsff stated without the hypothesis, for this `X`.
- [ ] An agent other than the author reads the statement and signs here.
- [ ] Merged.

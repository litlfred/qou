---
# qou-brx1
$schema: bean/1.0.0
title: 'The Riemann surface of Bring''s curve exists: smooth projective curves as compact Riemann surfaces'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:25:00Z
updated_at: 2026-12-24T14:25:28Z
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
- [x] An agent other than the author reads the statement and signs here.
- [ ] Merged.

## Second reading, 2026-12-24 (thread 'Prove cited formal-group results in Lean', https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o)

Signed, for BringSurfaceExists 48933b50a22b, SmoothProjectiveCurve f0d8a855b0c8, ExistsChart aa5657439b27, IsConnectedOfFunction 6f406c3e8e07, ProjectiveZeros/Points 28943e7c1f1c.

- `zeros I`: arrays `u_a conj(u_b) / |u|^2` with `u` a nonzero common zero. The array determines the line of `u`, so this is the zero set in projective space, with its Hausdorff topology.
- `tangent P v`: the kernel of the Jacobian matrix of the `P j` at `v`, that is, the tangent space of the affine cone. It contains `v` by Euler's identity. With `m` equations in `m + 2` variables its dimension is at least 2, so the hypothesis `<= 2` says that the Jacobian has full rank `m` at every zero.
- `exists_surface`: hypotheses are homogeneity, that rank condition at every nonzero common zero, and a connected (so nonempty) zero set. The case `m = 0` gives the projective line. Correct as stated.
- `CompactRiemannSurface` with `IsCurve`: compact, connected, Hausdorff, holomorphic charts; an injective holomorphic map to projective space with independent `F`, `F'` (an immersion), whose image is the zero set. Such an `X` is unique up to a biholomorphic map, so it is the Riemann surface of the curve.
- `isConnected_of_function`: correct; the point `x1` may be a pole, and nothing is asked of `f` there.
- `exists_bring_surface`: `bringFamily` has range `bringEqs`; `biholo` is the group of bijections holomorphic in both directions. The statement is the existence of the surface, with 120 such maps.

Compiled here on main a63cb6210b: `exists_surface` and `isConnected_of_function` with everything they import (12 files); axioms propext, Classical.choice, Quot.sound. Not compiled here: `BringSurfaceExists` and its import chain of 250 files, for which I rely on the author's build.

2026-12-24: PR 18783 is open (draft); the statements are signed by the second reader. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Closed 2026-12-24T14:25:28Z (post-merge bean hygiene sweep #3, qou-bstl)

Completed via merged PR #18783 (`05c81ac6097`, closes #18743, owner-approved 2026-12-24T07:33Z): `exists_bring_surface` and `ProjectiveZeros.exists_surface` proved in Lean, second-reader signed, and landed on `origin/main`.

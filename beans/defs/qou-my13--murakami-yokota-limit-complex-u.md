---
# qou-my13
$schema: bean/1.0.0
title: 'Cited result in Lean: Murakami-Yokota limit for the figure-eight knot at complex u near 0 (real and imaginary part non-zero)'
status: in-progress
type: task
priority: normal
tags:
    - cited-results
created_at: 2026-12-27T19:55:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-swrm
---

Claim `arxiv-1102.3530v1#theorem:1.2`, the part left open by `murakami_yokota_corrected` (bean qou-my12, PR 20951).

Proved: false as printed for some purely imaginary u; the limit for u = 0; the modulus for real u. Open: u with non-zero real and imaginary part. The exponent on the contour is then complex, so the proof needs a steepest descent path instead of the real growth function used for Theorem 1.4.

**Done when.** The limit is proved in Lean for these u, or a counterexample is, and the claim record says so.

## 2026-12-27 23:55Z claimed
Claimed by thread "Drain stability beans, slice 4 of 5" (session https://claude.ai/code/session_0151ZZJxDaqkf3G7UHniERYX). PR 20951 is merged and nothing else held this bean.

## 2026-12-28 00:05Z assessed, claim released (thread "Drain stability beans, slice 4 of 5")
What the open case needs. Here q^N = e^u. For real u, the Habiro terms of J_N are positive, so log|J_N|/N tends to the maximum of the real growth function, which is how `norm_log_limit` (Corrected/NormLogLimit.lean) works. For u with non-zero real and imaginary parts, the terms are complex. Near the real maximum, consecutive terms turn by a fixed angle Im g'(x*), which is non-zero in general. Summed across the Gaussian peak of width about √N, that rotation cancels the sum down by a factor exponential in N. So the real maximum gives only an upper bound, and the limit is the value at the complex saddle point g'(z) = 0. No bound on the largest single term can reach it.

A Lean proof needs three things:
1. A Poisson-summation or Euler–Maclaurin passage from the sum to a contour integral of the quantum dilogarithm. Mathlib has Poisson summation for Schwartz functions only.
2. Moving that contour onto the steepest-descent path, with control of the integrand along the way. Mathlib has Cauchy's theorem on rectangles.
3. A Laplace-method asymptotic at a non-degenerate complex saddle. Mathlib does not have this.

Each is a sizeable Mathlib-level development. Together they are weeks of work, not a drain item. Nothing on main uses this case: the paper uses u = 0 and real u, both proved.

Not attempted: a counterexample. Murakami and Yokota's argument for this region is the standard saddle-point one, and nothing found here suggests it fails.



## 2026-12-28 16:38Z claimed
Claimed by 'Complete the mass theory results, I–P' (session_01Qmmkt4y4ks9fy9jda4aR4p). The limit for complex u near 0 with nonzero real part is proved in Lean; imaginary u is in progress.

## 2026-12-28 17:00Z proved, checks running
session_01Qmmkt4y4ks9fy9jda4aR4p, branch claude/project-thread-e5cdx0-nk29 (local; the owner card for the PR follows the checks). `murakami_yokota` in `MurakamiYokota/Complex.lean`, axioms propext, Classical.choice, Quot.sound:
- Re u != 0, u near 0: the limit exists and is S(u)/(u + 2 pi i) for Re u > 0, S(-u)/(u + 2 pi i) for Re u < 0.
- u imaginary, outside pi i Q: the limit exists exactly when log dist(N * 2 pi i/(u + 2 pi i), Z) = o(N).
The assessment of 00:05Z is out of date: the contour machinery is already in `FigureEightGrowth/`, and a rectangle with one side through the complex saddle point is enough.
Still missing from the printed theorem: that S(u) is the SL(2, C) Chern-Simons invariant in the sense of Kirk and Klassen.

## 2026-12-28 17:25Z
One local branch (claude/project-thread-e5cdx0-nk29) now holds this theorem and the rest of Theorem 3 of Riera and Rodriguez (qou-brw5). The checks are running and the owner card for the PR is posted.



## 2026-12-28 17:21Z
Proved in Lean. The owner card for the PR is pending, together with the rest of Riera–Rodríguez Theorem 3 (qou-brw5).


## 2026-12-28 17:40Z
PR #21354 (owner card, DR-3660) is with the merge manager. Left: S(u) is the Kirk–Klassen Chern–Simons invariant.


## 2026-12-28 20:10Z
PR #21354 merged 19:21Z. Still open: S(u) is the Kirk-Klassen Chern-Simons invariant.

## 2026-12-28 22:10Z
session_01Qmmkt4y4ks9fy9jda4aR4p, branch claude/project-thread-e5cdx0-nk33 (155f6b5f4c), owner card posted. Proved in Lean, u near 0:
- `eventually_deformation_iff`: exactly one deformation of the hyperbolic structure with meridian holonomy u.
- `eventually_hasDerivAt`: S'(u) = pi i + v/2, and CS_u = S(u) - pi i u - uv/4 has derivative (v - u v')/4.
- `kirkKlassen_section`: exp(2/(pi i) CS_u) is the only section with the Kirk-Klassen variation formula and the value given by i Vol at u = 0.
- `figureEight_surgery_chernSimons`: i(Vol + i CS) = CS_u - (pi i/2) lambda mod pi^2 for every hyperbolic surgery with small u.
Still missing: (1) the variation formula for the invariant defined by the integral of the Chern-Simons form over a manifold with torus boundary; (2) existence of hyperbolic surgeries for u != 0 near 0.

## 2026-12-28 22:05Z
PR #21431 (owner card, DR-3665) is with the merge manager, after #21404. The two missing points above stay open.

## 2026-12-28 22:50Z
Branch claude/project-thread-e5cdx0-nk34 (935a8e7446), owner card posted. Point (1) is proved: `hasDerivAt_totalIntegral` (`MathlibExt/ChernSimonsForm/`) is the variation formula of Kirk and Klassen for the integral of the Chern-Simons form over a 3-manifold glued from cubes, with a torus as boundary. `exists_totalIntegral_sub`: for the figure-eight knot the integral is 2 CS_u plus a constant along each path of flat connections in normal form.
Still missing: a path of flat connections in normal form for the representations near u = 0 (existence); the constant; hyperbolic surgeries for u != 0 near 0 (existence).

## 2026-12-28 22:35Z
PR #21445 (owner card, DR-3666) is with the merge manager, after #21404 and #21431.

## 2026-12-28 23:15Z
Branch claude/project-thread-e5cdx0-nk35 (82bef0e9a5), all checks pass, owner card posted. The constant is proved: `totalIntegral_eq` says that the Chern-Simons integral over the exterior is exactly 2 CS_u - pi i u along each path of flat connections in normal form that starts at the abelian representation with cosh u = 3/2.
Still missing: existence of such a path for the exterior of the figure-eight knot. A plan: glue the exterior from cubes; extend an equivariant map to SL(2, C) from the boundary over the cubes, smooth in the parameter (SL(2, C) is 2-connected). With the parameter s, u(s) = u_1 - s^2, the off-diagonal entries are of order s, so the path is smooth at the abelian end.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-sfms` to nearest legal ancestor `qou-swrm` (`task` cannot have a `task` parent).

## 2027-01-02 16:15Z
Owner card answered 2026-12-29 07:55Z, "Open and merge it" (DR-3667). PR #22748 merged 2027-01-02: the variation formula, `kirkKlassen_section`, `exists_totalIntegral_sub` and `totalIntegral_eq` are on main, on Lean 4.35. PRs #21431 and #21445 were closed into #21506.
Not on main yet, only in #21506 on Lean 4.24: `SimplicialSumEq`, `DeformationIff`, `SurgeryChernSimons` (HyperbolicVolume/Neumann/FigureEight), `SolidTorus` (ChernSimonsForm) and their imports. session_01Qmmkt4y4ks9fy9jda4aR4p ports them to Lean 4.35.

## 2027-01-02 18:20Z
The port to Lean 4.35 is done on branch claude/project-thread-e5cdx0-bring435 (session_01Qmmkt4y4ks9fy9jda4aR4p): `eventually_deformation_iff`, `figureEight_surgery_chernSimons`, `solidTorus_normalPath`. 131 files, cone compiled, ratchets clean. An owner card asks whether to open and merge the PR.
Still missing for the theorem: existence of the path of flat connections in normal form for the representations near u = 0.

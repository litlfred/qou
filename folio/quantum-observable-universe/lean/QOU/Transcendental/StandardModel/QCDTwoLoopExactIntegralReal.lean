/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Exact Non-Truncated Two-Loop QCD RGE Potential Derivative (`Φ'(u) = u / (u + r)`)

Proves the single Archimedean calculus step behind `prop:exact-two-loop-qcd-upward-compression`
(`qou-w6s2`): for the inverse-coupling potential `Φ(u) = u − r ln(1 + u / r)` (`u = 1 / α_s > 0`,
`r = β₁ / β₀ > 0`), the derivative with respect to `u` is identically `u / (u + r)`, so
`Φ(u₂) − Φ(u₁) = 2 β₀ ln(μ₂ / μ₁)` solves the exact non-truncated two-loop renormalization-group
equation `dα_s / d(ln μ²) = −β₀ α_s² − β₁ α_s³` to all orders without asymptotic `ln(t) / t`
truncation. All algebraic beta-cascade, threshold-suppression, and error-compression theorems live
in Stage-`T2` `QOU.StandardModel.StrongCouplingBetaCascade`.

Archimedean step: T3 qcdTwoLoopExactPotential_hasDerivAt

The integrated identity and the Lambert-`W₋₁` inversion (both cited to
Gardi–Grunberg–Karliner 1998 in the block) are proved in the chain of modules under
`QCDTwoLoopExactIntegralReal/`, one archimedean statement each (bean `qou-nm1o`):

* `qcdTwoLoopExactPotential_integrated`: if `u(t)` solves the two-loop equation
  `du/dt = β₀ (u + r)/u` in `t = ln μ²`, then `Φ(u(t₂)) − Φ(u(t₁)) = β₀ (t₂ − t₁)`;
  `qcdTwoLoopExactPotential_integrated_mu` restates it as `2 β₀ ln(μ₂/μ₁)`.
* `qcdTwoLoop_lambert`: `Φ(u) = C` with `y = 1 + u/r` is the equation
  `y − ln y = 1 + C/r`, equivalently `w e^w = −e^(−1−C/r)` for `w = −y`, with
  `u = −r(1 + w)`; `u > 0` gives `w < −1`, the `W₋₁` branch.
* `qcdTwoLoop_branch_unique`: `y ↦ y − ln y` is strictly increasing on `[1, ∞)`, so
  that branch has at most one solution. Mathlib has no Lambert `W`, so the inversion
  is stated as the implicit equation plus the branch condition.

The `MS`-bar decoupling coefficient `11/72` (item 2, cited to
Chetyrkin–Kniehl–Steinhauser 1997) is a three-loop matching computation and stays a
cited hypothesis.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- Exact derivative of the two-loop inverse-coupling potential `Φ(u) = u − r ln(1 + u / r)`:
for `0 < r` and `0 < u`, `HasDerivAt (fun x => x − r * Real.log (1 + x / r)) (u / (u + r)) u`. -/
theorem qcdTwoLoopExactPotential_hasDerivAt {r u : ℝ} (hr : 0 < r) (hu : 0 < u) :
    HasDerivAt (fun x : ℝ => x - r * Real.log (1 + x / r)) (u / (u + r)) u := by
  have hdiv : HasDerivAt (fun x : ℝ => x / r) (1 / r) u := by
    simpa using (hasDerivAt_id u).div_const r
  have hinner : HasDerivAt (fun x : ℝ => 1 + x / r) (1 / r) u := by
    simpa using hdiv.const_add (1 : ℝ)
  have hpos : 0 < 1 + u / r := by positivity
  have hlog : HasDerivAt (fun x : ℝ => Real.log (1 + x / r)) ((1 + u / r)⁻¹ * (1 / r)) u := by
    simpa [Function.comp_def] using (Real.hasDerivAt_log (ne_of_gt hpos)).comp u hinner
  have hphi :
      HasDerivAt (fun x : ℝ => x - r * Real.log (1 + x / r))
        (1 - r * ((1 + u / r)⁻¹ * (1 / r))) u := by
    exact (hasDerivAt_id u).sub (hlog.const_mul r)
  convert hphi using 1
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hur_ne : u + r ≠ 0 := ne_of_gt (add_pos hu hr)
  have h1_ne : 1 + u / r ≠ 0 := ne_of_gt hpos
  field_simp
  ring

/-- The two-loop inverse-coupling potential `Φ(u) = u − r ln(1 + u/r)`. -/
noncomputable def qcdTwoLoopPotential (r u : ℝ) : ℝ := u - r * Real.log (1 + u / r)

end QOU.Transcendental.StandardModel

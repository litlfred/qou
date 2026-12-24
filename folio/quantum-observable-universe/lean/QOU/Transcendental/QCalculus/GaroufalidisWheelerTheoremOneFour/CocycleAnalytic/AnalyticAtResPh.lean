/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaRatMatrix

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `analyticAt_resPh`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `analyticAt_resPh`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem analyticAt_resPh {τ : ℂ} (h : τ ∈ slitPlane) : AnalyticAt ℂ resPh τ := by
  have hG := pow_ne_zero 2 (faddeevPhi_strip_ne_zero h (half_in h).1 (half_in h).2)
  have h0 := slitPlane_ne_zero h
  have hi := inv_sb_re_pos h
  have c1 : ¬ LatCone τ (-(1 : ℂ)) := not_cone_of_re h (by rw [one_div]; exact hi)
  have m1 : AnalyticAt ℂ (fun τ : ℂ => (1 + τ) / 2) τ := (analyticAt_const.add analyticAt_id).div analyticAt_const two_ne_zero
  unfold resPh
  refine (((AnalyticAt.comp_of_eq (analyticAt_faddeevPhi h c1) (f := fun τ : ℂ => ((1, τ) : ℂ × ℂ)) (analyticAt_const.prod analyticAt_id) rfl).mul
    (((AnalyticAt.comp_of_eq (analyticAt_faddeevPhi h (not_cone_of_re h (half_in h).1)) (f := fun τ : ℂ => (((1 + τ) / 2, τ) : ℂ × ℂ)) (m1.prod analyticAt_id) rfl).pow 2).inv hG)).mul
      ((analyticAt_e _).comp_of_eq (((m1.pow 2).div (analyticAt_const.mul analyticAt_id) (by simpa using h0)).neg) rfl)).mul
        (analyticAt_id.div analyticAt_const (by simp [Real.pi_ne_zero]))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

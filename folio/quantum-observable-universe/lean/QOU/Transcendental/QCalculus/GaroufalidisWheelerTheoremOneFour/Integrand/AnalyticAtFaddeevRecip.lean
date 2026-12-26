/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Integrand.AnalyticAtE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `analyticAt_faddeevRecip`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `analyticAt_faddeevRecip`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem analyticAt_faddeevRecip {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (-(1 + τ - y))) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => faddeevRecip p.1 p.2) (y, τ) := by
  have hG := pow_ne_zero 2 (faddeevPhi_strip_ne_zero h (half_in h).1 (half_in h).2)
  have hτ0 := slitPlane_ne_zero h
  unfold faddeevRecip
  refine ((AnalyticAt.comp_of_eq (analyticAt_faddeevPhi h hy) (f := fun p : ℂ × ℂ => ((1 + p.2 - p.1, p.2) : ℂ × ℂ)) ?_ rfl).mul
    (((AnalyticAt.comp_of_eq (analyticAt_faddeevPhi h (not_cone_of_re h (half_in h).1))
      (f := fun p : ℂ × ℂ => (((1 + p.2) / 2, p.2) : ℂ × ℂ)) ?_ rfl).pow 2).inv (by simpa using hG))).mul
      (AnalyticAt.comp_of_eq (analyticAt_e _) (f := fun p : ℂ × ℂ => -((p.1 - (1 + p.2) / 2) ^ 2 / (2 * p.2))) ?_ rfl)
  · exact ((analyticAt_const.add analyticAt_snd).sub analyticAt_fst).prod analyticAt_snd
  · exact ((analyticAt_const.add analyticAt_snd).div analyticAt_const two_ne_zero).prod analyticAt_snd
  · exact (((analyticAt_fst.sub ((analyticAt_const.add analyticAt_snd).div analyticAt_const two_ne_zero)).pow 2).div
      (analyticAt_const.mul analyticAt_snd) (by simpa using hτ0)).neg

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

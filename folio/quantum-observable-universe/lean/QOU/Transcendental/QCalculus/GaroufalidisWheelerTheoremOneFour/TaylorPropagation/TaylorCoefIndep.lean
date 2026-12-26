/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.TaylorPropagation.TaylorCoefBound

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `taylorCoef_indep`

Taylor coefficients along a line of parameters, and propagation of the extension from a small to a larger disc.

Archimedean step: T3 `taylorCoef_indep`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

theorem taylorCoef_indep {f : ℂ → ℂ} {R r s : ℝ} (hf : DifferentiableOn ℂ f (ball 0 R)) (hr : 0 < r) (hrR : r < R)
    (hs : 0 < s) (hsR : s < R) (n : ℕ) : taylorCoef f r n = taylorCoef f s n := by
  have key : ∀ t : ℝ, 0 < t → t < R → HasFPowerSeriesAt f (cauchyPowerSeries f 0 t) 0 := fun t ht htR => by
    lift t to NNReal using ht.le
    exact ((hf.mono (closedBall_subset_ball htR)).hasFPowerSeriesOnBall (by exact_mod_cast ht)).hasFPowerSeriesAt
  rw [taylorCoef_eq, taylorCoef_eq, (key r hr hrR).eq_formalMultilinearSeries (key s hs hsR)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.TaylorPropagation.TaylorCoefIndep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `taylorCoef_hasSum`

Taylor coefficients along a line of parameters, and propagation of the extension from a small to a larger disc.

Archimedean step: T3 `taylorCoef_hasSum`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

theorem taylorCoef_hasSum {f : ℂ → ℂ} {R r : ℝ} (hf : DifferentiableOn ℂ f (ball 0 R)) (hr : 0 < r) (hrR : r < R) {z : ℂ}
    (hz : ‖z‖ < R) : HasSum (fun n => z ^ n * taylorCoef f r n) (f z) := by
  obtain ⟨s, h1, h2⟩ := exists_between (max_lt hz hrR)
  have hs : 0 < s := hr.trans ((le_max_right _ _).trans_lt h1)
  have hz' : ‖z‖ < s := (le_max_left _ _).trans_lt h1
  have e : ∀ n, taylorCoef f r n = taylorCoef f s n := taylorCoef_indep hf hr hrR hs h2
  lift s to NNReal using hs.le
  have h := ((hf.mono (closedBall_subset_ball h2)).hasFPowerSeriesOnBall (by exact_mod_cast hs)).hasSum (y := z)
    (by first | simpa using hz' | simpa [← ofReal_norm_eq_enorm, ENNReal.ofReal_lt_coe_iff, enorm_lt_coe] using (by exact_mod_cast hz' : ‖z‖₊ < s))
  rw [zero_add] at h
  convert h using 2 with n
  rw [e n, taylorCoef_eq]
  have := (cauchyPowerSeries f 0 s n).map_smul_univ (fun _ => z) (fun _ => (1:ℂ))
  simpa using this.symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

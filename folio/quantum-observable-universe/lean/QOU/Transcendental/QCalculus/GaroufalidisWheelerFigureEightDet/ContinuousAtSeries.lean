import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 7 of 15: `continuousAt_series`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 continuousAt_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem continuousAt_series {c : ℕ → ℂ} (h : Summable fun k => c k * (1 : ℂ) ^ k) :
    ContinuousAt (fun x : ℂ => ∑' k, c k * x ^ k) 0 := by
  have h' : Summable fun k => ‖c k‖ := by simpa using h.norm
  refine (continuousOn_tsum (s := Metric.closedBall 0 1) (fun k => by fun_prop) h'
    fun k x hx => ?_).continuousAt (Metric.closedBall_mem_nhds _ one_pos)
  rw [norm_mul, norm_pow]
  exact mul_le_of_le_one_right (norm_nonneg _)
    (pow_le_one₀ (norm_nonneg _) (by simpa using hx))

end QOU.QCalculus.GaroufalidisWheelerFigureEight

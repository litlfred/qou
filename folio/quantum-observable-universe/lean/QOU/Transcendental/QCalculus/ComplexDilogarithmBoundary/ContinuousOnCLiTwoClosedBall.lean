import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Transcendental.MathlibExt.AlternatingZetaTwo

/-!
# `ComplexDilogarithmBoundary`, step 1 of 2: `continuousOn_cLiTwo_closedBall`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmBoundary.lean`.

Archimedean step: T1 continuousOn_cLiTwo_closedBall
-/

namespace QOU.MathlibExt

open Complex Metric Filter Topology

/-- **`cLiTwo` is continuous on the closed unit disc.** Weierstrass M-test with
`1/(k+1)²`; this is the only place the boundary is touched. -/
theorem continuousOn_cLiTwo_closedBall :
    ContinuousOn cLiTwo (closedBall (0 : ℂ) 1) := by
  refine continuousOn_tsum (u := fun k : ℕ => (1 : ℝ) / ((k : ℝ) + 1) ^ 2)
    (fun k => ?_) Real.summable_one_div_succ_sq (fun k z hz => ?_)
  · exact (continuous_pow (k + 1)).continuousOn.div_const _
  · have hz1 : ‖z‖ ≤ 1 := by simpa using hz
    have hnum : ‖z ^ (k + 1)‖ ≤ 1 := by
      rw [norm_pow]
      exact pow_le_one₀ (norm_nonneg _) hz1
    have hden : ‖((k : ℂ) + 1) ^ 2‖ = ((k : ℝ) + 1) ^ 2 := by
      rw [norm_pow]
      congr 1
      simpa using Complex.norm_natCast (k + 1)
    rw [norm_div, hden]
    have hD : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
    exact (div_le_div_iff_of_pos_right hD).mpr hnum

end QOU.MathlibExt

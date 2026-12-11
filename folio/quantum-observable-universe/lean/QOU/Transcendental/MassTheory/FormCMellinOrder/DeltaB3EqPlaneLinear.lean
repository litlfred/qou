import QOU.Transcendental.MassTheory.FormCMellinOrder.BosePlaneLinearTerm

/-!
# `FormCMellinOrder`, step 9 of 14: `deltaB3_eq_plane_linear`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T2 deltaB3_eq_plane_linear
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **(b), summed.** For `q > 0`, `x = 2 log q`, the same with linear energy gives
`2π · Δ_{B₃}(q)` (order `k = 2`). -/
theorem deltaB3_eq_plane_linear {q : ℝ} (hq : 0 < q) :
    ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p + 2 * Real.log q)))) =
      2 * π * deltaB3 q := by
  unfold deltaB3
  rw [← tsum_mul_left]
  congr 1
  funext n
  rw [bosePlane_linear_term (by positivity), exp_two_log hq]
  ring

/-! ## §4 (a) The thermal heat kernel on `S¹_β × ℝ^{D−1}` -/

end FormCMellinOrder
end QOU.Archimedean

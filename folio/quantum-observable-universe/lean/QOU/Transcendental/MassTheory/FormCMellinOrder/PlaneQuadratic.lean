import QOU.Transcendental.MassTheory.FormCMellinOrder.PlaneLinear

/-!
# `FormCMellinOrder`, step 6 of 14: `plane_quadratic`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 plane_quadratic
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Quadratic energy (heat-kernel Laplacian): `n^{−d/2}`.** `∫_{ℝ²} e^{−n|p|²} dp = π/n`. -/
theorem plane_quadratic {n : ℝ} (hn : 0 < n) :
    ∫ p : ℝ × ℝ, exp (-(n * planeNorm p ^ 2)) = π / n := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(n * planeNorm p ^ 2)) =
      exp (-n * p.1 ^ 2) * exp (-n * p.2 ^ 2) := by
    intro p
    rw [planeNorm, Real.sq_sqrt (by positivity), ← Real.exp_add]
    congr 1
    ring
  simp_rw [hpt]
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => exp (-n * x ^ 2)) (fun y : ℝ => exp (-n * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian, ← sq, Real.sq_sqrt (by positivity)]

/-! ## §3 The Bose term integrated over one plane -/

end FormCMellinOrder
end QOU.Archimedean

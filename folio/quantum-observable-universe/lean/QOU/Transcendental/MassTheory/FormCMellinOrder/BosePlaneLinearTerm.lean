import QOU.Transcendental.MassTheory.FormCMellinOrder.BosePlaneQuadraticTerm

/-!
# `FormCMellinOrder`, step 8 of 14: `bosePlane_linear_term`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 bosePlane_linear_term
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **(b): one plane, linear energy.** For `N > 0`,
`(1/N) ∫_{ℝ²} (e^{−N|p|} − e^{−N(|p| + x)}) dp = 2π (1 − e^{−Nx}) / N³`: order `k = 2`. -/
theorem bosePlane_linear_term {N : ℝ} (hN : 0 < N) (x : ℝ) :
    (1 / N) * ∫ p : ℝ × ℝ,
        (exp (-(N * planeNorm p)) - exp (-(N * (planeNorm p + x)))) =
      2 * π * (1 - exp (-(N * x))) / N ^ 3 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * planeNorm p)) - exp (-(N * (planeNorm p + x))) =
      (1 - exp (-(N * x))) * exp (-(N * planeNorm p)) := by
    intro p
    rw [show -(N * (planeNorm p + x)) = -(N * planeNorm p) + -(N * x) by ring, Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_linear hN]
  field_simp

end FormCMellinOrder
end QOU.Archimedean

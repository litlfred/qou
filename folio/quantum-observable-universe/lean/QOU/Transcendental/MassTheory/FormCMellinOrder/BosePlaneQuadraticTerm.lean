import QOU.Transcendental.MassTheory.FormCMellinOrder.PlaneQuadratic

/-!
# `FormCMellinOrder`, step 7 of 14: `bosePlane_quadratic_term`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 bosePlane_quadratic_term
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Corpus default: one plane, quadratic energy.** For `N > 0`,
`(1/N) ∫_{ℝ²} (e^{−N|p|²} − e^{−N(|p|² + x)}) dp = π (1 − e^{−Nx}) / N²`: order `k = 1`. -/
theorem bosePlane_quadratic_term {N : ℝ} (hN : 0 < N) (x : ℝ) :
    (1 / N) * ∫ p : ℝ × ℝ,
        (exp (-(N * planeNorm p ^ 2)) - exp (-(N * (planeNorm p ^ 2 + x)))) =
      π * (1 - exp (-(N * x))) / N ^ 2 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * planeNorm p ^ 2)) - exp (-(N * (planeNorm p ^ 2 + x))) =
      (1 - exp (-(N * x))) * exp (-(N * planeNorm p ^ 2)) := by
    intro p
    rw [show -(N * (planeNorm p ^ 2 + x)) = -(N * planeNorm p ^ 2) + -(N * x) by ring,
      Real.exp_add]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_quadratic hN]
  field_simp

end FormCMellinOrder
end QOU.Archimedean

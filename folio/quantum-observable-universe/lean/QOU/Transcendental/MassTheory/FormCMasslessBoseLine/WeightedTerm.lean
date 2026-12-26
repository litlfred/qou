import QOU.Transcendental.MassTheory.FormCMellinOrder.DeltaB3EqPlaneLinear

/-!
# `FormCMasslessBoseLine`, step 1 of 5: `bosePlane_weighted_term`

Split from `QOU.Transcendental.MassTheory.FormCMasslessBoseLine` so that each module carries one
archimedean step. The overview is in `FormCMasslessBoseLine.lean`.

Archimedean step: T3 bosePlane_weighted_term
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMasslessBoseLine

open Real MeasureTheory
open QOU.Archimedean.FormCMellinOrder (planeNorm plane_linear)

/-- **One Bose term, weighted plane.** For `N, w > 0`,
`(1/N) w² ∫ (e^{−N w|p|} − e^{−N(w|p| + x)}) = 2π (1 − e^{−Nx}) / N³`, independent of `w`. -/
theorem bosePlane_weighted_term {N w : ℝ} (hN : 0 < N) (hw : 0 < w) (x : ℝ) :
    (1 / N) * (w ^ 2 * ∫ p : ℝ × ℝ,
        (exp (-(N * (w * planeNorm p))) - exp (-(N * (w * planeNorm p + x))))) =
      2 * π * (1 - exp (-(N * x))) / N ^ 3 := by
  have hpt : ∀ p : ℝ × ℝ, exp (-(N * (w * planeNorm p))) - exp (-(N * (w * planeNorm p + x))) =
      (1 - exp (-(N * x))) * exp (-((N * w) * planeNorm p)) := by
    intro p
    rw [show -(N * (w * planeNorm p + x)) = -((N * w) * planeNorm p) + -(N * x) by ring,
      Real.exp_add, show -(N * (w * planeNorm p)) = -((N * w) * planeNorm p) by ring]
    ring
  simp_rw [hpt]
  rw [integral_const_mul, plane_linear (mul_pos hN hw)]
  field_simp

end FormCMasslessBoseLine
end QOU.Archimedean

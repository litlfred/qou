import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.ExistsGeneralDir

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `norm_ellipse_sub`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 norm_ellipse_sub
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma norm_ellipse_sub (x p q : E3) {r : ℝ} (hr : 0 < r) (s : ℝ) :
    ‖ellipse x p q r s - x‖ ≤ r * (‖p‖ + ‖q‖) := by
  rw [ellipse, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hr.le]
  refine mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add ?_ ?_)) hr.le
  · rw [norm_smul]; exact mul_le_of_le_one_left (norm_nonneg _) (abs_cos_le_one _)
  · rw [norm_smul]; exact mul_le_of_le_one_left (norm_nonneg _) (abs_sin_le_one _)

end MathlibExt.KhesinClosed

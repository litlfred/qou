import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.HasDerivAtEllipse

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `closedCurve_ellipse`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 closedCurve_ellipse
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma closedCurve_ellipse (x p q : E3) (r : ℝ) : ClosedCurve 1 (ellipse x p q r) := by
  refine ⟨zero_le_one, fun s _ => (hasDerivAt_ellipse x p q r s).continuousAt.continuousWithinAt,
    by simp [ellipse], ∅, countable_empty, |2 * π * r| * (‖p‖ + ‖q‖), fun t _ =>
      ⟨(hasDerivAt_ellipse x p q r t).differentiableAt, ?_⟩⟩
  rw [(hasDerivAt_ellipse x p q r t).deriv, norm_smul, Real.norm_eq_abs]
  refine mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (add_le_add ?_ ?_)) (abs_nonneg _)
  · rw [norm_smul, Real.norm_eq_abs, abs_neg]
    exact mul_le_of_le_one_left (norm_nonneg _) (abs_sin_le_one _)
  · rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_of_le_one_left (norm_nonneg _) (abs_cos_le_one _)

end MathlibExt.KhesinClosed

import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange
import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves

/-!
# Uniform bounds for the solutions of the geodesic equation: `exists_lipschitz_ball`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 exists_lipschitz_ball
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

lemma exists_lipschitz_ball {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {F : E → V}
    (hF : ContDiff ℝ 1 F) (R : ℝ) : ∃ L : ℝ, 0 ≤ L ∧ (∀ x, ‖x‖ ≤ R → ‖F x‖ ≤ L) ∧
      ∀ x y, ‖x‖ ≤ R → ‖y‖ ≤ R → ‖F x - F y‖ ≤ L * ‖x - y‖ := by
  have hK : IsCompact (Metric.closedBall (0 : E) R) := isCompact_closedBall _ _
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (hF.continuous_fderiv one_ne_zero).continuousOn
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn hF.continuous.continuousOn
  refine ⟨max (max C D) 0, le_max_right _ _, fun x hx => ?_, fun x y hx hy => ?_⟩
  · exact (hD x (mem_closedBall_zero_iff.2 hx)).trans ((le_max_right _ _).trans (le_max_left _ _))
  · refine (convex_closedBall (0 : E) R).norm_image_sub_le_of_norm_fderiv_le
      (fun z _ => hF.differentiable one_ne_zero z) (fun z hz => ?_) (mem_closedBall_zero_iff.2 hy)
        (mem_closedBall_zero_iff.2 hx)
    exact (hC z hz).trans ((le_max_left _ _).trans (le_max_left _ _))

end general

end MathlibExt.KhesinClosed

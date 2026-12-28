import Mathlib.Analysis.Calculus.ContDiff.RCLike
import QOU.Transcendental.MathlibExt.KillingRigidity.EventuallyNormLt
import QOU.Transcendental.MathlibExt.TotalDifferential.RayEstimate

/-!
# The bounds of a total differential equation on a small ball

The overview is in `QOU.Transcendental.MathlibExt.TotalDifferential`.

Archimedean step: T3 `MathlibExt.TotalDifferential.exists_bounds`
-/

namespace MathlibExt.TotalDifferential

open Set Metric Filter Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **The bounds of a total differential equation hold on a small ball.** -/
theorem exists_bounds {A : E × F → E →L[ℝ] F} {p : E × F} (hA : ContDiffAt ℝ 2 A p)
    (hint : ∀ᶠ q in 𝓝 p, ∀ h k, fderiv ℝ A q (h, A q h) k = fderiv ℝ A q (k, A q k) h) :
    ∃ ρ > 0, ∃ M K, Bounds A (fderiv ℝ A) (ball p ρ) M K := by
  have h1 : ContDiffAt ℝ 1 (fderiv ℝ A) p := hA.fderiv_right le_rfl
  obtain ⟨K, s, hs, hK⟩ := h1.exists_lipschitzOnWith
  have n1 : ∀ᶠ q in 𝓝 p, ‖A q‖ < ‖A p‖ + 1 :=
    LocalAction.eventually_norm_lt hA.continuousAt (lt_add_one _)
  have n2 : ∀ᶠ q in 𝓝 p, ‖fderiv ℝ A q‖ < ‖fderiv ℝ A p‖ + 1 :=
    LocalAction.eventually_norm_lt (F := E × F →L[ℝ] E →L[ℝ] F) h1.continuousAt (lt_add_one _)
  obtain ⟨ρ, hρ, h⟩ := Metric.eventually_nhds_iff_ball.mp
    ((hA.eventually (by simp)).and ((n1.and n2).and (hint.and hs)))
  refine ⟨ρ, hρ, max (‖A p‖ + 1) (‖fderiv ℝ A p‖ + 1), K, convex_ball p ρ, ?_, K.2,
    fun q hq => ((h q hq).1.differentiableAt two_ne_zero).hasFDerivAt,
    fun q hq => (h q hq).2.1.1.le.trans (le_max_left _ _),
    fun q hq => (h q hq).2.1.2.le.trans (le_max_right _ _), fun q hq q' hq' => ?_,
    fun q hq => (h q hq).2.2.1⟩
  · exact (le_add_of_nonneg_left (norm_nonneg _)).trans (le_max_left _ _)
  · rw [← dist_eq_norm q q']
    refine (dist_eq_norm (E := E × F →L[ℝ] E →L[ℝ] F) _ _).symm.trans_le ?_
    exact hK.dist_le_mul _ (h q hq).2.2.2 _ (h q' hq').2.2.2

end MathlibExt.TotalDifferential

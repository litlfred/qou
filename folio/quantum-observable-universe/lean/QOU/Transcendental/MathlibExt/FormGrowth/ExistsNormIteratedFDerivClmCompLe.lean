import QOU.Transcendental.MathlibExt.ConeProdGrowth
import QOU.Transcendental.MathlibExt.InvariantPrimitive

/-!
# Forms whose derivatives grow at most like a power of a weight, step 1 of 11: `exists_norm_iteratedFDeriv_clm_comp_le`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_clm_comp_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

/-- Composition with a bounded linear map on the values. -/
theorem exists_norm_iteratedFDeriv_clm_comp_le {E V Z : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup Z] [NormedSpace ℝ Z]
    (T : V →L[ℝ] Z) : ∃ C, 0 ≤ C ∧ ∀ (f : E → V) (x : E), ContDiffAt ℝ ∞ f x → ∀ j : ℕ,
    ‖iteratedFDeriv ℝ j (fun y => T (f y)) x‖ ≤ C * ‖iteratedFDeriv ℝ j f x‖ := by
  refine ⟨‖T‖, norm_nonneg _, fun f x hf j => ?_⟩
  have h₁ : ContDiffAt ℝ j f x := hf.of_le (by exact_mod_cast le_top)
  have h := T.iteratedFDeriv_comp_left h₁ le_rfl
  change ‖iteratedFDeriv ℝ j (T ∘ f) x‖ ≤ _
  rw [h]
  exact ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _

end MathlibExt.SmoothForms

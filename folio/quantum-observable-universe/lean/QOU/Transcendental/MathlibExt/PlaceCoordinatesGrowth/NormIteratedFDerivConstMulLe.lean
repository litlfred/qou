import QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth.NormIteratedFDerivFinsetSumLe

/-!
# The growth of the Gram–Schmidt coordinates near a translate, step 2 of 4: `norm_iteratedFDeriv_const_mul_le`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth`.

Archimedean step: T3 `GramCoordinates.norm_iteratedFDeriv_const_mul_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

theorem norm_iteratedFDeriv_const_mul_le {E 𝕜 : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [RCLike 𝕜] {o : E} (r : 𝕜) {u : E → 𝕜} (hu : ContDiffAt ℝ ∞ u o) (j : ℕ) :
    ‖iteratedFDeriv ℝ j (fun y => r * u y) o‖ ≤ ‖r‖ * ‖iteratedFDeriv ℝ j u o‖ := by
  have h := (ContinuousLinearMap.mul ℝ 𝕜 r).iteratedFDeriv_comp_left (i := j)
    (hu.of_le (by exact_mod_cast le_top) : ContDiffAt ℝ j u o) le_rfl
  change ‖iteratedFDeriv ℝ j (ContinuousLinearMap.mul ℝ 𝕜 r ∘ u) o‖ ≤ _
  rw [h]
  refine (ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _).trans ?_
  exact mul_le_mul_of_nonneg_right (ContinuousLinearMap.opNorm_mul_apply_le ℝ 𝕜 r) (norm_nonneg _)

end MathlibExt.GramCoordinates

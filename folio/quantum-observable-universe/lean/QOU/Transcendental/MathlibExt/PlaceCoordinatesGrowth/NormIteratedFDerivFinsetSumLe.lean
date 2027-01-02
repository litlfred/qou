import QOU.Transcendental.MathlibExt.PlaceCoordinates

/-!
# The growth of the Gram–Schmidt coordinates near a translate, step 1 of 4: `norm_iteratedFDeriv_finset_sum_le`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth`.

Archimedean step: T3 `GramCoordinates.norm_iteratedFDeriv_finset_sum_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

theorem norm_iteratedFDeriv_finset_sum_le {E V ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V] {o : E} (T : Finset ι) {u : ι → E → V}
    (hu : ∀ i ∈ T, ContDiffAt ℝ ∞ (u i) o) (j : ℕ) :
    ‖iteratedFDeriv ℝ j (fun y => ∑ i ∈ T, u i y) o‖ ≤ ∑ i ∈ T, ‖iteratedFDeriv ℝ j (u i) o‖ := by
  have h := iteratedFDerivWithin_fun_sum_apply (𝕜 := ℝ) (i := j) uniqueDiffOn_univ (Set.mem_univ o)
    (f := u) (u := T) fun i hi => ((hu i hi).of_le (by exact_mod_cast le_top)).contDiffWithinAt
  simp only [iteratedFDerivWithin_univ] at h
  rw [h]
  exact norm_sum_le _ _

end MathlibExt.GramCoordinates

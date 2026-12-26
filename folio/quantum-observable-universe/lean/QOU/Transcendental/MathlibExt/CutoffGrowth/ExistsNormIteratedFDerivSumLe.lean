import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivSmulLe

/-!
# The growth of a cutoff function, step 4 of 7: `exists_norm_iteratedFDeriv_sum_le`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_sum_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- The growth of a finite sum. -/
theorem exists_norm_iteratedFDeriv_sum_le {ι : Type*} (T : Finset ι) {u : ι → X → E → V}
    (hu : ∀ i ∈ T, ∀ x, ContDiffAt ℝ ∞ (u i x) o)
    (hu' : ∀ i ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (u i x) o‖ ≤ C * H x ^ j) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => ∑ i ∈ T, u i x y) o‖ ≤ C * H x ^ j := by
  choose! C hC₀ hC using hu'
  refine ⟨∑ i ∈ T, C i j, Finset.sum_nonneg fun i hi => hC₀ i hi j, fun x => ?_⟩
  have h := iteratedFDerivWithin_sum_apply (𝕜 := ℝ) (i := j) uniqueDiffOn_univ (mem_univ o)
    (f := fun i => u i x) (u := T)
    fun i hi => ((hu i hi x).of_le (by exact_mod_cast le_top)).contDiffWithinAt
  simp only [iteratedFDerivWithin_univ] at h
  rw [← Finset.sum_fn, h, Finset.sum_mul]
  exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => hC i hi j x)

end Composition

end MathlibExt.SmoothForms

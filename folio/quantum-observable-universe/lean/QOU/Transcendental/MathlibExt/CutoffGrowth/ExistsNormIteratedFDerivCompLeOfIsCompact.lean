import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivCompLe

/-!
# The growth of a cutoff function, step 2 of 7: `exists_norm_iteratedFDeriv_comp_le_of_isCompact`

The overview is in `QOU.Transcendental.MathlibExt.CutoffGrowth`.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_comp_le_of_isCompact`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Composition

variable {X E V W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] {o : E} {H : X → ℝ}

/-- The composition with a smooth map keeps the growth, if the values lie in a compact set. -/
theorem exists_norm_iteratedFDeriv_comp_le_of_isCompact (hH : ∀ x, 1 ≤ H x) {u : X → E → V}
    {g : V → W} (hu : ∀ x, ContDiffAt ℝ ∞ (u x) o) {O K : Set V} (hO : IsOpen O)
    (hg : ContDiffOn ℝ ∞ g O) (hK : IsCompact K) (hKO : K ⊆ O) (huK : ∀ x, u x o ∈ K)
    (hu' : ∀ j, ∃ C, ∀ x, ‖iteratedFDeriv ℝ (j + 1) (u x) o‖ ≤ C * H x ^ (j + 1)) (j : ℕ) :
    ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (fun y => g (u x y)) o‖ ≤ C * H x ^ j := by
  refine exists_norm_iteratedFDeriv_comp_le hH hu
    (fun x => hg.contDiffAt (hO.mem_nhds (hKO (huK x)))) hu' (fun j => ?_) j
  have hc : ContinuousOn (iteratedFDeriv ℝ j g) K :=
    ((hg.continuousOn_iteratedFDerivWithin (m := j) (by exact_mod_cast le_top)
        hO.uniqueDiffOn).congr
      fun y hy => (iteratedFDerivWithin_of_isOpen j hO hy).symm).mono hKO
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hc
  exact ⟨C, fun x => hC _ (huK x)⟩

end Composition

end MathlibExt.SmoothForms

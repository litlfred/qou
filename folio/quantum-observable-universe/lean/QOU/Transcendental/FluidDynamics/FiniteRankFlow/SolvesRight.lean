import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono

/-!
# A solution on `[0, T]` has right derivatives on `[0, T)`
-/

open Set Filter

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

lemma Solves.right {F : E → E} {v : ℝ → E} {T : ℝ} (h : Solves F v (Icc 0 T)) :
    ∀ t ∈ Ico 0 T, HasDerivWithinAt v (F (v t)) (Ici t) t := fun t ht =>
  (h t ⟨ht.1, ht.2.le⟩).mono_of_mem_nhdsWithin
    (mem_of_superset (Icc_mem_nhdsGE ht.2) (Icc_subset_Icc_left ht.1))

end QOU.FluidDynamics.FiniteRankFlow

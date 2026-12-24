import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono

/-!
# A solution depends only on the values of the field along it
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

lemma Solves.congr_field {F G : E → E} {v : ℝ → E} {s : Set ℝ} (h : Solves F v s)
    (hFG : ∀ t ∈ s, F (v t) = G (v t)) : Solves G v s :=
  fun t ht => hFG t ht ▸ h t ht

end QOU.FluidDynamics.FiniteRankFlow

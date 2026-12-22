import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono

/-!
# A solution is continuous
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

lemma Solves.continuousOn {F : E → E} {v : ℝ → E} {s : Set ℝ} (h : Solves F v s) :
    ContinuousOn v s := fun t ht => (h t ht).continuousWithinAt

end QOU.FluidDynamics.FiniteRankFlow

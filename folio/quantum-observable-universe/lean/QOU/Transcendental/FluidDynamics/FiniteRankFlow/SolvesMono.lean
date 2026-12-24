import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Solutions of `v' = F(v)` on a set of times, and restriction to a smaller set
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- `v` solves `v' = F(v)` on the set `s` of times (one-sided at end points). -/
def Solves (F : E → E) (v : ℝ → E) (s : Set ℝ) : Prop :=
  ∀ t ∈ s, HasDerivWithinAt v (F (v t)) s t

lemma Solves.mono {F : E → E} {v : ℝ → E} {s t : Set ℝ} (h : Solves F v s) (hts : t ⊆ s) :
    Solves F v t := fun x hx => (h x (hts hx)).mono hts

end QOU.FluidDynamics.FiniteRankFlow

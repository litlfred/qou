import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ContDiffQNS

/-!
# Viscosity only removes energy
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable (β : E' →L[ℝ] E →L[ℝ] E) (D : E →L[ℝ] E') (L : E →L[ℝ] E) {ν : ℝ}

lemma inner_qNS_le (hν : 0 ≤ ν) (hL : ∀ x, 0 ≤ ⟪L x, x⟫) (x : E) :
    ⟪qNS β D L ν x, x⟫ ≤ ⟪β (D x) x, x⟫ := by
  rw [qNS, inner_sub_left, real_inner_smul_left]
  linarith [mul_nonneg hν (hL x)]

end QOU.FluidDynamics.FiniteRankFlow

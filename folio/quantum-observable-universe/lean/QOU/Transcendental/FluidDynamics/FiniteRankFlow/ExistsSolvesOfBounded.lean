import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.ExistUnique

/-!
# A bounded Lipschitz field has a solution on every bounded interval
-/

open Set
open scoped NNReal

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- A bounded Lipschitz field has a solution on every `[0, T]`. -/
lemma exists_solves_of_bounded {G : E → E} {K L : ℝ≥0} (hK : LipschitzWith K G)
    (hL : ∀ x, ‖G x‖ ≤ L) (x : E) {T : ℝ} (hT : 0 ≤ T) :
    ∃ v : ℝ → E, v 0 = x ∧ Solves G v (Icc 0 T) := by
  have : IsPicardLindelof (fun _ => G) (⟨0, le_rfl, hT⟩ : Icc 0 T) x (L * ⟨T, hT⟩) 0 L K :=
    { lipschitzOnWith := fun _ _ => hK.lipschitzOnWith
      continuousOn := fun _ _ => continuousOn_const
      norm_le := fun _ _ y _ => hL y
      mul_max_le := by simp [hT]; exact le_of_eq rfl }
  exact this.exists_eq_forall_mem_Icc_hasDerivWithinAt₀

end QOU.FluidDynamics.FiniteRankFlow

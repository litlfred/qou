import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContinuousOn
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesCongrField
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesRight
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ExistsCutoff
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.ODE.ExistUnique

/-!
# Uniqueness for a `C¹` field
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **Uniqueness.** Two solutions of a `C¹` field with the same start agree. -/
lemma Solves.unique {F : E → E} (hF : ContDiff ℝ 1 F) {v w : ℝ → E} {T : ℝ}
    (hv : Solves F v (Icc 0 T)) (hw : Solves F w (Icc 0 T)) (h0 : v 0 = w 0) :
    EqOn v w (Icc 0 T) := by
  obtain ⟨R₁, h₁⟩ := isCompact_Icc.exists_bound_of_continuousOn hv.continuousOn
  obtain ⟨R₂, h₂⟩ := isCompact_Icc.exists_bound_of_continuousOn hw.continuousOn
  obtain ⟨G, ⟨K, hK⟩, -, hG, -⟩ := exists_cutoff hF
    (show 0 < max (max R₁ R₂) 1 from lt_max_of_lt_right one_pos)
  have gv := hv.congr_field (G := G) fun t ht =>
    (hG _ ((h₁ t ht).trans ((le_max_left _ _).trans (le_max_left _ _)))).symm
  have gw := hw.congr_field (G := G) fun t ht =>
    (hG _ ((h₂ t ht).trans ((le_max_right _ _).trans (le_max_left _ _)))).symm
  exact ODE_solution_unique (v := fun _ => G) (fun _ => hK) gv.continuousOn gv.right
    gw.continuousOn gw.right h0

end QOU.FluidDynamics.FiniteRankFlow

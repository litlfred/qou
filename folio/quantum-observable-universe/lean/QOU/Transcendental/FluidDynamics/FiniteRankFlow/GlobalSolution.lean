import QOU.Transcendental.FluidDynamics.FiniteRankFlow.GlobalWellposed
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContDiffOn
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.InnerQNSLe

/-!
# Global solutions when the Lamb term does no work
-/

open Set
open scoped RealInnerProductSpace ContDiff

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable (β : E' →L[ℝ] E →L[ℝ] E) (D : E →L[ℝ] E') (L : E →L[ℝ] E) {ν : ℝ}

variable [FiniteDimensional ℝ E]

/-- **Global existence, uniqueness and smoothness** when the Lamb term does no work. -/
theorem global_solution (hν : 0 ≤ ν) (hL : ∀ x, 0 ≤ ⟪L x, x⟫)
    (hβ : ∀ a x, ⟪β a x, x⟫ = 0) (x : E) :
    ∃ v : ℝ → E, (v 0 = x ∧ Solves (qNS β D L ν) v (Ici 0)) ∧ ContDiffOn ℝ ∞ v (Ici 0) ∧
      (∀ t, 0 ≤ t → ‖v t‖ ≤ ‖x‖) ∧
      ∀ w : ℝ → E, w 0 = x → Solves (qNS β D L ν) w (Ici 0) → EqOn w v (Ici 0) := by
  obtain ⟨v, hv, hb, hu⟩ := global_wellposed
    ((contDiff_qNS β D L (ν := ν)).of_le (by norm_cast))
    (fun y => (inner_qNS_le β D L hν hL y).trans (hβ _ y).le) x
  exact ⟨v, hv, hv.2.contDiffOn (contDiff_qNS β D L), hb, hu⟩

end QOU.FluidDynamics.FiniteRankFlow

import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.InnerFieldNonpos
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.GlobalWellposed

/-!
# Global existence for the finite-mode system
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

open QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable {ν : ℝ} {Λ : E →L[ℝ] E} {B : E →L[ℝ] E →L[ℝ] E} [FiniteDimensional ℝ E]

/-- **Global existence and uniqueness (finite mode).** For every start `x₀` there is a
solution on `[0, ∞)` (one-sided derivative at `0`, two-sided after); its norm never
exceeds `‖x₀‖`, and any other solution on `[0, ∞)` from `x₀` coincides with it. -/
theorem finiteMode_global_existence (h : Hypotheses ν Λ B) (x₀ : E) :
    ∃ x : ℝ → E, x 0 = x₀ ∧
      (∀ t, 0 ≤ t → HasDerivWithinAt x (field ν Λ B (x t)) (Ici 0) t) ∧
      (∀ t, 0 < t → HasDerivAt x (field ν Λ B (x t)) t) ∧
      (∀ t, 0 ≤ t → ‖x t‖ ≤ ‖x₀‖) ∧
      ∀ y : ℝ → E, y 0 = x₀ →
        (∀ t, 0 ≤ t → HasDerivWithinAt y (field ν Λ B (y t)) (Ici 0) t) →
        ∀ t, 0 ≤ t → y t = x t := by
  obtain ⟨x, ⟨hx0, hx⟩, hb, hu⟩ :=
    global_wellposed (contDiff_field ν Λ B) (inner_field_nonpos h) x₀
  exact ⟨x, hx0, fun t ht => hx t ht, fun t ht => (hx t ht.le).hasDerivAt (Ici_mem_nhds ht),
    hb, fun y hy0 hy t ht => hu y hy0 (fun s hs => hy s hs) ht⟩

end QOU.FluidDynamics.FiniteModeQNS

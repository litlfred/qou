import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation
import QOU.Transcendental.MathlibExt.KhesinClosed.Winding

/-!
# The circle map of a closed curve in `ℝ³`: `exists_phase`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 exists_phase
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma exists_phase (a : ℝ) (η : ℝ → E3) (x : E3) : ∃ z : Circle, ClosedCurve a η →
    ∀ N : E3, N ⬝ᵥ N = 1 → x ∈ V N a η → z = Circle.exp (cpot N a η x / 2) := by
  by_cases h : ClosedCurve a η ∧ ∃ N : E3, N ⬝ᵥ N = 1 ∧ x ∈ V N a η
  · obtain ⟨hη, N, hN, hV⟩ := h
    refine ⟨Circle.exp (cpot N a η x / 2), fun _ M hM hV' => Circle.ext ?_⟩
    rw [Circle.coe_exp, Circle.coe_exp]
    exact hη.exp_cpot_eq hN hM hV hV'
  · exact ⟨1, fun hη N hN hV => absurd ⟨hη, N, hN, hV⟩ h⟩

end MathlibExt.KhesinClosed

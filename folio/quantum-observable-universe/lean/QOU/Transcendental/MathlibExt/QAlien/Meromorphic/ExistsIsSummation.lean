import QOU.Transcendental.MathlibExt.QAlien.Meromorphic.ExistsRescaledFamily

/-!
# The summation at a fixed point is meromorphic in the direction: `exists_isSummation`

A step of `Meromorphic`.

Archimedean step: T1 exists_isSummation
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- **Proposition 2.5, existence.** Every nonresonant direction has a summation. -/
theorem exists_isSummation {q : ℂ} (hq : 1 < ‖q‖) {c : ℂ} (hc : c ≠ 0)
    (hr : NonResonant q c A A) : ∃ F, A.IsSummation q c F := by
  obtain ⟨Θ, h⟩ := exists_isTheta hq
  obtain ⟨D, -, hcD, -, p, Y, -, -, hR, hpr, -⟩ := A.exists_rescaled_family hq h hc
  exact ⟨_, (hR c hcD fun h0 => hpr c hcD h0 hr).isSummation h hc⟩

end QModule

end MathlibExt.QAlien

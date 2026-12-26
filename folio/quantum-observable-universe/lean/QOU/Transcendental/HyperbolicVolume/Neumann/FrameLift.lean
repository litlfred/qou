import QOU.Transcendental.HyperbolicVolume.Neumann.SmoothFrames
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDomain

/-!
# A frame field has smooth lifts outside its link

Archimedean step: T3 FrameField.exists_isLift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- A frame field has smooth lifts outside its link. -/
theorem FrameField.exists_isLift {Γ : Subgroup SL2C} (S : FrameField Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) :
    ∃ β, IsLift S.s p β ∧ ∀ κ, S.IsDensity κ → κ p = density β p := by
  obtain ⟨U, β, hU, hpU, hβ, hs⟩ := S.smooth p hp
  exact ⟨β, ⟨fun i j => ((hβ i j).contDiffAt (hU.mem_nhds hpU)).of_le (show ((2 : ℕ∞) : WithTop ℕ∞) ≤ _ from WithTop.coe_le_coe.2 le_top),
    by filter_upwards [hU.mem_nhds hpU] with q hq using hs q hq⟩, fun κ hκ => hκ p hp U β hU hpU hβ hs⟩

end QOU.HyperbolicVolume.Neumann

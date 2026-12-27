import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionLinkSubset

/-!
# `TurnSection.smul_mem_link`

Archimedean step: T1 TurnSection.smul_mem_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem smul_mem_link (γ : Γ) (p : Fin 3 → ℝ) : γ • p ∈ S.link ↔ p ∈ S.link := by
  rw [S.mem_link, S.mem_link]
  constructor
  · rintro ⟨j, x, δ, hδ, e⟩
    refine ⟨j, x, (γ : SL2C)⁻¹ * δ, Γ.mul_mem (Γ.inv_mem γ.2) hδ, ?_⟩
    rw [mul_smul, ← e]
    exact (inv_smul_smul (γ : SL2C) p).symm
  · rintro ⟨j, x, δ, hδ, rfl⟩
    exact ⟨j, x, (γ : SL2C) * δ, Γ.mul_mem γ.2 hδ, (mul_smul (γ : SL2C) δ _).symm⟩

end TurnSection

end QOU.HyperbolicVolume.Neumann

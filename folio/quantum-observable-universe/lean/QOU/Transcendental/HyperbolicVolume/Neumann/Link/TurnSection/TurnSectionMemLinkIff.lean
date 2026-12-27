import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.BraidsAndKnots.NeumannFrames.TurnSectionArcsSubset

/-!
# `TurnSection.mem_link_iff`

Archimedean step: T1 TurnSection.mem_link_iff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem mem_link_iff (p : Fin 3 → ℝ) : p ∈ S.link ↔ ∃ γ : Γ, γ • p ∈ S.arcs := by
  constructor
  · intro hp
    obtain ⟨j, x, δ, hδ, rfl⟩ := (S.mem_link p).1 hp
    obtain ⟨γ, y, hy, e⟩ := S.exists_smul_point j x
    refine ⟨γ * (⟨δ, hδ⟩ : Γ)⁻¹, mem_iUnion.2 ⟨j, y, hy, ?_⟩⟩
    rw [mul_smul]
    show S.E j y • origin = γ • ((⟨δ, hδ⟩ : Γ)⁻¹ • ((⟨δ, hδ⟩ : Γ) • (S.E j x • origin)))
    rw [inv_smul_smul, e]
  · rintro ⟨γ, hγ⟩
    obtain ⟨j, y, -, e⟩ := mem_iUnion.1 hγ
    exact (S.smul_mem_link γ p).1 (by rw [← e]; exact S.curve_mem_link j y)

end TurnSection

end QOU.HyperbolicVolume.Neumann

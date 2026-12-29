import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionContinuousPoint

/-!
# `TurnSection.link_subset`

Archimedean step: T1 TurnSection.link_subset
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem link_subset : S.link ⊆ upperHalfSpace := fun p hp => by
  obtain ⟨j, x, γ, -, rfl⟩ := (S.mem_link p).1 hp
  exact (mobiusSMul_mem_iff γ _).2 (point_mem _)

end TurnSection

end QOU.HyperbolicVolume.Neumann

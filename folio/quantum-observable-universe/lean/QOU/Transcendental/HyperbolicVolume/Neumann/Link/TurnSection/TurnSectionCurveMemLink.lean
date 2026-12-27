import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionSmulMemLink

/-!
# `TurnSection.curve_mem_link`

Archimedean step: T1 TurnSection.curve_mem_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem curve_mem_link (j : Fin S.r) (x : ℝ) : S.E j x • origin ∈ S.link := (S.mem_link _).2 ⟨j, x, 1, Γ.one_mem, (one_smul _ _).symm⟩

end TurnSection

end QOU.HyperbolicVolume.Neumann

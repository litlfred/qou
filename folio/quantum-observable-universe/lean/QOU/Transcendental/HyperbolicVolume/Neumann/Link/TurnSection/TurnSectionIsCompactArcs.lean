import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.BraidsAndKnots.NeumannFrames.TurnSectionExistsSmulPoint

/-!
# `TurnSection.isCompact_arcs`

Archimedean step: T1 TurnSection.isCompact_arcs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

/-- A compact set whose translates contain the curves. -/
def arcs : Set (Fin 3 → ℝ) := ⋃ j, (fun x => S.E j x • origin) '' Icc 0 1

theorem isCompact_arcs : IsCompact S.arcs := isCompact_iUnion fun j => isCompact_Icc.image (S.continuous_point j)

end TurnSection

end QOU.HyperbolicVolume.Neumann

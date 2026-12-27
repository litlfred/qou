import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart

/-!
# `TurnSection.point_mem`

The base point of an element of `SL(2, ℂ)` is in `ℍ³`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- The base point of an element of `SL(2, ℂ)` is in `ℍ³`. -/
theorem TurnSection.point_mem (g : SL2C) : g • origin ∈ upperHalfSpace := (mobiusSMul_mem_iff g _).2 (show (0 : ℝ) < 1 from one_pos)

end QOU.HyperbolicVolume.Neumann

import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionCurveMemLink

/-!
# `TurnSection.point_add_one`

Archimedean step: T1 TurnSection.point_add_one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

theorem point_add_one (j : Fin S.r) (x : ℝ) : S.E j (x + 1) • origin = (⟨S.deck j, S.deck_mem j⟩ : Γ) • (S.E j x • origin) := by
  refine Eq.trans ?_ (mul_smul (S.deck j) (S.E j x) origin)
  rcases S.closed j x with e | e
  · rw [e]
  · rw [e, neg_smul_origin]

end TurnSection

end QOU.HyperbolicVolume.Neumann

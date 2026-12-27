import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleOfTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong.TurnSectionExistsPath

/-!
# `abs_quat_eq`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} (S S' : TurnSection Γ)

theorem abs_quat_eq {g h : SL2C} (e : SameFrame g h) : |quat g 0| = |quat h 0| := by
  rcases e.quat with e | e <;> simp [e]

end QOU.HyperbolicVolume.Neumann

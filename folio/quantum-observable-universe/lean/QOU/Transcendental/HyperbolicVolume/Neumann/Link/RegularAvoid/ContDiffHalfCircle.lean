import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid.IsUnitaryExistsRotation

/-!
# `contDiff_halfCircle`

Archimedean step: T1 contDiff_halfCircle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem contDiff_halfCircle : ContDiff ℝ 2 fun θ => (halfCircle θ : ℂ) := by
  simp only [coe_halfCircle, halfTurn]
  exact ((Complex.ofRealCLM.contDiff.comp (contDiff_id.div_const 2)).mul contDiff_const).cexp

end QOU.HyperbolicVolume.Neumann

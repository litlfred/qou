import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.SameFrameMulRotation

/-!
# `pairVec_neg`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem pairVec_neg (a b : ℂ) : pairVec (-a) (-b) = -pairVec a b := by
  funext i; fin_cases i <;> simp [pairVec]

end QOU.HyperbolicVolume.Neumann

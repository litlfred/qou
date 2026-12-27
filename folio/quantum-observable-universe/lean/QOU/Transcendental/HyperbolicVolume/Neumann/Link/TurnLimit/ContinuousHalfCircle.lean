import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.CoeHalfCircle

/-!
# `continuous_halfCircle`

Archimedean step: T1 continuous_halfCircle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuous_halfCircle : Continuous fun θ => (halfCircle θ : ℂ) := by
  simp only [coe_halfCircle]; exact continuous_halfTurn

end QOU.HyperbolicVolume.Neumann

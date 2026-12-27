import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff

/-!
# `coe_halfCircle`

Archimedean step: T1 coe_halfCircle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The point `e^{iθ/2}` of the circle. -/
noncomputable def halfCircle (θ : ℝ) : Circle := Circle.exp (θ / 2)

theorem coe_halfCircle (θ : ℝ) : (halfCircle θ : ℂ) = halfTurn θ := Circle.coe_exp _

end QOU.HyperbolicVolume.Neumann

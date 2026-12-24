import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops
import QOU.Transcendental.MathlibExt.GaussLinking.GaussTheorem

/-!
# The circle around a regular curve has the linking number one: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- The circle of radius `ρ` around `x₀` in the plane of `N` and `M`. -/
noncomputable def ring3 (x₀ N M : E3) (ρ s : ℝ) : E3 := x₀ + (ρ * cos (π + 2 * π * s)) • N + (ρ * sin (π + 2 * π * s)) • M

end QOU.TripleLinking

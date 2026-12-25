import QOU.Transcendental.HyperbolicVolume.MaxVolume.BlochDEqVolChart

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `regular_mem`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `regular_mem`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regular_mem : ((π / 3, π / 3) : ℝ × ℝ) ∈ angleSimplex :=
  ⟨by positivity, by positivity, by show π / 3 + π / 3 < π; linarith [Real.pi_pos]⟩

end QOU.HyperbolicVolume

import QOU.Transcendental.HyperbolicVolume.MaxVolume.OneDivOneSubOmega

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `anglePair_ω`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `anglePair_ω`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem anglePair_ω : anglePair ωReg = (π / 3, π / 3) := by
  simp only [anglePair, tetAngle₁, tetAngle₂]; rw [one_div_one_sub_ω, arg_ω]

end QOU.HyperbolicVolume

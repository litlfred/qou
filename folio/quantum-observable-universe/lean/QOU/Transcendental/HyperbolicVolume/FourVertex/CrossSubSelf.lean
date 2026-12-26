import QOU.Transcendental.HyperbolicVolume.FourVertex.NormSubCircumcenter

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `cross_sub_self`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `cross_sub_self`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem cross_sub_self (a : ℂ) : cross a 0 = 0 := by simp [cross_eq]

end QOU.HyperbolicVolume

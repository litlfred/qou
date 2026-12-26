import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `of_iHtp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `of_iHtp`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma EvTw.of_iHtp (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : EvTw D G G' := ⟨0, dvd_zero _, .of_iHtp hD h⟩

end QOU.TripleLinking

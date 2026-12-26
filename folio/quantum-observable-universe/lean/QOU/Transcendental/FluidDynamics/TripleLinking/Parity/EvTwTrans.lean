import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `trans`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `trans`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma EvTw.trans (hD : IsDegree D) {G G' G'' : E3 → ℍ[ℝ]} (h : EvTw D G G') (h' : EvTw D G' G'') : EvTw D G G'' := by
  obtain ⟨n, hn, t⟩ := h
  obtain ⟨m, hm, t'⟩ := h'
  exact ⟨_, dvd_add hn hm, t.trans hD t'⟩

end QOU.TripleLinking

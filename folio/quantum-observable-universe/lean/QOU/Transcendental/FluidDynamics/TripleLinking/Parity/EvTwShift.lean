import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `shift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `shift`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma EvTw.shift (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : EvTw D G G') : EvTw D (fun x => G (sh x)) fun x => G' (sh x) := by
  obtain ⟨n, hn, t⟩ := h
  exact ⟨_, hn, t.shift hD⟩

end QOU.TripleLinking

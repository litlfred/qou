import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwSymm

/-!
# The comparison of two links is even: `even`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `even`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- All degrees have the same parity. -/
lemma EvTw.even (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (hp : HasDegs G p) (h : EvTw D G G') {n : ℤ} (hn : IsConjTwist D G G' n) : 2 ∣ n := by
  obtain ⟨m, hm, t⟩ := h
  obtain ⟨a, ha⟩ := hn.unique hD hp t
  have := dvd_add (Dvd.intro _ ha.symm) hm
  rwa [sub_add_cancel] at this

end QOU.TripleLinking

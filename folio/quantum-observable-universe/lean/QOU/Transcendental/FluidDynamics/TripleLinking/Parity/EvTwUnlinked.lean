import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.CharQSh2
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwOfStep
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwShift
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwZero
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.ExistsRings

/-!
# The comparison of two links is even: `evTw_unlinked`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `evTw_unlinked`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **Two pairs of knots that are not linked.** -/
theorem evTw_unlinked (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') (hr : IsLink X Y 0) (hr' : IsLink X' Y' 0)
    {c c' : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y 0 c p q) (hc' : OffLoop X' Y' 0 c' p q) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨m, n, hm, hn, ⟨k1, l1, o1⟩, -, ⟨k2, l2, o2⟩, -⟩ := exists_rings h hr
  obtain ⟨m', n', hm', hn', ⟨k1', l1', o1'⟩, -, ⟨k2', l2', o2'⟩, -⟩ := exists_rings h' hr'
  refine evTw_of_step hD h h' hr hr' hm hn hm' hn' ?_ ?_ hc hc'
  · have := (evTw_zero hD k1 k1' l1 l1' o1 o1').shift hD
    rwa [charQ_sh, charQ_sh] at this
  · have := ((evTw_zero hD k2 k2' l2 l2' o2 o2').shift hD).shift hD
    rwa [charQ_sh2, charQ_sh2] at this

end QOU.TripleLinking

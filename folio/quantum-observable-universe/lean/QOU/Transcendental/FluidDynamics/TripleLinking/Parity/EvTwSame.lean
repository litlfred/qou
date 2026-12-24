import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwOfIHtp
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.IsLoopInvEvenLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.OffLoopBase
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.OffLoopExistsBase

/-!
# The comparison of two links is even: `evTw_same`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `evTw_same`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **Two loops in the complement of one pair.** -/
theorem evTw_same (hD : IsDegree D) {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {c c' : ℝ → S3} {p q : ℤ}
    (hc : OffLoop X Y r c p q) (hc' : OffLoop X Y r c' p q) : EvTw D (charQ X Y c) (charQ X Y c') := by
  haveI := pathConnected_off h
  let b : Off X Y := ⟨c 0, hc.off 0⟩
  obtain ⟨P, Q, lk⟩ := exists_isLk h.curves hr
  obtain ⟨ζ, hζ⟩ := exists_isLoopInv hD h hr b lk
  obtain ⟨e, be, de, he⟩ := hc'.exists_base h b
  obtain ⟨w, hw, dw, hG⟩ := hζ.zeta.conj hc.base be hc.degs de
  refine EvTw.trans hD ⟨D w, by rw [dw]; exact dvd_sub (hζ.even_loop hc.base) (hζ.even_loop be), w, hw, rfl, ?_⟩ (.of_iHtp hD he)
  have : (fun x => w x * charQ X Y e x * star (w x)) = charQ X Y c := funext fun x => by
    rw [hG, mul_assoc, mul_star_self_of_norm (hw.unit x), mul_one]
  rw [this]; exact iHtp_charQ_refl h.curves hc.per hc.off

end QOU.TripleLinking

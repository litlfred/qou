import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwStep
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.IsLoopInvEvenLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.OffLoopBase

/-!
# The comparison of two links is even: `evTw_of_step`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `evTw_of_step`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma evTw_of_step (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {m n m' n' : ℝ → S3} (hm : OffLoop X Y r m 0 1) (hn : OffLoop X Y r n 1 0) (hm' : OffLoop X' Y' r m' 0 1) (hn' : OffLoop X' Y' r n' 1 0)
    (e1 : EvTw D (charQ X Y m) (charQ X' Y' m')) (e2 : EvTw D (charQ X Y n) (charQ X' Y' n')) {c c' : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y r c p q)
    (hc' : OffLoop X' Y' r c' p q) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', i, j, hi, hj, law⟩ := evTw_step hD h h' hr hr' hm hn hm' hn' e1 e2 ⟨c 0, hc.off 0⟩ ⟨c' 0, hc'.off 0⟩
  exact ⟨_, dvd_add (dvd_sub (hζ.even_loop hc.base) (hζ'.even_loop hc'.base)) (dvd_add (hi.mul_left _) (hj.mul_left _)),
    law hc.base hc'.base hc.degs hc'.degs⟩

end QOU.TripleLinking

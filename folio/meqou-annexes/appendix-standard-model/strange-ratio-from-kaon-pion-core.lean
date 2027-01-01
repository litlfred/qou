/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StrangeRatioFromKaonPionCore

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:strange-ratio-from-kaon-pion-core`

Re-exports, for
[`prop:strange-ratio-from-kaon-pion-core`](strange-ratio-from-kaon-pion-core.md),
the three items proved in
[`QOU.StandardModel.StrangeRatioFromKaonPionCore`](../../quantum-observable-universe/lean/QOU/StandardModel/StrangeRatioFromKaonPionCore.lean):
the strange law `2 m_s = (2[3]_q[4]_q − 1)(m_u + m_d)` from leading-order GMOR and the
kaon–pion core, its charged-pair form, and its incompatibility with the retired postulate
`2 m_s = 3[3]_q²(m_u + m_d)`.

-- Ref: [leitner2026] prop:strange-ratio-from-kaon-pion-core — content block
-/

namespace QOU.StandardModel.StrangeRatioFromKaonPionCoreBlock

open QOU.StandardModel.StrangeRatioFromKaonPionCore

/-- Item 1 of `prop:strange-ratio-from-kaon-pion-core`, with `B` a non-zero-divisor. -/
theorem prop_strange_ratio_from_kaon_pion_core {R : Type*} [CommRing R]
    (B mu md ms P0 Kp K0 q qinv : R) (hB : IsLeftRegular B)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * core q qinv * P0) :
    2 * ms = (2 * core q qinv - 1) * (mu + md) :=
  gmor_n40_strange_law_of_regular B mu md ms P0 Kp K0 q qinv hB hP hKp hK0 hN

/-- Item 2 of `prop:strange-ratio-from-kaon-pion-core` (charged pair). -/
theorem prop_strange_ratio_from_kaon_pion_core_charged {R : Type*} [CommRing R]
    (B mu md ms Pp Kp r : R)
    (hPp : Pp = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hN : Kp = r * Pp) :
    B * (2 * ms - (2 * r - 1) * (mu + md) - (md - mu)) = 0 :=
  gmor_n40charged_strange_law B mu md ms Pp Kp r hPp hKp hN

/-- Item 3 of `prop:strange-ratio-from-kaon-pion-core` (the retired postulate). -/
theorem prop_strange_ratio_from_kaon_pion_core_retired {R : Type*} [CommRing R]
    (B mu md ms P0 Kp K0 q qinv : R)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * core q qinv * P0)
    (hS : 2 * ms = 3 * three q qinv ^ 2 * (mu + md)) :
    B * (mu + md) * (3 * three q qinv ^ 2 - 2 * core q qinv + 1) = 0 :=
  n40_p7_incompatible_q B mu md ms P0 Kp K0 q qinv hP hKp hK0 hN hS

end QOU.StandardModel.StrangeRatioFromKaonPionCoreBlock

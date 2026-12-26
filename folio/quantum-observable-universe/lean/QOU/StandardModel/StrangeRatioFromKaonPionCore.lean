/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Regular.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The strange-to-light ratio from the kaon–pion core (Stage `T2` `[CommRing R]`)

Owner card 2026-12-18 15:43Z (`cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG`, verbatim
*"Replace with derived m_s"*): the strange half of premise P7, the postulate
`2 m_s = 3 [3]_q² (m_u + m_d)`, is retired and replaced by the relation that leading-order
Gell-Mann–Oakes–Renner (GMOR) and the selected kaon–pion core N40 (`m²_K / m²_π = [3]_q [4]_q`,
`thm:strange-fusion-pair-selection-and-dashen-shift`) force:

  `2 m_s = (2 [3]_q [4]_q − 1)(m_u + m_d)`, i.e. `m_s / m̂ = 2 [3]_q [4]_q − 1`.

Setting: a commutative ring `R`, `q, qinv ∈ R` (the unit relation `q * qinv = 1` is not needed:
every statement here is a polynomial identity in the two letters), the LO GMOR constant `B`,
current masses `m_u, m_d, m_s`, and the QCD (electromagnetism-free) squared meson masses
`P0 = M²_{π⁰}`, `Pp = M²_{π⁺}`, `Kp = M²_{K⁺}`, `K0 = M²_{K⁰}`. No field, no `½`, no `ℝ`, no
division, no measured value.

Results:

* `gmor_n40_strange_law` (**Theorem A**) — LO GMOR and N40 on the isospin-averaged kaon,
  `K0 + Kp = 2 r P0`, give `B · (2 m_s − (2r − 1)(m_u + m_d)) = 0` for any `r`;
* `gmor_n40_strange_law_of_regular` — with `r = [3]_q [4]_q` and `B` a non-zero-divisor
  (`IsLeftRegular B`), `2 m_s = (2 [3]_q [4]_q − 1)(m_u + m_d)`;
* `gmor_n40charged_strange_law` (**Theorem A′**) — N40 on the charged pair, `Kp = r Pp`, leaves
  the isospin-breaking term: `B · (2 m_s − (2r − 1)(m_u + m_d) − (m_d − m_u)) = 0`;
* `n40_p7_incompatible` (**Corollary B**) — Theorem A together with the retired postulate
  `2 m_s = 3 s (m_u + m_d)` gives `B (m_u + m_d)(3s − 2r + 1) = 0`; at `s = [3]_q²`,
  `r = [3]_q [4]_q` this is `n40_p7_incompatible_q`;
* `obstruction_at_one` — `3 [3]² − (2 [3][4] − 1) = 27 − 23 = 4` at `q = qinv = 1`;
* `gmor_n40_hypotheses_consistent` — the hypotheses of Theorem A hold over `ℤ` at `q = 1`
  (`B = 1`, `m_u = m_d = 1`, `m_s = 23`), so the theorem is not vacuous.

The isospin-limit form over a field, `(1 + r_sd)/2 = R₀ ↔ r_sd = 2 R₀ − 1`, is
`QOU.EightfoldWay.MesonThreeByFourCharacterization.gmor_isospin_quark_ratio_iff` (`[Field K]`,
`2 ≠ 0`). Theorem A is its version over a commutative ring, with the halving cleared and `B`
cancelled by regularity instead of division.

Proofs are `linear_combination` certificates, each checked as a polynomial identity and by
Gröbner membership (over `ℚ` and mod `p₁ = 10007`, `p₂ = 32003`) in the D4-ms computation of the
quark-mass conditionals attack (2026-12-18). `0` `sorry`, `0` custom axioms.

Scope: `m_s / m̂` read off meson masses depends on the chiral order and on the scheme (at NLO the
Kaplan–Manohar reparametrisation leaves only `Q²` invariant; Leutwyler 2009); Theorem A fixes the
leading-order meson-scheme ratio only.

-- Ref: [gellmannoakesrenner1968] Gell-Mann, Oakes & Renner (1968), Phys. Rev. 175, 2195
-- Ref: [kaplan-manohar1986] Kaplan & Manohar (1986), Phys. Rev. Lett. 56, 2004
-- Ref: [leutwyler2009-light-quark-masses] Leutwyler (2009), PoS CD09:005, arXiv:0911.1416
-- Ref: [leitner2026] appendix-standard-model/strange-ratio-from-kaon-pion-core — content block
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrangeRatioFromKaonPionCore

variable {R : Type*} [CommRing R]

/-- Balanced q-integer `[3]_q = q² + 1 + q⁻²`, with `qinv` standing for `q⁻¹`. -/
def three (q qinv : R) : R := q ^ 2 + 1 + qinv ^ 2

/-- Balanced q-integer `[4]_q = q³ + q + q⁻¹ + q⁻³`, with `qinv` standing for `q⁻¹`. -/
def four (q qinv : R) : R := q ^ 3 + q + qinv + qinv ^ 3

/-- The N40 kaon–pion core `r = [3]_q [4]_q`. -/
def core (q qinv : R) : R := three q qinv * four q qinv

/-- **Theorem A.** Leading-order GMOR with the electromagnetic shifts off,
`M²_{π⁰} = B(m_u + m_d)`, `M²_{K⁺} = B(m_u + m_s)`, `M²_{K⁰} = B(m_d + m_s)`, and the core read on
the isospin-averaged kaon, `M²_{K⁰} + M²_{K⁺} = 2 r M²_{π⁰}`, force
`B (2 m_s − (2r − 1)(m_u + m_d)) = 0`. No `½` and no field. -/
theorem gmor_n40_strange_law (B mu md ms P0 Kp K0 r : R)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * r * P0) :
    B * (2 * ms - (2 * r - 1) * (mu + md)) = 0 := by
  linear_combination hN + 2 * r * hP - hK0 - hKp

/-- Theorem A at the N40 core `r = [3]_q [4]_q`, with `B` cancelled: if `B` is a non-zero-divisor
(`IsLeftRegular B`), then `2 m_s = (2 [3]_q [4]_q − 1)(m_u + m_d)`. -/
theorem gmor_n40_strange_law_of_regular (B mu md ms P0 Kp K0 q qinv : R)
    (hB : IsLeftRegular B)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * core q qinv * P0) :
    2 * ms = (2 * core q qinv - 1) * (mu + md) := by
  have h := gmor_n40_strange_law B mu md ms P0 Kp K0 (core q qinv) hP hKp hK0 hN
  have h' : B * (2 * ms) = B * ((2 * core q qinv - 1) * (mu + md)) := by
    linear_combination h
  exact hB h'

/-- **Theorem A′.** The core read on the charged pair with the electromagnetic shifts stripped,
`M²_{K⁺} = r M²_{π⁺}`, keeps the isospin-breaking term:
`B (2 m_s − (2r − 1)(m_u + m_d) − (m_d − m_u)) = 0`. -/
theorem gmor_n40charged_strange_law (B mu md ms Pp Kp r : R)
    (hPp : Pp = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hN : Kp = r * Pp) :
    B * (2 * ms - (2 * r - 1) * (mu + md) - (md - mu)) = 0 := by
  linear_combination 2 * hN + 2 * r * hPp - 2 * hKp

/-- **Corollary B.** Theorem A's hypotheses together with the retired P7 postulate
`2 m_s = 3 s (m_u + m_d)` force `B (m_u + m_d)(3s − 2r + 1) = 0`. -/
theorem n40_p7_incompatible (B mu md ms P0 Kp K0 r s : R)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * r * P0) (hS : 2 * ms = 3 * s * (mu + md)) :
    B * (mu + md) * (3 * s - 2 * r + 1) = 0 := by
  linear_combination hN + 2 * r * hP - hK0 - hKp - B * hS

/-- Corollary B at `s = [3]_q²`, `r = [3]_q [4]_q`:
`B (m_u + m_d)(3 [3]_q² − 2 [3]_q [4]_q + 1) = 0`. -/
theorem n40_p7_incompatible_q (B mu md ms P0 Kp K0 q qinv : R)
    (hP : P0 = B * (mu + md)) (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms))
    (hN : K0 + Kp = 2 * core q qinv * P0)
    (hS : 2 * ms = 3 * three q qinv ^ 2 * (mu + md)) :
    B * (mu + md) * (3 * three q qinv ^ 2 - 2 * core q qinv + 1) = 0 :=
  n40_p7_incompatible B mu md ms P0 Kp K0 (core q qinv) (three q qinv ^ 2) hP hKp hK0 hN hS

/-- At `q = qinv = 1` the obstruction `3 [3]² − (2 [3][4] − 1)` is `27 − 23 = 4`. -/
theorem obstruction_at_one :
    3 * three (1 : ℤ) 1 ^ 2 - (2 * core (1 : ℤ) 1 - 1) = 4 := by
  norm_num [three, four, core]

/-- Non-vacuity: over `ℤ` at `q = qinv = 1` (core `12`), `B = 1`, `m_u = m_d = 1`, `m_s = 23`,
`M²_{π⁰} = 2`, `M²_{K⁺} = M²_{K⁰} = 24` satisfy every hypothesis of Theorem A. -/
theorem gmor_n40_hypotheses_consistent :
    ((2 : ℤ) = 1 * (1 + 1)) ∧ ((24 : ℤ) = 1 * (1 + 23)) ∧ ((24 : ℤ) = 1 * (1 + 23)) ∧
      ((24 : ℤ) + 24 = 2 * core (1 : ℤ) 1 * 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  norm_num [three, four, core]

/-- **`prop:strange-ratio-from-kaon-pion-core`, all three items.** Under leading-order GMOR
(`hP`, `hPp`, `hKp`, `hK0`, with the electromagnetic shifts removed) and the N40 core
`r = [3]_q [4]_q`:

1. on the isospin-averaged kaon, `K0 + Kp = 2 r P0` gives `B (2 m_s − (2r − 1)(m_u + m_d)) = 0`,
   and, if `B` is a non-zero-divisor, `2 m_s = (2r − 1)(m_u + m_d)`;
2. on the charged pair, `Kp = r Pp` gives `B (2 m_s − (2r − 1)(m_u + m_d) − (m_d − m_u)) = 0`;
3. the hypotheses of item 1 with the retired postulate `2 m_s = 3 [3]_q² (m_u + m_d)` give
   `B (m_u + m_d)(3 [3]_q² − 2r + 1) = 0`, and at `q = qinv = 1` the last factor is `4`. -/
theorem strange_ratio_from_kaon_pion_core (B mu md ms P0 Pp Kp K0 q qinv : R)
    (hP : P0 = B * (mu + md)) (hPp : Pp = B * (mu + md))
    (hKp : Kp = B * (mu + ms)) (hK0 : K0 = B * (md + ms)) :
    ((K0 + Kp = 2 * core q qinv * P0) →
        B * (2 * ms - (2 * core q qinv - 1) * (mu + md)) = 0 ∧
          (IsLeftRegular B → 2 * ms = (2 * core q qinv - 1) * (mu + md))) ∧
      ((Kp = core q qinv * Pp) →
        B * (2 * ms - (2 * core q qinv - 1) * (mu + md) - (md - mu)) = 0) ∧
      ((K0 + Kp = 2 * core q qinv * P0) → 2 * ms = 3 * three q qinv ^ 2 * (mu + md) →
        B * (mu + md) * (3 * three q qinv ^ 2 - 2 * core q qinv + 1) = 0) ∧
      3 * three (1 : ℤ) 1 ^ 2 - 2 * core (1 : ℤ) 1 + 1 = 4 := by
  refine ⟨fun hN => ⟨gmor_n40_strange_law B mu md ms P0 Kp K0 (core q qinv) hP hKp hK0 hN,
      fun hB => gmor_n40_strange_law_of_regular B mu md ms P0 Kp K0 q qinv hB hP hKp hK0 hN⟩,
    fun hN => gmor_n40charged_strange_law B mu md ms Pp Kp (core q qinv) hPp hKp hN,
    fun hN hS => n40_p7_incompatible_q B mu md ms P0 Kp K0 q qinv hP hKp hK0 hN hS, ?_⟩
  linear_combination obstruction_at_one

end QOU.StandardModel.StrangeRatioFromKaonPionCore

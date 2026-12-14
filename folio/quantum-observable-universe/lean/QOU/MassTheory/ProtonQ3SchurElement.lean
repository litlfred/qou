/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import QOU.MassTheory.PoincareCenteringOfQ3
import Mathlib.Algebra.Polynomial.Derivative

set_option autoImplicit false

/-!
# The proton's `/q³`: it is the Schur element of the sign character of `H₃`

Thread "Justify the proton's /q³ normalisation" (2026-11-21). Follows
`QOU.MassTheory.PoincareCentering` (bean `qou-24w9`), which showed that the
factor in

    F_Bor(q) = |tr_M(β_Bor, q)| · [3]_q! / q³

is `P(q⁻¹)`, the Poincaré polynomial of `S₃` at the inverse variable, that the
writhe prefactor is `1` on `β_Bor`, and that `/q³` is the only bar-asymmetric step.

This file asks the coordinator's four questions in turn and answers them with
theorems. No measured value enters any statement; `q` is a variable throughout.
-/

namespace QOU.MassTheory.ProtonQ3Schur

open QOU.MassTheory.PoincareCentering

section Schur

variable {K : Type*} [Field K]

/-- Schur element of the trivial character, `P(q)`. -/
def schurTriv (q : K) : K := poincareS3 q

/-- Schur element of the sign character, `P(q⁻¹)`. -/
def schurSign (q : K) : K := poincareS3 q⁻¹

/-- Schur element of the 2-dimensional reflection character, the balanced `[3]_q`. -/
def schurRefl (q : K) : K := q ^ 2 + 1 + q⁻¹ ^ 2

/-- `τ = a·χ_triv + b·χ_sign + c·χ_refl` satisfies `τ(1) = 1`, `τ(σ₁) = 0` and
`τ(σ₁σ₂) = 0`. Here `a, b, c` are the inverse Schur elements. -/
structure IsSchurInverse (q a b c : K) : Prop where
  at_one : a + b + 2 * c = 1
  at_s : q * a - q⁻¹ * b + (q - q⁻¹) * c = 0
  at_s1s2 : q ^ 2 * a + q⁻¹ ^ 2 * b - c = 0

/-- **Uniqueness of the Schur elements.** Any solution of the three trace
conditions satisfies `a·P(q) = 1`, `b·P(q⁻¹) = 1` and `c·[3]_q = 1`. -/
theorem schur_inverse_unique {q a b c : K} (hq : q ≠ 0)
    (h : IsSchurInverse q a b c) :
    a * schurTriv q = 1 ∧ b * schurSign q = 1 ∧ c * schurRefl q = 1 := by
  have hq' : q * q⁻¹ - 1 = 0 := by rw [mul_inv_cancel₀ hq]; ring
  have E2 : q ^ 2 * a - b + (q ^ 2 - 1) * c = 0 := by
    linear_combination q * h.at_s + (b + c) * hq'
  have E3 : q ^ 4 * a + b - q ^ 2 * c = 0 := by
    linear_combination q ^ 2 * h.at_s1s2 - b * (q * q⁻¹ + 1) * hq'
  have E1 := h.at_one
  have ha : a * (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) = 1 := by
    linear_combination E1 + (q ^ 2 + 2) * E2 + (q ^ 2 + 1) * E3
  have hb : b * (q ^ 6 + 2 * q ^ 4 + 2 * q ^ 2 + 1) = q ^ 6 := by
    linear_combination q ^ 6 * E1 - q ^ 2 * (2 * q ^ 2 + 1) * E2 + (q ^ 2 + 1) * E3
  have hc : c * (q ^ 4 + q ^ 2 + 1) = q ^ 2 := by
    linear_combination q ^ 2 * E1 + (q ^ 2 - 1) * E2 - E3
  refine ⟨?_, ?_, ?_⟩
  · unfold schurTriv poincareS3; linear_combination ha
  · unfold schurSign poincareS3
    have hq6 : q ^ 6 ≠ 0 := pow_ne_zero 6 hq
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-(q*q⁻¹ + 1)*(q^4*b*q⁻¹^4 - q^4*q⁻¹^4 + 2*q^2*b*q⁻¹^4
        + q^2*b*q⁻¹^2 - q^2*q⁻¹^2 + 2*b*q⁻¹^4 + 2*b*q⁻¹^2 + b - 1)) * hq' + (q⁻¹^6) * hb
  · unfold schurRefl
    have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-(q*q⁻¹ + 1)*(q^2*c + c - 1)) * hq' + (q⁻¹^2) * hc

/-- **The factor in `F_Bor` is the sign Schur element.** -/
theorem fBor_normaliser_eq_schurSign (q : K) (hq : q ≠ 0) :
    qFactThreeBalanced q / q ^ 3 = schurSign q :=
  code_form_eq_poincare_bar q hq

/-- The trivial Schur element is `q³·[3]_q!`. -/
theorem schurTriv_eq (q : K) (hq : q ≠ 0) :
    schurTriv q = q ^ 3 * qFactThreeBalanced q := by
  rw [balanced_is_already_centered q hq]
  unfold schurTriv
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-(poincareS3 q)*(q^2*q⁻¹^2 + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

/-- The balanced `[3]_q!` is the geometric mean of the two linear Schur elements. -/
theorem schurTriv_mul_schurSign (q : K) (hq : q ≠ 0) :
    schurTriv q * schurSign q = qFactThreeBalanced q ^ 2 := by
  rw [schurTriv_eq q hq, ← fBor_normaliser_eq_schurSign q hq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((qFactThreeBalanced q)^2*(q^2*q⁻¹^2 + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

/-- **The mirror ratio is the generic degree of the sign character:**
`c_triv / c_sign = q⁶`. -/
theorem schurTriv_div_schurSign (q : K) (hq : q ≠ 0)
    (hs : schurSign q ≠ 0) :
    schurTriv q / schurSign q = q ^ 6 := by
  rw [div_eq_iff hs, schurTriv_eq q hq, ← fBor_normaliser_eq_schurSign q hq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^3*(qFactThreeBalanced q)*(q^2*q⁻¹^2 + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

/-- Classical limits: the linear Schur elements and `[3]_q!` all equal `6 = |S₃|`
at `q = 1`; the reflection one equals `3`. -/
theorem classical_limits :
    schurTriv (1 : K) = 6 ∧ schurSign (1 : K) = 6 ∧
      qFactThreeBalanced (1 : K) = 6 ∧ schurRefl (1 : K) = 3 := by
  unfold schurTriv schurSign qFactThreeBalanced schurRefl poincareS3
  norm_num

end Schur

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem qFact_pos {q : K} (hq : 0 < q) : 0 < qFactThreeBalanced q := by
  unfold qFactThreeBalanced; positivity

/-- **Existence:** the three named Schur elements do solve the trace conditions. -/
theorem isSchurInverse_schur {q : K} (hq : 0 < q) :
    IsSchurInverse q (schurTriv q)⁻¹ (schurSign q)⁻¹ (schurRefl q)⁻¹ := by
  have h0 : q ≠ 0 := hq.ne'
  have hT : (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6 : K) ≠ 0 := by positivity
  have hS : (1 + 2 * q⁻¹ ^ 2 + 2 * q⁻¹ ^ 4 + q⁻¹ ^ 6 : K) ≠ 0 := by positivity
  have hR : (q ^ 2 + 1 + q⁻¹ ^ 2 : K) ≠ 0 := by positivity
  refine ⟨?_, ?_, ?_⟩ <;>
  · unfold schurTriv schurSign schurRefl poincareS3
    field_simp
    ring

/-- For `q > 1`: `c_sign < [3]_q!`. -/
theorem schurSign_lt_balanced {q : K} (hq : 1 < q) :
    schurSign q < qFactThreeBalanced q := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  rw [← fBor_normaliser_eq_schurSign q h0.ne']
  have hf := qFact_pos h0
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

/-- For `q > 1`: `[3]_q! < c_triv`. -/
theorem balanced_lt_schurTriv {q : K} (hq : 1 < q) :
    qFactThreeBalanced q < schurTriv q := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  rw [schurTriv_eq q h0.ne']
  have hf := qFact_pos h0
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  nlinarith

/-- **Admissibility, Schur reading (sign).** For `q > 1`,
`q^k · [3]_q! = c_sign` iff `k = −3`. -/
theorem qpow_fact_eq_schurSign_iff {q : K} (hq : 1 < q) (k : ℤ) :
    q ^ k * qFactThreeBalanced q = schurSign q ↔ k = -3 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0).ne'
  rw [← fBor_normaliser_eq_schurSign q h0.ne', div_eq_mul_inv, mul_comm _ (q ^ 3)⁻¹,
    mul_left_inj' hf, ← zpow_natCast, ← zpow_neg]
  exact (zpow_right_injective₀ h0 hq.ne').eq_iff

/-- **Admissibility, Schur reading (trivial).** For `q > 1`,
`q^k · [3]_q! = c_triv` iff `k = 3`. -/
theorem qpow_fact_eq_schurTriv_iff {q : K} (hq : 1 < q) (k : ℤ) :
    q ^ k * qFactThreeBalanced q = schurTriv q ↔ k = 3 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0).ne'
  rw [schurTriv_eq q h0.ne', mul_left_inj' hf, ← zpow_natCast]
  exact (zpow_right_injective₀ h0 hq.ne').eq_iff

/-- **Admissibility, bar reading.** For `q > 1`, `q^k · [3]_q!` is invariant
under `q ↦ q⁻¹` iff `k = 0`. -/
theorem qpow_fact_bar_symmetric_iff {q : K} (hq : 1 < q) (k : ℤ) :
    q⁻¹ ^ k * qFactThreeBalanced q⁻¹ = q ^ k * qFactThreeBalanced q ↔ k = 0 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0).ne'
  rw [← balanced_is_bar_symmetric q h0.ne', mul_left_inj' hf, inv_zpow',
    (zpow_right_injective₀ h0 hq.ne').eq_iff]
  omega

/-- `c_sign` and the reflection Schur element `[3]_q` coincide only at
`q⁴ = q² + 1` (that is, `q² = φ`). -/
theorem schurSign_eq_schurRefl_iff {q : K} (hq : 0 < q) :
    schurSign q = schurRefl q ↔ q ^ 4 = q ^ 2 + 1 := by
  have h0 : q ≠ 0 := hq.ne'
  have hR : (q ^ 4 + q ^ 2 + 1 : K) ≠ 0 := by positivity
  unfold schurSign schurRefl poincareS3
  constructor
  · intro h
    have key : (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 - 1) = 0 := by
      linear_combination -q ^ 6 * h + (q^5*q⁻¹^5 + 2*q^5*q⁻¹^3 + q^5*q⁻¹ + q^4*q⁻¹^4 + 2*q^4*q⁻¹^2 + q^4 + q^3*q⁻¹^3 +
        2*q^3*q⁻¹ + q^2*q⁻¹^2 + 2*q^2 + q*q⁻¹ + 1) * mul_inv_cancel₀ h0
    rcases mul_eq_zero.mp key with h1 | h1
    · exact absurd h1 hR
    · linear_combination h1
  · intro h
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((q*q⁻¹ + 1)*(q^6*q⁻¹^4 + q^4*q⁻¹^2 - q^2*q⁻¹^4
        + q^2 - 2*q⁻¹^4 - q⁻¹^2)) * (mul_inv_cancel₀ h0) + (-q⁻¹^6*(q^2 - q + 1)*(q^2 + q + 1)) * h

end Ordered

/-! ### Convention-D Markov normalisation and the ribbon twist -/

section Markov

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Convention-D Markov parameter `z_D = q³/(q² + 1) = tr(σ)`. -/
def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- `w_D = tr(σ⁻¹) = z_D − (q − q⁻¹)`, from `σ⁻¹ = σ − (q − q⁻¹)`. -/
def wD (q : K) : K := zD q - (q - q⁻¹)

theorem wD_eq {q : K} (hq : 0 < q) : wD q = 1 / (q ^ 3 + q) := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q ^ 3 + q ≠ 0 := by positivity
  unfold wD zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^5*q⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 3 + q)⁻¹ + 2*q^3*q⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 3
      + q)⁻¹ - q^3*(q ^ 2 + 1)⁻¹ + q*q⁻¹*(q ^ 2 + 1)⁻¹*(q ^ 3 + q)⁻¹ + q - q⁻¹ + (q ^ 3
      + q)⁻¹) * (mul_inv_cancel₀ h0) + (q*q⁻¹*(q^6*(q ^ 2 + 1)⁻¹*(q ^ 3 + q)⁻¹ + q^4*(q ^ 2
      + 1)⁻¹*(q ^ 3 + q)⁻¹ - q^3*(q ^ 2 + 1)⁻¹ + q - q⁻¹ + (q ^ 3 + q)⁻¹)) * (mul_inv_cancel₀ h1)
      + (-q*q⁻¹*(q ^ 2 + 1)⁻¹*(q^2 + 1)*(q^3*(q ^ 2 + 1)⁻¹ - q + q⁻¹)) * (mul_inv_cancel₀ h2)

/-- `z_D · w_D = [2]_q⁻²`: the loop value of the Markov normalisation is the
quantum dimension `[2]_q = q + q⁻¹`. -/
theorem zD_mul_wD {q : K} (hq : 0 < q) : zD q * wD q = ((q + q⁻¹) ^ 2)⁻¹ := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  have h3 : q ^ 3 + q ≠ 0 := by positivity
  rw [wD_eq hq]
  unfold zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹*(2*q^2 + q*q⁻¹
      + 1)) * (mul_inv_cancel₀ h0) + (q^5*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹
      + 2*q^4*q⁻¹*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹ + q^3*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q
      + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹ - q^3*(q ^ 2 + 1)⁻¹*(q ^ 3 + q)⁻¹ + (q
      + q⁻¹)⁻¹^2) * (mul_inv_cancel₀ h1) + (-(q ^ 2 + 1)⁻¹*(q^2 + 1)*(q*(q + q⁻¹)⁻¹ + q⁻¹*(q
      + q⁻¹)⁻¹ + 1)*(q^3*(q ^ 2 + 1)⁻¹*(q ^ 3 + q)⁻¹ + q^3*(q + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹ + q*(q
      + q⁻¹)⁻¹^2*(q ^ 3 + q)⁻¹ - (q + q⁻¹)⁻¹^2)) * (mul_inv_cancel₀ h2) + ((q ^ 2 + 1)⁻¹*(q
      + q⁻¹)⁻¹^4*(q + q⁻¹)^2*(q^2 + 1)) * (mul_inv_cancel₀ h3)

/-- `z_D / w_D = q⁴`: the per-crossing writhe factor is `λ = q⁻²`. -/
theorem zD_div_wD {q : K} (hq : 0 < q) : zD q / wD q = q ^ 4 := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q ^ 3 + q ≠ 0 := by positivity
  rw [wD_eq hq]
  unfold zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^4) * (mul_inv_cancel₀ h1)

/-- **The Markov route gives `[2]_q²`, not `q⁻³`.** For a writhe-0 closure of a
3-strand braid the normaliser is `(z_D w_D)⁻¹ = [2]_q²`, which exceeds `1`
while `q⁻³ < 1` for `q > 1`. -/
theorem markov_normaliser_ne_inv_cube {q : K} (hq : 1 < q) :
    (zD q * wD q)⁻¹ ≠ (q ^ 3)⁻¹ := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  rw [zD_mul_wD h0, inv_inv]
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  have hl : (q ^ 3)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h3
  have hr : 1 < (q + q⁻¹) ^ 2 := by
    have : 1 < q + q⁻¹ := by have := inv_pos.mpr h0; linarith
    nlinarith
  intro h
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The Markov normaliser `[2]_q²` is bar-symmetric. -/
theorem markov_normaliser_bar (q : K) :
    (q⁻¹ + q⁻¹⁻¹) ^ 2 = (q + q⁻¹) ^ 2 := by
  rw [inv_inv, add_comm]

/-- **Ribbon twist.** Reading `z_D = q^{1/2}·θ / [2]_q` (the partial quantum
trace of the Reshetikhin–Turaev braiding `q^{−1/2}σ` is `θ`), the twist of the
convention-D fundamental satisfies `θ² = (z_D [2]_q)² / q = q³`. So
`q⁻³ = θ⁻²`. -/
theorem twist_sq_eq_q_cube {q : K} (hq : 0 < q) :
    (zD q * (q + q⁻¹)) ^ 2 / q = q ^ 3 := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  unfold zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^3*(q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2
      + 2*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^2 - q*q⁻¹ - 1)) * (mul_inv_cancel₀ h0)
      + (q^6*q⁻¹^3*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ h1)

/-- **No symmetric framing gives `θ^{±2}`.** Equal integer framings `f` on the
three components of a `ℤ/3`-symmetric link total `3f`, never `±2`. -/
theorem no_symmetric_framing_total_two (f : ℤ) : 3 * f ≠ 2 ∧ 3 * f ≠ -2 := by
  constructor <;> omega

end Markov

/-! ### The ruled Borromean word: writhe, purity, length -/

section Word

/-- A braid letter: generator index (0-based) and sign (`true` = positive). -/
abbrev Letter := ℕ × Bool

/-- The ruled word `V³ = (σ₀σ₁⁻¹)³` (photon ruling 2026-11-20; `AGENTS.md`). -/
def v3 : List Letter := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

def writheOf (w : List Letter) : ℤ :=
  (w.map (fun g => if g.2 then (1 : ℤ) else -1)).sum

/-- Swap the entries at positions `i` and `i+1`. -/
def swapAt (l : List ℕ) (i : ℕ) : List ℕ :=
  (l.set i (l.getD (i + 1) 0)).set (i + 1) (l.getD i 0)

/-- The strand permutation of a 3-strand word, as the final order of labels. -/
def braidPerm (w : List Letter) : List ℕ :=
  w.foldl (fun l g => swapAt l g.1) [0, 1, 2]

theorem v3_writhe_zero : writheOf v3 = 0 := by decide

/-- **`V³` is a pure braid**: its closure has three components, one strand each,
so no component crosses itself and every blackboard framing is 0. -/
theorem v3_pure : braidPerm v3 = [0, 1, 2] := by decide

theorem v3_length : v3.length = 6 := rfl

/-- **Word length is not a braid invariant.** `σ₀σ₀⁻¹` is the identity braid,
yet has length 2 against 0 for the empty word, while both have writhe 0. So
`q^{−ℓ/2}` is not a function on braids, and the `q⁻³ = q^{−ℓ(V³)/2}` reading
does not define a normalisation. -/
theorem length_not_invariant :
    ([(0, true), (0, false)] : List Letter).length ≠ ([] : List Letter).length ∧
      writheOf [(0, true), (0, false)] = writheOf [] := by
  decide

end Word

/-! ### The tension: convention D kills the block whose Schur element is used -/

section Tension

variable {K : Type*} [Field K]

/-- `tr_z(x₋)` from the six basis traces. -/
def trXMinus (q z : K) : K :=
  1 + 2 * (-q)⁻¹ * z + 2 * ((-q)⁻¹) ^ 2 * z ^ 2 + ((-q)⁻¹) ^ 3 * (z * (1 + (q - q⁻¹) * z))

/-- `tr_z(x₊)` from the six basis traces. -/
def trXPlus (q z : K) : K :=
  1 + 2 * q * z + 2 * q ^ 2 * z ^ 2 + q ^ 3 * (z * (1 + (q - q⁻¹) * z))

theorem trXMinus_factor (q z : K) (hq : q ≠ 0) :
    trXMinus q z = (z - q) * (z * (q ^ 2 + 1) - q ^ 3) / q ^ 4 := by
  unfold trXMinus
  rw [inv_neg]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^3*q⁻¹^3 + 2*q^2*z*q⁻¹^3 - q^2*q⁻¹^2 - q*z^2*q⁻¹^3
      + 2*q*z*q⁻¹^2 - q*q⁻¹ - 2*z^2*q⁻¹^2 + z*q⁻¹^3 + 2*z*q⁻¹ - 1) * (mul_inv_cancel₀ hq)

theorem trXPlus_factor (q z : K) (hq : q ≠ 0) :
    trXPlus q z = (q * z + 1) * (q ^ 3 * z + q * z + 1) := by
  unfold trXPlus
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^2*z^2) * (mul_inv_cancel₀ hq)

end Tension

section TensionOrdered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Convention D kills the sign block**: `tr_{z_D}(x₋) = 0`. -/
theorem trXMinus_zD {q : K} (hq : 0 < q) : trXMinus q (zD q) = 0 := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  rw [trXMinus_factor q _ hq.ne']
  unfold zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^4*q⁻¹^4*(q^2*(q ^ 2 + 1)⁻¹ - 1)) * (mul_inv_cancel₀ h1)

/-- **The relabelled convention D kills the trivial block**:
`tr_{z'}(x₊) = 0` at `z' = z_D(−q⁻¹) = −1/(q³ + q)`. -/
theorem trXPlus_zD_relabel {q : K} (hq : 0 < q) :
    trXPlus q (-1 / (q ^ 3 + q)) = 0 := by
  have h1 : q ^ 3 + q ≠ 0 := by positivity
  rw [trXPlus_factor q _ hq.ne']
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q*(q ^ 3 + q)⁻¹ - 1) * (mul_inv_cancel₀ h1)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The relabelling `q ↦ −q⁻¹` swaps the two linear Schur elements. -/
theorem schurSign_relabel (q : K) :
    schurSign (-q⁻¹) = schurTriv q := by
  unfold schurSign schurTriv poincareS3
  rw [inv_neg, inv_inv]
  ring

/-- `z_D` relabels to `−1/(q³ + q)`. -/
theorem zD_relabel {q : K} (hq : 0 < q) : zD (-q⁻¹) = -1 / (q ^ 3 + q) := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q ^ 3 + q ≠ 0 := by positivity
  have h3 : (-q⁻¹) ^ 2 + 1 ≠ 0 := by positivity
  unfold zD
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^5*q⁻¹^5*(q ^ 3 + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ - q^4*q⁻¹^4*(q ^ 3
      + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ - q^3*q⁻¹^5*(q ^ 3 + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ - q^3*q⁻¹^3*(q ^ 3
      + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ + q^2*q⁻¹^5*((-q⁻¹) ^ 2 + 1)⁻¹ - q^2*q⁻¹^2*(q ^ 3 + q)⁻¹
      + q*q⁻¹^4*((-q⁻¹) ^ 2 + 1)⁻¹ - q*q⁻¹*(q ^ 3 + q)⁻¹ + q⁻¹^3*((-q⁻¹) ^ 2 + 1)⁻¹ - (q ^ 3
      + q)⁻¹) * (mul_inv_cancel₀ h0) + (q^3*q⁻¹^3*(q⁻¹^3*((-q⁻¹) ^ 2 + 1)⁻¹ + q⁻¹^2*(q ^ 3
      + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ + (q ^ 3 + q)⁻¹*((-q⁻¹) ^ 2 + 1)⁻¹ - (q ^ 3
      + q)⁻¹)) * (mul_inv_cancel₀ h2) + (-q^4*q⁻¹^3*(q ^ 3 + q)⁻¹^2*(q^2
      + 1)) * (mul_inv_cancel₀ h3)

end TensionOrdered

section Derivative

/-! The formal polynomial derivative statements hold over **every** field `K` (`[Field K]`,
`qou-dk7p`: zero normed-field or analytic calculus hypotheses; exact `Polynomial.derivative`
evaluation in `K[X]`). The convention-D point is written out as `q³/(q² + 1)`. -/

variable {K : Type*} [Field K]

/-- Polynomial in `z` representing `tr_z(x₋) = (z - q)(z(q² + 1) - q³) / q⁴` over any field `K`. -/
noncomputable def trXMinusPoly (q : K) : Polynomial K :=
  Polynomial.C ((q ^ 4)⁻¹) *
    ((Polynomial.X - Polynomial.C q) *
      (Polynomial.X * Polynomial.C (q ^ 2 + 1) - Polynomial.C (q ^ 3)))

/-- `trXMinusPoly q` evaluates identically to `trXMinus q z` for `q ≠ 0`. -/
theorem trXMinusPoly_eval {q : K} (h0 : q ≠ 0) (z : K) :
    (trXMinusPoly q).eval z = trXMinus q z := by
  rw [trXMinus_factor q z h0]
  unfold trXMinusPoly
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- **`∂_z tr_z(x₋)` at `z_D` is `−q⁻³` (algebraic `Polynomial.derivative` over any `[Field K]`).**
Only the formal polynomial derivative is proved here. Reading `−∂_z tr_z(x₋)|_{z_D}` as a
modified (Geer–Patureau-Mirand) dimension of the killed block is an interpretation, not a theorem,
and the value depends on using `z` as the coordinate (`trXMinus_idempotent_coord_slope`). -/
theorem trXMinus_slope_zD {q : K} (h0 : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (Polynomial.derivative (trXMinusPoly q)).eval (q ^ 3 / (q ^ 2 + 1)) = -(q ^ 3)⁻¹ := by
  unfold trXMinusPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, one_mul]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q⁻¹^3*(2*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹ + 2*q^7*q⁻¹^3*(q ^ 2 + 1)⁻¹
      + 3*q^6*q⁻¹^4*(q ^ 2 + 1)⁻¹ - 2*q^6*q⁻¹^4 + 2*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹ + 2*q^5*q⁻¹^3*(q ^ 2
      + 1)⁻¹ - 2*q^5*q⁻¹^3 + 2*q^5*q⁻¹*(q ^ 2 + 1)⁻¹ + q^4*q⁻¹^4*(q ^ 2 + 1)⁻¹ - q^4*q⁻¹^4
      + 2*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹ - 2*q^4*q⁻¹^2 + 2*q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - 2*q^3*q⁻¹
      + 1)) * (mul_inv_cancel₀ h0) + (q^4*q⁻¹^7*(2*q^3*q⁻¹ + q*q⁻¹ - 1)) * (mul_inv_cancel₀ h1)

/-- The same function as the named trace, via `trXMinus_factor`. -/
theorem trXMinus_eq_fun {q : K} (h0 : q ≠ 0) :
    (fun z => trXMinus q z) = (fun z => (z - q) * (z * (q ^ 2 + 1) - q ^ 3) / q ^ 4) := by
  funext z
  exact trXMinus_factor q z h0

/-- Polynomial in the idempotent coordinate `t = (q - z) / [2]_q` representing
`tr_{q - (q + q⁻¹) t}(x₋)` over any field `K`. -/
noncomputable def trXMinusIdempPoly (q : K) : Polynomial K :=
  Polynomial.C ((q ^ 4)⁻¹) *
    ((Polynomial.C q - Polynomial.C (q + q⁻¹) * Polynomial.X - Polynomial.C q) *
      ((Polynomial.C q - Polynomial.C (q + q⁻¹) * Polynomial.X) * Polynomial.C (q ^ 2 + 1) -
        Polynomial.C (q ^ 3)))

theorem trXMinusIdempPoly_eval {q : K} (h0 : q ≠ 0) (t : K) :
    (trXMinusIdempPoly q).eval t = trXMinus q (q - (q + q⁻¹) * t) := by
  rw [trXMinus_factor q _ h0]
  unfold trXMinusIdempPoly
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- **The coordinate is not forced.** In the idempotent coordinate `t = τ(P₋) = (q − z)/[2]_q`,
the formal polynomial derivative at the convention-D point is `(q + q⁻¹) · q⁻³` over any `[Field K]`,
so `−∂_t tr(x₋) = −[2]_q q⁻³`, not `q⁻³`. -/
theorem trXMinus_idempotent_coord_slope {q : K} (h0 : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (Polynomial.derivative (trXMinusIdempPoly q)).eval
      ((q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹)) = (q + q⁻¹) * (q ^ 3)⁻¹ := by
  have h2q : q + q⁻¹ ≠ 0 := by
    intro h
    apply h1
    have hmul : q * (q + q⁻¹) = 0 := by rw [h, mul_zero]
    have hexp : q * (q + q⁻¹) = q ^ 2 + 1 := by linear_combination mul_inv_cancel₀ h0
    rwa [← hexp]
  unfold trXMinusIdempPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, mul_one]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q⁻¹^3*(q + q⁻¹)*(2*q^11*q⁻¹^6*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹
      + 2*q^10*q⁻¹^7*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ + 2*q^10*q⁻¹^5*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹
      + 5*q^9*q⁻¹^6*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^9*q⁻¹^6*(q + q⁻¹)⁻¹ + 2*q^9*q⁻¹^4*(q ^ 2
      + 1)⁻¹*(q + q⁻¹)⁻¹ + 3*q^8*q⁻¹^7*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^8*q⁻¹^7*(q + q⁻¹)⁻¹
      + 4*q^8*q⁻¹^5*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^8*q⁻¹^5*(q + q⁻¹)⁻¹ + 2*q^8*q⁻¹^3*(q ^ 2
      + 1)⁻¹*(q + q⁻¹)⁻¹ + 3*q^7*q⁻¹^6*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 4*q^7*q⁻¹^6*(q + q⁻¹)⁻¹
      + 4*q^7*q⁻¹^4*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^7*q⁻¹^4*(q + q⁻¹)⁻¹ + 2*q^7*q⁻¹^2*(q ^ 2
      + 1)⁻¹*(q + q⁻¹)⁻¹ + q^6*q⁻¹^7*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^6*q⁻¹^7*(q + q⁻¹)⁻¹
      + q^6*q⁻¹^6 + 2*q^6*q⁻¹^5*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 4*q^6*q⁻¹^5*(q + q⁻¹)⁻¹
      + 4*q^6*q⁻¹^3*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^6*q⁻¹^3*(q + q⁻¹)⁻¹ + 2*q^6*q⁻¹*(q ^ 2
      + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^5*q⁻¹^6*(q + q⁻¹)⁻¹ + 2*q^5*q⁻¹^5 + 2*q^5*q⁻¹^4*(q ^ 2 + 1)⁻¹*(q
      + q⁻¹)⁻¹ - 4*q^5*q⁻¹^4*(q + q⁻¹)⁻¹ + 4*q^5*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^5*q⁻¹^2*(q
      + q⁻¹)⁻¹ - 2*q^4*q⁻¹^5*(q + q⁻¹)⁻¹ + 2*q^4*q⁻¹^4 + 2*q^4*q⁻¹^3*(q ^ 2 + 1)⁻¹*(q
      + q⁻¹)⁻¹ - 4*q^4*q⁻¹^3*(q + q⁻¹)⁻¹ + 2*q^4*q⁻¹*(q ^ 2 + 1)⁻¹*(q + q⁻¹)⁻¹ - 2*q^4*q⁻¹*(q
      + q⁻¹)⁻¹ - 2*q^3*q⁻¹^4*(q + q⁻¹)⁻¹ + 2*q^3*q⁻¹^3 + 2*q^3*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q
      + q⁻¹)⁻¹ - 4*q^3*q⁻¹^2*(q + q⁻¹)⁻¹ - 2*q^2*q⁻¹^3*(q + q⁻¹)⁻¹ + 2*q^2*q⁻¹^2 - 2*q^2*q⁻¹*(q
      + q⁻¹)⁻¹ - 2*q*q⁻¹^2*(q + q⁻¹)⁻¹ + 2*q*q⁻¹ + 1)) * (mul_inv_cancel₀ h0) + (-q^6*q⁻¹^9*(q
      + q⁻¹)*(2*q^4*q⁻¹*(q + q⁻¹)⁻¹ + 2*q^3*q⁻¹^2*(q + q⁻¹)⁻¹ + 2*q^2*q⁻¹*(q + q⁻¹)⁻¹
      + 2*q*q⁻¹^2*(q + q⁻¹)⁻¹ - q*q⁻¹ - 1)) * (mul_inv_cancel₀ h1) + (q^6*q⁻¹^9*(q ^ 2 + 1)⁻¹*(q
      + q⁻¹)*(q^2 + 1)*(q*q⁻¹ + 1)) * (mul_inv_cancel₀ h2q)

/-- Polynomial in `z` representing `tr_z(x₊) = (q z + 1)(q³ z + q z + 1)` over any field `K`. -/
noncomputable def trXPlusPoly (q : K) : Polynomial K :=
  (Polynomial.C q * Polynomial.X + 1) *
    (Polynomial.C (q ^ 3) * Polynomial.X + Polynomial.C q * Polynomial.X + 1)

theorem trXPlusPoly_eval {q : K} (h0 : q ≠ 0) (z : K) :
    (trXPlusPoly q).eval z = trXPlus q z := by
  rw [trXPlus_factor q z h0]
  unfold trXPlusPoly
  simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_one]

/-- **The trivial block, by the same rule.** `tr_z(x₊)` vanishes at `z₊ = −1/(q³ + q)`
(`trXPlus_zD_relabel`), and its formal polynomial derivative there is `q³` over any `[Field K]`. -/
theorem trXPlus_slope_zero {q : K} (h0 : q ≠ 0) (h1 : q ^ 3 + q ≠ 0) :
    (Polynomial.derivative (trXPlusPoly q)).eval (-1 / (q ^ 3 + q)) = q ^ 3 := by
  have h2 : q ^ 2 + 1 ≠ 0 := by
    have e : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [e] at h1
    exact right_ne_zero_of_mul h1
  unfold trXPlusPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_add, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.derivative_one, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_one,
    zero_mul, zero_add, add_zero, mul_one]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-2*q) * (mul_inv_cancel₀ h1)

/-- The same function as the named trace, via `trXPlus_factor`. -/
theorem trXPlus_eq_fun {q : K} (h0 : q ≠ 0) :
    (fun z => trXPlus q z) = (fun z => (q * z + 1) * (q ^ 3 * z + q * z + 1)) := by
  funext z
  exact trXPlus_factor q z h0

/-- **Both linear Schur elements from one rule.** With `d₊ = q³` the slope of `tr_z(x₊)` at its
zero and `d₋ = −q⁻³` that of `tr_z(x₋)` at `z_D` (`trXPlus_slope_zero`, `trXMinus_slope_zD`):
`d₊·[3]_q! = c_triv` and `−d₋·[3]_q! = c_sign`. -/
theorem linear_blocks_derivative_rule {q : K} (h0 : q ≠ 0) :
    q ^ 3 * qFactThreeBalanced q = schurTriv q ∧
      -(-(q ^ 3)⁻¹) * qFactThreeBalanced q = schurSign q := by
  refine ⟨(schurTriv_eq q h0).symm, ?_⟩
  rw [neg_neg, ← fBor_normaliser_eq_schurSign q h0, div_eq_inv_mul]

end Derivative

/-! ### A canonical-coordinate criterion: integral and bar-invariant

A coordinate on the family of Markov traces that is itself a trace,
`c = tr(b)` with `b = u·σ + v ∈ H₂`, is affine in `z`: `c = u z + v`, so
`−∂_c tr(x₋) = −u⁻¹ ∂_z tr(x₋) = u⁻¹ q⁻³` at `z_D`. Wenzl's `a` is not of this
form, and the idempotent `τ(P₋)` has `u = −[2]_q⁻¹`, which is not in the integral
form `ℤ[q, q⁻¹]`.

Ask that `b` generate `H₂` over `ℤ[q, q⁻¹]` together with `1` (so `u` is a unit,
`u = ε q^m`, `ε = ±1`; proved, not assumed:
`LaurentUnits.int_isUnit_iff`, for any integral domain via
`isUnit_iff_eq_C_mul_T`, and the bar-invariant case at ring level is
`int_bar_invariant_unit`) and that `b` be bar-invariant (the
Kazhdan–Lusztig condition; `bar σ = σ⁻¹ = σ − (q − q⁻¹)`, `bar q = q⁻¹`). The
`σ`-coefficient of `bar b` is `bar u = ε q^{−m}`, so bar-invariance forces
`q^{−m} = q^m`, hence `m = 0` (`kl_unit_exponent_zero`), and then
`|u⁻¹ q⁻³| = q⁻³` (`kl_coordinate_derivative`). Both
`C'_s = σ + q⁻¹` and `C_s = σ − q` qualify. So **under "integral and
bar-invariant", the coordinate is forced up to sign and the derivative is
`±q⁻³`.** The criterion itself is a choice, stated. -/

section KLCoordinate

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Bar-invariance of `ε q^m σ + v` forces `m = 0` (for `q > 1`). -/
theorem kl_unit_exponent_zero {q : K} (hq : 1 < q) (ε : K) (hε : ε ≠ 0) (m : ℤ)
    (hbar : ε * q ^ (-m) = ε * q ^ m) : m = 0 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have h := mul_left_cancel₀ hε hbar
  have := (zpow_right_injective₀ h0 hq.ne').eq_iff.mp h
  omega

/-- With `u = ε = ±1` the coordinate derivative is `ε·q⁻³`, so its absolute
value is `q⁻³`. -/
theorem kl_coordinate_derivative {q : K} (hq : 0 < q) (ε : K) (hε : ε = 1 ∨ ε = -1) :
    |ε⁻¹ * (q ^ 3)⁻¹| = (q ^ 3)⁻¹ := by
  have : 0 < (q ^ 3)⁻¹ := by positivity
  rcases hε with h | h <;> subst h <;> simp [abs_of_pos this]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Both Kazhdan–Lusztig elements `C'_s = σ + q⁻¹` and `C_s = σ − q` are
bar-invariant: with `bar σ = σ − (q − q⁻¹)` and `bar q = q⁻¹`, the constant terms
match. -/
theorem kl_elements_bar_invariant (q : K) :
    (-(q - q⁻¹) + q⁻¹⁻¹ = q⁻¹) ∧ (-(q - q⁻¹) - q⁻¹ = -q) := by
  refine ⟨?_, ?_⟩
  · rw [inv_inv]; ring
  · ring

end KLCoordinate

end QOU.MassTheory.ProtonQ3Schur

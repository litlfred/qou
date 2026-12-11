/-
  Discrete two-scale Gronwall lemmas and the contracted-step estimate for the 5₂ inner sum.
  Pure order/norm algebra, no archimedean function: relocated from
  `Transcendental/MassTheory/FiveTwoInnerGronwall` and `FiveTwoInnerMirror`
  (strangler paydown, litlfred/qou#12311). Names and namespace are unchanged.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination

namespace QOU.Knot.FiveTwoHorn

/-- One step of the two-scale discrete Gronwall bound. -/
theorem gronwall_step {r r' d d' b l : ℝ} (hl : 0 < l) (hr : 0 ≤ r) (hd' : 0 ≤ d')
    (_hb : 0 ≤ b)
    (hd : d ≤ d' + l ^ 2 * r + b) (hr' : r' ≤ r + d) :
    r' + d / l ≤ (1 + l) ^ 2 * (r + d' / l) + (1 + 1 / l) * b := by
  have hl' : 0 < 1 / l := by positivity
  have key : r' + d / l ≤ r + (1 + 1 / l) * d := by
    have : d / l = (1 / l) * d := by ring
    nlinarith
  have hdd : (1 + 1 / l) * d ≤ (1 + 1 / l) * (d' + l ^ 2 * r + b) :=
    mul_le_mul_of_nonneg_left hd (by positivity)
  have hle : l * (1 / l) = 1 := mul_one_div_cancel hl.ne'
  have e1 : (1 + 1 / l) * (l ^ 2 * r) = (l ^ 2 + l) * r := by
    linear_combination (l * r) * hle
  have e2 : (1 + l) ^ 2 * (d' / l) = (1 / l + 2 + l) * d' := by
    rw [div_eq_mul_one_div d' l]
    linear_combination ((2 + l) * d') * hle
  nlinarith [mul_nonneg hl.le hr, mul_nonneg hl.le hd', mul_nonneg (by norm_num : (0:ℝ) ≤ 1) hd']

/-- **Discrete Gronwall for a neutral second-order recurrence.** If
`‖R(k+2) − R(k+1)‖ ≤ ‖R(k+1) − R k‖ + l²‖R(k+1)‖ + B` for all `k < n`, then
`‖R(n+1)‖ ≤ (1+l)^{2n} (‖R 1‖ + ‖R 1 − R 0‖/l + n(1 + 1/l)B)`. -/
theorem gronwall_neutral {R : ℕ → ℂ} {l B : ℝ} (hl : 0 < l) (hB : 0 ≤ B) (n : ℕ)
    (h : ∀ k < n, ‖R (k + 2) - R (k + 1)‖ ≤ ‖R (k + 1) - R k‖ + l ^ 2 * ‖R (k + 1)‖ + B) :
    ‖R (n + 1)‖ + ‖R (n + 1) - R n‖ / l
      ≤ (1 + l) ^ (2 * n) * (‖R 1‖ + ‖R 1 - R 0‖ / l + n * (1 + 1 / l) * B) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih := ih (fun k hk => h k (by omega))
    have hstep := gronwall_step (r := ‖R (n + 1)‖) (r' := ‖R (n + 2)‖)
      (d := ‖R (n + 2) - R (n + 1)‖) (d' := ‖R (n + 1) - R n‖) (b := B) hl (norm_nonneg _)
      (norm_nonneg _) hB (h n (by omega))
      (by have := norm_add_le (R (n + 1)) (R (n + 2) - R (n + 1)); simpa using this)
    have hpow : (1 : ℝ) ≤ (1 + l) ^ (2 * n) := one_le_pow₀ (by linarith)
    have hq : 0 ≤ (1 + l) ^ 2 := by positivity
    calc ‖R (n + 1 + 1)‖ + ‖R (n + 1 + 1) - R (n + 1)‖ / l
        ≤ (1 + l) ^ 2 * (‖R (n + 1)‖ + ‖R (n + 1) - R n‖ / l) + (1 + 1 / l) * B := hstep
      _ ≤ (1 + l) ^ 2 * ((1 + l) ^ (2 * n) * (‖R 1‖ + ‖R 1 - R 0‖ / l + n * (1 + 1 / l) * B))
            + (1 + 1 / l) * B := by gcongr
      _ ≤ (1 + l) ^ (2 * (n + 1)) * (‖R 1‖ + ‖R 1 - R 0‖ / l + ((n + 1 : ℕ) : ℝ) * (1 + 1 / l) * B) := by
          rw [show 2 * (n + 1) = 2 + 2 * n by ring, pow_add]
          push_cast
          have hc : 0 ≤ (1 + 1 / l) * B := by positivity
          have h2 : (1 : ℝ) ≤ (1 + l) ^ 2 * (1 + l) ^ (2 * n) := by nlinarith
          nlinarith [mul_le_mul_of_nonneg_right h2 hc]



theorem gronwall_contract_step {r r' d d' b a : ℝ} (ha : 0 ≤ a) (hr : 0 ≤ r) (hd' : 0 ≤ d')
    (hd : d ≤ 3 / 5 * d' + a * r + b) (hr' : r' ≤ r + d) :
    r' + 3 / 2 * d ≤ (1 + 5 / 2 * a) * (r + 3 / 2 * d') + 5 / 2 * b := by
  nlinarith [mul_nonneg ha hr, mul_nonneg ha hd']

theorem gronwall_contract {R : ℕ → ℂ} {a B : ℝ} (ha : 0 ≤ a) (hB : 0 ≤ B) (n : ℕ)
    (h : ∀ k < n, ‖R (k + 2) - R (k + 1)‖
      ≤ 3 / 5 * ‖R (k + 1) - R k‖ + a * ‖R (k + 1)‖ + B) :
    ‖R (n + 1)‖ + 3 / 2 * ‖R (n + 1) - R n‖
      ≤ (1 + 5 / 2 * a) ^ n * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + n * (5 / 2 * B)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih := ih (fun k hk => h k (by omega))
    have hstep := gronwall_contract_step (r := ‖R (n + 1)‖) (r' := ‖R (n + 2)‖)
      (d := ‖R (n + 2) - R (n + 1)‖) (d' := ‖R (n + 1) - R n‖) (b := B) ha (norm_nonneg _) (norm_nonneg _)
      (h n (by omega))
      (by have := norm_add_le (R (n + 1)) (R (n + 2) - R (n + 1)); simpa using this)
    have hpow : (1 : ℝ) ≤ (1 + 5 / 2 * a) ^ n := one_le_pow₀ (by linarith)
    calc ‖R (n + 1 + 1)‖ + 3 / 2 * ‖R (n + 1 + 1) - R (n + 1)‖
        ≤ (1 + 5 / 2 * a) * (‖R (n + 1)‖ + 3 / 2 * ‖R (n + 1) - R n‖) + 5 / 2 * B := hstep
      _ ≤ (1 + 5 / 2 * a) * ((1 + 5 / 2 * a) ^ n
            * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + n * (5 / 2 * B))) + 5 / 2 * B := by
          gcongr
      _ ≤ (1 + 5 / 2 * a) ^ (n + 1)
            * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + ((n + 1 : ℕ) : ℝ) * (5 / 2 * B)) := by
          rw [pow_succ]; push_cast
          have hc : 0 ≤ 5 / 2 * B := by positivity
          have h2 : (1 : ℝ) ≤ (1 + 5 / 2 * a) ^ n * (1 + 5 / 2 * a) := by nlinarith
          nlinarith [mul_le_mul_of_nonneg_right h2 hc]


/-- Generic contracted step: from `c·D = a·D' + b·R' − P` with `‖a‖ ≤ κ‖c‖`,
`‖b‖ ≤ ε‖c‖`, `1 ≤ ‖c‖`, get `‖D‖ ≤ κ‖D'‖ + ε‖R'‖ + ‖P‖`. -/
theorem step_of_rec {c a b P D D' R' : ℂ} {κ e : ℝ}
    (hrec : c * D = a * D' + b * R' - P) (ha : ‖a‖ ≤ κ * ‖c‖) (hb : ‖b‖ ≤ e * ‖c‖)
    (hc : 1 ≤ ‖c‖) :
    ‖D‖ ≤ κ * ‖D'‖ + e * ‖R'‖ + ‖P‖ := by
  have hcpos : 0 < ‖c‖ := by linarith
  have h : ‖c‖ * ‖D‖ ≤ ‖c‖ * (κ * ‖D'‖ + e * ‖R'‖ + ‖P‖) := by
    rw [← norm_mul, hrec]
    calc ‖a * D' + b * R' - P‖ ≤ ‖a‖ * ‖D'‖ + ‖b‖ * ‖R'‖ + ‖P‖ := by
          refine le_trans (norm_sub_le _ _) ?_
          gcongr
          refine le_trans (norm_add_le _ _) ?_
          rw [norm_mul, norm_mul]
      _ ≤ κ * ‖c‖ * ‖D'‖ + e * ‖c‖ * ‖R'‖ + ‖c‖ * ‖P‖ := by
          gcongr
          nlinarith [norm_nonneg P]
      _ = _ := by ring
  exact le_of_mul_le_mul_left h hcpos

/-- **The mirror quotient recurrence** (the `Useq` step of `FiveTwoInnerMirror`), over a
commutative ring without zero divisors. Write `a = s^{m+1}`, `b = s^{m+2}`. If
`a² = ζ^{m+1}`, `G` obeys the cyclic recurrence
`(1 − ζ^{m+1}) G_{m+1} − 2 G_{m+2} + G_{m+3} = −c`, `P_{m+2} = P_{m+1}(1 + a)`, and `U` is the
quotient `P_{k+1} U_k = G_{k+1}` (`k = m, m+1`), `P_{m+2}(1 + b) U_{m+2} = G_{m+3}`, with
`P_{m+2} d = c` and `P_{m+2} ≠ 0`, then
`(1 + b)(U_{m+2} − U_{m+1}) = (1 − a)(U_{m+1} − U_m) + (a − b)U_{m+1} − d`. -/
theorem mirror_quot_rec {R : Type*} [CommRing R] [IsDomain R] {a b ζ c d G1 G2 G3 P1 P2 U0 U1 U2 : R}
    (ha : a ^ 2 = ζ) (hrec : (1 - ζ) * G1 - 2 * G2 + G3 = -c)
    (e2 : P2 = P1 * (1 + a)) (hU0 : P1 * U0 = G1) (hU1 : P2 * U1 = G2)
    (hU2 : P2 * (1 + b) * U2 = G3) (hd : P2 * d = c) (hP2 : P2 ≠ 0) :
    (1 + b) * (U2 - U1) = (1 - a) * (U1 - U0) + (a - b) * U1 - d := by
  apply mul_left_cancel₀ hP2
  subst e2
  linear_combination hU2 - 2 * hU1 + (1 - a) * (1 + a) * hU0 + hd - G1 * ha + hrec

end QOU.Knot.FiveTwoHorn

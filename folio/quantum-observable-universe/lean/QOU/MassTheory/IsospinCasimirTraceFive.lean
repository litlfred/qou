import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The trace of the isospin Casimir on five strands is not `[5]_q!`

Bean `qou-nvth`, `conj:wigner-coefficient-derivation`. The argument of that block computes
`tr_M(T²) = ∑ w_λ c_λ` on five strands and proposes the coefficient `[5]_q! m_e`. This file computes the
trace and compares. Put `d = q + q⁻¹`. Three isospins occur, with spin labels

  `T = 1/2` five times, `T = 3/2` four times, `T = 5/2` once.

The Markov weight of one copy is `[2T + 1] / d⁵`, and the Casimir has the value
`c = (q^(2T+1) + q^(-2T-1) - d) / (q - q⁻¹)²`, which is `T (T + 1)` at `q = 1`.

* `value_half`, `value_three_halves`, `value_five_halves`: the three values as polynomials over `d + 2`.
* `trace_eq`: `d⁴ (d + 2) tr = (d + 1)(d⁴ + d³ y + d² y² + d y³ + y⁴)` with `y = d² - 2`. At `q = 1` this is
  `tr = 15/4`, while `[5]! = 120`.
* `average_lt`: for `d ≥ 2`, that is for every real `q > 0`, **every** weighted mean of the three values is
  less than `[5]_q!`. So no trace state on five strands gives this coefficient.
* `hook_ne`: the hook product `[3]_q [2]_q²` of the block `(2,2)`, which the paper also names the scale of
  the Wigner energy, is not `[5]_q!` times `1`, `2`, or any factor from `1` on.
-/

set_option autoImplicit false

namespace QOU.MassTheory.IsospinCasimirTraceFive

section Ring

variable {R : Type*} [CommRing R]

/-- `(d + 2) c` for isospin `1/2`. -/
def numHalf (d : R) : R := d + 1

/-- `(d + 2) c` for isospin `3/2`. -/
def numThree (d : R) : R := d ^ 3 + 2 * d ^ 2 - 1

/-- `(d + 2) c` for isospin `5/2`. -/
def numFive (d : R) : R := d ^ 5 + 2 * d ^ 4 - 2 * d ^ 3 - 4 * d ^ 2 + d + 1

/-- `[5]_q! = [2][3][4][5]` in terms of `d = [2]`. -/
def factFive (d : R) : R := d * (d ^ 2 - 1) * (d ^ 3 - 2 * d) * (d ^ 4 - 3 * d ^ 2 + 1)

/-- `(q - q⁻¹)² = (d - 2)(d + 2)`, and `(d - 2)` times the numerator is `q² + q⁻² - d`. -/
theorem value_half {q r : R} (h : q * r = 1) :
    (q - r) ^ 2 = (q + r - 2) * (q + r + 2) ∧
      (q + r - 2) * numHalf (q + r) = q ^ 2 + r ^ 2 - (q + r) := by
  unfold numHalf
  constructor
  · linear_combination (-4) * h
  · linear_combination 2 * h

theorem value_three_halves {q r : R} (h : q * r = 1) :
    (q + r - 2) * numThree (q + r) = q ^ 4 + r ^ 4 - (q + r) := by
  unfold numThree
  linear_combination (4*q^2 + 6*q*r + 4*r^2 - 2) * h

theorem value_five_halves {q r : R} (h : q * r = 1) :
    (q + r - 2) * numFive (q + r) = q ^ 6 + r ^ 6 - (q + r) := by
  unfold numFive
  linear_combination (6*q^4 + 15*q^3*r + 20*q^2*r^2 - 9*q^2 + 15*q*r^3 - 16*q*r + 6*r^4 - 9*r^2 + 2) * h

/-- `[2][3][4][5]` written with `q`. -/
theorem factFive_eq {q r : R} (h : q * r = 1) :
    factFive (q + r) = (q + r) * (q ^ 2 + 1 + r ^ 2) * (q ^ 3 + q + r + r ^ 3) *
      (q ^ 4 + q ^ 2 + 1 + r ^ 2 + r ^ 4) := by
  unfold factFive
  linear_combination (9*q^8 + 44*q^7*r + 118*q^6*r^2 - 8*q^6 + 208*q^5*r^3 - 54*q^5*r + 250*q^4*r^4 - 134*q^4*r^2 + 12*q^4 + 208*q^3*r^5 - 176*q^3*r^3 + 40*q^3*r + 118*q^2*r^6 - 134*q^2*r^4 + 56*q^2*r^2 - q^2 + 44*q*r^7 - 54*q*r^5 + 40*q*r^3 - 2*q*r + 9*r^8 - 8*r^6 + 12*r^4 - r^2) * h

/-- **The trace of the Casimir on five strands.** The weights are `[6]`, `4 [4]` and `5 [2]` over `d⁵`. -/
theorem trace_eq {d t a b c : R} (hd : IsUnit d) (ha : (d + 2) * a = numHalf d)
    (hb : (d + 2) * b = numThree d) (hc : (d + 2) * c = numFive d)
    (ht : d ^ 5 * t = d * (d ^ 4 - 4 * d ^ 2 + 3) * c + 4 * (d ^ 3 - 2 * d) * b + 5 * d * a) :
    d ^ 4 * (d + 2) * t = (d + 1) * (d ^ 4 + d ^ 3 * (d ^ 2 - 2) + d ^ 2 * (d ^ 2 - 2) ^ 2 +
      d * (d ^ 2 - 2) ^ 3 + (d ^ 2 - 2) ^ 4) := by
  unfold numHalf at ha
  unfold numThree at hb
  unfold numFive at hc
  apply hd.mul_left_cancel
  linear_combination (d + 2) * ht + d * (d ^ 4 - 4 * d ^ 2 + 3) * hc + 4 * (d ^ 3 - 2 * d) * hb
    + 5 * d * ha

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem values_le {d a b c : K} (h2 : 2 ≤ d) (ha : (d + 2) * a = numHalf d)
    (hb : (d + 2) * b = numThree d) (hc : (d + 2) * c = numFive d) : a ≤ b ∧ b ≤ c := by
  obtain ⟨t, ht, rfl⟩ : ∃ t, 0 ≤ t ∧ d = t + 2 := ⟨d - 2, by linarith, by ring⟩
  have hp : 0 < t + 2 + 2 := by linarith
  unfold numHalf at ha
  unfold numThree at hb
  unfold numFive at hc
  constructor
  · refine le_of_mul_le_mul_left ?_ hp
    rw [ha, hb]
    have : 0 ≤ t ^ 3 + 8 * t ^ 2 + 19 * t + 12 := by positivity
    linarith
  · refine le_of_mul_le_mul_left ?_ hp
    rw [hb, hc]
    have : 0 ≤ t ^ 5 + 12 * t ^ 4 + 53 * t ^ 3 + 104 * t ^ 2 + 85 * t + 20 := by positivity
    linarith

/-- The largest value of the Casimir is below `[5]_q!`. -/
theorem top_lt {d c : K} (h2 : 2 ≤ d) (hc : (d + 2) * c = numFive d) : c < factFive d := by
  obtain ⟨t, ht, rfl⟩ : ∃ t, 0 ≤ t ∧ d = t + 2 := ⟨d - 2, by linarith, by ring⟩
  have hp : 0 < t + 2 + 2 := by linarith
  refine lt_of_mul_lt_mul_left ?_ hp.le
  rw [hc]
  have : 0 < t ^ 11 + 24 * t ^ 10 + 254 * t ^ 9 + 1560 * t ^ 8 + 6156 * t ^ 7 + 16320 * t ^ 6
      + 29510 * t ^ 5 + 36168 * t ^ 4 + 29204 * t ^ 3 + 14624 * t ^ 2 + 4015 * t + 445 := by positivity
  unfold numFive factFive
  linarith

/-- **No mean of the Casimir on five strands reaches `[5]_q!`.** -/
theorem average_lt {d a b c x y z : K} (h2 : 2 ≤ d) (ha : (d + 2) * a = numHalf d)
    (hb : (d + 2) * b = numThree d) (hc : (d + 2) * c = numFive d) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hs : x + y + z = 1) : x * a + y * b + z * c < factFive d := by
  obtain ⟨h1, h3⟩ := values_le h2 ha hb hc
  have e : x * a + y * b + z * c = c - x * (c - a) - y * (c - b) := by
    linear_combination c * hs
  have p1 : 0 ≤ x * (c - a) := mul_nonneg hx (by linarith)
  have p2 : 0 ≤ y * (c - b) := mul_nonneg hy (by linarith)
  have := top_lt h2 hc
  rw [e]; linarith

/-- `[3]_q [2]_q²` is less than `k [5]_q!` for every `k ≥ 1`. -/
theorem hook_ne {d k : K} (h2 : 2 ≤ d) (hk : 1 ≤ k) : (d ^ 2 - 1) * d ^ 2 ≠ k * factFive d := by
  obtain ⟨t, ht, rfl⟩ : ∃ t, 0 ≤ t ∧ d = t + 2 := ⟨d - 2, by linarith, by ring⟩
  have e : factFive (t + 2) = ((t + 2) ^ 2 - 1) * (t + 2) ^ 2 *
      ((t ^ 2 + 4 * t + 2) * (t ^ 4 + 8 * t ^ 3 + 21 * t ^ 2 + 20 * t + 5)) := by
    unfold factFive; ring
  have p1 : 0 < ((t + 2) ^ 2 - 1) * (t + 2) ^ 2 := by
    have : ((t + 2) ^ 2 - 1) * (t + 2) ^ 2 = (t ^ 2 + 4 * t + 3) * (t + 2) ^ 2 := by ring
    rw [this]; positivity
  have p2 : 1 < (t ^ 2 + 4 * t + 2) * (t ^ 4 + 8 * t ^ 3 + 21 * t ^ 2 + 20 * t + 5) := by
    have : 0 < (t ^ 2 + 4 * t + 2) * (t ^ 4 + 8 * t ^ 3 + 21 * t ^ 2 + 20 * t)
        + 5 * (t ^ 2 + 4 * t) + 9 := by positivity
    linarith
  have p3 := mul_lt_mul_of_pos_left p2 p1
  rw [← e, mul_one] at p3
  have p4 : factFive (t + 2) ≤ k * factFive (t + 2) := le_mul_of_one_le_left (p1.trans p3).le hk
  exact (p3.trans_le p4).ne

end Order

#print axioms average_lt
#print axioms trace_eq
#print axioms factFive_eq
#print axioms value_five_halves
#print axioms value_three_halves
#print axioms hook_ne
end QOU.MassTheory.IsospinCasimirTraceFive

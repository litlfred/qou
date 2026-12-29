import HeckeTemperleyLieb.QIntegerCanonical
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The q-deformed Collatz gap, ring-first

The q-deformed Collatz map lifts `2` and `3` to the geometric q-integers
`[2]_q = 1 + q` and `[3]_q = 1 + q + q²` (the canonical `QOU.QInteger.qIntGeo`,
`∑_{i<k} qⁱ`). Three identities control its dynamics, and all three hold in every
commutative ring:

1. **Skein divisibility** `[3]_q = q · [2]_q + 1` (`skein_divisibility`), the q-analogue
   of `3 = 1·2 + 1`, which makes the odd branch well defined and is a Bézout relation
   between `[2]_q` and `[3]_q` (`qInt_coprime`);
2. **Contraction gap** `[2]_q² − [3]_q = q` (`qInt_gap`): two halvings beat one tripling
   by exactly `q`;
3. **Sign facts** over an ordered commutative ring: for `q > 0` the gap is positive
   (`qInt3_lt_qInt2_sq`), the `(3,4)` gap is positive (`qInt_gap_3_4`), and the `(3,8)`
   gap fails for `q > 2` (`qInt_gap_3_8_fails`).

Divisions are stated with an explicit inverse witness (`x * u = 1`), so no field is
assumed (`qou-lean-rules` §7c): the relative margin (`relative_margin`), the contraction
ratio (`contraction_ratio_lt_one`) and the Skein convexity coefficient
(`skein_convex_coeff`). Over `ℝ` the witness is `x⁻¹`, and the old closed form
`(qᵏ − 1)/(q − 1)` meets this sum through `QOU.Substrate.qInt_eq_canonical` (for
`q ≠ 1`), which stays with the real definition in
`QOU.Transcendental.InformationTheory.QCollatz`.

These statements were moved out of `QOU/Transcendental/InformationTheory/QCollatz.lean`
(strangler ratchet `transcendental-per-theorem`), restated over a ring; the names and the
namespace are unchanged.

-- Ref: [leitner2026] Ch 8 §5; [lagarias2010]; [collatz1937]
-/

namespace QOU.Substrate

open QOU.QInteger

section Ring

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + 1`. -/
theorem qInt_two (q : R) : qIntGeo q 2 = q + 1 := by
  simp [qIntGeo_def, Finset.sum_range_succ]; ring

/-- `[3]_q = q² + q + 1`. -/
theorem qInt_three (q : R) : qIntGeo q 3 = q ^ 2 + q + 1 := by
  simp [qIntGeo_def, Finset.sum_range_succ]; ring

/-- `[4]_q = q³ + q² + q + 1`. -/
theorem qInt_four (q : R) : qIntGeo q 4 = q ^ 3 + q ^ 2 + q + 1 := by
  simp [qIntGeo_def, Finset.sum_range_succ]; ring

/-- `[8]_q = q⁷ + ⋯ + q + 1`. -/
theorem qInt_eight (q : R) :
    qIntGeo q 8 = q ^ 7 + q ^ 6 + q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2 + q + 1 := by
  simp [qIntGeo_def, Finset.sum_range_succ]; ring

/-- **Skein divisibility**: `[3]_q = q · [2]_q + 1`.

At `q = 1` this is `3 = 1·2 + 1`. In the Skein-Collatz map it makes the odd branch
well defined: for q-odd `P` (meaning `[2]_q ∣ P + 1`), the numerator
`[3]_q·P + 1 = q·[2]_q·P + (P + 1)` is divisible by `[2]_q`. -/
-- Ref: [leitner2026] Ch 8 §5
theorem skein_divisibility (q : R) : qIntGeo q 3 = q * qIntGeo q 2 + 1 := by
  rw [qInt_two, qInt_three]; ring

/-- **Contraction gap**: `[2]_q² − [3]_q = q`.

Two halvings (each dividing by `[2]_q`) more than compensate one tripling (multiplying
by `[3]_q`), and the margin is exactly `q`. At `q = 1`: `2² − 3 = 1`. -/
-- Ref: [lagarias2010] The Ultimate Challenge: The $3x+1$ Problem — see folio/schema/references.ts
theorem qInt_gap (q : R) : qIntGeo q 2 ^ 2 - qIntGeo q 3 = q := by
  rw [qInt_two, qInt_three]; ring

/-- **The relative margin** `[2]_q² / [3]_q = 1 + q / [3]_q`, with the division by
`[3]_q` written as multiplication by an inverse `u` of `[3]_q`. -/
theorem relative_margin (q u : R) (hu : qIntGeo q 3 * u = 1) :
    qIntGeo q 2 ^ 2 * u = 1 + q * u := by
  have hgap := qInt_gap q
  linear_combination u * hgap + hu

/-- **Coprimality of `[2]_q` and `[3]_q`.**

The Skein divisibility identity is a Bézout relation `[3] − q·[2] = 1`, so
`gcd([2], [3]) = 1`. Hence `[3]^a ≡ 1 (mod [2])` for all `a ≥ 0` while
`[2]^b ≡ 0 (mod [2])` for `b ≥ 1`: the equation `[3]^a = [2]^b` has no solution with
`a, b > 0`, and the Skein-Collatz map has no periodic cycle other than the fixed
point `P = 1`. -/
-- Ref: [collatz1937]
theorem qInt_coprime (q : R) : qIntGeo q 3 - q * qIntGeo q 2 = 1 := by
  rw [skein_divisibility]; ring

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem qInt_two_pos (q : R) (hq : 0 < q) : 0 < qIntGeo q 2 := by
  rw [qInt_two]; linarith

theorem qInt_three_pos (q : R) (hq : 0 < q) : 0 < qIntGeo q 3 := by
  rw [qInt_three]; positivity

/-- Direct consequence of the gap: `[3]_q < [2]_q²` for `q > 0`. -/
theorem qInt3_lt_qInt2_sq (q : R) (hq : 0 < q) : qIntGeo q 3 < qIntGeo q 2 ^ 2 := by
  have h := qInt_gap q; linarith

/-- **The contraction ratio `[3]_q / [2]_q²` is strictly below 1** for `q > 0`, with
the division by `[2]_q²` written as multiplication by an inverse `u` of `[2]_q²`. -/
theorem contraction_ratio_lt_one (q u : R) (hq : 0 < q) (hu : u * qIntGeo q 2 ^ 2 = 1) :
    qIntGeo q 3 * u < 1 := by
  have h2 : 0 < qIntGeo q 2 ^ 2 := pow_pos (qInt_two_pos q hq) 2
  have hu0 : 0 < u := by
    rcases lt_or_ge 0 u with h | h
    · exact h
    · have : u * qIntGeo q 2 ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h h2.le
      linarith
  have hlt := mul_lt_mul_of_pos_right (qInt3_lt_qInt2_sq q hq) hu0
  linarith [mul_comm u (qIntGeo q 2 ^ 2)]

/-- **The Skein convexity coefficient `q⁻²` lies in `(0, 1)` for `q > 1`**, with `q⁻¹`
written as an inverse `qi` of `q`.

The Skein relation `J(L₊) = q⁻²·J(L₋) + (1 − q⁻²)·J(L₀)` is then a convex combination,
so crossing resolution is non-expansive. -/
theorem skein_convex_coeff (q qi : R) (hq : 1 < q) (hqi : q * qi = 1) :
    0 < qi ^ 2 ∧ qi ^ 2 < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := by
    rcases lt_or_ge 0 qi with h | h
    · exact h
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
      linarith
  have hqi1 : qi < 1 := by
    rcases lt_or_ge qi 1 with h | h
    · exact h
    · have : q * 1 < q * qi := by nlinarith
      linarith
  refine ⟨pow_pos hqi0 2, ?_⟩
  nlinarith

/-- The `(3,4)` gap `[3]² − [4]` is positive for all `q > 0` (classically `9 ≫ 4`). -/
-- Ref: [leitner2026] Ch 8 §5
theorem qInt_gap_3_4 (q : R) (hq : 0 < q) : 0 < qIntGeo q 3 ^ 2 - qIntGeo q 4 := by
  rw [qInt_three, qInt_four]
  -- `(q²+q+1)² − (q³+q²+q+1) = q⁴ + q³ + 2q² + q`.
  have h : (q ^ 2 + q + 1) ^ 2 - (q ^ 3 + q ^ 2 + q + 1) = q ^ 4 + q ^ 3 + 2 * q ^ 2 + q := by
    ring
  rw [h]; positivity

/-- The `(3,8)` gap is **not** always positive: for `q > 2`, `[8]_q > [3]_q²`.

So the `(3,8)` generalized Collatz map has no contraction gap for all `q > 0`, unlike
Collatz `(2,3)`. -/
-- Ref: [leitner2026] Ch 8 §5
theorem qInt_gap_3_8_fails (q : R) (hq : 2 < q) : qIntGeo q 3 ^ 2 < qIntGeo q 8 := by
  have hqp : 0 < q := lt_trans two_pos hq
  rw [qInt_three, qInt_eight]
  -- `[8] − [3]² = q⁷ + q⁶ + q⁵ − q³ − 2q² − q`; reduce to `q⁵ > q³ + 2q² + q`.
  have h5 : q ^ 3 + 2 * q ^ 2 + q < q ^ 5 := by
    nlinarith [sq_nonneg (q - 2), sq_nonneg q, mul_pos hqp hqp,
               mul_pos (mul_pos hqp hqp) hqp]
  nlinarith [h5, hq, pow_pos hqp 6, pow_pos hqp 7]

end Ordered

end QOU.Substrate

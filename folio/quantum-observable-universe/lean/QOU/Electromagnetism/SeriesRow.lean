import QOU.Electromagnetism.CircuitShares

/-!
# A row of resistors `1, q'^2, q'^4, …` and the drop when one more is added

Algebra for `docs/audits/2027-01-02-is-the-share-lights-strength.md`, over a commutative ring with `q q' = 1`.
`[n]` is `ChainResponse.qnum q q' n`.

* `row_sum`: `n + 1` resistors add to `q'^n [n+1]`.
* `row_product`: two neighbouring rows multiply to (last resistor) times `q [n+1][n+2]`.
* `bypass`: for any two rows with `R' = R + r` and `r X = R R'`, the resistor `X` beside the longer row gives the
  shorter row. So `X` does what bypassing the last resistor does.
* `drop_is_channel`: the drop of the conductance is the conductance of `X`.
* `drop_over_short`, `drop_over_long`: the drop over the conductance of the shorter and of the longer row, for the
  row above: `q'^(n+1)/[n+2]` and `q'^(n+2)/[n+1]`, cleared.
-/

open Finset

namespace QOU.Electromagnetism.SeriesRow

open QOU.BringsSurface.ChainResponse QOU.Electromagnetism.CircuitShares

variable {R : Type*} [CommRing R]

/-- `n + 1` resistors `1, q'^2, …, q'^(2n)` in a row. -/
theorem row_sum (q q' : R) (h : q * q' = 1) (n : ℕ) :
    ∑ i ∈ range (n + 1), q' ^ (2 * i) = q' ^ n * qnum q q' (n + 1) := by
  induction n with
  | zero => simp [qnum]
  | succ n ih =>
    rw [sum_range_succ, ih, qnum_succ_right q q' (n + 1)]
    linear_combination (-(q' ^ n * qnum q q' (n + 1))) * h

/-- The product of two neighbouring rows is the last resistor times `q [n+1][n+2]`. -/
theorem row_product (q q' : R) (h : q * q' = 1) (n : ℕ) :
    q' ^ n * qnum q q' (n + 1) * (q' ^ (n + 1) * qnum q q' (n + 2)) =
      q' ^ (2 * (n + 1)) * (q * qnum q q' (n + 1) * qnum q q' (n + 2)) := by
  linear_combination (-(q' ^ (2 * n + 1) * qnum q q' (n + 1) * qnum q q' (n + 2))) * h

/-- **Bypassing the last resistor.** `X` beside the longer row `b = a + r` gives the shorter row `a`. -/
theorem bypass (a b r X : R) (hb : b = a + r) (hX : r * X = a * b) : a * (X + b) = X * b := by
  subst hb; linear_combination -hX

/-- **The drop of the conductance is the conductance of `X`.** -/
theorem drop_is_channel (a b r X G G' s : R) (hb : b = a + r) (hX : r * X = a * b) (hG : G * a = 1) (hG' : G' * b = 1)
    (hs : s * X = 1) : G - G' = s := by
  have e : G - G' = G * G' * r := by
    linear_combination (-G) * hG' + G' * hG + G * G' * hb
  have f : s = G * G' * r := by
    linear_combination (-(s * G' * b)) * hG - s * hG' - s * G * G' * hX + G * G' * r * hs
  rw [e, f]

/-- The drop over the conductance of the shorter row, for the row above: `q'^(n+1)/[n+2]`. -/
theorem drop_over_short (q q' : R) (h : q * q' = 1) (n : ℕ) (G G' : R) (hG : G * (q' ^ n * qnum q q' (n + 1)) = 1)
    (hG' : G' * (q' ^ (n + 1) * qnum q q' (n + 2)) = 1) :
    (G - G') * (q' ^ n * qnum q q' (n + 1)) * qnum q q' (n + 2) = q' ^ (n + 1) := by
  have e : q' ^ (n + 1) * qnum q q' (n + 2) = q' ^ n * qnum q q' (n + 1) + q' ^ (2 * (n + 1)) := by
    rw [← row_sum q q' h (n + 1), ← row_sum q q' h n, sum_range_succ _ (n + 1)]
  linear_combination qnum q q' (n + 2) * hG + (q' ^ (n + 1) - qnum q q' (n + 2)) * hG' + G' * qnum q q' (n + 2) * e

/-- The drop over the conductance of the longer row, for the row above: `q'^(n+2)/[n+1]`. -/
theorem drop_over_long (q q' : R) (h : q * q' = 1) (n : ℕ) (G G' : R) (hG : G * (q' ^ n * qnum q q' (n + 1)) = 1)
    (hG' : G' * (q' ^ (n + 1) * qnum q q' (n + 2)) = 1) :
    (G - G') * (q' ^ (n + 1) * qnum q q' (n + 2)) * qnum q q' (n + 1) = q' ^ (n + 2) := by
  have e : q' ^ (n + 1) * qnum q q' (n + 2) = q' ^ n * qnum q q' (n + 1) + q' ^ (2 * (n + 1)) := by
    rw [← row_sum q q' h (n + 1), ← row_sum q q' h n, sum_range_succ _ (n + 1)]
  linear_combination (qnum q q' (n + 1) + q' ^ (n + 2)) * hG - qnum q q' (n + 1) * hG' + G * qnum q q' (n + 1) * e

end QOU.Electromagnetism.SeriesRow

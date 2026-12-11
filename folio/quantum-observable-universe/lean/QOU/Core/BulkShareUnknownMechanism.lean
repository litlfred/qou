import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.NormNum

/-!
# Bulk edge share as a Markov power, stated as a located cut (Conditional, no instance)

`BulkShareIsMarkovPowerSqrtTwo zD share` says `share = zD ^ √2`, with no real numbers:
the exponent `√2` enters only as the located cut of rationals `p/n` with `p² < 2 n²`
(below) and `p² > 2 n²` (above). Since `0 < zD < 1`, `zD ^ e` is order-reversing in
`e`, so the cut on exponents becomes a cut on integer powers of `zD`:
`p/n < √2 → share ^ n < zD ^ p`, and `√2 < p/n → zD ^ p < share ^ n`.
Only integer powers appear, over an ordered field; this is the unknown mechanism,
so the class has no instance.
-/

namespace QOU.Core

/-- The located-cut form of `share = zD ^ √2`. -/
class BulkShareIsMarkovPowerSqrtTwo {R : Type*} [CommRing R] [LinearOrder R]
    (zD share : R) : Prop where
  below : ∀ p n : ℕ, 0 < n → p ^ 2 < 2 * n ^ 2 → share ^ n < zD ^ p
  above : ∀ p n : ℕ, 0 < n → 2 * n ^ 2 < p ^ 2 → zD ^ p < share ^ n

/-- The share lies strictly below `zD` (rational exponent `1 < √2`, i.e. `p = n = 1`). -/
theorem BulkShareIsMarkovPowerSqrtTwo.share_lt_zD {R : Type*} [CommRing R] [LinearOrder R]
    {zD share : R} (h : BulkShareIsMarkovPowerSqrtTwo zD share) : share < zD := by
  simpa using h.below 1 1 (by norm_num) (by norm_num)

/-- No classical limit equal to `1/2`: when `zD` is the classical share (any ring element, e.g. `1/2`) the share is strictly below `1/2`. -/
theorem BulkShareIsMarkovPowerSqrtTwo.share_ne_half_at_zD_half {R : Type*} [CommRing R]
    [LinearOrder R] {half share : R}
    (h : BulkShareIsMarkovPowerSqrtTwo half share) : share ≠ half :=
  ne_of_lt h.share_lt_zD

end QOU.Core

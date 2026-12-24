import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# One skein identity for both g_A arms (scope a, exact algebra)

With `qi * q = 1`, `n2 = q + qi`, `n3 = q^2 + 1 + qi^2` and `h = q - qi`, the two corpus
axial-coupling numerators have the same form against the common denominator `n2^2`:

* shared-G arm, `g_A = (3 * n3 - 4) / n2^2`: `4 * (3 n3 - 4) - 5 n2^2 = 7 h^2`;
* 5/3 arm, `g_A = 5 n3 / (3 n2^2)`: `12 * (5 n3) - 15 * (3 n2^2) = 15 h^2`.

Hence `g_A = 5/4 + k h^2 / n2^2` with `k = 7/4` (shared-G) and `k = 5/12` (5/3 arm).
Pure ring algebra: no measured value enters and nothing here asserts which arm is correct.
-/

namespace QOU.Nuclear.GaSkein

variable {R : Type*} [CommRing R]

/-- Shared-G arm numerator identity. -/
theorem sharedG_skein (q qi : R) (hq : qi * q = 1) :
    4 * (3 * (q ^ 2 + 1 + qi ^ 2) - 4) - 5 * (q + qi) ^ 2 = 7 * (q - qi) ^ 2 := by
  linear_combination (4 : R) * hq

/-- 5/3 arm numerator identity. -/
theorem fiveThirds_skein (q qi : R) (hq : qi * q = 1) :
    12 * (5 * (q ^ 2 + 1 + qi ^ 2)) - 15 * (3 * (q + qi) ^ 2) = 15 * (q - qi) ^ 2 := by
  linear_combination (-60 : R) * hq

end QOU.Nuclear.GaSkein

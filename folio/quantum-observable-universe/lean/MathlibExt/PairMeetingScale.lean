import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group

/-!
# The double crossing of a pair, at the scale of a trivial determinant

The crossing of a strand of degree `k` has the values `r q` on the symmetric and `-r q⁻¹` on the antisymmetric pair. If the
determinant is trivial to the line of the strand itself, then `r ^ k * q = 1`. The squares are written without roots of `q`.

* `symmetric`: `((r q)²) ^ k * q² = q ^ (2 k)`.
* `antisymmetric`: `((r q⁻¹)²) ^ k * q ^ (2 k + 2) = 1`.
* `symmetric_two`, `antisymmetric_two`: in degree two the squares are `q` and `q⁻³`.

Only the relation `r ^ k * q = 1` in a commutative group is used.
-/

namespace MathlibExt.PairMeetingScale

variable {G : Type*} [CommGroup G] {q r : G}

theorem symmetric {k : ℕ} (h : r ^ k * q = 1) : ((r * q) ^ 2) ^ k * q ^ 2 = q ^ (2 * k) := by
  calc ((r * q) ^ 2) ^ k * q ^ 2 = (r ^ k * q) ^ 2 * q ^ (2 * k) := by
        simp only [mul_pow, ← pow_mul]; rw [mul_comm 2 k, mul_right_comm]
    _ = q ^ (2 * k) := by rw [h, one_pow, one_mul]

theorem antisymmetric {k : ℕ} (h : r ^ k * q = 1) : ((r * q⁻¹) ^ 2) ^ k * q ^ (2 * k + 2) = 1 := by
  calc ((r * q⁻¹) ^ 2) ^ k * q ^ (2 * k + 2) = (r ^ k * q) ^ 2 * ((q⁻¹) ^ (2 * k) * q ^ (2 * k)) := by
        simp only [mul_pow, ← pow_mul, pow_add]; rw [mul_comm 2 k]; ac_rfl
    _ = 1 := by rw [h, one_pow, one_mul, ← mul_pow, inv_mul_cancel, one_pow]

theorem symmetric_two (h : r ^ 2 * q = 1) : (r * q) ^ 2 = q := by
  calc (r * q) ^ 2 = (r ^ 2 * q) * q := by rw [mul_pow, pow_two q, mul_assoc]
    _ = q := by rw [h, one_mul]

theorem antisymmetric_two (h : r ^ 2 * q = 1) : (r * q⁻¹) ^ 2 * q ^ 3 = 1 := by
  calc (r * q⁻¹) ^ 2 * q ^ 3 = (r ^ 2 * q) * ((q⁻¹) ^ 2 * q ^ 2) := by rw [mul_pow, pow_succ' q 2, mul_mul_mul_comm]
    _ = 1 := by rw [h, one_mul, ← mul_pow, inv_mul_cancel, one_pow]

end MathlibExt.PairMeetingScale

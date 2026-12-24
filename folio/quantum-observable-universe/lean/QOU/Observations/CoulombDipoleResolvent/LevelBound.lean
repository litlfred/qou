import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The bound on one level of the 2s and 2p series, over an ordered commutative ring

`D` stands for the energy denominator `k − 2z` of a level `k ≥ 2`. No division is used.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `0 ≤ z ≤ 1` and `2(1 − z) ≤ D`, the numerator of a level is at most `96 z (1 + z)⁵ D`. -/
theorem level_bound {z D : R} (h0 : 0 ≤ z) (h1 : z ≤ 1) (hD : 2 * (1 - z) ≤ D) :
    |64 * z * (4 * z ^ 2 - 1) * (1 - z)| ≤ 96 * z * (1 + z) ^ 5 * D := by
  have hy : 0 ≤ 1 - z := sub_nonneg.2 h1
  have h4 : |4 * z ^ 2 - 1| ≤ 3 := abs_le.2 ⟨by nlinarith, by nlinarith⟩
  have h5 : 1 ≤ (1 + z) ^ 5 := one_le_pow₀ (by linarith)
  have hD0 : 0 ≤ D := by linarith
  have e : |64 * z * (4 * z ^ 2 - 1) * (1 - z)| = 32 * z * |4 * z ^ 2 - 1| * (2 * (1 - z)) := by
    rw [abs_mul, abs_mul, abs_of_nonneg hy, abs_of_nonneg (by positivity : 0 ≤ 64 * z)]; ring
  rw [e]
  calc 32 * z * |4 * z ^ 2 - 1| * (2 * (1 - z)) ≤ 32 * z * 3 * D := by gcongr
    _ = 96 * z * 1 * D := by ring
    _ ≤ 96 * z * (1 + z) ^ 5 * D := by gcongr

/-- The same for a level of the 2p series, `D = k − 2z` with `k ≥ 3`. -/
theorem level_bound_two {z D : R} (h0 : 0 ≤ z) (h1 : z ≤ 1) (hD : 1 ≤ D) :
    |192 * z ^ 3 * (3 - 11 * z ^ 2)| ≤ 1536 * z * (1 + z) ^ 6 * D := by
  have h2 : z ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have h4 : |3 - 11 * z ^ 2| ≤ 8 := abs_le.2 ⟨by linarith, by nlinarith⟩
  have h5 : 1 ≤ (1 + z) ^ 6 := one_le_pow₀ (by linarith)
  have hz : z ^ 3 ≤ z := by nlinarith
  rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ 192 * z ^ 3)]
  calc 192 * z ^ 3 * |3 - 11 * z ^ 2| ≤ 192 * z * 8 := by gcongr
    _ = 1536 * z * 1 * 1 := by ring
    _ ≤ 1536 * z * (1 + z) ^ 6 * D := by gcongr

end QOU.Observations.CoulombDipoleResolvent

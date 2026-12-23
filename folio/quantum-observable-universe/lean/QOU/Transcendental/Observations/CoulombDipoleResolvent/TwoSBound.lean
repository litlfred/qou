import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSSeries
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# The Coulomb dipole resolvent: `gTwo_bound`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 gTwo_bound
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- Each level is bounded by a term of a geometric series whose sum is at most `24`. -/
theorem gTwo_bound (n : ℕ) {z : ℝ} (h0 : 0 < z) (h1 : z < 1) :
    |gTwo n z| ≤ 24 * ((1 - qq z) * qq z ^ n) := by
  have hy : 0 < 1 - z := by linarith
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have hD : 0 < (n:ℝ) + 2 - 2 * z := by linarith
  have hq0 : 0 ≤ qq z := by unfold qq; positivity
  have e1 : 1 - qq z = 4 * z / (1 + z) ^ 2 := by unfold qq; field_simp; ring
  have hQ : 0 ≤ qq z ^ n := pow_nonneg hq0 n
  have h4 : |4 * z ^ 2 - 1| ≤ 3 := abs_le.2 ⟨by nlinarith, by nlinarith⟩
  have h2 : (1 - z) / (n + 2 - 2 * z) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ hD two_pos]; linarith
  have h5 : 1 / (1 + z) ^ 7 ≤ 1 / (1 + z) ^ 2 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by linarith) (by norm_num))
  have e : gTwo n z = 64 * z * qq z ^ n * (1 / (1 + z) ^ 7) * ((1 - z) / (n + 2 - 2 * z))
      * (4 * z ^ 2 - 1) := by unfold gTwo; field_simp
  have hpos : 0 ≤ 64 * z * qq z ^ n * (1 / (1 + z) ^ 7) * ((1 - z) / (n + 2 - 2 * z)) := by positivity
  rw [e, abs_mul, abs_of_nonneg hpos, e1]
  calc _ ≤ 64 * z * qq z ^ n * (1 / (1 + z) ^ 2) * (1 / 2) * 3 := by gcongr
    _ = _ := by ring

end QOU.Observations.CoulombDipoleResolvent

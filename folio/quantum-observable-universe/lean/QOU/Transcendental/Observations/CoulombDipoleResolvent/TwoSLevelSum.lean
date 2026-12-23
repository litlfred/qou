import QOU.Observations.CoulombDipoleResolvent.LevelBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSSeries
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The Coulomb dipole resolvent: `gTwo_hasSum`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 gTwo_hasSum
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- On `(0, 1)` each level is bounded by a term of a geometric series of sum `24`, so the levels converge. -/
theorem gTwo_hasSum {z : ℝ} (h0 : 0 < z) (h1 : z < 1) :
    (∀ n, |gTwo n z| ≤ 24 * ((1 - qq z) * qq z ^ n)) ∧
      HasSum (fun n : ℕ => 24 * ((1 - qq z) * qq z ^ n)) 24 ∧
      HasSum (fun n => gTwo n z) (∑' n, gTwo n z) := by
  have hy : 0 < 1 - z := by linarith
  have hq0 : 0 ≤ qq z := by unfold qq; positivity
  have hq1 : qq z < 1 := by unfold qq; rw [div_pow, div_lt_one (by positivity)]; nlinarith
  have h := ((hasSum_geometric_of_lt_one hq0 hq1).mul_left (1 - qq z)).mul_left 24
  rw [mul_inv_cancel₀ (by linarith), mul_one] at h
  have hb : ∀ n, |gTwo n z| ≤ 24 * ((1 - qq z) * qq z ^ n) := by
    intro n
    have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
    have hD : 0 < (n:ℝ) + 2 - 2 * z := by linarith
    have hQ : 0 ≤ qq z ^ n := pow_nonneg hq0 n
    have e1 : 1 - qq z = 4 * z / (1 + z) ^ 2 := by unfold qq; field_simp; ring
    have hl := level_bound h0.le h1.le (by linarith : 2 * (1 - z) ≤ (n:ℝ) + 2 - 2 * z)
    have hden : 0 < (1 + z) ^ 7 * ((n:ℝ) + 2 - 2 * z) := by positivity
    rw [gTwo, abs_div, abs_mul, abs_of_nonneg hQ, abs_of_pos hden, div_le_iff₀ hden, e1]
    calc _ ≤ 96 * z * (1 + z) ^ 5 * ((n:ℝ) + 2 - 2 * z) * qq z ^ n := by gcongr
      _ = _ := by field_simp; ring
  exact ⟨hb, h, (Summable.of_norm_bounded h.summable hb).hasSum⟩

end QOU.Observations.CoulombDipoleResolvent

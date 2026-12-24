import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSeries
import QOU.Transcendental.Observations.CoulombDipoleResolvent.LevelsIntegral
import QOU.Observations.CoulombDipoleResolvent.LevelBound
import Mathlib.Tactic.FieldSimp

/-!
# The Coulomb dipole resolvent: `integral_gTwoP`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_gTwoP
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The series of the 2p levels is integrable on `(0, 1)` and integrates term by term. -/
theorem integral_gTwoP : IntegrableOn (fun z => ∑' n, gTwoP n z) (Ioc 0 1) ∧
    HasSum (fun n => ∫ z in (0:ℝ)..1, gTwoP n z) (∫ z in (0:ℝ)..1, ∑' n, gTwoP n z) := by
  refine levels_integral (C := 384) (fun n => by unfold gTwoP qq; fun_prop) fun z h0 h1 n => ?_
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have hy : 0 < 1 - z := by linarith
  have hq0 : 0 ≤ qq z := by unfold qq; positivity
  have hq1 : qq z ≤ 1 := by unfold qq; rw [div_pow, div_le_one (by positivity)]; nlinarith
  have hQ : 0 ≤ qq z ^ n := pow_nonneg hq0 n
  have e1 : 1 - qq z = 4 * z / (1 + z) ^ 2 := by unfold qq; field_simp; ring
  have hD : 0 < (n:ℝ) + 3 - 2 * z := by linarith
  have hl := level_bound_two h0.le h1.le (by linarith : 1 ≤ (n:ℝ) + 3 - 2 * z)
  have hden : 0 < (1 + z) ^ 8 * ((n:ℝ) + 3 - 2 * z) := by positivity
  have hs : qq z ^ (n + 1) ≤ qq z ^ n := pow_le_pow_of_le_one hq0 hq1 (Nat.le_succ n)
  rw [gTwoP, abs_div, abs_mul, abs_of_nonneg (pow_nonneg hq0 (n + 1)), abs_of_pos hden,
    div_le_iff₀ hden, e1]
  calc _ ≤ 1536 * z * (1 + z) ^ 6 * ((n:ℝ) + 3 - 2 * z) * qq z ^ n := by gcongr
    _ = _ := by field_simp; ring

end QOU.Observations.CoulombDipoleResolvent

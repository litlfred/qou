import QOU.Transcendental.ExpSum.EulerMaclaurin
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The positive part of the ball profile on a line

For `0 ≤ c ≤ R` and `L ≥ √(R² − c²)`, `∫_{−L}^{L} max(R − √(c² + t²), 0) dt` equals the integral of
`R − √(c² + t²)` over the chord `|t| ≤ √(R² − c²)`: outside the chord the integrand is zero.

Archimedean step: T3 integral_pos_part
-/

open Real MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial

set_option maxHeartbeats 1000000 in
/-- The positive part of the row profile integrates to the profile over `[−X, X]`. -/
theorem integral_pos_part (R c L : ℝ) (hc : 0 ≤ c) (hcR : c ≤ R)
    (hL : Real.sqrt (R ^ 2 - c ^ 2) ≤ L) :
    ∫ t in -L..L, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 =
      ∫ t in -Real.sqrt (R ^ 2 - c ^ 2)..Real.sqrt (R ^ 2 - c ^ 2), (R - Real.sqrt (c ^ 2 + t ^ 2)) := by
  set X := Real.sqrt (R ^ 2 - c ^ 2) with hX
  have hR : 0 ≤ R := hc.trans hcR
  have hX0 : 0 ≤ X := Real.sqrt_nonneg _
  have hX2 : X ^ 2 = R ^ 2 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hcont : Continuous fun t : ℝ => max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 := by fun_prop
  have hii := fun u v => hcont.intervalIntegrable (μ := volume) u v
  rw [← integral_add_adjacent_intervals (hii (-L) (-X)) (hii (-X) L),
    ← integral_add_adjacent_intervals (hii (-X) X) (hii X L)]
  have hout : ∀ t, X ^ 2 ≤ t ^ 2 → max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 = 0 := by
    intro t ht
    apply max_eq_right
    have : R ≤ Real.sqrt (c ^ 2 + t ^ 2) := by
      rw [show R = Real.sqrt (R ^ 2) from (Real.sqrt_sq hR).symm]
      exact Real.sqrt_le_sqrt (by linarith)
    linarith
  have h1 : ∫ t in -L..-X, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 = 0 := by
    rw [integral_congr (g := fun _ => (0 : ℝ)) (fun t ht => by
      rw [Set.uIcc_of_le (by linarith)] at ht
      exact hout t (by nlinarith [ht.1, ht.2]))]; simp
  have h3 : ∫ t in X..L, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 = 0 := by
    rw [integral_congr (g := fun _ => (0 : ℝ)) (fun t ht => by
      rw [Set.uIcc_of_le hL] at ht
      exact hout t (by nlinarith [ht.1, ht.2]))]; simp
  have h2 : ∫ t in -X..X, max (R - Real.sqrt (c ^ 2 + t ^ 2)) 0 =
      ∫ t in -X..X, (R - Real.sqrt (c ^ 2 + t ^ 2)) := by
    refine integral_congr fun t ht => ?_
    rw [Set.uIcc_of_le (by linarith)] at ht
    apply max_eq_left
    have : Real.sqrt (c ^ 2 + t ^ 2) ≤ R := by
      rw [show R = Real.sqrt (R ^ 2) from (Real.sqrt_sq hR).symm]
      exact Real.sqrt_le_sqrt (by nlinarith [ht.1, ht.2])
    linarith
  rw [h1, h2, h3]; ring

end QOU.Radial

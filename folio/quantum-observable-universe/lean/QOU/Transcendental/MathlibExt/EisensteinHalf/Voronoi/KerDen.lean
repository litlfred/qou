import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect
import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Voronoi's formula at spectral parameter ½: `ker_den`

A step of `Voronoi`.

Archimedean step: T2 ker_den
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

/-- The term `2x / (a² + x²)`. -/
noncomputable def ker (a : ℂ) (x : ℝ) : ℂ := 2 * x / (a ^ 2 + (x : ℂ) ^ 2)

theorem ker_den {a : ℂ} (ha : 0 < a.re) (x : ℝ) :
    a.re ^ 2 ≤ ‖a ^ 2 + (x : ℂ) ^ 2‖ := by
  have h1 : a ^ 2 + (x : ℂ) ^ 2 = (a + I * x) * (a - I * x) := by
    linear_combination (x : ℂ) ^ 2 * I_sq
  have h2 : a.re ≤ ‖a + I * x‖ := by simpa using re_le_norm (a + I * x)
  have h3 : a.re ≤ ‖a - I * x‖ := by simpa using re_le_norm (a - I * x)
  rw [h1, norm_mul, sq]
  exact mul_le_mul h2 h3 ha.le (norm_nonneg _)

end MathlibExt.EisensteinHalf

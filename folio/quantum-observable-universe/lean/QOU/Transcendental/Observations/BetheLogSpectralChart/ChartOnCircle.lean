import QOU.Transcendental.Observations.BetheLogSpectralChart.CayleyArctan

/-!
# Bethe-log chart: above threshold the chart coordinate is on the unit circle

The archimedean half of `QOU.Observations.BetheLogSpectralChart`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 chart_on_circle
-/

namespace QOU.Observations.BetheLogSpectralChart

open Complex in
/-- Above threshold `t = i s` is imaginary, and the chart coordinate `x = (1 − t)/(1 + t)` lies on
the unit circle: `x = exp(−2 i arctan s)`. -/
theorem chart_on_circle (s : ℝ) :
    (1 - (s : ℂ) * I) / (1 + (s : ℂ) * I) = exp (-(2 * (Real.arctan s : ℂ) * I)) := by
  have h := cayley_arctan (-s)
  simp only [ofReal_neg, Real.arctan_neg, neg_mul, sub_neg_eq_add] at h
  rw [show (1 : ℂ) + -((s : ℂ) * I) = 1 - (s : ℂ) * I by ring] at h
  rw [h]; congr 1; ring

end QOU.Observations.BetheLogSpectralChart

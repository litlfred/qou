import QOU.Observations.BetheLogSpectralChart
import Mathlib.Analysis.SpecialFunctions.Complex.Arctan

/-!
# Bethe-log chart: the Cayley transform and `arctan`

The archimedean half of `QOU.Observations.BetheLogSpectralChart`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 cayley_arctan
-/

namespace QOU.Observations.BetheLogSpectralChart

open Complex in
/-- Circular side: `(1 + k i)/(1 − k i) = exp(2 i arctan k)` for real `k`. -/
theorem cayley_arctan (k : ℝ) :
    (1 + (k : ℂ) * I) / (1 - (k : ℂ) * I) = exp (2 * (Real.arctan k : ℂ) * I) := by
  have hp : (1 + (k : ℂ) * I) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  have hm : (1 - (k : ℂ) * I) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  have hw : (1 + (k : ℂ) * I) / (1 - (k : ℂ) * I) ≠ 0 := div_ne_zero hp hm
  rw [ofReal_arctan, Complex.arctan]
  have : 2 * (-I / 2 * log ((1 + (k : ℂ) * I) / (1 - (k : ℂ) * I))) * I
      = log ((1 + (k : ℂ) * I) / (1 - (k : ℂ) * I)) := by
    ring_nf; rw [I_sq]; ring
  rw [this, exp_log hw]

end QOU.Observations.BetheLogSpectralChart

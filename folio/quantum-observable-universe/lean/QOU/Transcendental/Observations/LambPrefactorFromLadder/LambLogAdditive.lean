import QOU.Observations.LambPrefactorFromLadder
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Lamb prefactor: the log bracket is additive in scale steps

The archimedean half of `QOU.Observations.LambPrefactorFromLadder`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 lambLog_additive
-/

namespace QOU.Observations.LambPrefactorFromLadder

theorem lambLog_additive (m E₁ E₀ : ℝ) (hm : 0 < m) (h1 : 0 < E₁) (h0 : 0 < E₀) :
    Real.log (m / E₀) = Real.log (m / E₁) + Real.log (E₁ / E₀) := by
  rw [← Real.log_mul (by positivity) (by positivity)]
  congr 1; field_simp

end QOU.Observations.LambPrefactorFromLadder

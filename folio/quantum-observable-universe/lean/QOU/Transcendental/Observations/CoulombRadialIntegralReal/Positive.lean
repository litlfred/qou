import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Moments

/-!
# Coulomb radial integral: it is not zero

The archimedean half of `QOU.Observations.CoulombRadialIntegral`, kept behind `QOU/Transcendental/`
(transcendental boundary, owner 2026-11-27): one archimedean step per module.

Archimedean step: T2 radialReal_one_pos
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

/-- The normalisation integral is positive. -/
theorem radialReal_one_pos {a c : ℝ} (ha : -1 < a) (hc : 0 < c) : 0 < radialReal ha hc 1 := by
  have := radialReal_X_pow ha hc 0
  rw [pow_zero] at this
  rw [this]
  exact mul_pos (rpow_pos_of_pos (one_div_pos.2 hc) _) (Gamma_pos_of_pos (by push_cast; linarith))

end QOU.Transcendental.Observations.CoulombRadialIntegralReal

import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Rule
import QOU.Observations.CoulombContact

/-!
# Coulomb radial integral: the boundary term at the origin

The archimedean half of `QOU.Observations.CoulombRadialIntegral`, kept behind `QOU/Transcendental/`
(transcendental boundary, owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 isBoundaryIntegral_real
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

/-- **The boundary term** of `CoulombContact`, at weight `0`. -/
theorem isBoundaryIntegral_real {c : ℝ} (hc : 0 < c) :
    IsBoundaryIntegral c (radialReal (a := 0) (by norm_num) hc) := by
  refine (isRadialIntegral_real (a := 0) (by norm_num) hc).isBoundaryIntegral ?_
  have := radialReal_X_pow (a := 0) (by norm_num) hc 0
  rw [pow_zero] at this
  rw [this]; simp [Gamma_one, hc.ne']

end QOU.Transcendental.Observations.CoulombRadialIntegralReal

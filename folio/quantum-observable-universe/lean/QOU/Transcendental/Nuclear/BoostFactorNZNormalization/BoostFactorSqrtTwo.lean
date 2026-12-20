import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapePos
import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.ShapeOverPotEqTwo
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `BoostFactorNZNormalization`, step 6 of 7: `boost_factor_sqrt_two`

Split from `QOU.Transcendental.Nuclear.BoostFactorNZNormalization` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 boost_factor_sqrt_two
-/

namespace QOU.QBeta.BoostFactorNZNormalization
open scoped Real

/-- **The boost factor is `√2` (the conditional structural identity).** For every real
    deformation magnitude `x`, enhancing the rapidity by `√2` in the NZ-POTENTIAL–normalized
    quadratic form reproduces the cusp-SHAPE–normalized form:
        `κ_pot·(√2·x)² = κ_shape·x²`.
    Equivalently: IF the bar-odd leak carries `κ_shape` (the open sub-obstruction, NOT
    asserted here), THEN the effective boost is `Re u = √2·ln q₀`, i.e. `c = √2`, `A = 2` —
    with no free parameter. Derived from `(√2)² = 2 = κ_shape/κ_pot`, not fitted. -/
theorem boost_factor_sqrt_two (x : ℝ) :
    cuspPotential * (Real.sqrt 2 * x) ^ 2 = cuspShape * x ^ 2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have : (Real.sqrt 2 * x) ^ 2 = 2 * x ^ 2 := by rw [mul_pow, h2]
  rw [this, cuspShape_eq_two_mul_pot]; ring

end QOU.QBeta.BoostFactorNZNormalization

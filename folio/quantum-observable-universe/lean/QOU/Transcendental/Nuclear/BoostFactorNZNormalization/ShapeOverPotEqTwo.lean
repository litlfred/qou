import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapePos
import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapeEqTwoMulPot
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `BoostFactorNZNormalization`, step 5 of 7: `shape_over_pot_eq_two`

Split from `QOU.Transcendental.Nuclear.BoostFactorNZNormalization` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 shape_over_pot_eq_two
-/

namespace QOU.QBeta.BoostFactorNZNormalization
open scoped Real

/-- **The exact amplification factor `A_shape = κ_shape / κ_pot = 2`.** This is the clean
    structural value of the boost enhancement `A`: an observable carrying the cusp-shape
    quadratic form rather than the NZ-potential one is amplified by exactly 2. Falsifiable:
    the ratio could have been any real; it is exactly 2 (the NZ ½). -/
theorem shape_over_pot_eq_two : cuspShape / cuspPotential = 2 := by
  rw [cuspShape_eq_two_mul_pot, mul_div_assoc, div_self (ne_of_gt cuspPotential_pos), mul_one]
end QOU.QBeta.BoostFactorNZNormalization

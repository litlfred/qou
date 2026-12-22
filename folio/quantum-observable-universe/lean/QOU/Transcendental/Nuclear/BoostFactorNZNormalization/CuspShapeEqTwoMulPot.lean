import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapePos
import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapeEqSinPiDivThree
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `BoostFactorNZNormalization`, step 4 of 7: `cuspShape_eq_two_mul_pot`

Split from `QOU.Transcendental.Nuclear.BoostFactorNZNormalization` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cuspShape_eq_two_mul_pot
-/

namespace QOU.QBeta.BoostFactorNZNormalization
open scoped Real

/-- **The Neumann–Zagier ½.** `κ_shape = 2·κ_pot` — the cusp shape is exactly twice the NZ
    potential coefficient. -/
theorem cuspShape_eq_two_mul_pot : cuspShape = 2 * cuspPotential := by
  unfold cuspShape cuspPotential; ring
end QOU.QBeta.BoostFactorNZNormalization

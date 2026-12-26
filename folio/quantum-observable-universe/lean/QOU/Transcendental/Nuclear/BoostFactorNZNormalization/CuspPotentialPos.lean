import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.CuspShapePos
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `BoostFactorNZNormalization`, step 2 of 7: `cuspPotential_pos`

Split from `QOU.Transcendental.Nuclear.BoostFactorNZNormalization` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cuspPotential_pos
-/

namespace QOU.QBeta.BoostFactorNZNormalization
open scoped Real
theorem cuspPotential_pos : 0 < cuspPotential := by unfold cuspPotential; positivity
end QOU.QBeta.BoostFactorNZNormalization

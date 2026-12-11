/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.StrandWeightSplit
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `Real.log` Strand-Factor Split Companion for `StrandWeightSplit` (`ℝ` Companion)

Proves `quark_split_eq_cell` behind `QOU/Transcendental/` (`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.StrandWeightSplit

/-- Premise (Q): the split is the log-map image of the strand factors `q⁻¹` (d) and `q` (u). -/
theorem quark_split_eq_cell (c d₁ q : ℝ) :
    (c * Real.log (q ^ (-1 : ℤ)) + d₁) - (c * Real.log (q ^ (1 : ℤ)) + d₁) = -2 * c * Real.log q := by
  rw [zpow_neg_one, zpow_one, Real.log_inv]
  ring

end QOU.QBeta.StrandWeightSplit

import QOU.Nuclear.WeightSpaceNucleon
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Archimedean `Real.log` Nucleon Cell Comparison for `QOU.Nuclear.WeightSpaceNucleon`

Behind-the-boundary (`QOU/Transcendental/`) companion to `QOU.Nuclear.WeightSpaceNucleon`
(bean `qou-dk7p`): defines `energy E₀ q T m = -E₀ * Real.log (q ^ m * T)` and proves
`np_eq_cell : energy E₀ q T (-1) - energy E₀ q T 1 = 2 * E₀ * Real.log q`.
-/

namespace QOU.QBeta.WeightSpaceNucleon

/-- Nucleon energy `E = −E₀ log(q^m T)`. -/
noncomputable def energy (E₀ q T : ℝ) (m : ℤ) : ℝ := -E₀ * Real.log (q ^ m * T)

/-- With the same weight-space trace `T > 0` for `p` (`m = +1`) and `n` (`m = −1`),
`E_n − E_p = 2 E₀ log q`: the n–p cell, with total weight `1` on the quark split. -/
theorem np_eq_cell (E₀ q T : ℝ) (hq : 0 < q) (hT : 0 < T) :
    energy E₀ q T (-1) - energy E₀ q T 1 = 2 * E₀ * Real.log q := by
  unfold energy
  have h1 : (0 : ℝ) < q ^ (1 : ℤ) := zpow_pos hq _
  have h2 : (0 : ℝ) < q ^ (-1 : ℤ) := zpow_pos hq _
  rw [Real.log_mul h2.ne' hT.ne', Real.log_mul h1.ne' hT.ne', Real.log_zpow, Real.log_zpow]
  push_cast
  ring

end QOU.QBeta.WeightSpaceNucleon

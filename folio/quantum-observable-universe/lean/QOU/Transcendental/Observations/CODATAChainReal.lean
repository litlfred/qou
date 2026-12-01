/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Observations.CODATAChain

set_option autoImplicit false

/-!
# QOU.CODATAChain — `Real.sqrt` restatement of the substrate chain

Companion of `QOU.Observations.Calculations` and `QOU.Observations.CODATAChain` inside the
transcendental boundary (bean `qou-dk7p`). The rational-square interval bounds live outside
the boundary in `QOU.Observations.Calculations`; only the explicit `Real.sqrt` evaluations
`h_q_value`, `derived_q`, `substrate_error_bound`, and `substrate_from_archimedean_formula`
live here.
-/

open QOU.Torsion QOU.MassDerivation QOU.KnotRegistry
open QOU.Calculations QOU.HadronicMass

namespace QOU.CODATAChain

/-- Explicit `Real.sqrt` quantum Planck constant `ℏ_q = √(Vol(4₁) / (m_μ / m_e))`. -/
noncomputable def h_q_value : ℝ :=
  Real.sqrt h_q_squared

/-- Explicit `Real.sqrt`-derived substrate parameter `q = 1 / (1 - ℏ_q)`. -/
noncomputable def derived_q : ℝ :=
  1 / (1 - h_q_value)

/-- Error bound `|derived_q - 1.1097| < 0.001` via `Calculations.substrate_error_bound_of_sq`. -/
theorem substrate_error_bound :
    |derived_q - substrate_q| < 0.001 :=
  (substrate_error_bound_of_sq (Real.sqrt_nonneg h_q_squared)
    (Real.sq_sqrt (le_of_lt h_q_squared_pos))).1

/-- `derived_q > 1`. -/
theorem derived_q_gt_one :
    derived_q > 1 :=
  (substrate_error_bound_of_sq (Real.sqrt_nonneg h_q_squared)
    (Real.sq_sqrt (le_of_lt h_q_squared_pos))).2

/-- **Full chain theorem (`Real.sqrt` witness):** from `Vol(4₁)` and CODATA `m_μ / m_e`,
`q = 1 / (1 - √(Vol(4₁) / (m_μ / m_e)))` satisfies `|q - 1.1097| < 0.001`. -/
theorem substrate_from_archimedean_formula :
    let vol := figureEightEntry.volume.value
    let ratio := experimental_mu_e_ratio
    let hq2 := vol / ratio
    let hq := Real.sqrt hq2
    let q := 1 / (1 - hq)
    |q - substrate_q| < 0.001 :=
  substrate_error_bound

end QOU.CODATAChain

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.H4VertexEnergy
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Real-Logarithm Corollaries for Four-Strand Vertex Energy in `H₄(q)`

Real-logarithm bounds (`log_ratio_le`, `log_ratio_lt_cell`) derived from the pure ordered-field
inequalities `ratio_sub_one_eq` and `ratio_lt_sq` in `MathlibExt.H4VertexEnergy`.
-/

set_option autoImplicit false

namespace QOU.QBeta.H4VertexEnergy

/-- Bound `ln(wInit q / wFinal q) ≤ wInit q / wFinal q - 1` for `0 < q`. -/
theorem log_ratio_le (q : ℝ) (hq : 0 < q) :
    Real.log (wInit q / wFinal q) ≤
      (q ^ 2 - 1) ^ 2 * (q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 + q ^ 2 + 2) /
        (2 * q ^ 2 * (q ^ 6 + 3 * q ^ 4 + 2)) := by
  have hf := wFinal_pos q hq
  have hi := wInit_pos q hq
  have h1 := Real.log_le_sub_one_of_pos (div_pos hi hf)
  linarith [ratio_sub_one_eq q hq]

/-- On `1 < q` with `q² ≤ 2`, `ln(wInit q / wFinal q) < 2 ln q`. -/
theorem log_ratio_lt_cell (q : ℝ) (hq : 1 < q) (hq2 : q ^ 2 ≤ 2) :
    Real.log (wInit q / wFinal q) < 2 * Real.log q := by
  have hq0 : 0 < q := by linarith
  have hf := wFinal_pos q hq0
  have hi := wInit_pos q hq0
  rw [show 2 * Real.log q = Real.log (q ^ 2) by rw [Real.log_pow]; norm_num]
  exact Real.log_lt_log (div_pos hi hf) (ratio_lt_sq q hq hq2)

end QOU.QBeta.H4VertexEnergy

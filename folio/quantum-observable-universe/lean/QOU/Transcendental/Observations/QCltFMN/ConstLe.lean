import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `QCltFMN`, step 11 of 12: `fmn_const_le`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `fmn_const_le`
-/

namespace QOU.Observations.QCltFMN

/-- The numerical constant: `4·(22/5)/√π + 480/(√(2π)·π) ≤ 76.36`. -/
theorem fmn_const_le : 4 * (22 / 5) / √Real.pi + 480 * (√(2 * Real.pi))⁻¹ / Real.pi
    ≤ 7636 / 100 := by
  have h1 : (3.14 : ℝ) < Real.pi := Real.pi_gt_d2
  have h2 : (1.77 : ℝ) ≤ √Real.pi := Real.le_sqrt_of_sq_le (by norm_num; linarith)
  have h3 : (2.5 : ℝ) ≤ √(2 * Real.pi) := Real.le_sqrt_of_sq_le (by norm_num; linarith)
  have a : 4 * (22 / 5) / √Real.pi ≤ 4 * (22 / 5) / 1.77 := by gcongr
  have b : 480 * (√(2 * Real.pi))⁻¹ / Real.pi ≤ 480 * (2.5 : ℝ)⁻¹ / 3.14 := by gcongr
  refine (add_le_add a b).trans (by norm_num)

end QOU.Observations.QCltFMN

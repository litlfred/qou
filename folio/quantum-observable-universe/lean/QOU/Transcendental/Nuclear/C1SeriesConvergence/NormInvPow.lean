import QOU.Transcendental.Nuclear.C1SeriesConvergence.SummableOfTwoStepGeometric
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 4 of 9: `norm_inv_pow`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_inv_pow
-/

namespace QOU.QBeta.C1Series

/-! ### The C1 `∞`-side series -/

lemma norm_inv_pow (p : ℂ) (m : ℕ) : ‖(p⁻¹) ^ m‖ = (‖p‖⁻¹) ^ m := by
  rw [norm_pow, norm_inv]
end QOU.QBeta.C1Series

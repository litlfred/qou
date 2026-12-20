import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.HasDerivAtMuZero
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `BringResidueEnergy`, step 7 of 10: `mu_increasing_at_zero_conventionD`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mu_increasing_at_zero_conventionD
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **Increasing at `t = 0` under convention D for `q > 1`.** -/
theorem mu_increasing_at_zero_conventionD (q : ℝ) (hq : 1 < q) :
    0 < log q * ((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 - q ^ 2 / (q ^ 2 + 1) ^ 2) := by
  apply mul_pos (Real.log_pos hq)
  rw [div_sub_div_same]
  apply div_pos _ (by positivity)
  nlinarith [sq_nonneg (q ^ 2)]
end QOU.MassTheory.BringResidueEnergy

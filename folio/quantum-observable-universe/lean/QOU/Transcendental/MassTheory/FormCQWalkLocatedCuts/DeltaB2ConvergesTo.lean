import QOU.Transcendental.MassTheory.FormCMellinOrder
import QOU.Transcendental.MassTheory.FormCThermalCharge
import QOU.Transcendental.MassTheory.QWalkHeatKernel
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq
import QOU.Core.NatMulPowBound

/-!
# `FormCQWalkLocatedCuts`, step 1 of 4: `deltaB2_convergesTo`

Split from `QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCQWalkLocatedCuts.lean`.

Archimedean step: T3 deltaB2_convergesTo
-/

set_option autoImplicit false

namespace QOU.Transcendental.FormCQWalkLocatedCuts

open QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)
open scoped Nat

/-! ### `Δ_{B₂}` -/

/-- **`Δ_{B₂}(q)` is a located cut for `q² ≥ 1`, by the rate `2/(n+1)`.** -/
theorem deltaB2_convergesTo {q : ℝ} (hq : 1 ≤ q ^ 2) :
    ConvergesTo (fun N => ∑ n ∈ Finset.range N, (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 2)
      (QOU.Archimedean.FormCMellinOrder.deltaB2 q) := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun n => ?_
  have hu0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hu1 : (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq
  have hp0 : 0 ≤ (q ^ 2)⁻¹ ^ (n + 1) := pow_nonneg hu0 _
  have hp1 : (q ^ 2)⁻¹ ^ (n + 1) ≤ 1 := pow_le_one₀ hu0 hu1
  have hn : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hn, abs_of_nonneg (by linarith)]
  push_cast
  gcongr
  linarith

end QOU.Transcendental.FormCQWalkLocatedCuts

import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Core.BalancedThetaRecentring

/-!
# `BalancedThetaLimit`, step 1 of 2: `logClass_E_shift`

Split from `QOU.Transcendental.MassTheory.BalancedThetaLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedThetaLimit.lean`.

Archimedean step: T3 logClass_E_shift
-/

namespace QOU.Archimedean.BalancedThetaLimit

open Finset

/-! ## 1–3, 5.  The exact algebra

The recentring, the base-change indices, the Newton-polygon corners and the SW
negative-index zeros are algebraic (generic field / commutative ring) and live in
`QOU.Core.BalancedThetaRecentring`, re-exported here under their old names. -/

export QOU.Core.BalancedThetaRecentring (recentring_exponent balanced_E_absorption
  theta_index_base_change defect_index_base_change dcoef balanced_dcoef_ratio
  swPsi_zero_at_inv_pow)

/-! ## 4.  The class arithmetic of the `E`-shifted lattice (archimedean, `ℝ`) -/

/-- The `log_v`-class coordinate, written with `Real.log` (this is `Real.logb v x`;
spelled out so the module does not need the `Logb` import). -/
noncomputable def logClass (v x : ℝ) : ℝ := Real.log x / Real.log v

/-- `log_v (E · v^m) = m + log_v E` for `v > 1`, `E > 0`, `m : ℤ`. -/
theorem logClass_E_shift {v E : ℝ} (hv : 1 < v) (hE : 0 < E) (m : ℤ) :
    logClass v (E * v ^ m) = m + logClass v E := by
  have hv0 : (0:ℝ) < v := lt_trans zero_lt_one hv
  have hlv : Real.log v ≠ 0 := ne_of_gt (Real.log_pos hv)
  rw [logClass, logClass, Real.log_mul (ne_of_gt hE) (zpow_ne_zero _ (ne_of_gt hv0)),
    Real.log_zpow]
  field_simp
  ring

end QOU.Archimedean.BalancedThetaLimit

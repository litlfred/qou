import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Core.QPochhammerHornSplit

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `SlotSinhHornSplit`, step 1 of 4: `one_le_sinhc`

Split from `QOU.Transcendental.MassTheory.SlotSinhHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SlotSinhHornSplit.lean`.

Archimedean step: T3 one_le_sinhc
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotSinhHornSplit

open Real Finset QOU.Core.QPochhammerHornSplit

/-- `sinhc y = sinh y / y`. -/
noncomputable def sinhc (y : ℝ) : ℝ := Real.sinh y / y

theorem one_le_sinhc {y : ℝ} (hy : 0 < y) : 1 ≤ sinhc y := by
  unfold sinhc
  rw [le_div_iff₀ hy, one_mul]
  exact Real.self_le_sinh_iff.mpr hy.le

end QOU.Transcendental.SlotSinhHornSplit

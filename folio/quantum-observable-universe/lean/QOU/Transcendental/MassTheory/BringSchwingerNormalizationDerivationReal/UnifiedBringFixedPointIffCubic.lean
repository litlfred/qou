import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.HabiroNormDivGeneralBringZeroMode
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 7 of 9: `unifiedBringFixedPoint_iff_cubic`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 unifiedBringFixedPoint_iff_cubic
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)


/-! ## Section 3: Unified Gauge Fixed-Point Homology Class (`§3b-cond`, No Global Instance) -/

section UnifiedGaugeFixedPoint


/-- **Unconditional Algebraic Equivalence (`unifiedBringFixedPoint_iff_cubic`)**:
For every nonzero `α : ℝ`, the unified self-consistency relation
`IsUnifiedBringFixedPoint s T_tree G q c_loop α` is equivalent to `α` being a root of
`unifiedBringCubic s T_tree G q c_loop α = 0`. -/
theorem unifiedBringFixedPoint_iff_cubic (s T_tree G q c_loop α : ℝ) (hα : α ≠ 0) :
    IsUnifiedBringFixedPoint s T_tree G q c_loop α ↔
      unifiedBringCubic s T_tree G q c_loop α = 0 := by
  unfold IsUnifiedBringFixedPoint unifiedBringCubic
  rw [div_eq_iff hα]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h


end UnifiedGaugeFixedPoint
end BringSchwingerNormalizationDerivation
end QOU.Archimedean

import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.UnifiedSpecializesToEwFixedPoint
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import Mathlib.Tactic
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal

/-!
# `BringSchwingerNormalizationDerivationReal`, step 9 of 9: `unified_gauge_fixed_point_cubic_and_pi_free_ratio`

Split from `QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 unified_gauge_fixed_point_cubic_and_pi_free_ratio
-/


namespace QOU.Archimedean


namespace BringSchwingerNormalizationDerivation

open QOU.QInteger (qIntBal)
open QOU.StandardModel (ewBringZeroMode ewBringZeroMode_eq_one_div_pi
  ewSeifertGenusSum ewSeifertGenusSum_eq_six ewHabiroNorm
  ewFixedPointConst ewDressedTreeComplexity IsElectroweakVevFixedPoint
  ewFixedPointCubic)

section UnifiedGaugeFixedPoint


/-- **Conditional Unified Fixed-Point & Single-Period Theorem (`§3b-cond`)**:
Under `[UnifiedGaugeFixedPointHomologyClass s T_tree G q c_loop α]`, `α` is a root of the
characteristic cubic `unifiedBringCubic s T_tree G q c_loop α = 0`, and the ratio of the
one-loop normalization `habiroNorm q` to the sector's Bring zero-mode `(2 * G) / bringSurfaceArea`
is the `π`-free rational expression `3 * (q + q⁻¹) / (4 * G)`. -/
theorem unified_gauge_fixed_point_cubic_and_pi_free_ratio (s T_tree G q c_loop α : ℝ)
    [inst : UnifiedGaugeFixedPointHomologyClass s T_tree G q c_loop α] :
    unifiedBringCubic s T_tree G q c_loop α = 0 ∧
    habiroNorm q / ((2 * G) / bringSurfaceArea) = 3 * (q + q⁻¹) / (4 * G) := by
  refine ⟨?_, ?_⟩
  · have hα : α ≠ 0 := ne_of_gt inst.alpha_pos
    exact (unifiedBringFixedPoint_iff_cubic s T_tree G q c_loop α hα).mp inst.self_consistent
  · have hG : G ≠ 0 := ne_of_gt inst.genus_pos
    exact habiroNorm_div_general_bringZeroMode q G hG


end UnifiedGaugeFixedPoint
end BringSchwingerNormalizationDerivation
end QOU.Archimedean

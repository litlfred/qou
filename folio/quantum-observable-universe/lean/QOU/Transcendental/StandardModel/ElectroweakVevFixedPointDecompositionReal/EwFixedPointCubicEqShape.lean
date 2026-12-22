import QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal.LoopSignBothImp
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal

/-!
# `ElectroweakVevFixedPointDecompositionReal`, step 2 of 4: `ewFixedPointCubic_eq_shape`

Split from `QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ewFixedPointCubic_eq_shape
-/

set_option autoImplicit false
namespace QOU.StandardModel.EwVevDecomposition
open QOU.Archimedean (gaussBonnetArea firstBetti bringZeroModeValue)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm IsUnifiedBringFixedPoint)

theorem ewFixedPointCubic_eq_shape (q α : ℝ) :
    ewFixedPointCubic q α =
      ewShapeCubic (ewFixedPointConst q) (ewHabiroNorm q) (ewLoopContraction q) α := by
  have hh : ewHabiroNorm q = ewHabiroNormP Real.pi q := by
    unfold ewHabiroNorm ewHabiroNormP
    rw [Ring.inverse_eq_inv', div_eq_mul_inv]
  have hc : ewFixedPointConst q = ewFixedPointConstP Real.pi q := by
    unfold ewFixedPointConst ewFixedPointConstP
    rw [ewBringZeroMode_eq_one_div_pi, (show ewBringZeroModeP Real.pi = 1 / Real.pi by rw [ewBringZeroModeP_eq_inverse _ (isUnit_iff_ne_zero.mpr two_ne_zero) (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  have hcub : ewFixedPointCubic q α = ewFixedPointCubicP Real.pi q α := by
    unfold ewFixedPointCubic ewFixedPointCubicP
    rw [hc, hh]
  rw [hcub, hc, hh]
  exact ewFixedPointCubicP_eq_shape Real.pi q α
end QOU.StandardModel.EwVevDecomposition

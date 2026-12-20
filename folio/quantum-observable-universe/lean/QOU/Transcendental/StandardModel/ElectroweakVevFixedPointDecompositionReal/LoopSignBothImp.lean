import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal

/-!
# `ElectroweakVevFixedPointDecompositionReal`, step 1 of 4: `loop_sign_both_imp`

Split from `QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 loop_sign_both_imp
-/

set_option autoImplicit false
namespace QOU.StandardModel.EwVevDecomposition
open QOU.Archimedean (gaussBonnetArea firstBetti bringZeroModeValue)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm IsUnifiedBringFixedPoint)

theorem loop_sign_both_imp (T G q c α : ℝ) (hα : α ≠ 0) (hH : habiroNorm q ≠ 0)
    (hm : IsUnifiedBringFixedPoint (-1) T G q c α)
    (hp : IsUnifiedBringFixedPoint 1 T G q c α) : c * α = 1 := by
  unfold IsUnifiedBringFixedPoint at hm hp
  have h0 : 2 * α * habiroNorm q * (1 - c * α) = 0 := by linear_combination hm - hp
  have h2 : (2 : ℝ) * α * habiroNorm q ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) hα) hH
  rcases mul_eq_zero.mp h0 with h | h
  · exact absurd h h2
  · linarith
end QOU.StandardModel.EwVevDecomposition

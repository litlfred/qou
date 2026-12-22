import QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.StandardModel.ElectroweakVevFixedPointDecomposition
import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal

/-!
# `ElectroweakVevFixedPointDecompositionReal`, step 4 of 4: `ew_vev_unique_in_window`

Split from `QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ew_vev_unique_in_window
-/

set_option autoImplicit false
namespace QOU.StandardModel.EwVevDecomposition
open QOU.Archimedean (gaussBonnetArea firstBetti bringZeroModeValue)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (habiroNorm IsUnifiedBringFixedPoint)

theorem ew_vev_unique_in_window (q α_v : ℝ) [inst : ElectroweakVevFixedPointClass q α_v]
    (hT : 0 < ewFixedPointConst q)
    (hHT : 12 * ewLoopContraction q * ewHabiroNorm q + 4 * ewHabiroNorm q * ewFixedPointConst q <
      (ewFixedPointConst q) ^ 3)
    (hH : 0 ≤ ewHabiroNorm q) (hwin : α_v < 2 / ewFixedPointConst q) (β : ℝ)
    (hβ : β ∈ Set.Ioo 0 (2 / ewFixedPointConst q)) (hPβ : ewFixedPointCubic q β = 0) :
    β = α_v := by
  have hroot := (ew_vev_is_fixed_point_root q α_v).1
  rw [ewFixedPointCubic_eq_shape] at hroot hPβ
  obtain ⟨γ, _, huniq⟩ :=
    ewShapeCubic_existsUnique_root hT hH (ewLoopContraction_nonneg q) hHT
  have e1 := huniq β ⟨hβ, hPβ⟩
  have e2 := huniq α_v ⟨⟨inst.alpha_v_pos, hwin⟩, hroot⟩
  rw [e1, e2]
end QOU.StandardModel.EwVevDecomposition

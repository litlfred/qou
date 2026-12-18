import QOU.Transcendental.StandardModel.ElectroweakBringSchwingerBridgeReal.EwFixedPointIffCubic

/-!
# Real (`p = Real.pi`) Specialization of `QOU.StandardModel.ElectroweakBringSchwingerBridge`

Archimedean (`ℝ`) fixed-point quantities (`ewBringZeroMode = 1/π`, `ewFixedPointConst`,
`ewHabiroNorm`, `IsElectroweakVevFixedPoint`, `ewFixedPointCubic`, `ElectroweakVevFixedPointClass`)
instantiated at `p = Real.pi` behind the `QOU/Transcendental/` boundary (`epic qou-dk7p`).

The earlier steps of this file are a chain of modules under `ElectroweakBringSchwingerBridgeReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 ew_vev_is_fixed_point_root (π enters as the Gauss–Bonnet area of Σ₄, a geometric step)
-/
set_option autoImplicit false

namespace QOU.StandardModel

open QOU.Archimedean (bringZeroModeValue gaussBonnetArea bringSurfaceArea
  bringSurfaceArea_eq_gaussBonnet)
open QOU.QInteger (qIntBal)

/-- Conjecture carrier (`§3b-cond`, NO instance) on `ℝ`. -/
class ElectroweakVevFixedPointClass (q α_v : ℝ) : Prop where
  alpha_v_pos : 0 < α_v
  fixed_point : IsElectroweakVevFixedPoint q α_v

theorem ew_vev_is_fixed_point_root (q α_v : ℝ)
    [inst : ElectroweakVevFixedPointClass q α_v] :
    ewFixedPointCubic q α_v = 0 ∧
    ewFixedPointConst q = ewDressedTreeComplexity q + 1 / Real.pi := by
  refine ⟨(ewFixedPoint_iff_cubic q α_v inst.alpha_v_pos.ne').mp inst.fixed_point, ?_⟩
  unfold ewFixedPointConst
  rw [ewBringZeroMode_eq_one_div_pi]

end QOU.StandardModel

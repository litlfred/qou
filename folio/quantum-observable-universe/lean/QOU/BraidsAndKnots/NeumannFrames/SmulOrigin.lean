import QOU.Core.SlTwoEntries
import QOU.Core.PoincareOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# The image of the base point
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem smul_origin (g : SL2C) : g • origin = (rowNorm g)⁻¹ • originNum g :=
  (mobiusSMul_of_mem (show origin ∈ upperHalfSpace by simp [origin, upperHalfSpace])).trans (poincareExt_origin g)

theorem neg_smul_origin (g : SL2C) : (-g) • origin = g • origin := by
  have h : (g⁻¹ * -g) • origin = origin := by
    rw [mul_neg, inv_mul_cancel, smul_origin]
    funext i
    fin_cases i <;> simp [rowNorm, originNum, origin]
  calc (-g) • origin = g • ((g⁻¹ * -g) • origin) := by rw [← mul_smul, mul_inv_cancel_left]
    _ = _ := by rw [h]

end QOU.HyperbolicVolume.Neumann

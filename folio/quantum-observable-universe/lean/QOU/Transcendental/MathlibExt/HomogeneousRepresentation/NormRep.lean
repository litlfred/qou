import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Function.LpSpace.DomAct.Continuous
import Mathlib.MeasureTheory.Integral.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 1 of 19: `norm_rep`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.norm_rep`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory DomMulAct
open scoped ENNReal InnerProductSpace

variable {G Y E : Type*} [Group G] [MeasurableSpace Y] [MulAction G Y] {ν : Measure Y}
variable [SMulInvariantMeasure G Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

variable [MeasurableSpace G] [MeasurableSMul G Y]

variable (G E ν p) in
/-- The representation of `G` on `Lᵖ(Y)` by `(π(g) F)(y) = F(g⁻¹ y)`; the formula for
almost every `y` is `MeasureTheory.smul_Lp_ae_eq`. -/
noncomputable def rep : G →* (Lp E p ν →L[ℝ] Lp E p ν) where
  toFun g :=
    { toFun := fun F => mk g⁻¹ • F
      map_add' := fun F F' => smul_add _ F F'
      map_smul' := fun c F => smul_comm _ c F
      cont := continuous_const_smul _ }
  map_one' := ContinuousLinearMap.ext fun F => by
    change mk (1 : G)⁻¹ • F = F
    rw [inv_one, mk_one, one_smul]
  map_mul' g h := ContinuousLinearMap.ext fun F => by
    change mk (g * h)⁻¹ • F = mk g⁻¹ • mk h⁻¹ • F
    rw [mul_inv_rev, mk_mul, mul_smul]

/-- The representation is by isometries. -/
theorem norm_rep (g : G) (F : Lp E p ν) : ‖rep G E ν p g F‖ = ‖F‖ := norm_smul_Lp _ _

end MathlibExt.HomogeneousRepresentation

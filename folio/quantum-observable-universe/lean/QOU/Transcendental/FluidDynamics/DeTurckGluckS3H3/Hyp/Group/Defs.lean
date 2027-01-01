import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.DeTurckGluck

/-!
# Hyperbolic 3-space as a group: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

/-- The product: the maps `w ↦ z + t w` are composed. -/
@[simps] noncomputable instance instMul : Mul H3 := ⟨fun x y => ⟨x.z + x.t * y.z, x.t * y.t, mul_pos x.pos y.pos⟩⟩

/-- The base point `i` is the identity. -/
@[simps] noncomputable instance instOne : One H3 := ⟨⟨0, 1, one_pos⟩⟩

/-- The inverse map. -/
@[simps] noncomputable instance instInv : Inv H3 := ⟨fun x => ⟨-(x.t⁻¹ : ℝ) * x.z, x.t⁻¹, inv_pos.2 x.pos⟩⟩

noncomputable instance : Group H3 where
  mul_assoc x y z := H3.ext (by change (x.z + x.t * y.z) + ((x.t * y.t : ℝ) : ℂ) * z.z = x.z + x.t * (y.z + y.t * z.z); push_cast; ring)
    (mul_assoc _ _ _)
  one_mul x := H3.ext (by change (0 : ℂ) + ((1 : ℝ) : ℂ) * x.z = x.z; simp) (one_mul _)
  mul_one x := H3.ext (by change x.z + x.t * (0 : ℂ) = x.z; simp) (mul_one _)
  inv_mul_cancel x := H3.ext (by
    change -((x.t⁻¹ : ℝ) : ℂ) * x.z + ((x.t⁻¹ : ℝ) : ℂ) * x.z = 0; ring) (inv_mul_cancel₀ x.pos.ne')

end QOU.FluidDynamics.H3

import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.VolApply

/-!
# The 3-sphere as the group of unit quaternions: structure

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

instance : vol.IsMulLeftInvariant where
  map_mul_left_eq_self h := by
    refine Measure.ext fun s hs => ?_
    have hc : Continuous fun x : S3 => h * x := continuous_const.mul continuous_id
    rw [Measure.map_apply hc.measurable hs, vol_apply (hc.measurable hs), vol_apply hs]
    conv_rhs => rw [← (leftL h).measurePreserving.measure_preimage_emb (leftL h).toHomeomorph.measurableEmbedding]
    congr 2
    ext x
    constructor
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, rfl⟩
      exact ⟨r, hr, _, ⟨h * y, hy, rfl⟩, ((leftL h).map_smul r y.v).symm⟩
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, e⟩
      refine ⟨r, hr, _, ⟨h⁻¹ * y, by simpa using hy, rfl⟩, (leftL h).injective ?_⟩
      rw [← e]
      refine ((leftL h).map_smul r _).trans ?_
      change r • (h * (h⁻¹ * y)).v = r • y.v
      rw [mul_inv_cancel_left]

end QOU.FluidDynamics.S3

import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.ContinuousQm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure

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

instance : IsTopologicalGroup S3 where
  continuous_mul := isEmbedding_v.continuous_iff.2 (continuous_qm.comp
    ((isEmbedding_v.continuous.comp continuous_fst).prodMk (isEmbedding_v.continuous.comp continuous_snd)))
  continuous_inv := isEmbedding_v.continuous_iff.2 (by
    have : Continuous qconj :=
      (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)
    exact this.comp isEmbedding_v.continuous)

instance : CompactSpace S3 := isClosedEmbedding_toSphere.compactSpace

instance : SecondCountableTopology S3 := isEmbedding_v.secondCountableTopology

end QOU.FluidDynamics.S3

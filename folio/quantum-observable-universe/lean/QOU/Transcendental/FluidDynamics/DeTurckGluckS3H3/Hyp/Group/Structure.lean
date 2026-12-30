import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.ContinuousT
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.ContinuousZ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Defs

/-!
# Hyperbolic 3-space as a group: structure

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

instance : IsTopologicalGroup H3 where
  continuous_mul := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have h1 := continuous_z.comp (continuous_fst (X := H3) (Y := H3))
    have h2 := continuous_z.comp (continuous_snd (X := H3) (Y := H3))
    have h3 := continuous_t.comp (continuous_fst (X := H3) (Y := H3))
    have h4 := continuous_t.comp (continuous_snd (X := H3) (Y := H3))
    exact (h1.add ((Complex.continuous_ofReal.comp h3).mul h2)).prodMk (h3.mul h4))
  continuous_inv := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have h := continuous_t.inv₀ fun x => x.pos.ne'
    exact ((Complex.continuous_ofReal.comp h).neg.mul continuous_z).prodMk h)

instance : SecondCountableTopology H3 := isOpenEmbedding_coords.isEmbedding.secondCountableTopology

instance : LocallyCompactSpace H3 := isOpenEmbedding_coords.locallyCompactSpace

end QOU.FluidDynamics.H3

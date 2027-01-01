import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `ne_opp_nhds`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `ne_opp_nhds`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma ne_opp_nhds : ∀ᶠ z in 𝓝[≠] (1 : S3), z ≠ 1 ∧ z ≠ opp := by
  have h : (1 : S3) ≠ opp := fun e => by
    have := congrArg (fun z : S3 => re z) e
    simp [re, opp, one_v] at this
    norm_num at this
  exact eventually_mem_nhdsWithin.and (nhdsWithin_le_nhds (isOpen_compl_singleton.mem_nhds h))

end QOU.FluidDynamics.S3

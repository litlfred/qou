import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas.Defs

/-!
# The linking integrals on the 3-sphere: `dot4_lt_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas`.

Archimedean step: T2 `dot4_lt_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology

namespace QOU.FluidDynamics.S3

lemma dot4_lt_one {x y : S3} (h : x ≠ y) : dot4 x.v y.v < 1 := by
  have := one_sub_pos (dot4_v x) (dot4_v y) (v_ne h.symm); linarith

end QOU.FluidDynamics.S3

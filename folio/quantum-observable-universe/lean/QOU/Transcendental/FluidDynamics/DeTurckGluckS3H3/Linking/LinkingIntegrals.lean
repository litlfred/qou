import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereFormulas
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint

/-!
# DeTurck–Gluck, Theorem 1: proof: `linkingIntegrals`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking`.

Archimedean step: T2 `linkingIntegrals`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open Set

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 1.**

Cited result: 0406276v1#theorem:1 -/
theorem linkingIntegrals : LinkingIntegrals :=
  ⟨fun _ _ _ _ hγ hη hd _ h1 h2 => ⟨S3.link_leftInt hγ hη hd h1 h2, S3.link_parInt hγ hη hd h1 h2⟩,
    fun _ _ _ _ hγ hη hd => H3.link_parInt hγ hη hd⟩

end QOU.FluidDynamics.DeTurckGluck

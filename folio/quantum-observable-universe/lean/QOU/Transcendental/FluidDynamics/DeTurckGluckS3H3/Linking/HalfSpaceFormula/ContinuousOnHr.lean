import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation

/-!
# The linking integral in hyperbolic 3-space: `continuousOn_hr`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `continuousOn_hr`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {x y a b : P → Fin 3 → ℝ}

lemma continuousOn_hr (hx : ContinuousOn x S) (hy : ContinuousOn y S) : ContinuousOn (fun q => hr (x q) (y q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  exact (((((hx' 0).sub (hy' 0)).pow 2).add (((hx' 1).sub (hy' 1)).pow 2)).add (((hx' 2).sub (hy' 2)).pow 2)).sqrt

end Cont

end QOU.FluidDynamics.H3

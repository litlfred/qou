import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousDet4

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `continuousOn_det4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `continuousOn_det4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {z u v w z' u' v' w' : P → E4}

lemma continuousOn_det4 (hz : ContinuousOn z S) (hu : ContinuousOn u S) (hv : ContinuousOn v S) (hw : ContinuousOn w S) :
    ContinuousOn (fun q => det4 (z q) (u q) (v q) (w q)) S :=
  continuous_det4.comp_continuousOn (f := fun q => (z q, u q, v q, w q)) (hz.prodMk (hu.prodMk (hv.prodMk hw)))

end Cont

end QOU.FluidDynamics.S3

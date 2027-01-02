import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousDot4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.ContinuousOnDet4

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `continuousOn_ang`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `continuousOn_ang`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {z u v w z' u' v' w' : P → E4}

lemma continuousOn_ang (hz : ContinuousOn z S) (hu : ContinuousOn u S) (hv : ContinuousOn v S) (hw : ContinuousOn w S)
    (h0 : ∀ q ∈ S, z q ≠ 0) : ContinuousOn (fun q => ang (z q) (u q) (v q) (w q)) S :=
  (continuousOn_det4 hz hu hv hw).div ((continuous_dot4.comp_continuousOn (f := fun q => (z q, z q)) (hz.prodMk hz)).pow 2)
    fun q hq => pow_ne_zero 2 (dot4_self_ne (h0 q hq))

end Cont

end QOU.FluidDynamics.S3

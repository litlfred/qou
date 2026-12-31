import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.TripleComp
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.TripleSubSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.TripleSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.HasDerivAtInvSin
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.QuadInt2Eq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.GradDistEq

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `parIntegrand_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `parIntegrand_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

/-- The integrand with parallel transport. -/
lemma parIntegrand_eq (u v : T3) :
    triple (transport y x u) v (deriv (fun α => (π - α) * (sin α)⁻¹) (dist x y) • gradDist x y) =
      2 * (quadInt₂ (dot4 x.v y.v) * -det4 x.v y.v (frame x.v u) (frame y.v v)) := by
  have hs := sin_dist_pos h h'
  have e : triple (transport y x u) v (-comp y.v x.v) = det4 x.v y.v (frame x.v u) (frame y.v v) := by
    rw [transport_apply h', ambient_apply, map_sub, map_smul, map_add, comp_self, add_zero, triple_sub_smul]
    conv_lhs => rw [← comp_frame y.norm_v v]
    rw [triple_comp, dot4_v]; ring
  rw [gradDist_eq h', (hasDerivAt_inv_sin hs.ne').deriv, triple_smul, triple_smul, e, quadInt₂_eq h h']
  field_simp
  ring

end Generic

end QOU.FluidDynamics.S3

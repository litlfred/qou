import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.TripleSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.TripleNeg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Dot4Frame
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Det4Frame2
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.HasDerivAtCotInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.QuadIntEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.QuadInt2Eq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.GradDistEq

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `leftIntegrand_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `leftIntegrand_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

/-- The integrand with left translation. -/
lemma leftIntegrand_eq (u v : T3) :
    triple u v (deriv (fun α => (π - α) * cot α) (dist x y) • gradDist x y) =
      inner ℝ u v + 2 * (quadInt₂ (dot4 x.v y.v) * -det4 x.v y.v (frame x.v u) (frame y.v v)) +
        (2 * quadInt₂ (dot4 x.v y.v) * (dot4 (frame x.v u) y.v * dot4 x.v (frame y.v v)) +
          quadInt (dot4 x.v y.v) * dot4 (frame x.v u) (frame y.v v)) := by
  have hs := (sin_dist_pos h h').ne'
  have hc : dot4 x.v y.v = cos (dist x y) := by rw [cos_dist, dot4_eq]
  have hcs := cos_sq_add_sin_sq (dist x y)
  rw [gradDist_eq h', (hasDerivAt_cot_inv hs).deriv, triple_smul, triple_smul, triple_neg, det4_frame₂, dot4_frame, dot4_v, dot4_v,
    quadInt₂_eq h h', quadInt_eq h h', hc]
  have e : cos (dist x y) ^ 2 = 1 - sin (dist x y) ^ 2 := by linarith
  generalize triple u v (comp y.v x.v) = τ
  generalize (inner ℝ u v : ℝ) = i
  generalize dot4 (frame x.v u) y.v * dot4 x.v (frame y.v v) = j
  field_simp
  ring_nf
  simp only [show cos (dist x y) ^ 3 = cos (dist x y) * (1 - sin (dist x y) ^ 2) by rw [← e]; ring, e]
  ring

end Generic

end QOU.FluidDynamics.S3

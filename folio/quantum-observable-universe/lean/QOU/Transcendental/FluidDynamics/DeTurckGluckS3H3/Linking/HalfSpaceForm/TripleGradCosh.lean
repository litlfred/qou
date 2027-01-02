import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `triple_gradCosh`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `triple_gradCosh`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- The integrand in coordinates, with the gradient of `cosh d`. -/
lemma triple_gradCosh (x y : H3) (a b : T3) :
    triple (transport y x (x.t⁻¹ • a)) (y.t⁻¹ • b) (gradCosh x y) =
      (((coord y 0 - coord x 0) * a 0 + (coord y 1 - coord x 1) * a 1) * ((coord y 0 - coord x 0) * b 1 - (coord y 1 - coord x 1) * b 0) +
          ((coord y 0 - coord x 0) * b 0 + (coord y 1 - coord x 1) * b 1) *
            ((coord y 0 - coord x 0) * a 1 - (coord y 1 - coord x 1) * a 0) +
          (coord y 2 ^ 2 - coord x 2 ^ 2) * (a 0 * b 1 - a 1 * b 0) +
          2 * coord y 2 * (b 2 * ((coord y 0 - coord x 0) * a 1 - (coord y 1 - coord x 1) * a 0)) -
          2 * coord x 2 * (a 2 * ((coord y 0 - coord x 0) * b 1 - (coord y 1 - coord x 1) * b 0))) / (2 * x.t ^ 2 * y.t ^ 2) := by
  have hx := x.pos.ne'
  have hy := y.pos.ne'
  have hD : ‖axis x y‖ ^ 2 = (y.z.re - x.z.re) ^ 2 + (y.z.im - x.z.im) ^ 2 + (x.t + y.t) ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]
    simp [axis, pos', e]; ring
  have h0 : (y.z.re - x.z.re) ^ 2 + (y.z.im - x.z.im) ^ 2 + (x.t + y.t) ^ 2 ≠ 0 := by
    have := add_pos x.pos y.pos; positivity
  rw [transport_apply, gradCosh, hD]
  simp only [flip, S3.inner3]
  simp [triple, axis, pos', e, coord]
  field_simp
  ring

end QOU.FluidDynamics.H3

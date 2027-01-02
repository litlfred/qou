import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.DhfAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.TripleGradCosh

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `parIntegrand_sub_gauss`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `parIntegrand_sub_gauss`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- **The integrand of the linking integral in hyperbolic space** is Gauss's integrand and two derivatives. -/
theorem parIntegrand_sub_gauss {x y : H3} (h : x ≠ y) (a b : T3) :
    triple (transport y x (x.t⁻¹ • a)) (y.t⁻¹ • b) (deriv (fun α => (sinh α)⁻¹) (dist x y) • gradDist x y) =
      4 * π * gauss (coord x) (coord y) a b - (dhf (coord x) (coord y) a b + dhf (coord y) (coord x) b a) := by
  have hx := x.pos
  have hy := y.pos
  have hs : 0 < sinh (dist x y) := sinh_pos_iff.2 (dist_pos.2 h)
  have hne : coord x ≠ coord y := fun e => h (by
    have e0 := congrFun e 0
    have e1 := congrFun e 1
    have e2 := congrFun e 2
    simp only [coord] at e0 e1 e2
    exact H3.ext (Complex.ext e0 e1) e2)
  have pr := hr_pos hne
  have pR : 0 < hR (coord x) (coord y) := hR_pos hx hy
  have er := hr_sq (coord x) (coord y)
  have eR := hR_sq (coord x) (coord y)
  have er' : hr (coord x) (coord y) ^ 2 = ‖x.z - y.z‖ ^ 2 + (x.t - y.t) ^ 2 := by
    rw [er, Complex.sq_norm, Complex.normSq_apply]; simp [coord]; ring
  have eR' : hR (coord x) (coord y) ^ 2 = hr (coord x) (coord y) ^ 2 + 4 * x.t * y.t := by
    rw [er, eR]; simp [coord]; ring
  have hc : cosh (dist x y) = (hr (coord x) (coord y) ^ 2 + hR (coord x) (coord y) ^ 2) / (4 * x.t * y.t) := by
    rw [cosh_dist, eR', ← er']; field_simp; ring
  have hsh : sinh (dist x y) = hr (coord x) (coord y) * hR (coord x) (coord y) / (2 * x.t * y.t) := by
    refine (pow_left_inj₀ hs.le (by positivity) two_ne_zero).1 ?_
    rw [sinh_sq, hc, div_pow, mul_pow, eR']; field_simp; linear_combination (-16) * hr (coord x) (coord y) ^ 2 * eR'
  have hd : deriv (fun α => (sinh α)⁻¹) (dist x y) = -cosh (dist x y) / sinh (dist x y) ^ 2 :=
    ((hasDerivAt_sinh _).inv hs.ne').deriv
  have hg : gauss (coord x) (coord y) a b = (4 * π)⁻¹ * (((coord x 0 - coord y 0) * (a 1 * b 2 - a 2 * b 1) +
      (coord x 1 - coord y 1) * (a 2 * b 0 - a 0 * b 2) + (coord x 2 - coord y 2) * (a 0 * b 1 - a 1 * b 0)) / hr (coord x) (coord y) ^ 3) := by
    have en : nrm (coord x - coord y) = hr (coord x) (coord y) := by
      rw [nrm, EuclideanSpace.norm_eq, hr, Fin.sum_univ_three]; simp
    simp only [gauss, bsK, smul_dotProduct, smul_eq_mul, en]
    simp only [cross_apply, dotProduct, Fin.sum_univ_three]
    simp
    ring
  have t1 : ∀ (k : ℝ) (u v w : T3), triple u v (k • w) = k * triple u v w := fun k u v w => by simp [triple]; ring
  rw [dhf_add hne hx hy, gradDist, norm_gradCosh, t1, t1, triple_gradCosh, hd, hc, hsh, hg]
  generalize hr (coord x) (coord y) = r at *
  generalize hR (coord x) (coord y) = R at *
  field_simp
  ring

end QOU.FluidDynamics.H3

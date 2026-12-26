import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.BfLiftBSome
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs

/-!
# Turning in a moving plane: `nu_mul_conj_re`

A step of `PlaneTurn.lean`.

Archimedean step: T3 nu_mul_conj_re
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- The scalar product of two normals at a common point of the circles. -/
theorem nu_mul_conj_re {P Q : ℝ × ℂ × ℝ} {z : ℂ} (hP : Bf P (liftB (some z)) = 0)
    (hQ : Bf Q (liftB (some z)) = 0) : (nu P z * conj (nu Q z)).re = -Bf P Q := by
  have h1 := Bf_liftB_some P z
  have h2 := Bf_liftB_some Q z
  rw [hP] at h1
  rw [hQ] at h2
  simp only [nu, Bf, Complex.mul_re, Complex.sub_re, Complex.sub_im, Complex.conj_re,
    Complex.conj_im, Complex.im_ofReal_mul, Complex.ofReal_re, Complex.ofReal_im]
  linear_combination (-Q.2.2 / 2) * h1 - P.2.2 / 2 * h2

end QOU.HyperbolicVolume.IdealSchlafli

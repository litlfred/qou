import QOU.Transcendental.HyperbolicVolume.Cusped.Horofunction

/-!
# Horofunctions in the upper half space

Archimedean step: T3 two_mul_Bf_liftB
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- The pairing of an ideal point with a point of the upper half space. -/
theorem two_mul_Bf_liftB (b : Option ℂ) (y : H3) : 2 * Bf (liftB b) (hypVec y) =
    (match b with | none => 1 | some w => ‖w - y.z‖ ^ 2 + y.t ^ 2) / y.t := by
  have := y.pos
  cases b with
  | none => simp only [Bf, liftB, hypVec, liftH, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; simp; ring
  | some w =>
    simp only [Bf, liftB, hypVec, liftH, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re,
      Complex.smul_im, sq_norm_eq, Complex.sub_re, Complex.sub_im]
    field_simp; ring

end QOU.HyperbolicVolume

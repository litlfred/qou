import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point: `d4_liftB`

A step of `FrameOrient.lean`.

Archimedean step: T3 d4_liftB
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

/-- The orientation of two circles at a common point `z`. -/
theorem d4_liftB (P P' : ℝ × ℂ × ℝ) (z w : ℂ) (h : Bf P (liftB (some z)) = 0)
    (h' : Bf P' (liftB (some z)) = 0) : d4 P P' (liftB (some z)) (liftB (some w)) =
      ((z.re - w.re) ^ 2 + (z.im - w.im) ^ 2) * (nu P z * conj (nu P' z)).im := by
  have h1 := Bf_liftB_some P z
  have h2 := Bf_liftB_some P' z
  rw [h] at h1
  rw [h'] at h2
  have e1 : P.1 = 2 * (P.2.1.re * z.re + P.2.1.im * z.im) - P.2.2 * (z.re ^ 2 + z.im ^ 2) := by
    linarith
  have e2 : P'.1 = 2 * (P'.2.1.re * z.re + P'.2.1.im * z.im) - P'.2.2 * (z.re ^ 2 + z.im ^ 2) := by
    linarith
  simp only [d4, nu, liftB, Complex.sq_norm, Complex.normSq_apply, Complex.mul_im, Complex.mul_re,
    Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im, Complex.ofReal_re,
    Complex.ofReal_im]
  rw [e1, e2]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

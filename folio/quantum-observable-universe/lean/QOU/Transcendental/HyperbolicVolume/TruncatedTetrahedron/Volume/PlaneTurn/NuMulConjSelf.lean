import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuMulConjRe

/-!
# Turning in a moving plane: `nu_mul_conj_self`

A step of `PlaneTurn.lean`.

Archimedean step: T3 nu_mul_conj_self
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

theorem nu_mul_conj_self {P : ℝ × ℂ × ℝ} (h1 : Bf P P = -1) {z : ℂ}
    (hP : Bf P (liftB (some z)) = 0) : nu P z * conj (nu P z) = 1 := by
  apply Complex.ext
  · rw [nu_mul_conj_re hP hP, h1]; simp
  · simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.one_im]; ring

end QOU.HyperbolicVolume.IdealSchlafli

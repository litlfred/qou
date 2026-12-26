import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point: `d4_pair`

A step of `FrameOrient.lean`.

Archimedean step: T3 d4_pair
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

theorem d4_pair (A B C D : ℝ × ℂ × ℝ) (a b c d a' b' c' d' s : ℝ) :
    d4 (a • A + b • B + c • C + d • D) (a' • A + b' • B + c' • C + d' • D) (C + s • D)
      (D + s • C) = (1 - s ^ 2) * (a * b' - b * a') * d4 A B C D := by
  simp only [d4, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture

/-!
# The faces and the vertices are bases: `d4_comb`

A step of `FrameBasis.lean`.

Archimedean step: T3 d4_comb
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem d4_comb (A B C E : ℝ × ℂ × ℝ) (r n a b c : ℝ) :
    d4 A B C (r • (n • E + a • A + b • B + c • C)) = r * n * d4 A B C E := by
  simp only [d4, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

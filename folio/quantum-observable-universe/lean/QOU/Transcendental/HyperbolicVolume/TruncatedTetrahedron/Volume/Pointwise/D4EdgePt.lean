import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs

/-!
# The truncated tetrahedron as a sum of signed cones: `d4_edgePt`

A step of `Pointwise.lean`.

Archimedean step: T3 d4_edgePt
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem d4_edgePt (A B C : ℝ × ℂ × ℝ) (a b : Fin 4) :
    d4 A B C (edgePt K s (a, b)) = d4 A B C (K a) + s a b * d4 A B C (K b) := by
  simp only [d4, edgePt, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

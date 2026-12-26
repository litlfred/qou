import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs

/-!
# The truncated tetrahedron as a sum of signed cones: `apex_line`

A step of `Pointwise.lean`.

Archimedean step: T3 apex_line
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem apex_line (p : H3) (i j : Fin 4) :
    apex K s q p (.inl i) (.inr (i, j)) (.inr (j, i)) = 0 ∧
      apex K s q p (.inl i) (.inr (j, i)) (.inl j) = 0 := by
  constructor <;>
  · refine coneSign_eq_zero ?_ p
    simp only [det4, d4, pts, Sum.elim_inl, Sum.elim_inr, edgePt, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
      Prod.smul_snd, smul_eq_mul, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

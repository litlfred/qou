import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.NormExpNegLt

/-!
# Uniform asymptotics of the infinite product: `norm_half_lt`

A step of `QPochAsymptotics`.

Archimedean step: T3 norm_half_lt
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem norm_half_lt {h x : ℂ} (hh : 0 < h.re) (hx : ‖x‖ ≤ 1) : ‖x * exp (-(h / 2))‖ < 1 := by
  have : 0 < (h / 2).re := by simp; linarith
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) hx).trans_lt (norm_exp_neg_lt this)

end MathlibExt.FigureEightGrowth

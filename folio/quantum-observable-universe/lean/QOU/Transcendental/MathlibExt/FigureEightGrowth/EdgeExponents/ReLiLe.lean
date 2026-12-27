import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.CLiTwoExpOfReal

/-!
# The exponents on the edges: `reLi_le`

A step of `EdgeExponents`.

Archimedean step: T3 reLi_le
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem reLi_le {t : ℝ} (ht : t ≤ 0) : reLi t ≤ Real.pi ^ 2 / 6 :=
  (re_le_norm _).trans (norm_cLiTwo_le (by rw [norm_exp, Real.exp_le_one_iff]; simpa using ht))

end MathlibExt.FigureEightGrowth

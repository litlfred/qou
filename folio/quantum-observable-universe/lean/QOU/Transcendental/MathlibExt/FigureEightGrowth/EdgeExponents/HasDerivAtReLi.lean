import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ReLiLe

/-!
# The exponents on the edges: `hasDerivAt_reLi`

A step of `EdgeExponents`.

Archimedean step: T3 hasDerivAt_reLi
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem hasDerivAt_reLi {t : ℝ} (ht : t < 0) : HasDerivAt reLi (-Real.log (1 - Real.exp t)) t := by
  have h3 := (hasDerivAt_cLiTwo_exp (w := (t : ℂ)) (by simpa using ht)).comp_ofReal
  have h4 := Complex.reCLM.hasFDerivAt.comp_hasDerivAt t h3
  refine HasDerivAt.congr_deriv (f := reLi) h4 ?_
  have : (1 - exp (t : ℂ)) = ((1 - Real.exp t : ℝ) : ℂ) := by push_cast; rfl
  have h1 : Real.exp t < 1 := Real.exp_lt_one_iff.2 ht
  rw [this, ← Complex.ofReal_log (by linarith)]
  simp

end MathlibExt.FigureEightGrowth

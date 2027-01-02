import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.HasDerivAtReLi

/-!
# The exponents on the edges: `continuousOn_reLi`

A step of `EdgeExponents`.

Archimedean step: T3 continuousOn_reLi
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem continuousOn_reLi : ContinuousOn reLi (Iic 0) := by
  refine Complex.continuous_re.comp_continuousOn (continuousOn_cLiTwo_exp.comp
    Complex.continuous_ofReal.continuousOn fun t ht => ?_)
  simpa using ht

end MathlibExt.FigureEightGrowth

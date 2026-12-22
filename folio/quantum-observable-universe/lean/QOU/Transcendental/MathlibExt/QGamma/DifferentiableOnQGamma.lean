import QOU.Transcendental.MathlibExt.QGamma.QGammaAddOne

/-!
# `QGamma`, step 15 of 16: `differentiableOn_qGamma`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 differentiableOn_qGamma
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem differentiableOn_qGamma (h0 : 0 < q) (h1 : q < 1) :
    DifferentiableOn ℂ (qGamma q) {s | 0 < s.re} := by
  refine DifferentiableOn.congr (f := fun s => (qGammaInv q s)⁻¹) ?_
    fun s hs => qGamma_eq_inv h0 h1 hs
  exact (differentiable_qGammaInv h0 h1).differentiableOn.inv
    fun s hs => right_ne_zero_of_mul_eq_one (qGamma_mul_inv h0 h1 hs)

end MathlibExt.QGamma

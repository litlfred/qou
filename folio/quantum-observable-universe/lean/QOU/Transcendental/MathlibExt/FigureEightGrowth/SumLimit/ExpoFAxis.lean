import QOU.Transcendental.MathlibExt.FigureEightGrowth.ComplexLaplace
import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges

/-!
# The limit of the sum: `expoF_axis`

A step of `SumLimit`.

Archimedean step: T3 expoF_axis
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem expoF_axis (u y : ℝ) : expoF u (y * I) = I * growthG u y := by
  have c : exp (-(y * I) - u) = conj (exp (-u + y * I)) := by
    rw [← Complex.exp_conj]; congr 1
    simp only [map_add, map_mul, map_neg, Complex.conj_ofReal, Complex.conj_I]; ring
  have c2 : exp (y * I - u) = exp (-u + y * I) := by congr 1; ring
  unfold expoF growthG
  rw [c, c2, cLiTwo_conj]
  have := Complex.sub_conj (cLiTwo (exp (-u + y * I)))
  push_cast at this ⊢
  linear_combination -this

end MathlibExt.FigureEightGrowth

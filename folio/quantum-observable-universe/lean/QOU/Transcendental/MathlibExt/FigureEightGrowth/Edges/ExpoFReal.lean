import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.ExistsInterpBound

/-!
# Three edges are negligible: `expoF_real`

A step of `Edges`.

Archimedean step: T3 expoF_real
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem expoF_real (u v : ℝ) : (expoF u v * conj (xiOf u)).re = u * realExpo u v := by
  have e1 : (-(v : ℂ) - u) = ((-v - u : ℝ) : ℂ) := by push_cast; ring
  have e2 : ((v : ℂ) - u) = ((v - u : ℝ) : ℂ) := by push_cast; ring
  have : expoF u v = (realExpo u v : ℂ) := by
    unfold expoF realExpo
    rw [e1, e2, cLiTwo_exp_ofReal, cLiTwo_exp_ofReal]; push_cast; ring
  rw [this, Complex.re_ofReal_mul]; simp; ring

end MathlibExt.FigureEightGrowth

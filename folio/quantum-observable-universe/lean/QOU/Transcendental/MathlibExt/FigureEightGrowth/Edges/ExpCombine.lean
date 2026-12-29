import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.HorizontalExponent

/-!
# Three edges are negligible: `exp_combine`

A step of `Edges`.

Archimedean step: T3 exp_combine
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem exp_combine (n a b c K₁ K₂ : ℝ) (h : a + b ≤ c) (hn : 0 ≤ n) (h1 : 0 ≤ K₁) (h2 : 0 ≤ K₂) :
    K₁ * Real.exp (n * a) * (K₂ * Real.exp (n * b)) ≤ K₁ * K₂ * Real.exp (n * c) := by
  have : K₁ * Real.exp (n * a) * (K₂ * Real.exp (n * b)) = K₁ * K₂ * Real.exp (n * (a + b)) := by
    rw [mul_add, Real.exp_add]; ring
  rw [this]
  have := Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left h hn)
  gcongr

end MathlibExt.FigureEightGrowth

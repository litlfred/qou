import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ReLiMono

/-!
# The exponents on the edges: `sq_lt_two`

A step of `EdgeExponents`.

Archimedean step: T3 sq_lt_two
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- the exponent on the two horizontal edges, up to a factor `u` -/
noncomputable def realExpo (u v : ℝ) : ℝ := u * v + reLi (-v - u) - reLi (v - u)

end MathlibExt.FigureEightGrowth

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ} (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

theorem sq_lt_two {u : ℝ} (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) : u ^ 2 < 2 := by
  have h1 := Real.quadratic_le_exp_of_nonneg hu.le
  have h2 := Real.add_one_le_exp (-u)
  rw [Real.cosh_eq] at hu1
  linarith

end MathlibExt.FigureEightGrowth

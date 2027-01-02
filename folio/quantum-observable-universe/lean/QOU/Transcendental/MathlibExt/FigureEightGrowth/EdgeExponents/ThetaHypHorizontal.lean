import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.RealExpoNonpos

/-!
# The exponents on the edges: `theta_hyp_horizontal`

A step of `EdgeExponents`.

Archimedean step: T3 theta_hyp_horizontal
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ} (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

/-- theta-side hypothesis on the horizontal edges -/
theorem theta_hyp_horizontal {A : ℝ} (h0 : 0 ≤ A) (h1 : A ≤ u) (n : ℤ) :
    (((A : ℂ) + Real.pi * I * (1 - 2 * n)) ^ 2 * conj (xiOf u)).re ≤
      (u * (A ^ 2 - Real.pi ^ 2) + 4 * Real.pi ^ 2 * A) -
        4 * Real.pi ^ 2 * u * ((n : ℝ) ^ 2 - |(n : ℝ)|) := by
  have e : ((A : ℂ) + Real.pi * I * (1 - 2 * n)) = (A : ℂ) + (Real.pi * (1 - 2 * n) : ℝ) * I := by
    push_cast; ring
  have e2 : (((A : ℂ) + Real.pi * I * (1 - 2 * n)) ^ 2 * conj (xiOf u)).re =
      u * (A ^ 2 - (Real.pi * (1 - 2 * n)) ^ 2) + 4 * Real.pi * A * (Real.pi * (1 - 2 * n)) := by
    rw [e]; simp [pow_two, xiOf]; ring
  rw [e2]
  have h : 0 ≤ 4 * Real.pi ^ 2 * (2 * A * n + u * (|(n : ℝ)| - n)) := by
    refine mul_nonneg (by positivity) ?_
    rcases le_total 0 (n : ℝ) with hn | hn
    · rw [abs_of_nonneg hn]; nlinarith
    · rw [abs_of_nonpos hn]; nlinarith [mul_nonneg (sub_nonneg.2 h1) (neg_nonneg.2 hn)]
  nlinarith

end MathlibExt.FigureEightGrowth

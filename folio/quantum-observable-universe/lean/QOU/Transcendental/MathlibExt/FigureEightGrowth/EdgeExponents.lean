import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ThetaHypHorizontal

/-!
# The exponents on the edges

Elementary inequalities for the real dilogarithm, valid for `2 cosh u < 3`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 theta_hyp_right
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ} (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu in
/-- theta-side hypothesis on the right edge -/
theorem theta_hyp_right {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 2 * Real.pi) (n : ℤ) :
    (((u : ℂ) + s * I + Real.pi * I * (1 - 2 * n)) ^ 2 * conj (xiOf u)).re ≤
      (u ^ 3 + 4 * Real.pi ^ 2 * u) - 4 * Real.pi ^ 2 * u * ((n : ℝ) ^ 2 - |(n : ℝ)|) := by
  have e : ((u : ℂ) + s * I + Real.pi * I * (1 - 2 * n)) =
      (u : ℂ) + (s + Real.pi * (1 - 2 * n) : ℝ) * I := by push_cast; ring
  have e2 : (((u : ℂ) + s * I + Real.pi * I * (1 - 2 * n)) ^ 2 * conj (xiOf u)).re =
      u * (u ^ 2 - (s + Real.pi * (1 - 2 * n)) ^ 2) + 4 * Real.pi * u *
          (s + Real.pi * (1 - 2 * n)) := by
    rw [e]; simp [pow_two, xiOf]; ring
  rw [e2]
  have ht : |s - Real.pi| ≤ Real.pi := abs_le.2 ⟨by linarith, by linarith⟩
  have h2 : (s - Real.pi) * n ≤ Real.pi * |(n : ℝ)| := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul]; exact mul_le_mul_of_nonneg_right ht (abs_nonneg _)
  have h3 : 0 ≤ u * ((s - Real.pi) ^ 2 + 4 * Real.pi *
      (Real.pi * |(n : ℝ)| - (s - Real.pi) * n)) := by
    refine mul_nonneg hu.le (add_nonneg (sq_nonneg _) (mul_nonneg (by positivity)
        (sub_nonneg.2 h2)))
  nlinarith

end MathlibExt.FigureEightGrowth

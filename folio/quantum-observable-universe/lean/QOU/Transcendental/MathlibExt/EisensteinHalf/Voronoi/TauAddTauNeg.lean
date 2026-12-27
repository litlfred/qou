import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.IntegralKer

/-!
# Voronoi's formula at spectral parameter ½: `tau_add_tau_neg`

A step of `Voronoi`.

Archimedean step: T2 tau_add_tau_neg
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

/-- The symmetric combination is the error of the trapezoid rule for `2x / (a² + x²)`. -/
theorem tau_add_tau_neg {a : ℂ} (ha : 0 < a.re) (j : ℕ) :
    tau (a + I * j) + tau (-a + I * j) = ker a j / 2 + ker a (j + 1 : ℕ) / 2 -
      ∫ x in (j : ℝ)..(j + 1 : ℕ), ker a x := by
  have h1 := sum_tau ha (j + 1)
  have h2 := sum_tau_neg ha (j + 1)
  rw [Finset.sum_range_succ, sum_tau ha j, Finset.sum_range_succ] at h1
  rw [Finset.sum_range_succ, sum_tau_neg ha j, Finset.sum_range_succ] at h2
  rw [integral_ker ha]
  have hg : ∀ j : ℕ, I / (a + I * j) + I / (-a + I * j) = ker a j := fun j => by
    have h1 : a + I * j ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
    have h2 : -a + I * j ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
    have h3 : (a + I * j) * (-a + I * j) = -(a ^ 2 + j ^ 2) := by
      linear_combination (j : ℂ) ^ 2 * I_sq
    have h4 : a ^ 2 + (j : ℂ) ^ 2 ≠ 0 := fun h => mul_ne_zero h1 h2 (by rw [h3, h, neg_zero])
    rw [ker, div_add_div _ _ h1 h2, h3]
    push_cast
    field_simp
    linear_combination -2 * (j : ℂ) * I_sq
  have a1 := hg j
  have a2 := hg (j + 1)
  push_cast at h1 h2 a1 a2 ⊢
  linear_combination h1 + h2 + a1 / 2 + a2 / 2

end MathlibExt.EisensteinHalf

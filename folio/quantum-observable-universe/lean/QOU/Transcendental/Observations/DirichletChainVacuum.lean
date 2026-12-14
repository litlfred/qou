import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Exact vacuum sum of the Dirichlet chain

Docs: `docs/audits/2026-12-14-casimir-mode-count.md`. The path graph `A_{L-1}` with both
ends held at zero (the fusion graph of `V₁` truncated at `q = e^{iπ/L}`) has Laplacian
eigenvalues `4 sin²(kπ/2L)`, `k = 1, …, L-1`, so mode values `ω_k = 2 sin(kπ/2L)`. Half their
sum is `E(L) = Σ_k sin(kθ)` with `θ = π/(2L)`. This file proves the exact closed form

  `2 sin(θ/2) · Σ_{k=1}^{L-1} sin(kθ) = cos(θ/2) - sin(θ/2)`,

that is `E(L) = (cot(π/4L) - 1)/2`. Its Laurent expansion in `L`,
`2L/π - 1/2 - π/(24L) + O(L⁻³)` (the cotangent series), splits into a bulk term, a
boundary term and the 1+1-dimensional Casimir term. No regulator enters: the sum is
finite. One archimedean statement; no measured value.
-/

namespace QOU.Observations.DirichletChain

open Real Finset

/-- Exact half-sum of the Dirichlet-chain modes. -/
theorem vacuum_sum_closed_form (L : ℕ) (hL : 0 < L) :
    2 * sin (π / (2 * L) / 2) * ∑ i ∈ range (L - 1), sin (((i : ℝ) + 1) * (π / (2 * L)))
      = cos (π / (2 * L) / 2) - sin (π / (2 * L) / 2) := by
  set θ := π / (2 * L) with hθ
  set f : ℕ → ℝ := fun j => cos (((j : ℝ) + 1 / 2) * θ) with hf
  have h : ∀ i : ℕ, 2 * sin (θ / 2) * sin (((i : ℝ) + 1) * θ) = f i - f (i + 1) := by
    intro i
    rw [two_mul_sin_mul_sin, hf]
    simp only
    rw [← cos_neg (θ / 2 - ((i : ℝ) + 1) * θ)]
    push_cast
    congr 1 <;> congr 1 <;> ring
  rw [mul_sum]
  simp_rw [h]
  rw [sum_range_sub']
  have hL1 : ((L - 1 : ℕ) : ℝ) = (L : ℝ) - 1 := by
    rw [Nat.cast_sub (by omega)]; simp
  have hLr : (L : ℝ) ≠ 0 := by exact_mod_cast hL.ne'
  have hend : (((L - 1 : ℕ) : ℝ) + 1 / 2) * θ = π / 2 - θ / 2 := by
    rw [hL1, hθ]; field_simp; ring
  simp only [hf, hend, cos_pi_div_two_sub, Nat.cast_zero, zero_add]
  congr 1
  ring_nf

end QOU.Observations.DirichletChain

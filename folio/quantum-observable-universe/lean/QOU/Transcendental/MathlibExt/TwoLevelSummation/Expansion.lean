import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.AvoidsMidExpansion

/-!
# The first transform and the expansion of the sum

The `q`-Borel transform of the square has the terms `borelTerm`; its transform is `mid`, and `total` is asymptotic to
a power series with an explicit recursion.

Archimedean step: T2 Avoids.total_expansion
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The asymptotic expansion of the sum.** -/
theorem Avoids.total_expansion (H : L.Avoids) (N : ℕ) : ∃ B : ℝ, ∀ w ∈ L.D,
    ‖L.total w - ∑ m ∈ range N, midCoeff (Complex.exp L.ℓ) m * Complex.exp L.ℓ ^ (m * (m - 1) / 2) *
      Complex.exp w ^ m‖ ≤ B * L.kernelNorm w * ‖Complex.exp w‖ ^ N := by
  obtain ⟨b, hb, h⟩ := H.mid_expansion N
  obtain ⟨C, hC⟩ := hb.2
  refine ⟨‖Complex.exp L.ℓ‖ ^ (N * (N - 1) / 2) * C, fun w hw => ?_⟩
  rw [total, laplace_congr (k := fun v => ∑ m ∈ range N, midCoeff (Complex.exp L.ℓ) m *
      Complex.exp v ^ m +
    Complex.exp v ^ N * b v) h, laplace_add_fun
    (fun v => ∑ m ∈ range N, midCoeff (Complex.exp L.ℓ) m * Complex.exp v ^ m)
    (fun v => Complex.exp v ^ N * b v) (laplace_poly hw _ N).1 (integrable_exp_pow_mul hw hb N),
        (laplace_poly hw _ N).2,
    laplace_exp_pow_mul, add_sub_cancel_left, norm_mul, norm_mul, norm_pow, norm_pow]
  have h3 := norm_laplace_le (L.D_add w hw N) hC
  rw [kernelNorm_add_nat] at h3
  calc _ ≤ ‖Complex.exp L.ℓ‖ ^ (N * (N - 1) / 2) * ‖Complex.exp w‖ ^ N * (L.kernelNorm w * C) :=
        mul_le_mul_of_nonneg_left h3 (by positivity)
    _ = _ := by ring

end MathlibExt.TwoLevel.LaplaceKernel

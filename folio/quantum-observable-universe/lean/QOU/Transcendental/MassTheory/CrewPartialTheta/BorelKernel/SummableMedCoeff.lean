import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.HasSumSquares

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `summable_medCoeff`

A step of `BorelKernel`.

Archimedean step: T2 summable_medCoeff
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem summable_medCoeff (N : ℕ) (g : ℤ → ℂ) : Summable fun l => ‖medCoeff N g l‖ := by
  obtain ⟨C, hC, hb⟩ := four_bound N g
  have h1 : Summable fun l : ℕ => N * C / (2 * π ^ 2) * (1 / (l : ℝ) ^ 2) :=
    (Real.summable_one_div_nat_pow.2 one_lt_two).mul_left _
  refine h1.of_nonneg_of_le (fun _ => norm_nonneg _) fun l => ?_
  have : ‖medCoeff N g l‖ = N * ‖four N g l‖ / (2 * π ^ 2 * l ^ 2) := by
    rw [medCoeff, norm_neg, norm_div, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow,
      Complex.norm_real, Complex.norm_natCast, Complex.norm_natCast, Real.norm_of_nonneg
          Real.pi_pos.le]
    norm_num
  rw [this, mul_one_div, div_div]
  gcongr
  exact hb l

end MathlibExt.PartialTheta

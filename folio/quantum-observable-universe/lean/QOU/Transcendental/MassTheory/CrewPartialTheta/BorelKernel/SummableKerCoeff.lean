import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.KerCoeffZero

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `summable_kerCoeff`

A step of `BorelKernel`.

Archimedean step: T2 summable_kerCoeff
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem summable_kerCoeff (N : ℕ) (g : ℤ → ℂ) :
    Summable fun m : ℕ => ‖kerCoeff N g m‖ / (m : ℝ) ^ (0 + 1) := by
  obtain ⟨C, hC, hb⟩ := four_bound N g
  have h1 : Summable fun m : ℕ => ‖(-(3 * N / (4 * π ^ 2)) : ℂ)‖ * C * (1 / (m : ℝ) ^ 2) :=
    (Real.summable_one_div_nat_pow.2 one_lt_two).mul_left _
  refine h1.of_nonneg_of_le (fun _ => by positivity) fun m => ?_
  rw [kerCoeff, norm_mul, norm_div, Complex.norm_natCast, zero_add, pow_one, mul_assoc,
      mul_div_assoc,
    div_div, ← pow_two, mul_one_div]
  gcongr
  exact norm_sq_le hC hb m

end MathlibExt.PartialTheta

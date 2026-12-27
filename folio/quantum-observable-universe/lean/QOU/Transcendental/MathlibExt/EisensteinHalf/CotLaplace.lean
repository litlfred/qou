import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.CotLapAddI

/-!
# The Laplace integral of the cotangent

The Laplace integral of `1/v - ½ cot(v/2)` along a ray below the real axis satisfies a difference
equation in steps of `i`, with right-hand side `τ`. So it is a sum of values of `τ`.

Archimedean step: T2 hasSum_tau_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
theorem hasSum_tau_ray {b : ℂ} (hb : b ∈ cutImag) (h0 : 0 < (b * e).re) :
    HasSum (fun j : ℕ => tau (b + I * j)) (-cotLap e b) := by
  refine (summable_tau hb).hasSum_iff_tendsto_nat.2 ?_
  have hre : ∀ j : ℕ, ((b + I * j) * e).re = (b * e).re + j * (-e.im) := fun j => by
    simp; ring
  have h1 : ∀ j : ℕ, tau (b + I * j) =
      cotLap e (b + I * (j + 1 : ℕ)) - cotLap e (b + I * j) := fun j => by
    have h2 : b + I * ((j + 1 : ℕ) : ℂ) = b + I * j + I := by push_cast; ring
    rw [h2]
    refine (cotLap_add_I hn he ?_ ?_).symm
    · exact_mod_cast (hasDerivAt_log_ray hb (Nat.cast_nonneg j)).1
    · rw [hre]; have := mul_nonneg (Nat.cast_nonneg (α := ℝ) j) (neg_pos.2 he).le; linarith
  simp_rw [h1, Finset.sum_range_sub (fun j : ℕ => cotLap e (b + I * j))]
  simp only [Nat.cast_zero, mul_zero, add_zero]
  rw [← zero_sub]
  refine Tendsto.sub_const ?_ _
  obtain ⟨C, hC, h⟩ := norm_cotLap_le hn he
  refine squeeze_zero_norm (a := fun j : ℕ => C / ((b * e).re + j * (-e.im)) ^ 2) (fun j => ?_) ?_
  · beta_reduce; rw [← hre]; refine h _ ?_
    rw [hre]; have := mul_nonneg (Nat.cast_nonneg (α := ℝ) j) (neg_pos.2 he).le; linarith
  · refine Tendsto.const_div_atTop ?_ _
    refine (tendsto_pow_atTop two_ne_zero).comp (tendsto_atTop_add_const_left _ _ ?_)
    exact tendsto_natCast_atTop_atTop.atTop_mul_const (neg_pos.2 he)

end

end MathlibExt.EisensteinHalf

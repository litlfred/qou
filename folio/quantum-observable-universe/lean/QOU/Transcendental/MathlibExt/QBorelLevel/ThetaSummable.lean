import QOU.Transcendental.MathlibExt.QBorelLevel.Decay

/-!
# The coefficients of `θ` are summable

For `|q| > 1` the coefficients `q^{-n(n+1)/2}` of `θ` are absolutely summable over the integers. For
real `q > 1` they are positive, so with `isLevelKernel_convolution` the coefficients of every power
`θ^δ` are a positive kernel of level `δ`.

Archimedean step: T1 summable_norm_theta
-/

namespace MathlibExt.QBorelLevel

theorem summable_norm_theta {K : Type*} [NormedField K] {q : Kˣ} (hq : 1 < ‖(q : K)‖) :
    Summable fun n : ℤ => ‖((q ^ (-(n * (n + 1) / 2)) : Kˣ) : K)‖ := by
  obtain ⟨B, hB0, hB⟩ := exists_kernel_bound hq one_pos (isLevelKernel_theta q) 2 (by norm_num)
  have h1 : ∀ n : ℕ, ‖((q ^ (-(-(n : ℤ) * (-(n : ℤ) + 1) / 2)) : Kˣ) : K)‖ ≤ B * (1 / 2) ^ n := by
    intro n
    have h2 := hB n
    rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity)]
    exact h2
  have hS : Summable fun n : ℕ => ‖((q ^ (-(-(n : ℤ) * (-(n : ℤ) + 1) / 2)) : Kˣ) : K)‖ :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) h1 (summable_geometric_two.mul_left B)
  refine Summable.of_nat_of_neg ?_ hS
  refine ((summable_nat_add_iff 1).2 hS).congr fun n => ?_
  congr 4
  push_cast
  ring_nf

end MathlibExt.QBorelLevel

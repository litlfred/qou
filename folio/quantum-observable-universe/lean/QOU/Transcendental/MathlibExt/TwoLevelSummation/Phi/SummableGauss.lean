import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.NormPhiTermLe

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `summable_gauss`

A step of `Phi`.

Archimedean step: T2 summable_gauss
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem summable_gauss {Q : ℝ} (hQ : 1 < Q) {x : ℝ} (hx : 0 ≤ x) :
    Summable fun n : ℕ => (Q ^ n ^ 2)⁻¹ * x ^ (2 * n) := by
  have ht : Tendsto (fun n : ℕ => x ^ 2 * (Q⁻¹) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
        (inv_lt_one_of_one_lt₀ hQ)).const_mul (x ^ 2)
  obtain ⟨N, hN⟩ := (ht.eventually
      (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))).exists_forall_of_atTop
  refine Summable.of_norm_bounded_eventually_nat (g := fun n => (1 / 2 : ℝ) ^ n)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  rw [Real.norm_of_nonneg (by positivity)]
  have e : (Q ^ n ^ 2)⁻¹ * x ^ (2 * n) = (x ^ 2 * Q⁻¹ ^ n) ^ n := by
    rw [mul_pow, ← pow_mul, ← pow_mul, inv_pow, pow_two n, mul_comm]
  rw [e]
  exact pow_le_pow_left₀ (by positivity) (hN n hn).le n

end MathlibExt.TwoLevel

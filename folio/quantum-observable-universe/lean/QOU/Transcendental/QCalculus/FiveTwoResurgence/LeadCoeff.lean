import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeadLimit
import QOU.Transcendental.MathlibExt.CauchyHeine.BorelDefs

/-!
# The leading coefficient of the first series of 5₂

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 lead_coeff
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The leading coefficient at the complex saddle point:** if the power series with coefficients `b` is asymptotic to the normalised
integral of the mirror image, then `b₀² (3 − 2ξ) = ξ` with `ξ = 1 + e^{πiz}`, `ξ³ = ξ − 1`. In particular `b₀ ≠ 0`. -/
theorem lead_coeff {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G : ℂ → ℂ → ℂ} (hG : IsPower 1 2 G) {r : ℝ} (hr : 0 < r) {b : ℕ → ℂ}
    (as : ∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2), ‖lf G 0 (expo z) (-(t : ℂ)) - ∑ n ∈ Finset.range N, b n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) :
    (1 + exp (Real.pi * I * z)) ^ 3 = (1 + exp (Real.pi * I * z)) - 1 ∧
      b 0 ^ 2 * (3 - 2 * (1 + exp (Real.pi * I * z))) = 1 + exp (Real.pi * I * z) ∧ b 0 ≠ 0 := by
  obtain ⟨cub, den, lim⟩ := lead_limit h hG
  obtain ⟨C, hC⟩ := as 1
  have l : Tendsto (fun t : ℝ => lf G 0 (expo z) (-(t : ℂ))) (𝓝[>] 0) (𝓝 (b 0)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have t0 : Tendsto (fun t : ℝ => C * t ^ 1) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => C * t ^ 1 := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (half_pos hr))] with t h1 h2
    simpa using hC t ⟨h1, h2⟩
  have e := tendsto_nhds_unique (l.pow 2) lim
  have e' : b 0 ^ 2 * (3 - 2 * (1 + exp (Real.pi * I * z))) = 1 + exp (Real.pi * I * z) := by rw [e, div_mul_cancel₀ _ den]
  refine ⟨cub, e', fun b0 => ?_⟩
  rw [b0, zero_pow two_ne_zero, zero_mul] at e'
  rw [← e'] at cub
  norm_num at cub

end QOU.QCalculus.FiveTwoResurgence

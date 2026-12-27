import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.SummableRealTheta

/-!
# Poles and growth of the `q`-Borel transform of the square: `differentiableAt_sub`

A step of `Poles`.

Archimedean step: T2 differentiableAt_sub
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- Partial sums of `φ` over a set `s` of indices are analytic away from the poles `qⁿ`, `n ∈ s`. -/
theorem differentiableAt_sub (hq : 1 < ‖q‖) (s : Set ℕ) {ξ₀ : ℂ} (h : ∀ n ∈ s, ξ₀ ≠ q ^ n) :
    DifferentiableAt ℂ (fun ξ => ∑' n, s.indicator (phiTerm q ξ) n) ξ₀ := by
  set R := ‖ξ₀‖ + 1 with hR
  have hR0 : 0 < R := by positivity
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (2 * R) hq
  have hfar : ∀ n, N ≤ n → ∀ ξ, ‖ξ‖ < R → R ≤ ‖q ^ n - ξ‖ := fun n hn ξ hξ => by
    have h1 := norm_sub_norm_le (q ^ n) ξ
    have h2 : ‖q‖ ^ N ≤ ‖q ^ n‖ := by rw [norm_pow]; exact pow_le_pow_right₀ hq.le hn
    linarith
  have hd : ∀ n ξ, q ^ n ≠ ξ → DifferentiableAt ℂ (fun z => phiTerm q z n) ξ := fun n ξ hne => by
    unfold phiTerm
    exact (by fun_prop : DifferentiableAt ℂ (fun z => (q ^ n ^ 2)⁻¹ * z ^ (2 * n)) ξ).mul
      ((by fun_prop : DifferentiableAt ℂ (fun z => q ^ n + z) ξ).div (by fun_prop)
          (sub_ne_zero.2 hne))
  have hdi : ∀ n ξ, (n ∈ s → q ^ n ≠ ξ) → DifferentiableAt ℂ (fun z => s.indicator (phiTerm q z) n)
      ξ :=
    fun n ξ hne => by
      by_cases hn : n ∈ s
      · simp only [Set.indicator_of_mem hn]; exact hd n ξ (hne hn)
      · simp only [Set.indicator_of_notMem hn]; exact differentiableAt_const _
  have hbd : ∀ n, ∀ ξ ∈ Metric.ball (0 : ℂ) R, ‖s.indicator (phiTerm q ξ) (n + N)‖ ≤
      (1 + 2 / 1) * ((‖q‖ ^ (n + N) ^ 2)⁻¹ * R ^ (2 * (n + N))) := fun n ξ hξ => by
    rw [mem_ball_zero_iff] at hξ
    have h1 := hfar (n + N) (Nat.le_add_left _ _) ξ hξ
    refine (norm_indicator_le_norm_self _ _).trans
        ((norm_phiTerm_le hq one_pos _ (by linarith) fun h0 => ?_).trans ?_)
    · rw [h0, sub_self, norm_zero] at h1; linarith
    · gcongr
  have hsum : Summable fun n => (1 + 2 / 1 : ℝ) * ((‖q‖ ^ (n + N) ^ 2)⁻¹ * R ^ (2 * (n + N))) :=
    ((summable_nat_add_iff N).2 (summable_gauss hq hR0.le)).mul_left _
  have htail : DifferentiableOn ℂ (fun ξ => ∑' n, s.indicator (phiTerm q ξ) (n + N))
      (Metric.ball 0 R) := by
    refine Complex.differentiableOn_tsum_of_summable_norm hsum
        (fun n ξ hξ => ?_) Metric.isOpen_ball hbd
    refine (hdi _ _ fun _ h0 => ?_).differentiableWithinAt
    have := hfar (n + N) (Nat.le_add_left _ _) ξ (mem_ball_zero_iff.1 hξ)
    rw [h0, sub_self, norm_zero] at this; linarith
  have hmem : ξ₀ ∈ Metric.ball (0 : ℂ) R := by rw [mem_ball_zero_iff]; linarith
  have h1 := htail.differentiableAt (Metric.isOpen_ball.mem_nhds hmem)
  have h2 : DifferentiableAt ℂ (fun ξ => ∑ n ∈ range N, s.indicator (phiTerm q ξ) n) ξ₀ :=
    DifferentiableAt.fun_sum fun n _ => hdi n ξ₀ fun hn => (h n hn).symm
  refine (h2.add h1).congr_of_eventuallyEq ?_
  filter_upwards [Metric.isOpen_ball.mem_nhds hmem] with ξ hξ
  have hs : Summable (s.indicator (phiTerm q ξ)) :=
    (summable_nat_add_iff N).1 (Summable.of_norm_bounded hsum fun n => hbd n ξ hξ)
  exact (hs.sum_add_tsum_nat_add N).symm

end MathlibExt.TwoLevel

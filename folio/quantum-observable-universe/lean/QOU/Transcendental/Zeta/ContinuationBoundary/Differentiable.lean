import QOU.Transcendental.Zeta.ContinuationBoundary.Summable
import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `ContinuationBoundary`, step 3 of 7: `differentiable`

Split from `QOU.Transcendental.Zeta.ContinuationBoundary` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ContinuationBoundary.lean`, which holds step 1.

Archimedean step: T1 differentiable
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set
namespace ContinuationInputs
variable (I : ContinuationInputs)
include I

/-- **The Hasse sum is entire**, from (H1), (H1′) and (H2). On the ball of radius `1/2` about
`s₀`, Sondow's bound is uniform once `Re s₀ − 1/2 + k > 1`. -/
theorem differentiable : Differentiable ℂ hasse := by
  intro s₀
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / 2 - s₀.re)
  set c : ℝ := s₀.re - 1 / 2 + k with hc
  set A : ℝ := ∏ l ∈ Finset.range k, (‖s₀‖ + 1 + l) with hA
  set M : ℕ → ℝ := fun i => A * ((i : ℝ) + 1) ^ (-c) with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (Finset.prod_nonneg fun _ _ => by positivity)
    (by positivity)
  have hMs : Summable M := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-c) :=
      ((Real.summable_one_div_nat_add_rpow 1 c).2 (by rw [hc]; linarith)).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact hp.mul_left A
  have hball : ∀ w ∈ Metric.ball s₀ (1 / 2), ∀ i : ℕ, ‖tailTerm k w i‖ ≤ M i := fun w hw i => by
    have hwd : ‖w - s₀‖ < 1 / 2 := by rw [← dist_eq_norm]; exact hw
    have hre : s₀.re - 1 / 2 ≤ w.re := by
      have := Complex.abs_re_le_norm (w - s₀)
      rw [Complex.sub_re, abs_le] at this; linarith [this.1]
    have hP : ∏ l ∈ Finset.range k, ‖w + l‖ ≤ A := by
      refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun l _ => ?_
      have h1 : ‖w‖ ≤ ‖s₀‖ + 1 := by
        have := norm_le_norm_add_norm_sub' w s₀; linarith
      calc ‖w + l‖ ≤ ‖w‖ + ‖(l : ℂ)‖ := norm_add_le _ _
        _ ≤ ‖s₀‖ + 1 + l := by rw [Complex.norm_natCast]; linarith
    refine (I.sondow k (x := (i : ℝ) + 1) (by positivity) (by linarith)).trans ?_
    refine mul_le_mul hP (Real.rpow_le_rpow_of_exponent_le (by
      have : (0 : ℝ) ≤ i := Nat.cast_nonneg i; linarith) (by rw [hc]; linarith))
      (by positivity) (Finset.prod_nonneg fun _ _ => by positivity)
  have hsplit : hasse = fun s =>
      ∑ n ∈ Finset.range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
        ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s := by
    funext s
    exact ((I.summable s).of_norm.sum_add_tsum_nat_add k).symm
  have hU : DifferentiableOn ℂ (fun s => ∑ n ∈ Finset.range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
      ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s) (Metric.ball s₀ (1 / 2)) := by
    refine DifferentiableOn.add ?_ ?_
    · exact (Differentiable.fun_sum fun n _ =>
        (differentiable_delta n).const_mul _).differentiableOn
    · exact I.holo_tsum _ _ _ Metric.isOpen_ball
        ((I.summable_eulerMajorant hM0 hMs).mul_left ((1 / 2 : ℝ) ^ k))
        (fun j => ((differentiable_delta (j + k)).const_mul _).differentiableOn)
        fun j w hw => norm_term_le k (hball w hw) j
  rw [hsplit]
  exact hU.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by norm_num)))

end ContinuationInputs
end QOU.Transcendental.Zeta.ContinuationBoundary

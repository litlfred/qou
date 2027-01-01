import QOU.Transcendental.Zeta.HasseConvergence.DifferentiableDelta
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.NewtonDifference
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControl
import MathlibExt.HasseNewtonZeta
import QOU.Transcendental.Zeta.HasseNegativeIntegers
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `HasseConvergence`, step 8 of 9: `differentiable_hasse`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 differentiable_hasse
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- The Hasse sum is an entire function. On the ball of radius `1/2` about `s₀`, fix `k` with
`Re s₀ − 1/2 + k > 1`. The first `k` terms are entire; the tail is `2^{−k}` times Euler's
transform of `b(s)`, and Sondow's bound dominates it uniformly on the ball by the Euler transform
of `A (i+1)^{−c}`, `c = Re s₀ − 1/2 + k`, `A = ∏_{l<k} (‖s₀‖ + 1 + l)`. -/
theorem differentiable_hasse :
    Differentiable ℂ fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s := by
  intro s₀
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / 2 - s₀.re)
  set c : ℝ := s₀.re - 1 / 2 + k with hc
  set A : ℝ := ∏ l ∈ range k, (‖s₀‖ + 1 + l) with hA
  set M : ℕ → ℝ := fun i => A * ((i : ℝ) + 1) ^ (-c) with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (prod_nonneg fun _ _ => by positivity)
    (by positivity)
  -- the uniform majorant `u j = 2^{−k} 2^{−j−1} Σ_{i≤j} C(j,i) M i` is summable
  set u : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ k *
    ((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ range (j + 1), (j.choose i : ℝ) * M i) with hu
  have hus : Summable u := by
    have hMs : Summable fun i : ℕ => ‖(-1 : ℂ) ^ i * (M i : ℂ)‖ := by
      have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-c) :=
        ((Real.summable_one_div_nat_add_rpow 1 c).2 (by rw [hc]; linarith)).congr fun i => by
          rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
      refine (hp.mul_left A).congr fun i => ?_
      rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonneg (hM0 i)]
    have hterm : ∀ j : ℕ, (1 / 2 : ℂ) ^ (j + 1) *
        QOU.Core.NewtonDifference.fwdDiff j (fun i => (-1 : ℂ) ^ i * (M i : ℂ))
        = (((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ range (j + 1), (j.choose i : ℝ) * M i : ℝ) : ℂ) := by
      intro j
      rw [QOU.Core.NewtonDifference.fwdDiff]
      push_cast
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have : (-1 : ℂ) ^ i * (-1 : ℂ) ^ i = 1 := by rw [← mul_pow]; norm_num
      linear_combination ((1 / 2 : ℂ) ^ (j + 1) * (j.choose i : ℂ) * (M i : ℂ)) * this
    have hE := (QOU.Transcendental.Core.EulerTransform.hasSum_euler hMs).summable
    simp only [hterm] at hE
    exact (Complex.summable_ofReal.1 hE).mul_left _
  -- the bound on the ball
  have hball : ∀ w ∈ Metric.ball s₀ (1 / 2), ∀ j : ℕ,
      ‖(1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) w‖ ≤ u j := fun w hw j => by
    have hwd : ‖w - s₀‖ < 1 / 2 := by rw [← dist_eq_norm]; exact hw
    have hre : s₀.re - 1 / 2 ≤ w.re := by
      have := Complex.abs_re_le_norm (w - s₀)
      rw [Complex.sub_re, abs_le] at this; linarith [this.1]
    have hwk : 0 ≤ w.re + k := by linarith
    have hP : ∏ l ∈ range k, ‖w + l‖ ≤ A := by
      refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun l _ => ?_
      have h1 : ‖w‖ ≤ ‖s₀‖ + 1 := by
        have := norm_le_norm_add_norm_sub' w s₀; linarith
      calc ‖w + l‖ ≤ ‖w‖ + ‖(l : ℂ)‖ := norm_add_le _ _
        _ ≤ ‖s₀‖ + 1 + l := by rw [Complex.norm_natCast]; linarith
    have hb : ∀ i : ℕ, ‖tailTerm k w i‖ ≤ M i := fun i => by
      refine (norm_tailTerm_le k hwk i).trans ?_
      refine mul_le_mul hP (Real.rpow_le_rpow_of_exponent_le (by
        have : (0 : ℝ) ≤ i := Nat.cast_nonneg i; linarith) (by rw [hc]; linarith))
        (by positivity) (prod_nonneg fun _ _ => by positivity)
    have hd : delta (j + k) w = QOU.Core.NewtonDifference.fwdDiff j (tailTerm k w) := by
      rw [delta_def, QOU.Core.NewtonDifference.fwdDiff_add]
      refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) j) (funext fun i => ?_)
      simp only [tailTerm]
      refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
      push_cast; ring_nf
    rw [hd, show j + k + 1 = k + (j + 1) by omega, pow_add, mul_assoc, norm_mul, norm_mul,
      norm_pow, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    simp only [hu]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (by positivity)) (by positivity)
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (hb i) (by positivity)
  -- split off the first `k` terms
  have hsplit : (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) = fun s =>
      ∑ n ∈ range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
        ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s := by
    funext s
    exact ((hasseConvergesEverywhere s).sum_add_tsum_nat_add k).symm
  have hU : DifferentiableOn ℂ (fun s => ∑ n ∈ range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
      ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s) (Metric.ball s₀ (1 / 2)) := by
    refine DifferentiableOn.add ?_ ?_
    · exact (Differentiable.fun_sum fun n _ =>
        (differentiable_delta n).const_mul _).differentiableOn
    · exact Complex.differentiableOn_tsum_of_summable_norm hus
        (fun j => ((differentiable_delta (j + k)).const_mul _).differentiableOn)
        Metric.isOpen_ball fun j w hw => hball w hw j
  rw [hsplit]
  exact hU.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by norm_num)))

end QOU.Transcendental.Zeta.HasseConvergence

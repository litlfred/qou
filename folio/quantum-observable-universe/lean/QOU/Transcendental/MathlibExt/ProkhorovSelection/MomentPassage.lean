/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Portmanteau

/-!
# Moments pass to weak limits

If probability measures on `ℝ` with finite moments converge weakly and each moment converges, then the
limit measure has those limits as its moments.

The second moment of `s ↦ sᵏ` bounds the error of truncating `sᵏ` at height `R` by `(∫ s²ᵏ)/R`,
uniformly along the sequence and also for the limit. The truncated function is bounded and continuous.

Archimedean step: T2 `integral_pow_eq_of_tendsto`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

namespace MeasureTheory.ProbabilityMeasure

open Filter Topology Set

/-- **Moments of a weak limit.** -/
theorem integral_pow_eq_of_tendsto {μs : ℕ → ProbabilityMeasure ℝ} {μ : ProbabilityMeasure ℝ}
    {M : ℕ → ℝ} (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ)) atTop (𝓝 (M k)))
    (hμ : Tendsto μs atTop (𝓝 μ)) (k : ℕ) :
    Integrable (fun s : ℝ => s ^ k) (μ : Measure ℝ) ∧ ∫ s, s ^ k ∂(μ : Measure ℝ) = M k := by
  -- even moments of the limit are finite
  have heven : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ (2 * k)) (μ : Measure ℝ) := by
    intro k
    have hnn : (0 : ℝ → ℝ) ≤ fun s => s ^ (2 * k) := fun s => by
      simp only [Pi.zero_apply, pow_mul]; positivity
    have h₁ := lintegral_le_liminf_lintegral_of_forall_isOpen_measure_le_liminf_measure
      (μ := (μ : Measure ℝ)) (μs := fun n => (μs n : Measure ℝ)) (f := fun s : ℝ => s ^ (2 * k))
      (by fun_prop) hnn fun G hG => le_liminf_measure_open_of_tendsto hμ hG
    have h₂ : Tendsto (fun n => ∫⁻ s, ENNReal.ofReal (s ^ (2 * k)) ∂(μs n : Measure ℝ)) atTop
        (𝓝 (ENNReal.ofReal (M (2 * k)))) := by
      simp only [fun n => (ofReal_integral_eq_lintegral_ofReal (hint n (2 * k))
        (Eventually.of_forall hnn)).symm]
      exact (ENNReal.continuous_ofReal.tendsto _).comp (hmom _)
    rw [h₂.liminf_eq] at h₁
    refine ⟨by fun_prop, ?_⟩
    rw [hasFiniteIntegral_iff_ofReal (Eventually.of_forall hnn)]
    exact h₁.trans_lt ENNReal.ofReal_lt_top
  have hintμ : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) (μ : Measure ℝ) := by
    intro k
    refine ((integrable_const (1 : ℝ)).add (heven k)).mono' (by fun_prop)
      (Eventually.of_forall fun s => ?_)
    simp only [Pi.add_apply]
    rw [Real.norm_eq_abs, mul_comm, pow_mul]
    nlinarith [sq_abs (s ^ k), sq_nonneg (|s ^ k| - 1), abs_nonneg (s ^ k)]
  refine ⟨hintμ k, ?_⟩
  -- truncation at height `R`
  let g : ℝ → ℝ → ℝ := fun R s => max (-R) (min (s ^ k) R)
  have hg_cont : ∀ R, Continuous (g R) := fun R => by fun_prop
  have hg_bd : ∀ R, 0 < R → ∀ s, |g R s| ≤ R := fun R hR s =>
    abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_right _ _)⟩
  have htr : ∀ R, 0 < R → ∀ s : ℝ, |s ^ k - g R s| ≤ s ^ (2 * k) / R := by
    intro R hR s
    rw [mul_comm, pow_mul, le_div_iff₀ hR]
    set y := s ^ k
    simp only [g]
    change |y - max (-R) (min y R)| * R ≤ y ^ 2
    rcases le_total y R with h | h
    · rw [min_eq_left h]
      rcases le_total (-R) y with h' | h'
      · rw [max_eq_right h']; simp; positivity
      · rw [max_eq_left h', abs_of_nonpos (by linarith)]; nlinarith
    · rw [min_eq_right h, max_eq_right (by linarith), abs_of_nonneg (by linarith)]; nlinarith
  have herr : ∀ (ν : ProbabilityMeasure ℝ) (R : ℝ), 0 < R →
      (∀ j, Integrable (fun s : ℝ => s ^ j) (ν : Measure ℝ)) →
      |∫ s, s ^ k ∂(ν : Measure ℝ) - ∫ s, g R s ∂(ν : Measure ℝ)| ≤
        (∫ s, s ^ (2 * k) ∂(ν : Measure ℝ)) / R := by
    intro ν R hR hν
    have hgi : Integrable (g R) (ν : Measure ℝ) :=
      (integrable_const R).mono' (hg_cont R).aestronglyMeasurable
        (Eventually.of_forall fun s => hg_bd R hR s)
    rw [← integral_sub (hν k) hgi, ← integral_div]
    refine (abs_integral_le_integral_abs).trans ?_
    exact integral_mono ((hν k).sub hgi).abs ((hν (2 * k)).div_const R) fun s => htr R hR s
  have hgl : ∀ R, 0 < R → Tendsto (fun n => ∫ s, g R s ∂(μs n : Measure ℝ)) atTop
      (𝓝 (∫ s, g R s ∂(μ : Measure ℝ))) := fun R hR =>
    tendsto_iff_forall_integral_tendsto.mp hμ
      (BoundedContinuousFunction.ofNormedAddCommGroup (g R) (hg_cont R) R (hg_bd R hR))
  -- the two limits differ by at most `(M (2k) + ∫ s²ᵏ dμ)/R` for every `R`
  have hR : ∀ R : ℝ, 0 < R → |∫ s, s ^ k ∂(μ : Measure ℝ) - M k| ≤
      (∫ s, s ^ (2 * k) ∂(μ : Measure ℝ) + M (2 * k)) / R := by
    intro R hR
    have h₁ : |M k - ∫ s, g R s ∂(μ : Measure ℝ)| ≤ M (2 * k) / R :=
      le_of_tendsto_of_tendsto' ((hmom k).sub (hgl R hR)).abs ((hmom (2 * k)).div_const R)
        fun n => herr (μs n) R hR (hint n)
    have h₂ := herr μ R hR hintμ
    rw [add_div]
    rw [abs_sub_comm] at h₁
    exact (abs_sub_le _ _ _).trans (add_le_add h₂ h₁)
  have hlim : Tendsto (fun R : ℝ => (∫ s, s ^ (2 * k) ∂(μ : Measure ℝ) + M (2 * k)) / R) atTop
      (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id
  have h0 : |∫ s, s ^ k ∂(μ : Measure ℝ) - M k| ≤ 0 :=
    ge_of_tendsto hlim ((eventually_gt_atTop 0).mono hR)
  exact sub_eq_zero.mp (abs_nonpos_iff.mp h0)

end MeasureTheory.ProbabilityMeasure

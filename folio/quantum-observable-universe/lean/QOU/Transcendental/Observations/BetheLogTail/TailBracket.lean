import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.BetheLogTailAlgebra

/-!
# Bethe-log 1S tail bound: `tail_bracket_gen` (Lemma 2)

The integral left by Lemma 1 is cut with the finite geometric sum in `ρ (1 − w)`
: it equals `(1/K) Σ_{j<L} ρ^j M_j + E` with
`M_j = ∫₀¹ w^{2k−2}(1+w)²(1−w)^{j+1} dw`, a polynomial integral (a finite sum of Beta values),
and a remainder `0 ≤ E`, `(k − 1) E ≤ ρ^L M_L`. The certified enclosure in
`computations/probes/hydrogen_spectral_algebra/bethe_log_series_probe.py` evaluates this bracket.

Archimedean step: T3 tail_bracket_gen
-/

namespace QOU.Observations.BetheLogTail

open intervalIntegral QOU.Core.BetheLogTail

/-- **Lemma 2**, for any `ρ, K` with `(n+1) + (n+3) w = K (1 − ρ (1 − w))`, `K > 0`, `ρ ≥ 0`.
With `G = ∫₀¹ w^{2n+2}(1+w)²(1−w)/((n+1)+(n+3)w)` and
`M_j = ∫₀¹ w^{2n+2}(1+w)²(1−w)^{j+1}`, there is `E` with
`G = (1/K) Σ_{j<L} ρ^j M_j + E`, `0 ≤ E` and `(n+1) E ≤ ρ^L M_L`. -/
theorem tail_bracket_gen (n L : ℕ) (ρ K : ℝ) (hK : 0 < K) (hρ0 : 0 ≤ ρ)
    (hDK : ∀ w : ℝ, ((n : ℝ) + 1) + ((n : ℝ) + 3) * w = K * (1 - ρ * (1 - w))) :
    ∃ E : ℝ,
      (∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w)
          / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        = (1 / K) * (∑ j ∈ Finset.range L,
            ρ ^ j * ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (j + 1))
          + E
      ∧ 0 ≤ E
      ∧ E * ((n : ℝ) + 1) ≤
          ρ ^ L * ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1) := by
  have cut_gen : ∀ (ρ s D K : ℝ) (L : ℕ), D ≠ 0 → K ≠ 0 → D = K * (1 - ρ * s) →
    s / D = (1 / K) * (∑ j ∈ Finset.range L, ρ ^ j * s ^ (j + 1)) + (ρ * s) ^ L * s / D  := by
    intro ρ s D K L hD hK hDK
    have h1 : 1 - ρ * s ≠ 0 := by
      intro h; apply hD; rw [hDK, h, mul_zero]
    have hsum : ∑ j ∈ Finset.range L, ρ ^ j * s ^ (j + 1)
        = s * ∑ j ∈ Finset.range L, (ρ * s) ^ j := by
      rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; rw [mul_pow]; ring
    have hg := mul_neg_geom_sum (ρ * s) L
    rw [hsum, hDK]
    generalize ρ * s = x at hg h1 ⊢
    generalize (∑ i ∈ Finset.range L, x ^ i) = S at hg ⊢
    field_simp
    linear_combination (-s) * hg
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have hDpos : ∀ w ∈ Set.Icc (0:ℝ) 1, 0 < ((n : ℝ) + 1) + ((n : ℝ) + 3) * w := by
    intro w hw; have := hw.1; positivity
  obtain ⟨e, hed⟩ : ∃ e : ℝ → ℝ, e = fun w => w ^ (2 * n + 2) * (1 + w) ^ 2 * ((ρ * (1 - w)) ^ L * (1 - w)
      / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) := ⟨_, rfl⟩
  obtain ⟨P, hPd⟩ : ∃ P : ℕ → ℝ → ℝ,
      P = fun j w => w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (j + 1) := ⟨_, rfl⟩
  have hP : ∀ j, IntervalIntegrable (P j) MeasureTheory.volume 0 1 :=
    fun j => hPd ▸ Continuous.intervalIntegrable (by fun_prop) 0 1
  have he : IntervalIntegrable e MeasureTheory.volume 0 1 := by
    subst hed
    apply ContinuousOn.intervalIntegrable
    apply ContinuousOn.mul (by fun_prop)
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro w hw; rw [Set.uIcc_of_le zero_le_one] at hw; exact (hDpos w hw).ne'
  have hpt : ∀ w ∈ Set.uIcc (0:ℝ) 1,
      w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)
        = (1 / K) * (∑ j ∈ Finset.range L, ρ ^ j * P j w) + e w := by
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    have hc := cut_gen ρ (1 - w) _ K L (hDpos w hw).ne' hK.ne' (hDK w)
    subst hPd hed
    rw [mul_div_assoc, hc, mul_add, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl; intro j _; ring
  have hsumI : IntervalIntegrable (fun w => ∑ j ∈ Finset.range L, ρ ^ j * P j w)
      MeasureTheory.volume 0 1 := by
    subst hPd
    exact Continuous.intervalIntegrable
      (continuous_finset_sum _ (fun j _ => by fun_prop)) 0 1
  refine ⟨∫ w in (0:ℝ)..1, e w, ?_, ?_, ?_⟩
  · rw [integral_congr hpt, integral_add (hsumI.const_mul _) he, integral_const_mul,
      integral_finset_sum (fun j _ => (hP j).const_mul _)]
    simp only [integral_const_mul, hPd]
  · apply integral_nonneg zero_le_one
    intro w hw
    have hD := hDpos w hw
    have hw0 := hw.1
    have h1w : 0 ≤ 1 - w := by linarith [hw.2]
    subst hed
    positivity
  · rw [← integral_mul_const, ← integral_const_mul]
    have hPL : IntervalIntegrable
        (fun w : ℝ => w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1)) MeasureTheory.volume 0 1 :=
      Continuous.intervalIntegrable (by fun_prop) 0 1
    apply integral_mono_on zero_le_one (he.mul_const _) (hPL.const_mul _)
    intro w hw
    have hD := hDpos w hw
    have hw0 := hw.1
    have h1w : 0 ≤ 1 - w := by linarith [hw.2]
    have hDge : ((n : ℝ) + 1) ≤ ((n : ℝ) + 1) + ((n : ℝ) + 3) * w := by nlinarith
    have hq : ((n : ℝ) + 1) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w) ≤ 1 := by
      rw [div_le_one hD]; exact hDge
    subst hPd hed
    have hA : 0 ≤ ρ ^ L * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1)) := by positivity
    calc w ^ (2 * n + 2) * (1 + w) ^ 2 * ((ρ * (1 - w)) ^ L * (1 - w)
            / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) * ((n : ℝ) + 1)
          = ρ ^ L * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1))
              * (((n : ℝ) + 1) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) := by
            rw [mul_pow]; ring
      _ ≤ ρ ^ L * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1)) * 1 :=
            mul_le_mul_of_nonneg_left hq hA
      _ = ρ ^ L * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1)) := mul_one _

end QOU.Observations.BetheLogTail

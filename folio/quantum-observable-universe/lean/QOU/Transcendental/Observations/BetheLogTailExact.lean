import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The Bethe-log tail bound: Lemma 1 (exact form of each term) and Lemma 2 (bracket)

For `k = n + 2 ≥ 2` and `a = (k−1)/(k+1)`, the 1S series term `t_k = 2/k − I_k`, with
`I_k = k ∫₀¹ w^{2k−3} (1+w)³ (w² − a)/(w + a) dw`, equals
`3k/((4k² − 1)(k² − 1)) − 2 ∫₀¹ w^{2k−2} (1+w)² (1−w) / ((k−1) + (k+1) w) dw`.

The difference of the two integrands is the polynomial `w^{2k−3} (1+w)² (k w² + 2w − k)`
(the exact division `QOU.Core.BetheLogTail.bethe_tail_division`), whose integral is
`2/k − 3k/((4k² − 1)(k² − 1))`.

Lemma 2 (`tail_bracket`) cuts the remaining integral with the finite geometric sum in
`ρ (1 − w)`, `ρ = (k+1)/(2k)`: it equals `(1/(2k)) Σ_{j<L} ρ^j M_j + E` with
`M_j = ∫₀¹ w^{2k−2}(1+w)²(1−w)^{j+1} dw` (a polynomial integral, i.e. a finite sum of Beta
values) and a remainder `0 ≤ E ≤ ρ^L M_L / (k − 1)`. The certified enclosure in
`computations/probes/hydrogen_spectral_algebra/bethe_log_series_probe.py` evaluates exactly
this bracket.
-/

namespace QOU.Observations.BetheLogTail

open intervalIntegral

/-- Pointwise form of Lemma 1. -/
theorem tk_integrand (n : ℕ) {w : ℝ} (hw : 0 ≤ w) :
    ((n : ℝ) + 2) * (w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3))
        / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3)))
      = 2 * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        + (((n : ℝ) + 2) * w ^ (2 * n + 5) + (2 * (n : ℝ) + 6) * w ^ (2 * n + 4)
            + 4 * w ^ (2 * n + 3) + (-2 * (n : ℝ) - 2) * w ^ (2 * n + 2)
            - ((n : ℝ) + 2) * w ^ (2 * n + 1)) := by
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have h3 : (n : ℝ) + 3 ≠ 0 := by positivity
  have hd : ((n : ℝ) + 1) + ((n : ℝ) + 3) * w ≠ 0 := by positivity
  have hd' : w + ((n : ℝ) + 1) / ((n : ℝ) + 3) ≠ 0 := by positivity
  have key : w + ((n : ℝ) + 1) / ((n : ℝ) + 3) = (((n : ℝ) + 1) + ((n : ℝ) + 3) * w) / ((n : ℝ) + 3) := by
    field_simp; ring
  rw [key]
  field_simp
  ring

/-- **Lemma 1.** The exact form of each 1S term, `k = n + 2`. -/
theorem tk_exact (n : ℕ) :
    2 / ((n : ℝ) + 2) - ((n : ℝ) + 2) * ∫ w in (0:ℝ)..1,
        w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3))
          / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3))
      = 3 * ((n : ℝ) + 2) / ((4 * ((n : ℝ) + 2) ^ 2 - 1) * (((n : ℝ) + 2) ^ 2 - 1))
        - 2 * ∫ w in (0:ℝ)..1,
            w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w) := by
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have hcont1 : ContinuousOn (fun w : ℝ => w ^ (2 * n + 1) * (1 + w) ^ 3 *
      (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3)) / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3))) (Set.uIcc 0 1) := by
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro w hw; rw [Set.uIcc_of_le zero_le_one] at hw; have := hw.1; positivity
  have hcont2 : ContinuousOn (fun w : ℝ => w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
      (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) (Set.uIcc 0 1) := by
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro w hw; rw [Set.uIcc_of_le zero_le_one] at hw; have := hw.1; positivity
  rw [← integral_const_mul]
  have heq : ∫ w in (0:ℝ)..1, ((n : ℝ) + 2) * (w ^ (2 * n + 1) * (1 + w) ^ 3 *
        (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3)) / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3)))
      = ∫ w in (0:ℝ)..1, (2 * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
          (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        + (((n : ℝ) + 2) * w ^ (2 * n + 5) + (2 * (n : ℝ) + 6) * w ^ (2 * n + 4)
            + 4 * w ^ (2 * n + 3) + (-2 * (n : ℝ) - 2) * w ^ (2 * n + 2)
            - ((n : ℝ) + 2) * w ^ (2 * n + 1))) := by
    apply integral_congr
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    exact tk_integrand n hw.1
  rw [heq, integral_add ((hcont2.intervalIntegrable).const_mul 2) (by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul]
  have hi : ∀ m : ℕ, ∀ c : ℝ, IntervalIntegrable (fun w : ℝ => c * w ^ m) MeasureTheory.volume 0 1 :=
    fun m c => Continuous.intervalIntegrable (by fun_prop) 0 1
  rw [integral_sub ((((hi _ _).add (hi _ _)).add (hi _ _)).add (hi _ _)) (hi _ _),
    integral_add (((hi _ _).add (hi _ _)).add (hi _ _)) (hi _ _),
    integral_add ((hi _ _).add (hi _ _)) (hi _ _), integral_add (hi _ _) (hi _ _)]
  simp only [integral_const_mul, integral_pow]
  generalize (∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
      (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) = G
  push_cast
  have d1 : (2 * (n : ℝ) + 1 + 1) ≠ 0 := by positivity
  have d2 : (2 * (n : ℝ) + 2 + 1) ≠ 0 := by positivity
  have d3 : (2 * (n : ℝ) + 3 + 1) ≠ 0 := by positivity
  have d4 : (2 * (n : ℝ) + 4 + 1) ≠ 0 := by positivity
  have d5 : (2 * (n : ℝ) + 5 + 1) ≠ 0 := by positivity
  have d6 : ((n : ℝ) + 2) ≠ 0 := by positivity
  have h1 : (4 * ((n : ℝ) + 2) ^ 2 - 1) ≠ 0 := by nlinarith
  have h2 : (((n : ℝ) + 2) ^ 2 - 1) ≠ 0 := by nlinarith
  simp only [one_pow, ne_eq, add_eq_zero, one_ne_zero, and_false, not_false_eq_true, zero_pow, sub_zero]
  have h7 : (15 + (n : ℝ) * 16 + (n : ℝ) ^ 2 * 4) ≠ 0 := by positivity
  field_simp
  ring_nf
  field_simp
  ring

/-- Geometric cut over any field: if `D = K (1 − ρ s)` with `D, K ≠ 0`, then
`s / D = (1/K) Σ_{j<L} ρ^j s^{j+1} + (ρ s)^L s / D`. -/
theorem cut_gen {F : Type*} [Field F] (ρ s D K : F) (L : ℕ) (hD : D ≠ 0) (hK : K ≠ 0)
    (hDK : D = K * (1 - ρ * s)) :
    s / D = (1 / K) * (∑ j ∈ Finset.range L, ρ ^ j * s ^ (j + 1)) + (ρ * s) ^ L * s / D := by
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

/-- The denominator of `tk_exact` in cut form: with `k = n + 2` and `ρ = (k+1)/(2k)`,
`(k−1) + (k+1) w = 2k (1 − ρ (1 − w))`. -/
theorem denom_cut (n : ℕ) (w : ℝ) :
    ((n : ℝ) + 1) + ((n : ℝ) + 3) * w
      = (2 * ((n : ℝ) + 2)) * (1 - (((n : ℝ) + 3) / (2 * ((n : ℝ) + 2))) * (1 - w)) := by
  have hk : (2 * ((n : ℝ) + 2)) ≠ 0 := by positivity
  field_simp; ring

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

/-- **Lemma 2** at `k = n + 2`, `ρ = (k+1)/(2k)`, `K = 2k`. -/
theorem tail_bracket (n L : ℕ) :
    ∃ E : ℝ,
      (∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w)
          / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        = (1 / (2 * ((n : ℝ) + 2))) * (∑ j ∈ Finset.range L,
            (((n : ℝ) + 3) / (2 * ((n : ℝ) + 2))) ^ j *
              ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (j + 1))
          + E
      ∧ 0 ≤ E
      ∧ E * ((n : ℝ) + 1) ≤ (((n : ℝ) + 3) / (2 * ((n : ℝ) + 2))) ^ L *
            ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1) :=
  tail_bracket_gen n L _ _ (by positivity) (by positivity) (denom_cut n)

end QOU.Observations.BetheLogTail

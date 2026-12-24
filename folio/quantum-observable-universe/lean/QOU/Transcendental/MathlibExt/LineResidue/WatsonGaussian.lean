/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Gamma
import QOU.Transcendental.MathlibExt.LineResidue.IntegralEvenMomentGaussian

/-!
# Residues along horizontal lines

Archimedean step: T3 `watson_gaussian`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- **Watson's lemma** for a Gaussian on the line. -/
theorem watson_gaussian {ψ : ℝ → ℂ} {a : ℕ → ℂ} {A C b : ℝ} (hψ : Continuous ψ) (hb : 0 < b) (hA : 0 ≤ A)
    (hC : ∀ x, ‖ψ x‖ ≤ C * Real.exp (A * |x|)) (N : ℕ)
    (h : (fun x => ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)) =O[𝓝 0] fun x : ℝ => |x| ^ (2 * N)) :
    (fun k : ℕ => (∫ x : ℝ, ψ x * Real.exp (-(b * k) * x ^ 2)) -
      ∑ l ∈ Finset.range N, a l * (Real.Gamma (l + 1 / 2) * (b * k) ^ (-((l : ℝ) + 1 / 2)) : ℝ)) =O[atTop]
      fun k : ℕ => (k : ℝ) ^ (-((N : ℝ) + 1 / 2)) := by
  have hC0 : 0 ≤ C := by have := (norm_nonneg _).trans (hC 0); simpa using this
  -- a bound for the remainder on the whole line
  obtain ⟨K, hK, hKb⟩ : ∃ K, 0 ≤ K ∧ ∀ x : ℝ, ‖ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)‖ ≤ K * (x ^ (2 * N) * Real.exp ((A + 1) * |x|)) := by
    obtain ⟨c, hc0, hc⟩ := h.exists_nonneg
    obtain ⟨r, hr, h1⟩ := Metric.eventually_nhds_iff.1 hc.bound
    set K₁ := C + ∑ l ∈ Finset.range N, ‖a l‖ * (2 * l).factorial with hK₁
    have hK₁0 : 0 ≤ K₁ := add_nonneg hC0 (Finset.sum_nonneg fun _ _ => by positivity)
    refine ⟨c + K₁ / r ^ (2 * N), by positivity, fun x => ?_⟩
    have hx0 : 0 ≤ x ^ (2 * N) := by rw [pow_mul]; positivity
    have he1 : 1 ≤ Real.exp ((A + 1) * |x|) := Real.one_le_exp (by positivity)
    rcases lt_or_ge |x| r with h2 | h2
    · have h3 := h1 (y := x) (by simpa using h2)
      rw [Real.norm_of_nonneg (by positivity), pow_mul, sq_abs, ← pow_mul] at h3
      calc _ ≤ c * x ^ (2 * N) := h3
        _ ≤ c * (x ^ (2 * N) * Real.exp ((A + 1) * |x|)) := by gcongr; exact le_mul_of_one_le_right hx0 he1
        _ ≤ _ := by gcongr; linarith [show 0 ≤ K₁ / r ^ (2 * N) by positivity]
    · have h4 : ‖ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)‖ ≤ K₁ * Real.exp ((A + 1) * |x|) := by
        rw [hK₁, add_mul, Finset.sum_mul]
        refine (norm_sub_le _ _).trans (add_le_add ((hC x).trans ?_) ((norm_sum_le _ _).trans (Finset.sum_le_sum fun l _ => ?_)))
        · gcongr; linarith
        · rw [norm_mul, norm_pow, norm_real, Real.norm_eq_abs, mul_assoc]
          gcongr
          have h5 := Real.pow_div_factorial_le_exp |x| (abs_nonneg x) (2 * l)
          rw [div_le_iff₀ (by positivity)] at h5
          calc _ ≤ _ := h5
            _ ≤ Real.exp ((A + 1) * |x|) * (2 * l).factorial := by gcongr; nlinarith [abs_nonneg x]
            _ = _ := mul_comm _ _
      have h6 : 1 ≤ x ^ (2 * N) / r ^ (2 * N) := by
        rw [le_div_iff₀ (by positivity), one_mul]
        calc r ^ (2 * N) ≤ |x| ^ (2 * N) := by gcongr
          _ = _ := by rw [pow_mul, sq_abs, ← pow_mul]
      calc _ ≤ K₁ * Real.exp ((A + 1) * |x|) := h4
        _ ≤ (x ^ (2 * N) / r ^ (2 * N)) * (K₁ * Real.exp ((A + 1) * |x|)) := le_mul_of_one_le_left (by positivity) h6
        _ = K₁ / r ^ (2 * N) * (x ^ (2 * N) * Real.exp ((A + 1) * |x|)) := by ring
        _ ≤ _ := by gcongr; linarith
  refine IsBigO.of_bound (K * Real.exp ((A + 1) ^ 2 / (2 * b)) * (Real.Gamma (N + 1 / 2) * (b / 2) ^ (-((N : ℝ) + 1 / 2)))) ?_
  filter_upwards [eventually_ge_atTop 1] with k hk
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (0 : ℝ) < k := by linarith
  have hbk : 0 < b * k := by positivity
  have im : ∀ l : ℕ, Integrable fun x : ℝ => a l * (x : ℂ) ^ (2 * l) * (Real.exp (-(b * k) * x ^ 2) : ℝ) := fun l => by
    have := ((integral_even_moment_gaussian l hbk).1.ofReal (𝕜 := ℂ)).const_mul (a l)
    refine this.congr (Eventually.of_forall fun x => ?_)
    simp only [RCLike.ofReal_eq_complex_ofReal]; push_cast; ring
  have em : ∀ l : ℕ, ∫ x : ℝ, a l * (x : ℂ) ^ (2 * l) * (Real.exp (-(b * k) * x ^ 2) : ℝ) = a l * (Real.Gamma (l + 1 / 2) * (b * k) ^ (-((l : ℝ) + 1 / 2)) : ℝ) := fun l => by
    rw [← (integral_even_moment_gaussian l hbk).2, ← integral_complex_ofReal, ← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only; push_cast; ring
  have hbk2 : 0 < b * k / 2 := by positivity
  -- the pointwise bound against a Gaussian of half the rate
  have hpt : ∀ x : ℝ, ‖(ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)) * (Real.exp (-(b * k) * x ^ 2) : ℝ)‖
      ≤ K * Real.exp ((A + 1) ^ 2 / (2 * b)) * (x ^ (2 * N) * Real.exp (-(b * k / 2) * x ^ 2)) := fun x => by
    have hx0 : 0 ≤ x ^ (2 * N) := by rw [pow_mul]; positivity
    rw [norm_mul, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
    calc _ ≤ K * (x ^ (2 * N) * Real.exp ((A + 1) * |x|)) * Real.exp (-(b * k) * x ^ 2) := by gcongr; exact hKb x
      _ = K * x ^ (2 * N) * Real.exp ((A + 1) * |x| + -(b * k) * x ^ 2) := by rw [Real.exp_add]; ring
      _ ≤ K * x ^ (2 * N) * Real.exp ((A + 1) ^ 2 / (2 * b) + -(b * k / 2) * x ^ 2) := by
          refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (by positivity)
          have h7 : (A + 1) * |x| ≤ (A + 1) ^ 2 / (2 * b) + b / 2 * x ^ 2 := by
            rw [← sub_le_iff_le_add, le_div_iff₀ (by positivity), ← sq_abs x]
            nlinarith [sq_nonneg (A + 1 - b * |x|)]
          have h8 : b / 2 * x ^ 2 ≤ b * k / 2 * x ^ 2 := by gcongr; nlinarith
          linarith
      _ = _ := by rw [Real.exp_add]; ring
  have hcont : Continuous fun x : ℝ => (ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)) * (Real.exp (-(b * k) * x ^ 2) : ℝ) := by fun_prop
  have ig := ((integral_even_moment_gaussian N hbk2).1.const_mul (K * Real.exp ((A + 1) ^ 2 / (2 * b))))
  have ir := ig.mono' hcont.aestronglyMeasurable (Eventually.of_forall hpt)
  have isum := integrable_finset_sum (Finset.range N) fun l _ => im l
  have esplit : ∫ x : ℝ, ψ x * Real.exp (-(b * k) * x ^ 2) = (∫ x : ℝ, (ψ x - ∑ l ∈ Finset.range N, a l * (x : ℂ) ^ (2 * l)) * (Real.exp (-(b * k) * x ^ 2) : ℝ))
      + ∑ l ∈ Finset.range N, a l * (Real.Gamma (l + 1 / 2) * (b * k) ^ (-((l : ℝ) + 1 / 2)) : ℝ) := by
    simp_rw [← em]
    rw [← integral_finset_sum _ fun l _ => im l, ← integral_add ir isum]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only; rw [← Finset.sum_mul]; ring
  rw [esplit, add_sub_cancel_right]
  refine (norm_integral_le_of_norm_le ig (Eventually.of_forall hpt)).trans (le_of_eq ?_)
  rw [integral_const_mul, (integral_even_moment_gaussian N hbk2).2, Real.norm_of_nonneg (by positivity),
    show b * k / 2 = b / 2 * k by ring, Real.mul_rpow (by positivity) hk0.le]
  ring

end Complex.LineResidue

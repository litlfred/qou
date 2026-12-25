/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussianThetaBound.AbsTsumGaussianSubSqrtLe
import QOU.Transcendental.MathlibExt.GaussPoly.AbsPowMulExpLe

/-!
# Absolute polynomial moments of a shifted discrete Gaussian over a window

For `a > 0`, any shift `c` and any window `[m, n] ⊆ ℕ`,

  `∑_{k=m}^n |k − c|^i e^{−a(k−c)²} ≤ gaussPowBound (a/2) i · √(2π/a) · (1 + θ)`,
  `θ = 2e^{−2π²/a}/(1 − e^{−2π²/a})`.

Spend half the Gaussian on `|k − c|^i` (`abs_pow_mul_exp_le` at `a/2`), and bound the rest by the
whole-line theta sum (`abs_tsum_gaussian_sub_sqrt_le`). Used to make the error of the 4₁ `1/N` cut
an explicit power of `N`.

Archimedean step: T3 sum_Icc_abs_pow_mul_shifted_gauss_le
-/

namespace MathlibExt

open Real

theorem sum_Icc_abs_pow_mul_shifted_gauss_le {a : ℝ} (ha : 0 < a) (c : ℝ) (m n i : ℕ) :
    ∑ k ∈ Finset.Icc m n, |(k : ℝ) - c| ^ i * Real.exp (-a * ((k : ℝ) - c) ^ 2)
      ≤ gaussPowBound (a / 2) i * (Real.sqrt (π / (a / 2))
          * (1 + 2 * Real.exp (-(π ^ 2 / (a / 2))) / (1 - Real.exp (-(π ^ 2 / (a / 2)))))) := by
  have hb : 0 < a / 2 := by linarith
  -- each term: half the Gaussian pays for the power
  have hterm : ∀ k ∈ Finset.Icc m n,
      |(k : ℝ) - c| ^ i * Real.exp (-a * ((k : ℝ) - c) ^ 2)
        ≤ gaussPowBound (a / 2) i * Real.exp (-(a / 2) * ((k : ℝ) - c) ^ 2) := by
    intro k _
    have h := abs_pow_mul_exp_le hb i ((k : ℝ) - c)
    have hsplit : Real.exp (-a * ((k : ℝ) - c) ^ 2)
        = Real.exp (-(a / 2) * ((k : ℝ) - c) ^ 2) * Real.exp (-(a / 2) * ((k : ℝ) - c) ^ 2) := by
      rw [← Real.exp_add]; ring_nf
    rw [hsplit, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right h (Real.exp_pos _).le
  refine (Finset.sum_le_sum hterm).trans ?_
  rw [← Finset.mul_sum]
  have hB : 0 ≤ gaussPowBound (a / 2) i :=
    (mul_nonneg (pow_nonneg (abs_nonneg 0) i) (Real.exp_pos _).le).trans
      (abs_pow_mul_exp_le hb i 0)
  refine mul_le_mul_of_nonneg_left ?_ hB
  -- the window sum is at most the whole-line theta sum
  have hS := hasSum_gaussian_theta_real (a / 2) c hb
  have hsum : Summable (fun n : ℤ => Real.exp (-(a / 2) * ((n : ℝ) - c) ^ 2)) := hS.summable
  have hle : ∑ k ∈ Finset.Icc m n, Real.exp (-(a / 2) * ((k : ℝ) - c) ^ 2)
      ≤ ∑' z : ℤ, Real.exp (-(a / 2) * ((z : ℝ) - c) ^ 2) := by
    have himg : ∑ k ∈ Finset.Icc m n, Real.exp (-(a / 2) * ((k : ℝ) - c) ^ 2)
        = ∑ z ∈ (Finset.Icc m n).map ⟨(fun k : ℕ => (k : ℤ)), Nat.cast_injective⟩,
            Real.exp (-(a / 2) * ((z : ℝ) - c) ^ 2) := by
      rw [Finset.sum_map]; rfl
    rw [himg]
    exact hsum.sum_le_tsum _ (fun _ _ => (Real.exp_pos _).le)
  have hT := abs_tsum_gaussian_sub_sqrt_le (a / 2) c hb
  have := (abs_le.mp hT).2
  nlinarith [Real.sqrt_nonneg (π / (a / 2))]

end MathlibExt

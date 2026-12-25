/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.SumIccShiftedGaussLe

/-!
# A nonnegative combination of `|k − c|^i` summed against a shifted Gaussian

For nonnegative coefficients `c_j` and powers `p_j` over a finite index set `J`,

  `∑_{k=m}^{n} (∑_j c_j |k − c|^{p_j}) e^{−a(k−c)²} ≤ ∑_j c_j · gaussPowBound (a/2) p_j · G(a)`,

with `G(a) = √(π/(a/2))(1 + 2e^{−π²/(a/2)}/(1 − e^{−π²/(a/2)}))`: `sum_Icc_abs_pow_mul_shifted_gauss_le`
term by term.

Archimedean step: T3 sum_Icc_monomials_mul_shifted_gauss_le
-/

namespace MathlibExt

open Real

theorem sum_Icc_monomials_mul_shifted_gauss_le {a : ℝ} (ha : 0 < a) (c : ℝ) (m n : ℕ)
    {J : Type*} (s : Finset J) (cf : J → ℝ) (p : J → ℕ) (hcf : ∀ j ∈ s, 0 ≤ cf j) :
    ∑ k ∈ Finset.Icc m n, (∑ j ∈ s, cf j * |(k : ℝ) - c| ^ p j) * Real.exp (-a * ((k : ℝ) - c) ^ 2)
      ≤ ∑ j ∈ s, cf j * (gaussPowBound (a / 2) (p j) * (Real.sqrt (π / (a / 2))
          * (1 + 2 * Real.exp (-(π ^ 2 / (a / 2))) / (1 - Real.exp (-(π ^ 2 / (a / 2))))))) := by
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun j hj => ?_
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (sum_Icc_abs_pow_mul_shifted_gauss_le ha c m n (p j)) (hcf j hj)

end MathlibExt

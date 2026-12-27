/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.CharRatioEq
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.NormCharFunRatioSubLe
import QOU.Transcendental.Observations.QCltEsseenSharp.EsseenLinearFinset
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Kerov's central limit theorem with a rate

Archimedean step: T3 `kerov_clt_rate`

The explanation is in `QOU.Transcendental.BraidKnotOctonion.KerovCltRate`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open MathlibExt.CharacterSecondMoment (nchar)

/-- **Kerov's central limit theorem with a rate**: the distribution function of
`(n−1)/√2 · χ^λ(12)/d_λ` under the Plancherel measure differs from the normal one by at most
`7 n^{-1/4}`. -/
theorem kerov_clt_rate {n : ℕ} {a b : Fin n} (hab : a ≠ b) (x₀ : ℝ) :
    |∑ μ : PartitionIndex n with charRatio a b μ ≤ x₀, (dimS μ.1 : ℝ) ^ 2 / n.factorial -
        (√(2 * Real.pi))⁻¹ * ∫ x in Set.Iic x₀, Real.exp (-x ^ 2 / 2)| ≤
      7 * (n : ℝ) ^ (-(1 / 4) : ℝ) := by
  have hn : 0 < n := a.pos
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hf : (0 : ℝ) < n.factorial := by positivity
  set T : ℝ := (n : ℝ) ^ (1 / 4 : ℝ) with hTdef
  have hT : 0 < T := Real.rpow_pos_of_pos hn0 _
  have hTinv : (n : ℝ) ^ (-(1 / 4) : ℝ) = T⁻¹ := Real.rpow_neg hn0.le _
  have hT2 : T ^ 2 = √n := by
    rw [hTdef, ← Real.rpow_natCast, ← Real.rpow_mul hn0.le, Real.sqrt_eq_rpow]; norm_num
  have hT1 : 1 ≤ T := Real.one_le_rpow hn1 (by norm_num)
  have hT4 : T ^ 2 ≤ n := by
    rw [hT2]; exact Real.sqrt_le_iff.2 ⟨hn0.le, by nlinarith⟩
  have h := QOU.Observations.QCltEsseenSharp.esseen_linear_finset
    (fun μ : PartitionIndex n => (dimS μ.1 : ℝ) ^ 2 / n.factorial) (charRatio a b)
    (fun μ => by positivity) (by
      rw [← sum_div, div_eq_one_iff_eq hf.ne']; exact_mod_cast sum_dim_sq n)
    hT (C := 4 / √n) (by positivity) (fun t ht => by
      have h1 := norm_charFun_ratio_sub_le hn (t := t) (by
        rw [← sq_abs]; exact (pow_le_pow_left₀ (abs_nonneg t) ht 2).trans hT4)
      convert h1 using 3
      rw [charPlancherel, mul_sum]
      refine sum_congr rfl fun μ _ => ?_
      rw [charRatio_eq hab, ← mul_assoc]
      push_cast; ring_nf) x₀
  refine h.trans ?_
  have hpi := Real.pi_gt_three
  have hsq : (√(2 * Real.pi))⁻¹ ≤ 1 / 2 := by
    have := QOU.Observations.QCltEsseenSmoothing.inv_sqrt_two_pi_le
    simpa using this
  rw [hTinv, ← hT2]
  have e1 : 2 * (4 / T ^ 2) * T / Real.pi = 8 / Real.pi * T⁻¹ := by field_simp; ring
  have e2 : 24 * (√(2 * Real.pi))⁻¹ / (Real.pi * T) =
      24 * (√(2 * Real.pi))⁻¹ / Real.pi * T⁻¹ := by field_simp
  rw [e1, e2, ← add_mul]
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  rw [← add_div, div_le_iff₀ (by positivity)]
  linarith

end QOU.BraidKnot.PlancherelContentMoments

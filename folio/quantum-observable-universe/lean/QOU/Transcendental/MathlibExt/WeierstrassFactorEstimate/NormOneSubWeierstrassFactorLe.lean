import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.ReExpSumLe
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 9 of 9: `norm_one_sub_weierstrassFactor_le`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_one_sub_weierstrassFactor_le
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-! ### Step 4 — integral representation and the estimate -/


/-- **Weierstrass estimate.**  For `‖z‖ ≤ 1`, `‖1 - Eₚ(z)‖ ≤ ‖z‖^{p+1}`.

    The constant is exactly `1` because the total mass
    `∫₀¹ t^p exp(Sₚ(t)) dt` equals `1 - Eₚ(1) = 1` on the nose. -/
theorem norm_one_sub_weierstrassFactor_le (p : ℕ) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖1 - weierstrassFactor p z‖ ≤ ‖z‖ ^ (p + 1) := by
  rw [oneSub_weierstrassFactor_eq_integral p z]
  have hbound : ∀ t ∈ Set.Icc (0:ℝ) 1,
      ‖z ^ (p + 1) * (t : ℂ) ^ p * Complex.exp (expSum p ((t : ℂ) * z))‖
        ≤ ‖z‖ ^ (p + 1) * (t ^ p * Real.exp (expSumR p t)) := by
    intro t ht
    obtain ⟨ht0, ht1⟩ := ht
    have hnormt : ‖((t : ℝ) : ℂ)‖ = t := by
      rw [Complex.norm_real]
      exact Real.norm_of_nonneg ht0
    -- ‖exp(Sₚ(tz))‖ = exp(Re Sₚ(tz)) ≤ exp(Sₚ(‖tz‖)) ≤ exp(Sₚ(t))
    have hre := re_expSum_le p ((t : ℂ) * z)
    have hnz : ‖(t : ℂ) * z‖ ≤ t := by
      rw [norm_mul, hnormt]
      calc t * ‖z‖ ≤ t * 1 := by gcongr
        _ = t := by ring
    have hmono : expSumR p ‖(t : ℂ) * z‖ ≤ expSumR p t :=
      expSumR_mono (norm_nonneg _) hnz
    have hexp : ‖Complex.exp (expSum p ((t : ℂ) * z))‖ ≤ Real.exp (expSumR p t) := by
      rw [Complex.norm_exp]
      exact Real.exp_le_exp.mpr (hre.trans hmono)
    rw [norm_mul, norm_mul, norm_pow, norm_pow, hnormt]
    have hzp : (0:ℝ) ≤ ‖z‖ ^ (p + 1) := by positivity
    have htp : (0:ℝ) ≤ t ^ p := by positivity
    calc ‖z‖ ^ (p + 1) * t ^ p * ‖Complex.exp (expSum p ((t : ℂ) * z))‖
        ≤ ‖z‖ ^ (p + 1) * t ^ p * Real.exp (expSumR p t) := by gcongr
      _ = ‖z‖ ^ (p + 1) * (t ^ p * Real.exp (expSumR p t)) := by ring
  have hintg : IntervalIntegrable
      (fun t : ℝ => ‖z‖ ^ (p + 1) * (t ^ p * Real.exp (expSumR p t)))
      MeasureTheory.volume 0 1 := by
    apply Continuous.intervalIntegrable
    unfold expSumR
    fun_prop
  have hintf : IntervalIntegrable
      (fun t : ℝ => z ^ (p + 1) * (t : ℂ) ^ p * Complex.exp (expSum p ((t : ℂ) * z)))
      MeasureTheory.volume 0 1 := by
    apply Continuous.intervalIntegrable
    unfold expSum
    fun_prop
  calc ‖∫ t in (0:ℝ)..1,
            z ^ (p + 1) * (t : ℂ) ^ p * Complex.exp (expSum p ((t : ℂ) * z))‖
      ≤ ∫ t in (0:ℝ)..1,
            ‖z ^ (p + 1) * (t : ℂ) ^ p * Complex.exp (expSum p ((t : ℂ) * z))‖ :=
        intervalIntegral.norm_integral_le_integral_norm (by norm_num)
    _ ≤ ∫ t in (0:ℝ)..1, ‖z‖ ^ (p + 1) * (t ^ p * Real.exp (expSumR p t)) :=
        intervalIntegral.integral_mono_on (by norm_num) hintf.norm hintg hbound
    _ = ‖z‖ ^ (p + 1) := by
        rw [intervalIntegral.integral_const_mul, integral_pow_mul_exp_expSumR]
        ring


end WeierstrassFactorEstimate

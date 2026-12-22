/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.TaylorRemainderFour.IntegralFourWeight

/-!
# `TaylorRemainderFour`, step 2: `abs_integral_four_weight_mul_le`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainderFour` so that each module carries one archimedean step.

Archimedean step: T3 abs_integral_four_weight_mul_le
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- The order-4 remainder integral is `≤ M |b−a|⁵/120`. -/
theorem abs_integral_four_weight_mul_le {g : ℝ → ℝ} {a b M : ℝ}
    (hg : ∀ x ∈ Set.uIcc a b, |g x| ≤ M)
    (hgc : ContinuousOn g (Set.uIcc a b)) :
    |∫ t in a..b, g t * ((b - t) ^ 4 / 24)| ≤ M * |b - a| ^ 5 / 120 := by
  have hwc : ContinuousOn (fun t : ℝ => (b - t) ^ 4 / 24) (Set.uIcc a b) := by fun_prop
  have hprod : IntervalIntegrable (fun t => g t * ((b - t) ^ 4 / 24)) volume a b :=
    (hgc.mul hwc).intervalIntegrable ..
  have hMint : IntervalIntegrable (fun t => M * ((b - t) ^ 4 / 24)) volume a b :=
    (continuousOn_const.mul hwc).intervalIntegrable ..
  have hmMint : IntervalIntegrable (fun t => -M * ((b - t) ^ 4 / 24)) volume a b :=
    (continuousOn_const.mul hwc).intervalIntegrable ..
  have hMval : (∫ t in a..b, M * ((b - t) ^ 4 / 24)) = M * ((b - a) ^ 5 / 120) := by
    rw [intervalIntegral.integral_const_mul, integral_four_weight]
  have hmMval : (∫ t in a..b, -M * ((b - t) ^ 4 / 24)) = -M * ((b - a) ^ 5 / 120) := by
    rw [intervalIntegral.integral_const_mul, integral_four_weight]
  rcases le_total a b with hab | hab
  · have hsub : Set.Icc a b ⊆ Set.uIcc a b := by rw [Set.uIcc_of_le hab]
    have hup : (∫ t in a..b, g t * ((b - t) ^ 4 / 24))
        ≤ ∫ t in a..b, M * ((b - t) ^ 4 / 24) := by
      refine intervalIntegral.integral_mono_on hab hprod hMint (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).2
      have hw : (0 : ℝ) ≤ (b - x) ^ 4 / 24 := by positivity
      nlinarith
    have hlo : (∫ t in a..b, -M * ((b - t) ^ 4 / 24))
        ≤ ∫ t in a..b, g t * ((b - t) ^ 4 / 24) := by
      refine intervalIntegral.integral_mono_on hab hmMint hprod (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).1
      have hw : (0 : ℝ) ≤ (b - x) ^ 4 / 24 := by positivity
      nlinarith
    rw [hMval] at hup
    rw [hmMval] at hlo
    have habs : |b - a| = b - a := abs_of_nonneg (by linarith)
    rw [abs_le, habs]
    constructor <;> nlinarith
  · have hflip : (∫ t in a..b, g t * ((b - t) ^ 4 / 24))
        = -∫ t in b..a, g t * ((b - t) ^ 4 / 24) :=
      intervalIntegral.integral_symm (μ := volume)
        (f := fun t => g t * ((b - t) ^ 4 / 24)) b a
    have huIcc : Set.uIcc b a = Set.uIcc a b := Set.uIcc_comm b a
    have hsub : Set.Icc b a ⊆ Set.uIcc a b := by
      rw [← huIcc, Set.uIcc_of_le hab]
    have hup : (∫ t in b..a, g t * ((b - t) ^ 4 / 24))
        ≤ ∫ t in b..a, M * ((b - t) ^ 4 / 24) := by
      refine intervalIntegral.integral_mono_on hab hprod.symm hMint.symm (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).2
      have hw : (0 : ℝ) ≤ (b - x) ^ 4 / 24 := by positivity
      nlinarith
    have hlo : (∫ t in b..a, -M * ((b - t) ^ 4 / 24))
        ≤ ∫ t in b..a, g t * ((b - t) ^ 4 / 24) := by
      refine intervalIntegral.integral_mono_on hab hmMint.symm hprod.symm (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).1
      have hw : (0 : ℝ) ≤ (b - x) ^ 4 / 24 := by positivity
      nlinarith
    have hMval' : (∫ t in b..a, M * ((b - t) ^ 4 / 24)) = -(M * ((b - a) ^ 5 / 120)) := by
      rw [intervalIntegral.integral_symm, hMval]
    have hmMval' : (∫ t in b..a, -M * ((b - t) ^ 4 / 24)) = -(-M * ((b - a) ^ 5 / 120)) := by
      rw [intervalIntegral.integral_symm, hmMval]
    rw [hMval'] at hup
    rw [hmMval'] at hlo
    have habs : |b - a| = a - b := by
      rw [abs_of_nonpos (by linarith : b - a ≤ 0)]; ring
    have h5 : (b - a) ^ 5 = -((a - b) ^ 5) := by ring
    rw [hflip, abs_neg, abs_le, habs]
    constructor <;> nlinarith

end MathlibExt

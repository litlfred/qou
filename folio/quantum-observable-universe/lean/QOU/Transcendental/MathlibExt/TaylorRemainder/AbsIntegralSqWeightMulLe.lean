import QOU.Transcendental.MathlibExt.TaylorRemainder
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `TaylorRemainder`, step 2 of 4: `abs_integral_sq_weight_mul_le`

Split from `QOU.Transcendental.MathlibExt.TaylorRemainder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_integral_sq_weight_mul_le
-/


namespace MathlibExt

open Real MeasureTheory intervalIntegral


/-- The remainder integral is `O(|b−a|³)` with the sharp constant `1/6`. -/
theorem abs_integral_sq_weight_mul_le {g : ℝ → ℝ} {a b M : ℝ}
    (hg : ∀ x ∈ Set.uIcc a b, |g x| ≤ M)
    (hgc : ContinuousOn g (Set.uIcc a b)) :
    |∫ t in a..b, g t * ((b - t) ^ 2 / 2)| ≤ M * |b - a| ^ 3 / 6 := by
  have hM0 : 0 ≤ M := by
    have ha : a ∈ Set.uIcc a b := Set.left_mem_uIcc
    exact le_trans (abs_nonneg _) (hg a ha)
  have hwc : ContinuousOn (fun t : ℝ => (b - t) ^ 2 / 2) (Set.uIcc a b) := by fun_prop
  have hprod : IntervalIntegrable (fun t => g t * ((b - t) ^ 2 / 2)) volume a b :=
    (hgc.mul hwc).intervalIntegrable ..
  have hMint : IntervalIntegrable (fun t => M * ((b - t) ^ 2 / 2)) volume a b :=
    (continuousOn_const.mul hwc).intervalIntegrable ..
  have hmMint : IntervalIntegrable (fun t => -M * ((b - t) ^ 2 / 2)) volume a b :=
    (continuousOn_const.mul hwc).intervalIntegrable ..
  have hMval : (∫ t in a..b, M * ((b - t) ^ 2 / 2)) = M * ((b - a) ^ 3 / 6) := by
    rw [intervalIntegral.integral_const_mul, integral_sq_weight]
  have hmMval : (∫ t in a..b, -M * ((b - t) ^ 2 / 2)) = -M * ((b - a) ^ 3 / 6) := by
    rw [intervalIntegral.integral_const_mul, integral_sq_weight]
  rcases le_total a b with hab | hab
  · have hsub : Set.Icc a b ⊆ Set.uIcc a b := by rw [Set.uIcc_of_le hab]
    have hup : (∫ t in a..b, g t * ((b - t) ^ 2 / 2))
        ≤ ∫ t in a..b, M * ((b - t) ^ 2 / 2) := by
      refine intervalIntegral.integral_mono_on hab hprod hMint (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).2
      have hw : (0 : ℝ) ≤ (b - x) ^ 2 / 2 := by positivity
      nlinarith
    have hlo : (∫ t in a..b, -M * ((b - t) ^ 2 / 2))
        ≤ ∫ t in a..b, g t * ((b - t) ^ 2 / 2) := by
      refine intervalIntegral.integral_mono_on hab hmMint hprod (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).1
      have hw : (0 : ℝ) ≤ (b - x) ^ 2 / 2 := by positivity
      nlinarith
    rw [hMval] at hup
    rw [hmMval] at hlo
    have habs : |b - a| = b - a := abs_of_nonneg (by linarith)
    rw [abs_le, habs]
    constructor <;> nlinarith
  · -- `b ≤ a`: flip the interval; the weight integral changes sign with it
    have hflip : (∫ t in a..b, g t * ((b - t) ^ 2 / 2))
        = -∫ t in b..a, g t * ((b - t) ^ 2 / 2) :=
      intervalIntegral.integral_symm (μ := volume)
        (f := fun t => g t * ((b - t) ^ 2 / 2)) b a
    have huIcc : Set.uIcc b a = Set.uIcc a b := Set.uIcc_comm b a
    have hsub : Set.Icc b a ⊆ Set.uIcc a b := by
      rw [← huIcc, Set.uIcc_of_le hab]
    have hprod' : IntervalIntegrable (fun t => g t * ((b - t) ^ 2 / 2)) volume b a :=
      hprod.symm
    have hMint' : IntervalIntegrable (fun t => M * ((b - t) ^ 2 / 2)) volume b a :=
      hMint.symm
    have hmMint' : IntervalIntegrable (fun t => -M * ((b - t) ^ 2 / 2)) volume b a :=
      hmMint.symm
    have hMval' : (∫ t in b..a, M * ((b - t) ^ 2 / 2)) = -(M * ((b - a) ^ 3 / 6)) := by
      rw [intervalIntegral.integral_symm, hMval]
    have hmMval' : (∫ t in b..a, -M * ((b - t) ^ 2 / 2)) = -(-M * ((b - a) ^ 3 / 6)) := by
      rw [intervalIntegral.integral_symm, hmMval]
    have hup : (∫ t in b..a, g t * ((b - t) ^ 2 / 2))
        ≤ ∫ t in b..a, M * ((b - t) ^ 2 / 2) := by
      refine intervalIntegral.integral_mono_on hab hprod' hMint' (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).2
      have hw : (0 : ℝ) ≤ (b - x) ^ 2 / 2 := by positivity
      nlinarith
    have hlo : (∫ t in b..a, -M * ((b - t) ^ 2 / 2))
        ≤ ∫ t in b..a, g t * ((b - t) ^ 2 / 2) := by
      refine intervalIntegral.integral_mono_on hab hmMint' hprod' (fun x hx => ?_)
      have hb := (abs_le.mp (hg x (hsub hx))).1
      have hw : (0 : ℝ) ≤ (b - x) ^ 2 / 2 := by positivity
      nlinarith
    rw [hMval'] at hup
    rw [hmMval'] at hlo
    -- `abs_of_nonpos` gives `-(b−a)`, which is not defeq to `a−b`; ascribing the
    -- `a−b` form directly leaves the `?x ≤ 0` side goal a metavariable.
    have habs : |b - a| = a - b := by
      rw [abs_of_nonpos (by linarith : b - a ≤ 0)]; ring
    have hcube : (b - a) ^ 3 = -((a - b) ^ 3) := by ring
    rw [hflip, abs_neg, abs_le, habs]
    constructor <;> linarith


end MathlibExt

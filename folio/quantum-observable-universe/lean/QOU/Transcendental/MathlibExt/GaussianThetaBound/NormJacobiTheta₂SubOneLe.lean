import QOU.Transcendental.MathlibExt.GaussianThetaBound.HasSumIntGeometricNeZero
import QOU.Transcendental.MathlibExt.GaussianThetaSum

/-!
# `GaussianThetaBound`, step 3 of 4: `norm_jacobiTheta₂_sub_one_le`

Split from `QOU.Transcendental.MathlibExt.GaussianThetaBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_jacobiTheta₂_sub_one_le
-/


namespace MathlibExt

open Complex Real


/-- **`θ₂(−c, iπ/a) = 1 + O(e^{−π²/a})`, uniformly in the real shift `c`.**

`S = 0` in `norm_jacobiTheta₂_term_le` because `(-c : ℂ)` has zero imaginary
part — that is what makes the bound uniform in `c`.  `n² ≥ |n|` then converts
the Gaussian tail into a geometric one. -/
theorem norm_jacobiTheta₂_sub_one_le (c a : ℝ) (ha : 0 < a) :
    ‖jacobiTheta₂ (-(c : ℂ)) (Complex.I * π / a) - 1‖
      ≤ 2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a))) := by
  have hpi := Real.pi_pos
  set q := Real.exp (-(π ^ 2 / a)) with hqdef
  have hq0 : 0 < q := Real.exp_pos _
  have hq1 : q < 1 := by
    rw [hqdef, Real.exp_lt_one_iff]
    have : 0 < π ^ 2 / a := by positivity
    linarith
  have hτ : (Complex.I * (π : ℂ) / (a : ℂ)).im = π / a := im_I_mul_pi_div a ha
  have hτpos : 0 < (Complex.I * (π : ℂ) / (a : ℂ)).im := by
    rw [hτ]; positivity
  have hmain := hasSum_jacobiTheta₂_term (-(c : ℂ)) hτpos
  have h0 : jacobiTheta₂_term 0 (-(c : ℂ)) (Complex.I * π / a) = 1 :=
    jacobiTheta₂_term_zero _ _
  have hsub := hmain.sub
    (hasSum_ite_eq (0 : ℤ) (jacobiTheta₂_term 0 (-(c : ℂ)) (Complex.I * π / a)))
  have heq : (fun n : ℤ => jacobiTheta₂_term n (-(c : ℂ)) (Complex.I * π / a)
        - if n = 0 then jacobiTheta₂_term 0 (-(c : ℂ)) (Complex.I * π / a) else 0)
      = fun n : ℤ => if n = 0 then 0
          else jacobiTheta₂_term n (-(c : ℂ)) (Complex.I * π / a) := by
    funext n; by_cases h : n = 0 <;> simp [h]
  rw [heq, h0] at hsub
  refine hsub.norm_le_of_bounded (hasSum_int_geometric_ne_zero hq0.le hq1) ?_
  intro n
  by_cases h : n = 0
  · simp [h]
  · simp only [h, if_false]
    have hzim : |(-(c : ℂ)).im| ≤ 0 := by simp
    have hb := norm_jacobiTheta₂_term_le (S := 0) (T := π / a)
      (by positivity) hzim (le_of_eq hτ.symm) n
    have hcast : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by
      rw [Int.cast_natAbs]; push_cast; ring
    -- `|n| ≥ 1` because `n ≠ 0`, hence `|n| ≤ n²`
    have hone : (1 : ℝ) ≤ |(n : ℝ)| := by
      have h1 : 1 ≤ n.natAbs := Int.natAbs_pos.mpr h
      have h2 : (1 : ℝ) ≤ ((n.natAbs : ℕ) : ℝ) := by exact_mod_cast h1
      rwa [hcast] at h2
    have hsq : |(n : ℝ)| ≤ (n : ℝ) ^ 2 := by nlinarith [sq_abs (n : ℝ)]
    have hcoef : 0 < π ^ 2 / a := by positivity
    have hpow : q ^ n.natAbs = Real.exp (|(n : ℝ)| * (-(π ^ 2 / a))) := by
      rw [← hcast]; exact (Real.exp_nat_mul _ _).symm
    rw [hpow]
    refine le_trans hb (Real.exp_le_exp.mpr ?_)
    simp only [mul_zero, zero_mul, sub_zero]
    rw [show -π * (π / a * (n : ℝ) ^ 2) = -(π ^ 2 / a) * (n : ℝ) ^ 2 by
      field_simp]
    nlinarith [mul_nonneg hcoef.le (sub_nonneg.mpr hsq)]


end MathlibExt

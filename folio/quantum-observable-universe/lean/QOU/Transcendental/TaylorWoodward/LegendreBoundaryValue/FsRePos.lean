/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue.ContinuousOnFs

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle: `fs_re_pos`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

/-- the real part is positive -/
theorem fs_re_pos {f : ℂ → ℂ} (hf : ∀ x, f x = ∑' k, ((gc k : ℝ) : ℂ) * x ^ k)
    (hx : ‖x‖ < 1) : 0 < (f x).re := by
  have ne : ∀ r : ℝ, r ∈ Set.Icc (0 : ℝ) 1 → (f (r * x)).re ≠ 0 := by
    intro r hr h
    have n : ‖(r : ℂ) * x‖ < 1 := by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1]
      exact (mul_le_of_le_one_left (norm_nonneg x) hr.2).trans_lt hx
    have q := fs_sq hf n
    have q1 := congrArg Complex.re q
    have q2 := congrArg Complex.im q
    simp only [sq, Complex.mul_re, Complex.mul_im, h, Complex.sub_re, Complex.sub_im, Complex.one_re,
      Complex.one_im] at q1 q2
    have l : ((r : ℂ) * x).re < 1 := (Complex.re_le_norm _).trans_lt n
    simp only [Complex.mul_re, Complex.mul_im] at l
    nlinarith [mul_self_nonneg (f (r * x)).im]
  have c : ContinuousOn (fun r : ℝ => (f (r * x)).re) (Set.Icc 0 1) := by
    refine Complex.continuous_re.comp_continuousOn ((continuousOn_fs hf hx).comp (by fun_prop) ?_)
    intro r hr
    show ‖(r : ℂ) * x‖ ≤ _
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1]
    exact mul_le_of_le_one_left (norm_nonneg x) hr.2
  have z : (f ((0 : ℝ) * x)).re = 1 := by
    have : f 0 = 1 := by
      rw [hf, tsum_eq_single 0 (fun k hk => by simp [hk])]; simp [gc_zero]
    simp [this]
  by_contra hn
  have hn' : (f ((1 : ℝ) * x)).re ≤ 0 := by simpa using not_lt.1 hn
  obtain ⟨r, hr, e⟩ := intermediate_value_Icc' zero_le_one c ⟨hn', by rw [z]; exact zero_le_one⟩
  exact ne r hr e

end

end MathlibExt.LegendreSum

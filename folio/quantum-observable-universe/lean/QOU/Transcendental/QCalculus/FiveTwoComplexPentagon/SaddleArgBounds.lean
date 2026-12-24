import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleClogCube

/-!
# `FiveTwoComplexPentagon`, step 29 of 43: `saddle_arg_bounds`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_arg_bounds
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-! #### The bounds, algebraically

Route 61 reduced link G3 to three sign conditions — `Im a₃ ≥ 0`, `Re a₃ ≥ 0`,
`Im y₁ ≥ 0`. The second is the only one with content, and it is exact:
`Re a₃ = 1/2`. What follows is that fact and the two relations it needs, all by
`linear_combination` with cofactors a Gröbner reduction returns. -/

/-- **The three sign conditions of link G3, discharged from the root data.**

`Re a₃ = 1/2 > 0` gives `arg a₃ ≤ π/2`; `Im a₃ ≥ 0` and `Im y₁ ≥ 0` give the two
non-negativity conditions. Nothing numeric is needed — the only quantitative
input is that `Re a₃` is exactly `1/2`, which is `saddle_argThree_add_eq_one`. -/
theorem saddle_arg_bounds {a b c : ℂ} (hsum : a + b + c = 2) (hprod : a * b * c = 1)
    (hC : c ^ 3 - 2 * c ^ 2 + 3 * c - 1 = 0) (ha : a ≠ 0) (h1 : (1 : ℂ) - c * a ≠ 0)
    (h2 : a - 1 ≠ 0)
    (hconj : (1 - c) / (1 - c * b) = (starRingEnd ℂ) ((1 - c) / (1 - c * a)))
    (him3 : 0 ≤ ((1 - c) / (1 - c * a)).im) (hima : 0 ≤ a.im) :
    0 ≤ ((1 - c) / (1 - c * a)).arg ∧ ((1 - c) / (1 - c * a)).arg ≤ Real.pi / 2
      ∧ 0 ≤ a.arg := by
  refine ⟨arg_nonneg_of_im_nonneg him3, arg_le_pi_div_two_of_re_nonneg ?_,
    arg_nonneg_of_im_nonneg hima⟩
  have h1b : (1 : ℂ) - c * b ≠ 0 := by
    rw [one_sub_mul_third hprod (mul_inv_cancel₀ ha)]
    exact mul_ne_zero h2 (inv_ne_zero ha)
  have hhalf : (1 - c) / (1 - c * a) + (1 - c) / (1 - c * b) = 1 := by
    simpa only [div_eq_mul_inv] using
      saddle_argThree_add_eq_one hsum hprod hC (inv_mul_cancel₀ h1) (inv_mul_cancel₀ h1b)
  rw [re_eq_half_of_add_conj hconj hhalf]
  norm_num

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

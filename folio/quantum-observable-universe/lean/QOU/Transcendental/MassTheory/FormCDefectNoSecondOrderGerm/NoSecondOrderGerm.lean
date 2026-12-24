import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.SecondDifferenceGe

/-!
# `FormCDefectNoSecondOrderGerm`, step 11 of 11: `no_second_order_germ`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T2 no_second_order_germ
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- **No second-order germ (variable `x = 2 log q`).** There are no constants `a, b, C, ε` with
`|Δ_{B₃}(e^{x/2}) − a − b x| ≤ C x²` for all `0 < x < ε`. -/
theorem no_second_order_germ :
    ¬ ∃ a b C ε : ℝ, 0 < ε ∧ ∀ x : ℝ, 0 < x → x < ε → |germDefect x - a - b * x| ≤ C * x ^ 2 := by
  rintro ⟨a, b, C, ε, hε, h⟩
  have htend := Real.tendsto_sum_range_one_div_nat_succ_atTop
  obtain ⟨N, hH, hNε⟩ :=
    ((htend.eventually (eventually_gt_atTop (120 * C))).and
      (eventually_gt_atTop ⌈2 / ε⌉₊)).exists
  have hN : 0 < N := lt_of_le_of_lt (Nat.zero_le _) hNε
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  set x := 1 / (2 * (N : ℝ)) with hxdef
  have hx : 0 < x := by positivity
  have h4x : 4 * x < ε := by
    have hc : 2 / ε < (N : ℝ) :=
      lt_of_le_of_lt (Nat.le_ceil _) (by exact_mod_cast hNε)
    have : 4 * x = 2 / N := by rw [hxdef]; field_simp; ring
    rw [this, div_lt_iff₀ hNr]
    rw [div_lt_iff₀ hε] at hc
    linarith
  have e1 := abs_le.mp (h x hx (by linarith))
  have e2 := abs_le.mp (h (2 * x) (by linarith) (by linarith))
  have e4 := abs_le.mp (h (4 * x) (by linarith) (by linarith))
  have hlow := second_difference_ge N hN
  rw [← hxdef] at hlow
  -- the second difference is at most `30 C x²`
  have hup : 3 * germDefect (2 * x) - 2 * germDefect x - germDefect (4 * x) ≤ 30 * C * x ^ 2 := by
    nlinarith [e1.1, e1.2, e2.1, e2.2, e4.1, e4.2]
  have hx2 : 0 < x ^ 2 := by positivity
  have : x ^ 2 * (∑ i ∈ range N, (1 / ((i : ℝ) + 1))) ≤ x ^ 2 * (120 * C) := by
    nlinarith
  have := le_of_mul_le_mul_left this hx2
  linarith

end FormCDefectGerm
end QOU.Archimedean

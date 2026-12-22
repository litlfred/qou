import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.ComboLower

/-!
# `FormCDefectNoSecondOrderGerm`, step 10 of 11: `second_difference_ge`

Split from `QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm` so that
each module carries one archimedean step. The overview is in `FormCDefectNoSecondOrderGerm.lean`.

Archimedean step: T2 second_difference_ge
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- **Lower bound by the harmonic sum.** At `x = 1/(2N)` the second difference is at least
`x² H_N / 4`. -/
theorem second_difference_ge (N : ℕ) (hN : 0 < N) :
    (1 / (2 * (N : ℝ))) ^ 2 / 4 * ∑ i ∈ range N, (1 / ((i : ℝ) + 1)) ≤
      3 * germDefect (2 * (1 / (2 * (N : ℝ)))) - 2 * germDefect (1 / (2 * (N : ℝ)))
        - germDefect (4 * (1 / (2 * (N : ℝ)))) := by
  set x := 1 / (2 * (N : ℝ)) with hxdef
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  have hx : 0 ≤ x := by positivity
  have hs := second_difference_eq hx
  rw [← hs.tsum_eq]
  calc x ^ 2 / 4 * ∑ i ∈ range N, (1 / ((i : ℝ) + 1))
      = ∑ i ∈ range N, x ^ 2 / (4 * ((i : ℝ) + 1)) := by
        rw [mul_sum]; refine sum_congr rfl (fun i _ => ?_)
        have : (0 : ℝ) < (i : ℝ) + 1 := by positivity
        field_simp
    _ ≤ ∑ i ∈ range N, combo x i := by
        refine sum_le_sum (fun i hi => combo_lower hx i ?_)
        have hi' : (i : ℝ) + 1 ≤ N := by
          have := mem_range.mp hi; exact_mod_cast this
        calc ((i : ℝ) + 1) * x ≤ (N : ℝ) * x := mul_le_mul_of_nonneg_right hi' hx
          _ = 1 / 2 := by rw [hxdef]; field_simp
    _ ≤ ∑' i, combo x i := hs.summable.sum_le_tsum _ (fun i _ => combo_nonneg x i)

end FormCDefectGerm
end QOU.Archimedean

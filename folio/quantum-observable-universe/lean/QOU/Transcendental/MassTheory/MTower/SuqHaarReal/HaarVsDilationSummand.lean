import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.VermaQdimHasSum

/-!
# `SuqHaarReal`, step 5 of 7: `haar_vs_dilation_summand`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T1 haar_vs_dilation_summand
-/

set_option autoImplicit false
namespace QOU.MTowerF10

theorem haar_vs_dilation_summand {p x : ℝ} (k : ℕ) (hx : x ≠ 0) (hp : p ≠ 0) :
    x * ((1 - p) * p ^ k * Real.log (1 + x * p ^ k)) =
      (1 - p) * (x * p ^ k) * Real.log (1 + x * p ^ k) ∧
    (1 - p) * Real.log (1 + x * p ^ k) =
      (1 - p) * (x * p ^ k) * (Real.log (1 + x * p ^ k) / (x * p ^ k)) := by
  refine ⟨by ring, ?_⟩
  have : x * p ^ k ≠ 0 := mul_ne_zero hx (pow_ne_zero _ hp)
  field_simp

end QOU.MTowerF10

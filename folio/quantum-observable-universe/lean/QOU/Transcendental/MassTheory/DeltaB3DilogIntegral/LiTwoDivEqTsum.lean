import QOU.Transcendental.MassTheory.DeltaB3DilogIntegral.TermEqIntegral

/-!
# `DeltaB3DilogIntegral`, step 2 of 3: `LiTwo_div_eq_tsum`

Split from `QOU.Transcendental.MassTheory.DeltaB3DilogIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DeltaB3DilogIntegral.lean`.

Archimedean step: T2 LiTwo_div_eq_tsum
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace DeltaB3DilogIntegral

open _root_.QPochhammer (LiTwo)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open MeasureTheory intervalIntegral

/-- `Li₂(t)/t` as a series, for `t ≠ 0`. -/
theorem LiTwo_div_eq_tsum {t : ℝ} (ht : t ≠ 0) :
    LiTwo t / t = ∑' k : ℕ, t ^ k / ((k : ℝ) + 1) ^ 2 := by
  unfold LiTwo
  rw [← tsum_div_const]
  congr 1
  funext k
  rw [pow_succ]
  field_simp

end DeltaB3DilogIntegral
end QOU.Archimedean

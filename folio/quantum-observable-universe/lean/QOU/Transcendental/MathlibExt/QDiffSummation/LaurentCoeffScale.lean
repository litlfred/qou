import QOU.Transcendental.MathlibExt.QDiffSummation.HasSumLaurent
import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeffUnique

/-!
# Laurent coefficients of `f(q z)`

Archimedean step: T1 laurentCoeff_scale
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem laurentCoeff_scale {q : ℂ} (hq : q ≠ 0) {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ)
    (n : ℤ) : laurentCoeff (fun z => f (q * z)) n = q ^ n • laurentCoeff f n := by
  refine laurentCoeff_of_hasSum (a := fun n => q ^ n • laurentCoeff f n) ?_ (fun z hz => ?_) n
  · refine (summable_of_bounds (fun n => norm_nonneg (laurentCoeff f n))
      (fun r hr => exists_norm_laurentCoeff_le hf hr) (norm_pos_iff.2 hq)).congr fun n => ?_
    rw [norm_smul, norm_zpow, mul_comm]
  · have hz0 : z ≠ 0 := by rintro rfl; simp at hz
    refine (hasSum_laurent hf (mul_ne_zero hq hz0)).congr_fun fun n => ?_
    rw [smul_smul, mul_comm q z, mul_zpow]

end MathlibExt.QDiffSummation

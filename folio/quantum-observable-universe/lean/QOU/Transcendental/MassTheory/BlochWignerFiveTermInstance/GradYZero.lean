import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.GradXZero

/-!
# `BlochWignerFiveTermInstance`, step 17 of 24: `gradY_zero`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 gradY_zero
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof
section Args
variable {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

/-- The `y`-gradient coefficient of the five-term sum vanishes. -/
theorem gradY_zero :
    -(cD y * 1) + cD (y / x) * (1 / x)
      - cD ((1 - x) * y / ((1 - y) * x)) * ((1 - x⁻¹) * (-((1 - y⁻¹) ^ 2)⁻¹ * (y ^ 2)⁻¹))
      + cD ((1 - x) / (1 - y)) * ((1 - x) * ((1 - y) ^ 2)⁻¹) = 0 := by
  have hA : (1 : ℂ) - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  have hB : (1 : ℂ) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hZ : x - y ≠ 0 := sub_ne_zero.2 hxy
  have hB' : y - 1 ≠ 0 := sub_ne_zero.2 hy1
  have hA' : x - 1 ≠ 0 := sub_ne_zero.2 hx1
  set LX := Real.log ‖x‖
  set LA := Real.log ‖1 - x‖
  set LY := Real.log ‖y‖
  set LB := Real.log ‖1 - y‖
  set LZ := Real.log ‖x - y‖
  rw [cD_eq (g := 1 - y) rfl rfl rfl,
    cD_eq (f := y / x) (g := (x - y) / x) (by field_simp) (log_norm_div hy0 hx0)
      (log_norm_div hZ hx0),
    cD_eq (g := (x - y) / ((1 - y) * x)) (one_sub_f4 hx0 hx1 hy0 hy1 hxy)
      (by rw [log_norm_div (mul_ne_zero hA hy0) (mul_ne_zero hB hx0), log_norm_mul hA hy0,
        log_norm_mul hB hx0])
      (by rw [log_norm_div hZ (mul_ne_zero hB hx0), log_norm_mul hB hx0]),
    cD_eq (g := (x - y) / (1 - y)) (by field_simp; ring) (log_norm_div hA hB)
      (log_norm_div hZ hB)]
  push_cast
  field_simp
  ring

end Args

end QOU.Archimedean.FiveTermProof

import QOU.StandardModel.KoideQVersion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `KoideQVersionReal`, step 1 of 2: `koide_pivotal_sech`

Split from `QOU.Transcendental.StandardModel.KoideQVersionReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KoideQVersionReal.lean`.

Archimedean step: T1 koide_pivotal_sech
-/

namespace QOU.StandardModel.KoideQVersion

/-- `(q² + 1)²/(3(q⁴ + 1)) = (1 + 1/cosh(2λ))/3` at `q = e^λ`. -/
theorem koide_pivotal_sech (l : ℝ) :
    (Real.exp l ^ 2 + 1) ^ 2 / (3 * (Real.exp l ^ 4 + 1)) = (1 + 1 / Real.cosh (2 * l)) / 3 := by
  have he : 0 < Real.exp l := Real.exp_pos l
  have h2 : Real.exp (2 * l) = Real.exp l ^ 2 := by rw [← Real.exp_nat_mul]; ring_nf
  have hm : Real.exp (-(2 * l)) = (Real.exp l ^ 2)⁻¹ := by rw [Real.exp_neg, h2]
  rw [Real.cosh_eq, h2, hm]
  have h4 : Real.exp l ^ 4 + 1 ≠ 0 := by positivity
  have hq : Real.exp l ^ 2 ≠ 0 := by positivity
  have hc : Real.exp l ^ 2 + (Real.exp l ^ 2)⁻¹ ≠ 0 := by positivity
  field_simp
  ring

end QOU.StandardModel.KoideQVersion

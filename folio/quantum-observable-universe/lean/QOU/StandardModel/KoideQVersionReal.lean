import QOU.StandardModel.KoideQVersion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The q-Koide quotient as a hyperbolic secant (evaluation layer, §7c)

At `q = e^λ`, the pivotal (closed-link) Koide quotient of `KoideQVersion.koide_pivotal`,
`Q(q) = (q² + 1)²/(3(q⁴ + 1)) = (1 + 2/(q² + q⁻²))/3`, is `(1 + sech(2λ))/3` (`koide_pivotal_sech`).
At `λ = 0` it is `2/3`: the singlet and doublet Temperley–Lieb blocks carry equal weight, i.e. Koide's
relation is block equipartition. No `sorry`, no axiom.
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

/-- At `λ = 0` the quotient is `2/3`. -/
theorem koide_pivotal_sech_zero : (1 + 1 / Real.cosh (2 * 0)) / 3 = (2 : ℝ) / 3 := by
  simp; norm_num

end QOU.StandardModel.KoideQVersion

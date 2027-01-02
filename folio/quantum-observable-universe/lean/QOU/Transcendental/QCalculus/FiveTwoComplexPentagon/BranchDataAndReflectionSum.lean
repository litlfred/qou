import QOU.Core.FiveTwoSaddleSumRule
import QOU.Transcendental.Nuclear.FiveTwoReflectionDischarged

/-!
# Branch data and reflection sum at the three roots of `y³ − 2y² + 3y − 1`

The roots are exactly `a`, `ā`, `t` with `Im a > 0` and `0 < t < 1`, the branch integers are
`+1`, `−1`, `0`, and the reflection sum holds for the continued dilogarithm
`cLiTwoExt y = −∫₀¹ log(1 − y z)/z dz`. No reflection hypothesis is left.

Archimedean step: T1 branch_data_and_reflection_sum
-/

namespace QOU.QBeta.FiveTwoComplexPentagon

open Complex QOU.MathlibExt

/-- The three roots of `y³ − 2y² + 3y − 1`, which are also the solutions of `y² = (1 − y)³`,
their branch integers `+1, −1, 0`, and the sum of the dilogarithm over the roots and their
reflections `1 − y`. -/
theorem branch_data_and_reflection_sum :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (∀ y : ℂ, y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0
          ↔ y = a ∨ y = (starRingEnd ℂ) a ∨ y = (t : ℂ))
      ∧ (∀ y : ℂ, y ^ 2 = (1 - y) ^ 3 ↔ y = a ∨ y = (starRingEnd ℂ) a ∨ y = (t : ℂ))
      ∧ 2 * Complex.log a - 3 * Complex.log (1 - a) = 2 * (Real.pi : ℂ) * I
      ∧ 2 * Complex.log ((starRingEnd ℂ) a) - 3 * Complex.log (1 - (starRingEnd ℂ) a)
          = -(2 * (Real.pi : ℂ) * I)
      ∧ 2 * Complex.log (t : ℂ) - 3 * Complex.log (1 - (t : ℂ)) = 0
      ∧ (cLiTwoExt a + cLiTwoExt ((starRingEnd ℂ) a) + cLiTwoExt (t : ℂ))
        + (cLiTwoExt (1 - a) + cLiTwoExt (1 - (starRingEnd ℂ) a) + cLiTwoExt (1 - (t : ℂ)))
        = (Real.pi : ℂ) ^ 2 / 2
          - (2 / 3) * (Complex.log a ^ 2 + Complex.log ((starRingEnd ℂ) a) ^ 2
              + Complex.log (t : ℂ) ^ 2)
          + (2 * (Real.pi : ℂ) * I / 3)
              * (Complex.log a - Complex.log ((starRingEnd ℂ) a)) := by
  obtain ⟨S⟩ := (inferInstance : Nonempty SaddleRoots)
  have hroots : ∀ y : ℂ, y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0
      ↔ y = S.a ∨ y = (starRingEnd ℂ) S.a ∨ y = (S.t : ℂ) := by
    intro y
    rw [show y ^ 3 - 2 * y ^ 2 + 3 * y - 1
        = (y - S.a) * ((y - (starRingEnd ℂ) S.a) * (y - (S.t : ℂ))) by
      linear_combination y ^ 2 * S.hsum - y * S.hp2 + S.hprod,
      mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero]
  exact ⟨S.t, S.a, S.ht0, S.ht1, S.him, hroots,
    fun y => (_root_.FiveTwo.cubic_iff_sq_eq_cube y).symm.trans (hroots y),
    S.branch_upper, S.branch_lower, S.branch_real, S.sum_reflection⟩

end QOU.QBeta.FiveTwoComplexPentagon

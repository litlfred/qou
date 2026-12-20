import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.FiveTwoSaddleSumRule

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `fiveTwo_sum_V`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The corpus's own conjecture, proved.**

`FiveTwo.FiveTwoSaddleSumRule` was stated there as a class without an instance.
With `Vⱼ = 3·Li₂(yⱼ) + (log yⱼ + bⱼπi)²` and `b = (−1, +1, +1)` on the three
roots `(y₁, y₂, y₃)` of `y³ − 2y² + 3y − 1 = 0`,

    Σⱼ Vⱼ = −3π²/2 + 2π·log(y₃)·i

so `Σⱼ Re Vⱼ = −3π²/2` (discharging the class's field) and
`Σⱼ Im Vⱼ = 2π·log y₃`, both proved directly below. -/
theorem fiveTwo_sum_V :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ (3 * cLiTwoExt a + (Complex.log a + (-1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        + (3 * cLiTwoExt ((starRingEnd ℂ) a)
            + (Complex.log ((starRingEnd ℂ) a) + (1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        + (3 * cLiTwoExt (t : ℂ)
            + (Complex.log (t : ℂ) + (1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        = ((-3 * (Real.pi ^ 2 / 2) : ℝ) : ℂ)
          + ((2 * Real.pi * Real.log t : ℝ) : ℂ) * Complex.I := by
  obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
  set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
  have hst : S.t = t := rfl
  refine ⟨t, S.a, h0, h1, S.him, ?_, S.cubic_a, S.cubic_conj_a, ?_⟩
  · exact S.cubic_t
  · have hsum := S.sum_cLiTwoExt_closed
    have hla := S.log_a
    have hlb := S.log_conj_a
    have hlt := S.log_t
    rw [hst] at hsum hla hlb hlt
    rw [hla, hlb, hlt]
    have hI : Complex.I ^ 2 = -1 := Complex.I_sq
    push_cast at hsum ⊢
    linear_combination (3 / 2 : ℂ) * hsum
      + (2 * (S.a.arg : ℂ) ^ 2 - 4 * (Real.pi : ℂ) * (S.a.arg : ℂ)
          + 3 * (Real.pi : ℂ) ^ 2) * hI

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon

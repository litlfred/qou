import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SumLogMulLogOneSub

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `sum_cLiTwoExt_eq_sum_cRogersL_sub`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- `Σ Li₂ = Σ L − ½·Σ log·log`, by the definition of `cRogersL`. This is the
whole of the `Σ L` ↔ `A` conversion; the content is in evaluating the second sum. -/
theorem sum_cLiTwoExt_eq_sum_cRogersL_sub {a b c : ℂ} :
    cLiTwoExt a + cLiTwoExt b + cLiTwoExt c
      = (cRogersL a + cRogersL b + cRogersL c)
        - (Complex.log a * Complex.log (1 - a) + Complex.log b * Complex.log (1 - b)
            + Complex.log c * Complex.log (1 - c)) / 2 := by
  unfold cRogersL
  ring

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon

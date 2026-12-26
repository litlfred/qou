import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `branch_upper`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- **The branch integer at the upper root is `+1`** — the exact branch value
`ε₁ = +1` at the `Im > 0` root of `y³ − 2y² + 3y − 1 = 0`. -/
theorem branch_upper :
    2 * Complex.log S.a - 3 * Complex.log (1 - S.a) = 2 * (Real.pi : ℂ) * Complex.I :=
  saddle_branch_eq_upper S.ne_zero S.one_sub_ne_zero S.cubic_a S.him S.re_le_one

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

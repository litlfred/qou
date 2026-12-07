import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.BranchReal

/-!
# `FiveTwoComplexPentagon`, step 36 of 45: `branch_upper`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 branch_upper
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)
theorem branch_upper :
    2 * Complex.log S.a - 3 * Complex.log (1 - S.a) = 2 * (Real.pi : ℂ) * Complex.I :=
  saddle_branch_eq_upper S.ne_zero S.one_sub_ne_zero S.cubic_a S.him S.re_le_one

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

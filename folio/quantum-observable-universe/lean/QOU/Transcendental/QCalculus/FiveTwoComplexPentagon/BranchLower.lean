import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.BranchUpper

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `branch_lower`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- **The branch integer at the lower root is `−1`.** With `branch_upper` and
`branch_real` this is the full exact branch datum `ε = (+1, −1, 0)` on the three
roots of `y³ − 2y² + 3y − 1 = 0`. -/
theorem branch_lower :
    2 * Complex.log ((starRingEnd ℂ) S.a) - 3 * Complex.log (1 - (starRingEnd ℂ) S.a)
      = -(2 * (Real.pi : ℂ) * Complex.I) := by
  have hcube : ((starRingEnd ℂ) S.a) ^ 3 - 2 * ((starRingEnd ℂ) S.a) ^ 2
      + 3 * ((starRingEnd ℂ) S.a) - 1 = 0 := by
    have h := congrArg (starRingEnd ℂ) S.cubic_a
    simpa [map_ofNat] using h
  have hne : ((starRingEnd ℂ) S.a) ≠ 0 := by
    simpa using S.ne_zero
  have h1ne : (1 : ℂ) - (starRingEnd ℂ) S.a ≠ 0 := by
    intro hc
    apply S.one_sub_ne_zero
    have := congrArg (starRingEnd ℂ) hc
    simpa using this
  refine saddle_branch_eq_lower hne h1ne hcube (by simpa using S.him) ?_
  simpa using S.re_le_one

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

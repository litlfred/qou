import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.SaddleBranchEqLower

/-!
# `FiveTwoComplexPentagon`, step 35 of 43: `branch_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 branch_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure

/-! #### The root data, packaged

Every hypothesis Route 64's capstone still carries is a consequence of one
bundle: the saddle cubic has a real root in `(0,1)` and a conjugate pair. Stating
that once and deriving the rest keeps the inputs auditable — each field is a
checkable fact about the cubic, and nothing numeric appears. -/

namespace SaddleRoots

variable (S : SaddleRoots)

/-- **The branch integer at the real root is `0`.** -/
theorem branch_real :
    2 * Complex.log (S.t : ℂ) - 3 * Complex.log (1 - (S.t : ℂ)) = 0 :=
  saddle_branch_eq_real S.ht0 S.ht1 S.cubic_t

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

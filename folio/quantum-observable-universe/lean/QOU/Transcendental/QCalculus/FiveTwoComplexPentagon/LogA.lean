import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogNorm

/-!
# `FiveTwoComplexPentagon`, step 37 of 43: `log_a`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_a
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `log a = −½·log t + i·arg a`. -/
theorem log_a : Complex.log S.a
    = -((Real.log S.t : ℝ) : ℂ) / 2 + ((S.a.arg : ℝ) : ℂ) * Complex.I := by
  rw [Complex.log, S.log_norm]
  push_cast
  ring

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

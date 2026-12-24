import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.ThreeLogA3

/-!
# `FiveTwoComplexPentagon`, step 41 of 43: `log_A3`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_A3
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `log A₃ = ½·log t + i·(π − arg a)/3`. -/
theorem log_A3 : Complex.log S.A3
    = ((Real.log S.t : ℝ) : ℂ) / 2 + (((Real.pi - S.a.arg) / 3 : ℝ) : ℂ) * Complex.I := by
  have h := S.three_log_A3
  rw [S.log_a] at h
  push_cast
  linear_combination h / 3

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

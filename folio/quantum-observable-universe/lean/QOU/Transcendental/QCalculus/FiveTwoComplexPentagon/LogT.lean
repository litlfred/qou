import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogA

/-!
# `FiveTwoComplexPentagon`, step 38 of 43: `log_t`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_t
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `log t` is real. -/
theorem log_t : Complex.log (S.t : ℂ) = ((Real.log S.t : ℝ) : ℂ) :=
  clog_of_eq_ofReal S.ht0 rfl

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

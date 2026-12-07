import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.BranchLower

/-!
# `FiveTwoComplexPentagon`, step 38 of 45: `log_norm`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_norm
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-! ##### The four logarithms, evaluated

`log a`, `log b`, `log t`, `log A₃`, `log B₃` in terms of `log t` and `arg a`
alone. With these, Route 68's capstone becomes the sum rule's stated form. -/

theorem log_norm : Real.log ‖S.a‖ = -(Real.log S.t) / 2 := by
  have hns := S.norm_sq_eq
  have h := congrArg Real.log hns
  rw [Real.log_mul (pow_pos S.norm_pos 2).ne' S.ht0.ne', Real.log_pow] at h
  simp only [Real.log_one, Nat.cast_ofNat] at h
  linarith

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

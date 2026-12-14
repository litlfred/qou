import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogT

/-!
# `FiveTwoComplexPentagon`, step 39 of 43: `log_conj_a`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_conj_a
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `log (conj a) = −½·log t − i·arg a`. -/
theorem log_conj_a : Complex.log ((starRingEnd ℂ) S.a)
    = -((Real.log S.t : ℝ) : ℂ) / 2 - ((S.a.arg : ℝ) : ℂ) * Complex.I := by
  rw [Complex.log_conj _ (arg_ne_pi_of_im_ne_zero (ne_of_gt S.him)), S.log_a]
  simp only [map_add, map_div₀, map_neg, map_mul, map_ofNat, Complex.conj_ofReal,
    Complex.conj_I]
  ring

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

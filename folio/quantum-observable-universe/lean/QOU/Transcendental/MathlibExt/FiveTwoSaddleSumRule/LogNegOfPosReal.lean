import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.LogNegOfImNeg
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 3 of 11: `log_neg_of_pos_real`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_neg_of_pos_real
-/


namespace FiveTwo

open Complex


/-- On the positive real axis, negation adds `πi` (`arg` of a negative real is
`π`, not `−π`: the principal branch is closed from above). -/
theorem log_neg_of_pos_real {x : ℝ} (hx : 0 < x) :
    Complex.log (-(x : ℂ)) = Complex.log (x : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have hneg : ((-x : ℝ) : ℂ) = -(x : ℂ) := by push_cast; ring
  rw [← hneg]
  simp only [Complex.log, Complex.norm_real, Complex.arg_ofReal_of_neg (by linarith : (-x : ℝ) < 0),
    Complex.arg_ofReal_of_nonneg hx.le]
  rw [norm_neg]
  push_cast
  ring


end FiveTwo

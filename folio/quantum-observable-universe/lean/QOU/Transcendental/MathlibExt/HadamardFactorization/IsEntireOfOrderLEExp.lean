import QOU.Transcendental.MathlibExt.HadamardFactorization.MultipliableCanonicalProduct
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 7 of 11: `isEntireOfOrderLE_exp`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isEntireOfOrderLE_exp
-/

namespace HadamardFactorization

open scoped BigOperators

theorem isEntireOfOrderLE_exp : IsEntireOfOrderLE Complex.exp 1 := by
  refine ⟨Complex.differentiable_exp, 1, 1, one_pos, fun z => ?_⟩
  rw [Complex.norm_exp]
  simp only [one_mul, Real.rpow_one]
  exact Real.exp_le_exp.mpr (Complex.re_le_norm z)

end HadamardFactorization

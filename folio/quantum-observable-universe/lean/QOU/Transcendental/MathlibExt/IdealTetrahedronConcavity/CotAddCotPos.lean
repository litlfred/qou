import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.CotAddCotEq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 9 of 12: `cot_add_cot_pos`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_add_cot_pos
-/


namespace IdealTetrahedronConcavity

open Real


/-- Hence `cot α + cot γ > 0`, so the Hessian's diagonal entries are negative. -/
theorem cot_add_cot_pos (t : AngleTriple) :
    0 < Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ := by
  rw [cot_add_cot_eq t]
  exact div_pos t.sin_β_pos (mul_pos t.sin_α_pos t.sin_γ_pos)


end IdealTetrahedronConcavity

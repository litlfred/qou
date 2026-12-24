import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.CotAddCotPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 10 of 12: `hessian_neg_definite`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hessian_neg_definite
-/


namespace IdealTetrahedronConcavity

open Real


/-! ## Negative definiteness -/

/-- **The Hessian of the ideal-tetrahedron volume is negative definite.**

Entries `A = -(cot α + cot γ)`, `B = -cot γ`, `C = -(cot β + cot γ)`.  The proof
is the two identities: `A < 0` by `cot_add_cot_pos`, and `A·C - B² = 1` by
`cot_cyclic_sum_eq_one`.

Holds at every interior point of the simplex, the regular octahedral triple
`(π/4, π/4, π/2)` included — there `cot γ = 0` and the matrix looks degenerate,
but the determinant is still exactly `1`. -/
theorem hessian_neg_definite (t : AngleTriple) {x y : ℝ} (hxy : x ≠ 0 ∨ y ≠ 0) :
    (-(Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ)) * x ^ 2
      + 2 * (-(Real.cos t.γ / Real.sin t.γ)) * x * y
      + (-(Real.cos t.β / Real.sin t.β + Real.cos t.γ / Real.sin t.γ)) * y ^ 2 < 0 := by
  set ca := Real.cos t.α / Real.sin t.α
  set cb := Real.cos t.β / Real.sin t.β
  set cg := Real.cos t.γ / Real.sin t.γ
  have hA : -(ca + cg) < 0 := neg_neg_iff_pos.mpr (cot_add_cot_pos t)
  have hid : ca * cb + cb * cg + cg * ca = 1 := cot_cyclic_sum_eq_one t
  have hdet : 0 < (-(ca + cg)) * (-(cb + cg)) - (-cg) ^ 2 := by nlinarith [hid]
  exact QOU.Core.OrderedRingConvexity.quadratic_neg_of_lead_neg_of_det_pos hA hdet hxy


end IdealTetrahedronConcavity

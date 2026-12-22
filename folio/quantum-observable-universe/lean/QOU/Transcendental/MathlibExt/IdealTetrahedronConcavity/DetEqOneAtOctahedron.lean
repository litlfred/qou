import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.HessianDetEqOne
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 12 of 12: `det_eq_one_at_octahedron`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 det_eq_one_at_octahedron
-/


namespace IdealTetrahedronConcavity

open Real


/-- The determinant is `1` at the octahedral point — the potentially degenerate
one — so negative definiteness is not lost there. -/
theorem det_eq_one_at_octahedron :
    (-(Real.cos regularOctahedron.α / Real.sin regularOctahedron.α
        + Real.cos regularOctahedron.γ / Real.sin regularOctahedron.γ))
      * (-(Real.cos regularOctahedron.β / Real.sin regularOctahedron.β
        + Real.cos regularOctahedron.γ / Real.sin regularOctahedron.γ))
      - (-(Real.cos regularOctahedron.γ / Real.sin regularOctahedron.γ)) ^ 2 = 1 :=
  hessian_det_eq_one regularOctahedron


end IdealTetrahedronConcavity

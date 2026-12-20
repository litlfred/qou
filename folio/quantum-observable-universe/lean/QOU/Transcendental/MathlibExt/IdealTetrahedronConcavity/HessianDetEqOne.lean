import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.HessianNegDefinite
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 11 of 12: `hessian_det_eq_one`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hessian_det_eq_one
-/


namespace IdealTetrahedronConcavity

open Real


/-- The determinant, isolated: it is exactly `1` everywhere on the simplex — not
merely positive.  Recorded separately because the exactness is the surprising
part and is what keeps the octahedral point non-degenerate. -/
theorem hessian_det_eq_one (t : AngleTriple) :
    (-(Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ))
        * (-(Real.cos t.β / Real.sin t.β + Real.cos t.γ / Real.sin t.γ))
      - (-(Real.cos t.γ / Real.sin t.γ)) ^ 2 = 1 := by
  have hid := cot_cyclic_sum_eq_one t
  nlinarith [hid]

/-! ## Non-vacuity: the simplex is inhabited, including the awkward point

Every theorem above is universally quantified over `AngleTriple`.  If that
structure were empty they would all hold vacuously, so the two triples the corpus
actually cares about are exhibited. -/

/-- The regular ideal TETRAHEDRON triple — m004's Casson-Rivin optimum
(`M004AngleStructure.regular_unique_on_fixed_locus`), in radians. -/
noncomputable def regularTetrahedron : AngleTriple where
  α := Real.pi / 3
  β := Real.pi / 3
  γ := Real.pi / 3
  hα := by positivity
  hβ := by positivity
  hγ := by positivity
  sum := by ring

/-- The regular ideal OCTAHEDRON triple — L6a4's unique symmetric point
(`L6a4AngleStructure.unique_symmetric_point`), in radians.

This is the case worth having: `cot(π/2) = 0`, so the Hessian's off-diagonal
vanishes and the matrix *looks* degenerate. It is not — `hessian_det_eq_one`
gives determinant exactly `1` here too. -/
noncomputable def regularOctahedron : AngleTriple where
  α := Real.pi / 4
  β := Real.pi / 4
  γ := Real.pi / 2
  hα := by positivity
  hβ := by positivity
  hγ := by positivity
  sum := by ring


end IdealTetrahedronConcavity

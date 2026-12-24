import QOU.Transcendental.MassTheory.UICPerBlockLogSymmetryCurvature.SymmetryCurvaturePos

/-!
# `UICPerBlockLogSymmetryCurvature`, step 2 of 3: `allPairs_additive_secondDiff_pos`

Split from `QOU.Transcendental.MassTheory.UICPerBlockLogSymmetryCurvature` so that each module carries one archimedean step
(issue #12834). The file's overview is in `UICPerBlockLogSymmetryCurvature.lean`.

Archimedean step: T3 allPairs_additive_secondDiff_pos
-/

namespace QOU.Mass.UICPerBlockLogSymmetryCurvature

open QOU.Mass.UICPerBlockLogPairTerm

/-- The same statement read through `census_secondDiff`: the all-pairs additive binding is
**strictly convex** in `Z`, so the symmetric nucleus is a strict minimum — an anti-valley,
not a valley of stability. -/
theorem allPairs_additive_secondDiff_pos {bpp bpn bnn A Z : ℝ}
    (hpp : 0 < bpp) (hnn : 0 < bnn) (hne : bpp ≠ bnn)
    (hmid : (bpp + bnn) / 2 ≤ bpn) (c : ℝ) :
    0 < fwd (fwd (census c (-Real.log bpp) (-Real.log bpn) (-Real.log bnn) A)) Z := by
  rw [census_secondDiff]
  have := symmetryCurvature_pos hpp hnn hne hmid
  linarith

#print axioms symmetryCurvature_pos
#print axioms allPairs_additive_secondDiff_pos

end QOU.Mass.UICPerBlockLogSymmetryCurvature

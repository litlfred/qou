import QOU.Transcendental.MassTheory.QReebEigenphaseCompact.CompactEigenphaseBounded

/-!
# `QReebEigenphaseCompact`, step 3 of 6: `eigenphase_recovers_ratio`

Split from `QOU.Transcendental.MassTheory.QReebEigenphaseCompact` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QReebEigenphaseCompact.lean`.

Archimedean step: T3 eigenphase_recovers_ratio
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **The compact eigenphase recovers the character ratio exactly** (lossless): on a block with
`|χ/d| ≤ 1`, `cos(arccos(χ/d)) = χ/d`. -/
theorem eigenphase_recovers_ratio (r : ℝ) (h1 : -1 ≤ r) (h2 : r ≤ 1) :
    Real.cos (Real.arccos r) = r :=
  Real.cos_arccos h1 h2

end QOU.MassTheory.QReebEigenphaseCompact

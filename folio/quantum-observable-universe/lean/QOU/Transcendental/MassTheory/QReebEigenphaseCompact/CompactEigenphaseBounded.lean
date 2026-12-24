import QOU.Transcendental.MassTheory.QReebEigenphaseCompact.NoRotationAngleOfBoost

/-!
# `QReebEigenphaseCompact`, step 2 of 6: `compact_eigenphase_bounded`

Split from `QOU.Transcendental.MassTheory.QReebEigenphaseCompact` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QReebEigenphaseCompact.lean`.

Archimedean step: T3 compact_eigenphase_bounded
-/

namespace QOU.MassTheory.QReebEigenphaseCompact

/-- **A compact eigenphase is a bounded, dimensionless invariant.** When `|χ_λ/d_λ| ≤ 1` the rotation
angle `θ_λ = Real.arccos (χ_λ/d_λ)` lies in `[0, π]` — a bounded, scale-free quantity. (`Real.arccos`
maps into `[0, π]` unconditionally; the point recorded here is the *upper* bound `θ_λ ≤ π`, so any
predictor assembled from the eigenphases is bounded and carries no absolute scale.) -/
theorem compact_eigenphase_bounded (x : ℝ) : Real.arccos x ≤ Real.pi :=
  Real.arccos_le_pi x

end QOU.MassTheory.QReebEigenphaseCompact

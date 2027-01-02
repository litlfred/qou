import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.MemDomain

/-!
# The gnomonic chart of `S³ = SU(2)`, step 13 of 19: `crossL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.crossL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The cross product as a continuous bilinear map. -/
noncomputable def crossL : V3 →L[ℝ] V3 →L[ℝ] V3 :=
  LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap : (V3 →ₗ[ℝ] V3) ≃ₗ[ℝ] _).toLinearMap ∘ₗ crossProduct)

theorem crossL_apply (u v : V3) : crossL u v = crossProduct u v := rfl

end QOU.Eightfold.ButruilleNK.SU2

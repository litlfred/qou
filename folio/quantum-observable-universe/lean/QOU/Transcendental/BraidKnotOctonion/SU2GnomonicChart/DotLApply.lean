import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.CrossLApply

/-!
# The gnomonic chart of `S³ = SU(2)`, step 14 of 19: `dotL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.dotL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The scalar product as a continuous bilinear map. -/
noncomputable def dotL : V3 →L[ℝ] V3 →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap : (V3 →ₗ[ℝ] ℝ) ≃ₗ[ℝ] _).toLinearMap ∘ₗ
      dotProductBilin ℝ ℝ)

theorem dotL_apply (u v : V3) : dotL u v = dotProduct u v := rfl

end QOU.Eightfold.ButruilleNK.SU2

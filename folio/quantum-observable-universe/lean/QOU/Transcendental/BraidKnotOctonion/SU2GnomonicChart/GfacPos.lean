import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousIm

/-!
# The gnomonic chart of `S³ = SU(2)`, step 4 of 19: `gfac_pos`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.gfac_pos`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The factor `1/√(1 + |u|²)`. -/
noncomputable def gfac (u : V3) : ℝ := (√(1 + dotProduct u u))⁻¹

theorem gfac_pos (u : V3) : 0 < gfac u :=
  inv_pos.mpr (Real.sqrt_pos.mpr (by have := dot_nonneg u; linarith))

end QOU.Eightfold.ButruilleNK.SU2

import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.GfacPos

/-!
# The gnomonic chart of `S³ = SU(2)`, step 5 of 19: `gfac_sq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.gfac_sq`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem gfac_sq (u : V3) : gfac u * gfac u * (1 + dotProduct u u) = 1 := by
  have h : 0 < 1 + dotProduct u u := by have := dot_nonneg u; linarith
  rw [gfac, ← mul_inv, Real.mul_self_sqrt h.le, inv_mul_cancel₀ h.ne']

end QOU.Eightfold.ButruilleNK.SU2

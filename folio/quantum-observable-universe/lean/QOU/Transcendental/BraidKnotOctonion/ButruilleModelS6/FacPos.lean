import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.DtApply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 3 of 36: `fac_pos`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fac_pos`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The factor `1 / √(1 + |u|²)`. -/
noncomputable def facE (u : E6) : ℝ := (√(aff u ⬝ᵥ aff u))⁻¹

theorem fac_pos (u : E6) : 0 < facE u := inv_pos.mpr (Real.sqrt_pos.mpr (aff_pos u))

end QOU.Eightfold.ButruilleNK.S6

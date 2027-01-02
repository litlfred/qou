import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FacPos

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 4 of 36: `fac_sq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fac_sq`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem fac_sq (u : E6) : facE u * facE u * (aff u ⬝ᵥ aff u) = 1 := by
  have h := Real.mul_self_sqrt (aff_pos u).le
  have h1 := inv_mul_cancel₀ (Real.sqrt_pos.mpr (aff_pos u)).ne'
  rw [facE]
  set t := √(aff u ⬝ᵥ aff u)
  linear_combination (-(t⁻¹ * t⁻¹)) * h + (t⁻¹ * t + 1) * h1

end QOU.Eightfold.ButruilleNK.S6

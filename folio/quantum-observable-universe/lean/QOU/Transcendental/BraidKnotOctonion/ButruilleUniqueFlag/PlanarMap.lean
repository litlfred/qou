import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.PlanarForm

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 2 of 11: `planar_map`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.planar_map`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- A real linear map of a complex line that commutes with `±i` is complex linear. -/
theorem planar_map {c : ℂ →L[ℝ] ℂ} (h : c Complex.I = Complex.I * c 1) (z : ℂ) :
    c z = c 1 * z := by
  have e : z = z.re • (1 : ℂ) + z.im • Complex.I := by apply Complex.ext <;> simp
  conv_lhs => rw [e]
  rw [map_add, map_smul, map_smul, h]
  conv_rhs => rw [e]
  simp only [Complex.real_smul]
  ring

end QOU.Eightfold.ButruilleNK.Flag

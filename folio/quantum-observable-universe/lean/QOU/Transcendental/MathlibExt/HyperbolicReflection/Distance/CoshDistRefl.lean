import MathlibExt.HyperbolicReflection.Wall
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.CoshDistEq

/-!
# Reflections in geodesics and the distance of the upper half-plane

Archimedean step: T3 `cosh_dist_refl`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane
open scoped MatrixGroups

/-- How a reflection changes a distance. -/
theorem cosh_dist_refl (n : Form) (hn : n.pair n = 1) (z z' : ℍ) :
    Real.cosh (dist z (refl n hn • z')) = Real.cosh (dist z z') + wall n z * wall n z' / 2 := by
  have hy := z.im_pos
  have h1 : ∀ z' : ℍ, Real.cosh (dist z z') =
      wall ⟨(2 * z.im)⁻¹, z.re / (2 * z.im), (z.re ^ 2 + z.im ^ 2) / (2 * z.im)⟩ z' := by
    intro z'
    have hy' := z'.im_pos
    rw [cosh_dist_eq, wall]
    field_simp
    ring
  rw [h1, h1, wall_refl]
  simp only [Form.pair, wall]
  field_simp
  ring

end MathlibExt.UpperHalfPlaneWall

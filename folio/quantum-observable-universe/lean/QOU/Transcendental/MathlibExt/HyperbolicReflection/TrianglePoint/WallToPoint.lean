import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import MathlibExt.HyperbolicReflection.Triangle
import Mathlib.Topology.Compactness.Compact
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# Hyperbolic triangles in the upper half-plane

Archimedean step: T3 `wall_toPoint`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

/-- The point with the coordinates `a = |z|² / y`, `b = x / y`, `c = 1 / y`, up to a factor. -/
noncomputable def toPoint (a b c : ℝ) (hc : 0 < c) (hd : 0 < a * c - b ^ 2) : ℍ :=
  ⟨⟨b / c, Real.sqrt (a * c - b ^ 2) / c⟩, div_pos (Real.sqrt_pos.2 hd) hc⟩

/-- The wall function at the point with given coordinates. -/
theorem wall_toPoint (n : Form) {a b c : ℝ} (hc : 0 < c) (hd : 0 < a * c - b ^ 2) :
    wall n (toPoint a b c hc hd) =
      (n.u * a - 2 * n.v * b + n.w * c) / Real.sqrt (a * c - b ^ 2) := by
  have h1 := Real.sqrt_pos.2 hd
  have h2 := Real.sq_sqrt hd.le
  have hre : (toPoint a b c hc hd).re = b / c := rfl
  have him : (toPoint a b c hc hd).im = Real.sqrt (a * c - b ^ 2) / c := rfl
  rw [wall, hre, him, div_eq_div_iff (by positivity) h1.ne', div_pow, div_pow, h2]
  field_simp
  ring

end MathlibExt.UpperHalfPlaneWall

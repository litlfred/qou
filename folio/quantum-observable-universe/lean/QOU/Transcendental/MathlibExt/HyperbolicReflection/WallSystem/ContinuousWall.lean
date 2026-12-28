import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.SimpleSmul

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `continuous_wall`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

variable {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)
include h

omit h in
/-- Wall functions are continuous. -/
theorem continuous_wall (n : Form) : Continuous (wall n) := by
  unfold wall
  refine Continuous.div ?_ UpperHalfPlane.continuous_im fun z => z.im_pos.ne'
  have := UpperHalfPlane.continuous_im
  have := UpperHalfPlane.continuous_re
  fun_prop

end MathlibExt.UpperHalfPlaneWall

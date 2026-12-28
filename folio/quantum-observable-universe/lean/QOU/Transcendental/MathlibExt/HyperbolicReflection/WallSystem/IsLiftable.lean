import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.MulPowSmul

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `IsWallSystem.isLiftable`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

variable {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)
include h

/-- The reflections satisfy the Coxeter relations. -/
theorem IsWallSystem.isLiftable :
    M.IsLiftable (fun i => MulAction.toPermHom (GL (Fin 2) ℝ) ℍ (refl (n i) (h.self i))) := by
  intro i j
  rw [← map_mul, ← map_pow]
  ext1 z
  exact h.mul_pow_smul i j z

end MathlibExt.UpperHalfPlaneWall

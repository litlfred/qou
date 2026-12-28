import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsLiftable

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `IsWallSystem.simple_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

variable {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)
include h

/-- The action of the Coxeter group on the upper half-plane. -/
noncomputable abbrev IsWallSystem.action : MulAction M.Group ℍ :=
  MulAction.compHom ℍ (M.toCoxeterSystem.lift ⟨_, h.isLiftable⟩)

/-- A simple reflection acts as the reflection in its geodesic. -/
theorem IsWallSystem.simple_smul (i : B) (z : ℍ) :
    letI := h.action
    M.toCoxeterSystem.simple i • z = refl (n i) (h.self i) • z := by
  change (M.toCoxeterSystem.lift ⟨_, h.isLiftable⟩) (M.toCoxeterSystem.simple i) z = _
  rw [CoxeterSystem.lift_apply_simple]
  rfl

end MathlibExt.UpperHalfPlaneWall

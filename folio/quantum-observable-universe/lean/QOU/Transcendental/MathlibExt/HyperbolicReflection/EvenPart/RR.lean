import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContinuous

/-!
# Eigenfunctions with a character, and the reflection group of a triangle

Archimedean step: T3 `IsWallSystem.r_r`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- The simple reflection `i` as a map of the upper half-plane. -/
noncomputable abbrev IsWallSystem.r (i : B) (z : ℍ) : ℍ := refl (n i) (h.self i) • z

/-- A reflection is an involution. -/
theorem IsWallSystem.r_r (i : B) (z : ℍ) : h.r i (h.r i z) = z := by
  rw [IsWallSystem.r, IsWallSystem.r, ← MulAction.mul_smul, refl_mul_self, one_smul]

end MathlibExt.UpperHalfPlaneWall

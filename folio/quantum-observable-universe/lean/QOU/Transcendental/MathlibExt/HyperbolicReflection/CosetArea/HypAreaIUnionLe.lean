import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.TsumHypAreaLe

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `hypArea_iUnion_le`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- Hyperbolic area is countably subadditive. -/
theorem hypArea_iUnion_le {ι : Type*} [Countable ι] (S : ι → Set ℍ) :
    hypArea (⋃ i, S i) ≤ ∑' i, hypArea (S i) := by
  rw [hypArea, Set.image_iUnion]
  exact lintegral_iUnion_le _ _

end MathlibExt.UpperHalfPlaneWall

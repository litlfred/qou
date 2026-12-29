import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaPos

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `IsWallSystem.countable`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

include h in
/-- The reflection group is countable. -/
theorem IsWallSystem.countable [Finite B] {o : ℍ} (ho : ∀ i, 0 < wall (n i) o) :
    Countable M.Group := by
  letI := h.action
  have h1 := h.isReflectionAction
  rw [← Set.countable_univ_iff]
  have : (Set.univ : Set M.Group) = ⋃ k : ℕ, {w | dist (w • o) o ≤ k} := by
    ext w
    simp only [Set.mem_univ, Set.mem_iUnion, Set.mem_setOf_eq, true_iff]
    exact exists_nat_ge _
  rw [this]
  exact Set.countable_iUnion fun k => (h1.finite_dist_le ho o k).countable

end MathlibExt.UpperHalfPlaneWall

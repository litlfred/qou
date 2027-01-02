import QOU.Transcendental.MathlibExt.IndiscreteSeparation
import Mathlib.Topology.Covering.Basic
import Mathlib.CategoryTheory.Endomorphism

/-!
# CoveringAction: `isOpen_image_of_mulAction`

* `isOpen_image_of_mulAction`: the image of an open set under the quotient by a group action is
  open.

Archimedean step: T3 `isOpen_image_of_mulAction`
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

section Topological

variable {G : Type v} {E B : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace B]
  [MulAction G E] [ContinuousConstSMul G E] {p : E → B}

/-- The image of an open set under the quotient by a group action is open. -/
theorem isOpen_image_of_mulAction (hp : IsQuotientMap p)
    (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) {V : Set E} (hV : IsOpen V) :
    IsOpen (p '' V) := by
  rw [← hp.isOpen_preimage]
  have : p ⁻¹' (p '' V) = ⋃ g : G, (fun x => g • x) ⁻¹' V := by
    ext x
    simp only [Set.mem_preimage, Set.mem_image, Set.mem_iUnion]
    constructor
    · rintro ⟨y, hy, e⟩
      obtain ⟨g, rfl⟩ := (orb _ _).mp e.symm
      exact ⟨g, hy⟩
    · rintro ⟨g, hg⟩
      exact ⟨_, hg, ((orb _ _).mpr ⟨g, rfl⟩).symm⟩
  rw [this]
  exact isOpen_iUnion fun g => hV.preimage (continuous_const_smul g)

end Topological

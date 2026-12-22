import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 1 of 18: `covers_split`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 covers_split
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section PullPull
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G]

end PullPull

variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- A family is **reached** if pulling `H²` back from the hemispheres to it is a
bijection, along some refinement. -/
def Reach {κ : Type} (U : κ → Opens S2) : Prop :=
  ∃ (r : κ → Fin 4) (hr : ∀ j, U j ≤ hemi (r j)),
    Function.Bijective (H2.pull (𝒜 := contPresheaf S2 G) (U := hemi) r (fun j => homOfLE (hr j)))

/-- A family **covers** the sphere. -/
def Covers {κ : Type} (U : κ → Opens S2) : Prop := ∀ p : S2, ∃ j, p ∈ U j
variable {G}

theorem covers_split {κ : Type} [DecidableEq κ] {U : κ → Opens S2} {v : κ} {A B : Opens S2}
    (hcov : U v ≤ A ⊔ B) (h : Covers U) : Covers (splitFam U v A B) := by
  intro p
  obtain ⟨j, hj⟩ := h p
  by_cases hjv : j = v
  · subst hjv
    rcases hcov hj with h | h
    · exact ⟨none, h⟩
    · exact ⟨some j, by simpa using h⟩
  · exact ⟨some j, by rw [splitFam_some_ne hjv]; exact hj⟩
end CentralExtension.Cech

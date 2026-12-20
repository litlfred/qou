import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.BoxCover0
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.MemBox

/-!
# `CechSphereFine`, step 5 of 18: `box_cover1`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 box_cover1
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

theorem box_cover1 {i : Fin 4} {a b c d lo hi : ℝ} (hab : a < b) (hlh : lo < hi) :
    box i a b c d ≤ box i a b c hi ⊔ box i a b lo d := by
  intro p hp
  have ht := tfun_pos_of_mem_box hab hp
  obtain ⟨h1, h2, h3, h4⟩ := mem_box.1 hp
  by_cases h : p.1 1 < hi * tfun i p.1
  · exact Or.inl (mem_box.2 ⟨h1, h2, h3, h⟩)
  · exact Or.inr (mem_box.2 ⟨h1, h2, by nlinarith, h4⟩)
end CentralExtension.Cech

import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.TfunPosOfMemBox
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.MemBox

/-!
# `CechSphereFine`, step 3 of 18: `box_mono`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 box_mono
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

theorem box_mono {i : Fin 4} {a b c d a' b' c' d' : ℝ} (ha : a ≤ a') (hb : b' ≤ b)
    (hc : c ≤ c') (hd : d' ≤ d) (hab : a' < b') : box i a' b' c' d' ≤ box i a b c d := by
  intro p hp
  have ht := tfun_pos_of_mem_box hab hp
  obtain ⟨h1, h2, h3, h4⟩ := mem_box.1 hp
  refine mem_box.2 ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith
end CentralExtension.Cech

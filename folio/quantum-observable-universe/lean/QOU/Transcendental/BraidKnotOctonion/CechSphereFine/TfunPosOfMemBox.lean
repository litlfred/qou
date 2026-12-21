import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.CoversSplit
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 2 of 18: `tfun_pos_of_mem_box`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tfun_pos_of_mem_box
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-! ### Box geometry -/

theorem tfun_pos_of_mem_box {i : Fin 4} {a b c d : ℝ} (hab : a < b) {p : S2}
    (hp : p ∈ box i a b c d) : 0 < tfun i p.1 := box_le_hemi hab hp
end CentralExtension.Cech

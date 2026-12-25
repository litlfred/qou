import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.Split1Fam
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 9 of 18: `reach_core`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reach_core
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-- The core boxes as a box family. -/
noncomputable def coreData : BoxData (Fin 4) where
  i := id
  a _ := -3
  b _ := 3
  c _ := -3
  d _ := 3
  hab _ := by norm_num
  hcd _ := by norm_num
  ha _ := le_rfl
  hb _ := le_rfl
  hc _ := le_rfl
  hd _ := le_rfl

theorem reach_core : Reach G coreData.fam :=
  ⟨id, core_le_hemi, hemi_core_bijective⟩
end CentralExtension.Cech

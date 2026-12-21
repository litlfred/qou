import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.ConnFamilyHemi

/-!
# `CechSphereBoxes`, step 18 of 19: `connFamily_core`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 connFamily_core
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem connFamily_core : ConnFamily core :=
  connFamily_of_lc (box_isLC (ι := Fin 4) id (fun _ => -3) (fun _ => 3) (fun _ => -3) (fun _ => 3))

end CentralExtension.Cech

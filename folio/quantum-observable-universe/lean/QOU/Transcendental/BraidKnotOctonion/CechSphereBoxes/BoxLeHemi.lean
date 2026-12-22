import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.BoxIsLC

/-!
# `CechSphereBoxes`, step 9 of 19: `box_le_hemi`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 box_le_hemi
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem box_le_hemi {i : Fin 4} {a b c d : ℝ} (hab : a < b) : box i a b c d ≤ hemi i := by
  intro p hp
  obtain ⟨h1, h2, -, -⟩ := mem_box.1 hp
  change 0 < tfun i p.1
  nlinarith

end CentralExtension.Cech

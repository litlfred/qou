import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.TfunSqSum

/-!
# `CechSphereBoxes`, step 12 of 19: `sphere_sq`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sphere_sq
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem sphere_sq (p : S2) : p.1 0 ^ 2 + p.1 1 ^ 2 + p.1 2 ^ 2 = 1 := by
  have h1 : ‖p.1‖ = 1 := mem_sphere_zero_iff_norm.1 p.2
  rw [← norm_sq_three, h1]; norm_num

end CentralExtension.Cech

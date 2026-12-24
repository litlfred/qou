import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.BoxLeHemi

/-!
# `CechSphereBoxes`, step 10 of 19: `norm_sq_three`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_sq_three
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-! ### The core boxes -/

/-- The core box `|u₀|, |u₁| < 3` of hemisphere `i`. -/
noncomputable def core (i : Fin 4) : Opens S2 := box i (-3) 3 (-3) 3

theorem norm_sq_three (x : E3) : ‖x‖ ^ 2 = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq]; simp [Fin.sum_univ_three, Real.norm_eq_abs, sq_abs]

end CentralExtension.Cech

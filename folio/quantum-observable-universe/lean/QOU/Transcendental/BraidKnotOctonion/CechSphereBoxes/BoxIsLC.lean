import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.MemBox

/-!
# `CechSphereBoxes`, step 8 of 19: `box_isLC`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 box_isLC
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem box_isLC {ι : Type} (i : ι → Fin 4) (a b c d : ι → ℝ) :
    IsLCFamily (fun j => box (i j) (a j) (b j) (c j) (d j)) :=
  fun _ => ⟨_, boxForms_finite _ _ _ _ _, boxForms_nonempty _ _ _ _ _, rfl⟩

end CentralExtension.Cech

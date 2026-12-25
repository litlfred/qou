import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.NormSqThree

/-!
# `CechSphereBoxes`, step 11 of 19: `tfun_sq_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tfun_sq_sum
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem tfun_sq_sum (x : E3) :
    tfun 0 x ^ 2 + tfun 1 x ^ 2 + tfun 2 x ^ 2 + tfun 3 x ^ 2 =
      4 * (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) := by
  simp only [tfun_apply, tsgn]; simp; ring

end CentralExtension.Cech

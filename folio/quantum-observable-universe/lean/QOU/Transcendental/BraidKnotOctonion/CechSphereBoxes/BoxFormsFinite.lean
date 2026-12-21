import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.ConnFamilyOfLc

/-!
# `CechSphereBoxes`, step 5 of 19: `boxForms_finite`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 boxForms_finite
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-! ### Boxes in the hemisphere coordinates -/

/-- The four forms cutting out the box `a < u₀ < b`, `c < u₁ < d` in hemisphere `i`. -/
noncomputable def boxForms (i : Fin 4) (a b c d : ℝ) : Set (E3 →L[ℝ] ℝ) :=
  {EuclideanSpace.proj 0 - a • tfun i, b • tfun i - EuclideanSpace.proj 0,
    EuclideanSpace.proj 1 - c • tfun i, d • tfun i - EuclideanSpace.proj 1}

theorem boxForms_finite (i : Fin 4) (a b c d : ℝ) : (boxForms i a b c d).Finite := by
  simp [boxForms]

end CentralExtension.Cech

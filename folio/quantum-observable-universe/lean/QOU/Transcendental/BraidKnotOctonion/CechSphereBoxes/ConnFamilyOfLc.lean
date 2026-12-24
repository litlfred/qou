import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.LcOpenInf

/-!
# `CechSphereBoxes`, step 4 of 19: `connFamily_of_lc`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 connFamily_of_lc
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- A family of linear-cone pieces. -/
def IsLCFamily {ι : Type} (U : ι → Opens S2) : Prop :=
  ∀ i, ∃ (L : Set (E3 →L[ℝ] ℝ)) (hL : L.Finite), L.Nonempty ∧ U i = lcOpen L hL

theorem connFamily_of_lc {ι : Type} {U : ι → Opens S2} (h : IsLCFamily U) : ConnFamily U := by
  constructor
  · intro i j k
    obtain ⟨L₁, h₁, n₁, e₁⟩ := h i
    obtain ⟨L₂, h₂, -, e₂⟩ := h j
    obtain ⟨L₃, h₃, -, e₃⟩ := h k
    rw [e₁, e₂, e₃, lcOpen_inf, lcOpen_inf]
    exact isPreconnected_lcOpen _ ((n₁.mono Set.subset_union_left).mono Set.subset_union_left)
  · intro i j
    obtain ⟨L₁, h₁, n₁, e₁⟩ := h i
    obtain ⟨L₂, h₂, -, e₂⟩ := h j
    rw [e₁, e₂, lcOpen_inf]
    exact isPreconnected_lcOpen _ (n₁.mono Set.subset_union_left)

end CentralExtension.Cech

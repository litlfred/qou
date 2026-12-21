import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes

/-!
# `CechSphereBoxes`, step 2 of 19: `isPreconnected_lcOpen`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isPreconnected_lcOpen
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem isPreconnected_lcOpen {L : Set (E3 →L[ℝ] ℝ)} (hL : L.Finite) (hne : L.Nonempty) :
    IsPreconnected ((lcOpen L hL : Opens S2) : Set S2) := by
  have himg : Subtype.val '' ((lcOpen L hL : Opens S2) : Set S2) =
      lcCone L ∩ Metric.sphere 0 1 := by
    ext x; constructor
    · rintro ⟨p, hp, rfl⟩; exact ⟨hp, p.2⟩
    · rintro ⟨hx, hs⟩; exact ⟨⟨x, hs⟩, hx, rfl⟩
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
  refine isPreconnected_cone_inter_sphere ?_ ?_ ?_
  · intro x hx y hy a b ha hb hab f hf
    have hx' := hx f hf; have hy' := hy f hf
    simp only [map_add, map_smul, smul_eq_mul]
    rcases ha.eq_or_lt with h | h
    · subst h; simp at hab; subst hab; simpa using hy'
    · exact add_pos_of_pos_of_nonneg (mul_pos h hx') (mul_nonneg hb hy'.le)
  · obtain ⟨f, hf⟩ := hne
    intro h; have := h f hf; simp at this
  · intro x hx t ht f hf
    simpa [map_smul, smul_eq_mul] using mul_pos ht (hx f hf)

end CentralExtension.Cech

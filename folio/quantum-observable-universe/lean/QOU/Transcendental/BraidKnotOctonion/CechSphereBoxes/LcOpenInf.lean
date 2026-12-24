import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.IsPreconnectedLcOpen

/-!
# `CechSphereBoxes`, step 3 of 19: `lcOpen_inf`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lcOpen_inf
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

theorem lcOpen_inf {L L' : Set (E3 →L[ℝ] ℝ)} (hL : L.Finite) (hL' : L'.Finite) :
    lcOpen L hL ⊓ lcOpen L' hL' = lcOpen (L ∪ L') (hL.union hL') := by
  ext p
  simp only [Opens.coe_inf, Set.mem_inter_iff, SetLike.mem_coe, mem_lcOpen, Set.mem_union]
  constructor
  · rintro ⟨h1, h2⟩ f (hf | hf)
    exacts [h1 f hf, h2 f hf]
  · intro h; exact ⟨fun f hf => h f (Or.inl hf), fun f hf => h f (Or.inr hf)⟩

end CentralExtension.Cech

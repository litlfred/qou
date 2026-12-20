import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.ConnFamilyCore

/-!
# `CechSphereBoxes`, step 19 of 19: `hemi_core_bijective`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hemi_core_bijective
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- **Shrinking the hemispheres to the core boxes keeps `H²`.** -/
theorem hemi_core_bijective {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
    [DiscreteTopology G] :
    Function.Bijective (H2.pull (𝒜 := contPresheaf S2 G) (U := hemi) (Equiv.refl (Fin 4))
      (fun j => homOfLE (core_le_hemi j))) := by
  refine sameNerve_pull_bijective (Equiv.refl _) core_le_hemi connFamily_hemi connFamily_core
    (fun i j k _ => ?_) (fun i j k l h => ?_)
  · obtain ⟨l, hi, hj, hk⟩ := exists_fourth i j k
    exact (n3_iff _ _ _ _).2 ⟨vpt l, vpt_mem_core hi.symm, vpt_mem_core hj.symm,
      vpt_mem_core hk.symm⟩
  · obtain ⟨t, h1, h2, h3, h4⟩ := (n4_iff _ _ _ _ _).1 h
    obtain ⟨m, hm⟩ := hemi_no_quad t
    have ne : ∀ a : Fin 4, t ∈ hemi a → a ≠ m := fun a ha e => hm (e ▸ ha)
    exact (n4_iff _ _ _ _ _).2 ⟨vpt m, vpt_mem_core (ne _ h1), vpt_mem_core (ne _ h2),
      vpt_mem_core (ne _ h3), vpt_mem_core (ne _ h4)⟩

end CentralExtension.Cech

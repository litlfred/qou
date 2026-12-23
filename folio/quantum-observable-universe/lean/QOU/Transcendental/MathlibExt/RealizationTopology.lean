import QOU.Transcendental.MathlibExt.RealizationTopology.FiniteCell

/-!
# Topology of the realization

* `SSet.isClosedEmbedding_toTop_map`: the realization of an injective map is a closed embedding.
* `SSet.isClosed_singleton`: points of a realization are closed.
* `SSet.exists_finite_of_isCompact`: a compact set meets the interiors of only finitely many
  nondegenerate simplices.

Archimedean step: T3 `finite_of_isCompact`
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- A compact set meets only finitely many cells. -/
theorem finite_of_isCompact (Q : Set (toTop.obj K)) (hQ : IsCompact Q) : (cell '' Q).Finite := by
  by_contra hinf
  obtain ⟨P, hPQ, hP⟩ := Set.SurjOn.exists_bijOn_subset (Set.surjOn_image cell Q)
  have closed (S : Set (toTop.obj K)) (hS : S ⊆ P) : IsClosed S := by
    rw [isClosed_iff]
    intro n x
    have : pointOf x ⁻¹' S = pointOf x ⁻¹' (S ∩ Set.range (pointOf x)) := by
      ext t; simp
    rw [this]
    have fin : (S ∩ Set.range (pointOf x)).Finite := by
      refine Set.Finite.of_finite_image ((finite_cell x).subset ?_)
        ((hP.injOn.mono hS).mono Set.inter_subset_left)
      rintro _ ⟨_, ⟨_, ⟨t, rfl⟩⟩, rfl⟩
      exact ⟨t, rfl⟩
    refine IsClosed.preimage (charMap x).hom.continuous ?_
    rw [← Set.biUnion_of_singleton (S ∩ Set.range (pointOf x))]
    exact fin.isClosed_biUnion fun p _ => isClosed_singleton p
  have hPinf : P.Infinite := fun h => hinf (hP.image_eq ▸ h.image cell)
  obtain ⟨z, _, hz⟩ := hPinf.exists_accPt_of_subset_isCompact hQ hPQ
  have := (closed (P \ {z}) Set.diff_subset).closure_eq
  rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt, this] at hz
  exact hz.2 rfl

end SSet

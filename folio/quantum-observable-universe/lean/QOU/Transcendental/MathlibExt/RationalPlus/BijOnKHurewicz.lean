import QOU.Transcendental.MathlibExt.RationalPlus.ExistsUniqueCover

/-!
# RationalPlus: `bijOn_kHurewicz`

* `bijOn_kHurewicz`: **The rational K-groups are the primitive homology of `GL(R)`**: for `n ≥ 2`
  the Hurewicz map `k ⊗ K_n(R) → H_n(GL(R); k)` is injective and its image is the module of
  primitive classes.

Archimedean step: T3 `bijOn_kHurewicz`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

include hk in
/-- **The rational K-groups are the primitive homology of `GL(R)`**: for `n ≥ 2` the Hurewicz map
`k ⊗ K_n(R) → H_n(GL(R); k)` is injective and its image is the module of primitive classes. -/
theorem bijOn_kHurewicz (n : ℕ) :
    Set.BijOn (kHurewicz R k n) Set.univ (primitiveHomology k (stableGL R) (n + 2)) := by
  obtain ⟨e, he⟩ : ∃ e, plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R) :=
    ⟨_, coneCover.proj_basePt (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)⟩
  obtain ⟨h₁, h₂, h₃⟩ := exists_unique_cover R k hk e n
  have hq := piTensor_coverProj_bijective R k he n
  have hS := bijOn_primitiveHomology_elementary R k (n := n + 2) (by omega)
  refine ⟨fun s _ => ?_, ((injective_iff_map_eq_zero _).2 fun s hs => ?_).injOn, fun y hy => ?_⟩
  · obtain ⟨t, rfl⟩ := hq.2 s
    obtain ⟨z, hz, h⟩ := h₁ t
    rw [kHurewicz_piTensor R k he n t z h]
    exact hS.mapsTo hz
  · obtain ⟨t, rfl⟩ := hq.2 s
    obtain ⟨z, hz, h⟩ := h₁ t
    rw [kHurewicz_piTensor R k he n t z h] at hs
    have h0 := hS.injOn hz (zero_mem _) (hs.trans (map_zero _).symm)
    rw [(LinearEquiv.map_eq_zero_iff _).1 h0, map_zero] at h
    rw [h₃ (h.symm.trans (map_zero _).symm), map_zero]
  · obtain ⟨w, hw, rfl⟩ := hS.surjOn hy
    obtain ⟨z, rfl⟩ := (nerveEquiv (elementaryGL R) k (n + 2)).surjective w
    obtain ⟨t, h⟩ := h₂ z hw
    exact ⟨_, Set.mem_univ _, kHurewicz_piTensor R k he n t z h⟩

end KTheory

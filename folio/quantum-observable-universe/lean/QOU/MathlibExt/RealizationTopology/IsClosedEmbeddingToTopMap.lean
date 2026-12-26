import QOU.Transcendental.MathlibExt.RealizationTopology.IsClosedSingleton

/-!
# RealizationTopology: `isClosedEmbedding_toTop_map`

* `isClosedEmbedding_toTop_map`: the realization of an injective map is a closed embedding.
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The realization of an injective map is a closed embedding. -/
theorem isClosedEmbedding_toTop_map (f : K ⟶ L) [Mono f] : IsClosedEmbedding (toTop.map f) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (toTop.map f).hom.continuous
    (toTop_map_injective f) fun C hC => ?_
  have inj (l : ℕ) : Function.Injective (f.app (op ⦋l⦌)) :=
    (mono_iff_injective _).mp ((NatTrans.mono_iff_mono_app f).mp inferInstance _)
  rw [isClosed_iff]
  intro n x
  refine isClosed_of_faces x _ fun l θ => ?_
  by_cases h : ∃ a : K _⦋l⦌, f.app _ a = L.map θ.op x
  · obtain ⟨a, ha⟩ := h
    refine ⟨pointOf a ⁻¹' C, (isClosed_iff C).mp hC l a, fun r hr => ?_, fun r _ hr => ?_⟩
    · exact ⟨pointOf a r, hr, by rw [toTop_map_pointOf, ha]⟩
    · obtain ⟨p, hp, e⟩ := hr
      rw [← ha, ← toTop_map_pointOf] at e
      exact Set.mem_preimage.mpr (toTop_map_injective f e ▸ hp)
  · refine ⟨∅, isClosed_empty, fun r hr => hr.elim, fun r hr ⟨p, hp, e⟩ => h ?_⟩
    obtain ⟨m, b, s, hb, hs, rfl⟩ := exists_normalForm p
    obtain ⟨k, σ, hσ, z, hz⟩ := L.exists_nonDegenerate (L.map θ.op x)
    have h' : pointOf (f.app _ b) s = pointOf z.1 (push σ r) := by
      rw [← pointOf_map, ← hz, ← e, toTop_map_pointOf]
    have e := normalForm_unique ((nonDegenerate_iff_of_mono f _).mpr hb) hs z.2
      (hr.push σ (SimplexCategory.epi_iff_surjective.mp hσ)) h'
    obtain rfl := congrArg Sigma.fst e
    have e' : f.app _ b = z.1 := congrArg Prod.fst (eq_of_heq (Sigma.mk.inj e).2)
    refine ⟨K.map σ.op b, ?_⟩
    rw [hz, ← e']
    exact FunctorToTypes.naturality _ _ f σ.op b

end SSet

import QOU.Transcendental.MathlibExt.RealizationTopology.IsClosedOfFaces

/-!
# RealizationTopology: `isClosed_singleton`

* `isClosed_singleton`: points of the realization are closed.

Archimedean step: T3 `isClosed_singleton`
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- Points of the realization are closed. -/
theorem isClosed_singleton (p : toTop.obj K) : IsClosed ({p} : Set (toTop.obj K)) := by
  obtain ⟨m, y, s, hy, hs, rfl⟩ := exists_normalForm p
  rw [isClosed_iff]
  intro n x
  refine isClosed_of_faces x _ fun l θ => ?_
  refine ⟨⋃ σ : {σ : ⦋l⦌ ⟶ ⦋m⦌ // K.map θ.op x = K.map σ.op y}, push σ.1 ⁻¹' {s}, ?_, ?_, ?_⟩
  · have : Finite (⦋l⦌ ⟶ ⦋m⦌) := by
      refine Finite.of_injective (fun θ => (θ.toOrderHom : Fin (l + 1) → Fin (m + 1))) ?_
      intro a b h
      exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ h)
    exact isClosed_iUnion_of_finite fun σ =>
      (_root_.isClosed_singleton (x := s)).preimage (SimplexCategory.toTop.map σ.1).hom.continuous
  · intro r hr
    obtain ⟨⟨σ, hσ⟩, h⟩ := Set.mem_iUnion.mp hr
    change pointOf _ r = pointOf y s
    rw [hσ, pointOf_map]
    exact congrArg _ h
  · intro r hr h
    obtain ⟨k, σ, hσ, z, hz⟩ := K.exists_nonDegenerate (K.map θ.op x)
    have h' : pointOf z.1 (push σ r) = pointOf y s := by
      rw [← pointOf_map, ← hz]; exact h
    have e := normalForm_unique z.2 (hr.push σ (SimplexCategory.epi_iff_surjective.mp hσ)) hy hs h'
    obtain rfl := congrArg Sigma.fst e
    have e' := eq_of_heq (Sigma.mk.inj e).2
    exact Set.mem_iUnion.mpr ⟨⟨σ, hz.trans (congrArg _ (congrArg Prod.fst e'))⟩, congrArg Prod.snd e'⟩

end SSet

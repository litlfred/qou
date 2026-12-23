import QOU.Transcendental.MathlibExt.RealizationNormalForm
import QOU.Transcendental.MathlibExt.SubdivisionMesh

/-!
# Topology of the realization

* `SSet.isClosedEmbedding_toTop_map`: the realization of an injective map is a closed embedding.
* `SSet.isClosed_singleton`: points of a realization are closed.
* `SSet.exists_finite_of_isCompact`: a compact set meets the interiors of only finitely many
  nondegenerate simplices.
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

instance : T2Space (simplex.{u} n) := by
  have : T2Space (⦋n⦌ : SimplexCategory).toTopObj :=
    inferInstanceAs (T2Space (Subtype _))
  exact (simplexHomeo n).symm.t2Space

/-- The preimage in a simplex of a set of points, as a finite union over the faces. -/
theorem isClosed_of_faces (x : K _⦋n⦌) (S : Set (toTop.obj K))
    (h : ∀ (l : ℕ) (θ : ⦋l⦌ ⟶ ⦋n⦌), ∃ E : Set (simplex.{u} l), IsClosed E ∧
      (∀ r ∈ E, pointOf (K.map θ.op x) r ∈ S) ∧
      ∀ r, Interior r → pointOf (K.map θ.op x) r ∈ S → r ∈ E) :
    IsClosed (pointOf x ⁻¹' S) := by
  choose E hE h1 h2 using h
  have : pointOf x ⁻¹' S = ⋃ l : Fin (n + 1), ⋃ θ : (⦋l.1⦌ ⟶ ⦋n⦌), push θ '' E l θ := by
    ext t
    simp only [Set.mem_preimage, Set.mem_iUnion]
    constructor
    · intro ht
      obtain ⟨l, θ, r, hθ, hr, rfl⟩ := exists_face t
      have : Mono θ := SimplexCategory.mono_iff_injective.mpr hθ
      refine ⟨⟨l, Nat.lt_succ_of_le (SimplexCategory.le_of_mono θ)⟩, θ, r, ?_, rfl⟩
      exact h2 l θ r hr ((pointOf_map θ x r).symm ▸ ht)
    · rintro ⟨l, θ, r, hr, rfl⟩
      exact pointOf_map θ x r ▸ h1 _ θ r hr
  rw [this]
  have fin (l : ℕ) : Finite (⦋l⦌ ⟶ ⦋n⦌) := by
    refine Finite.of_injective (fun θ => (θ.toOrderHom : Fin (l + 1) → Fin (n + 1))) ?_
    intro a b h
    exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ h)
  refine isClosed_iUnion_of_finite fun l => ?_
  have := fin l
  refine isClosed_iUnion_of_finite fun θ => ?_
  exact ((hE l θ).isCompact.image (SimplexCategory.toTop.map θ).hom.continuous).isClosed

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

/-- The cell of a point: the nondegenerate simplex with the point in its interior. -/
noncomputable def cell (p : toTop.obj K) : Σ m : ℕ, K _⦋m⦌ :=
  ⟨(normalForm p).down.1, (normalForm p).down.2.1⟩

theorem cell_pointOf {y : K _⦋m⦌} {s : simplex.{u} m} (hy : y ∈ K.nonDegenerate m)
    (hs : Interior s) : cell (pointOf y s) = ⟨m, y⟩ := by
  rw [cell, normalForm_pointOf (isNormalForm_self hy hs)]

/-- The points of a simplex lie in finitely many cells. -/
theorem finite_cell (x : K _⦋n⦌) : (Set.range fun t => cell (pointOf x t)).Finite := by
  have fin (l : ℕ) : Finite (⦋l⦌ ⟶ ⦋n⦌) := by
    refine Finite.of_injective (fun θ => (θ.toOrderHom : Fin (l + 1) → Fin (n + 1))) ?_
    intro a b h
    exact SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ h)
  let g (i : Σ l : Fin (n + 1), (⦋l.1⦌ ⟶ ⦋n⦌)) : Σ m : ℕ, K _⦋m⦌ :=
    ⟨_, (K.exists_nonDegenerate (K.map i.2.op x)).choose_spec.choose_spec.choose_spec.choose.1⟩
  refine (Set.finite_range g).subset ?_
  rintro _ ⟨t, rfl⟩
  obtain ⟨l, θ, r, hθ, hr, rfl⟩ := exists_face t
  have : Mono θ := SimplexCategory.mono_iff_injective.mpr hθ
  refine ⟨⟨⟨l, Nat.lt_succ_of_le (SimplexCategory.le_of_mono θ)⟩, θ⟩, ?_⟩
  let h := K.exists_nonDegenerate (K.map θ.op x)
  have e : K.map θ.op x = _ := h.choose_spec.choose_spec.choose_spec.choose_spec
  have hσ : Epi h.choose_spec.choose := h.choose_spec.choose_spec.choose
  change _ = cell (pointOf x (push θ r))
  rw [← pointOf_map, e, pointOf_map, cell_pointOf
    h.choose_spec.choose_spec.choose_spec.choose.2
    (hr.push _ (SimplexCategory.epi_iff_surjective.mp hσ))]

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

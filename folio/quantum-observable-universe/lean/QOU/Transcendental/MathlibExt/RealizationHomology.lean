import QOU.Transcendental.MathlibExt.RealizationAttach

/-!
# Homology of an attachment

A map between two attachments of a simplex that sends the attached simplex to the attached simplex
is an isomorphism on relative homology, for the simplicial sets and for their realizations.

* `TopCat.relIso_of_iso`: a map of pairs that is a homeomorphism near the complement.
* `SSet.IsAttach.relIso_chains`, `SSet.IsAttach.relIso_toTop`.
* `SSet.IsAttach.quasiIso_compare`: the attaching step for the comparison map
  `SSet.compare k K : C(K) ⟶ S(|K|)`.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X' X : TopCat.{u}}

theorem quasiIso_chains_of_homotopic (f : X' ⟶ X) (g : X ⟶ X')
    (hfg : (f ≫ g).hom.Homotopic (𝟙 X' : X' ⟶ X').hom)
    (hgf : (g ≫ f).hom.Homotopic (𝟙 X : X ⟶ X).hom) : QuasiIso ((chains k).map f) := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  exact isIso_homologyMap_of_homotopic f g hfg hgf i

/-- If `q` maps the open set `U'` homeomorphically to `U`, and `V'`, `V` are open sets with
`V' ∪ U' = X'` and `V ∪ U = X`, then `(X', V') ⟶ (X, V)` is an isomorphism on relative homology. -/
theorem relIso_of_iso (q : X' ⟶ X) {V' U' : Set X'} {V U : Set X} (hV' : IsOpen V')
    (hU' : IsOpen U') (hV : IsOpen V) (hU : IsOpen U) (c' : V' ∪ U' = Set.univ)
    (c : V ∪ U = Set.univ) (r : of V' ⟶ of V) (hr : subι V' ≫ q = r ≫ subι V)
    (e : of U' ≅ of U) (he : e.hom ≫ subι U = subι U' ≫ q) (pre : ∀ x ∈ U', q x ∈ V → x ∈ V') :
    RelIso ((chains k).map (subι V')) ((chains k).map (subι V)) ((chains k).map r)
      ((chains k).map q) (by rw [← Functor.map_comp, hr, Functor.map_comp]) := by
  have he' (x : U') : (e.hom x : X) = q x := ConcreteCategory.congr_hom he x
  have hr' (x : V') : q x = r x := ConcreteCategory.congr_hom hr x
  have hi (x : U) : q (e.inv x) = x := by
    rw [← he', ← ConcreteCategory.comp_apply, e.inv_hom_id]; rfl
  let s : of (V' ∩ U' : Set X') ≅ of (V ∩ U : Set X) :=
    { hom := ofHom ⟨fun x => ⟨e.hom ⟨x, x.2.2⟩, by
          rw [he', hr' ⟨x, x.2.1⟩]; exact (r _).2, (e.hom _).2⟩,
        (continuous_subtype_val.comp (e.hom.hom.continuous.comp
          (continuous_subtype_val.subtype_mk _))).subtype_mk _⟩
      inv := ofHom ⟨fun x => ⟨e.inv ⟨x, x.2.2⟩, pre _ (e.inv _).2 (by rw [hi]; exact x.2.1),
          (e.inv _).2⟩,
        (continuous_subtype_val.comp (e.inv.hom.continuous.comp
          (continuous_subtype_val.subtype_mk _))).subtype_mk _⟩
      hom_inv_id := by
        refine TopCat.hom_ext (ContinuousMap.ext fun x => Subtype.ext ?_)
        exact congrArg (Subtype.val : U' → _) (ConcreteCategory.congr_hom e.hom_inv_id (⟨x, x.2.2⟩ : U'))
      inv_hom_id := by
        refine TopCat.hom_ext (ContinuousMap.ext fun x => Subtype.ext ?_)
        exact congrArg (Subtype.val : U → _) (ConcreteCategory.congr_hom e.inv_hom_id (⟨x, x.2.2⟩ : U)) }
  have is : IsIso s.hom := s.isIso_hom
  have E' := relIso_excision (k := k) V' U' (by rw [hV'.interior_eq, hU'.interior_eq, c'])
  have E := relIso_excision (k := k) V U (by rw [hV.interior_eq, hU.interior_eq, c])
  have m₁ := mono_chains (k := k) (subMap (Set.inter_subset_right : V' ∩ U' ⊆ U'))
    (Set.inclusion_injective Set.inter_subset_right)
  have m₂ := mono_chains (k := k) (subMap (Set.inter_subset_right : V ∩ U ⊆ U))
    (Set.inclusion_injective Set.inter_subset_right)
  have M := RelIso.of_quasiIso (i := (chains k).map (subMap (Set.inter_subset_right : V' ∩ U' ⊆ U')))
    (j := (chains k).map (subMap (Set.inter_subset_right : V ∩ U ⊆ U)))
    (p := (chains k).map s.hom) (q := (chains k).map e.hom)
    (by rw [← Functor.map_comp, ← Functor.map_comp]; rfl)
    (have := (chains k).map_isIso s.hom; inferInstance) inferInstance
  exact E'.of_comp_left (M.comp E) (by rw [← Functor.map_comp, ← Functor.map_comp, he])

end TopCat

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

include h in
theorem app_injective (n : ℕ) : Function.Injective (f.app (op ⦋n⦌)) :=
  have := h.mono
  (mono_iff_injective _).mp inferInstance

include h in
theorem map_epi_notMem {n : ℕ} (τ : ⦋n⦌ ⟶ ⦋m⦌) [Epi τ] (a : F _⦋n⦌) :
    f.app _ a ≠ K.map τ.op y := by
  intro e
  have := isSplitEpi_of_epi τ
  refine h.disjoint (F.map (section_ τ).op a) ?_
  rw [FunctorToTypes.naturality, e, ← FunctorToTypes.map_comp_apply, ← op_comp, IsSplitEpi.id]
  simp

include h' h w hq in
theorem relIso_chains :
    RelIso ((chains k).map f') ((chains k).map f) ((chains k).map p) ((chains k).map q)
      (by rw [← Functor.map_comp, w, Functor.map_comp]) := by
  have im {n : ℕ} (τ : ⦋n⦌ ⟶ ⦋m⦌) : q.app _ (K'.map τ.op y') = K.map τ.op y := by
    rw [FunctorToTypes.naturality, hq]
  have pre (n : ℕ) (x : K' _⦋n⦌) (b) (hb : q.app _ x = f.app _ b) : ∃ a, f'.app _ a = x := by
    rcases h'.cover n x with ha | ⟨τ, _, rfl⟩
    · exact ha
    · exact absurd (hb.symm.trans (im τ)) (h.map_epi_notMem τ b)
  have sq (n : ℕ) (a : F' _⦋n⦌) : q.app _ (f'.app _ a) = f.app _ (p.app _ a) :=
    congrFun (congrArg (fun g => NatTrans.app g (op ⦋n⦌)) w) a
  refine relIso_of_bijective f' f p q w h'.app_injective h.app_injective (fun n x => ?_)
    (fun n x x' e => ?_) pre
  · rcases h.cover n x with ha | ⟨τ, _, rfl⟩
    · exact Or.inl ha
    · exact Or.inr ⟨_, im τ⟩
  · rcases h'.cover n x with ha | ⟨τ, _, rfl⟩
    · exact Or.inr ha
    rcases h'.cover n x' with ⟨a, rfl⟩ | ⟨τ', _, rfl⟩
    · exact Or.inr (pre n _ _ (e.trans (sq n a)))
    · rw [im, im] at e
      rw [K.unique_nonDegenerate_map _ τ ⟨y, h.nonDegenerate⟩ rfl τ' ⟨y, h.nonDegenerate⟩ e]
      exact Or.inl rfl

/-- The open cell. -/
abbrev openCell (f : F ⟶ K) : Set (toTop.obj K) := (Set.range (toTop.map f))ᶜ

include h in
theorem isOpen_openCell : IsOpen (openCell f) :=
  have := h.mono
  (isClosedEmbedding_toTop_map f).isClosed_range.isOpen_compl

include h in
theorem punctured_union : punctured y ∪ openCell f = Set.univ := by
  refine Set.eq_univ_of_forall fun x => ?_
  by_cases hx : x = pointOf y (bary m)
  · exact Or.inr fun ⟨a, ha⟩ => h.map_mem_punctured a (ha.trans hx)
  · exact Or.inl hx

include h in
theorem exists_interior {x : toTop.obj K} (hx : x ∈ openCell f) :
    ∃ t, Interior t ∧ pointOf y t = x := (h.exists_point x).resolve_left hx

include hq in
theorem map_pointOf (t : simplex.{u} m) : toTop.map q (pointOf y' t) = pointOf y t := by
  rw [toTop_map_pointOf, hq]

include h' h hq in
theorem mapsTo_openCell (x : toTop.obj K') (hx : x ∈ openCell f') :
    toTop.map q x ∈ openCell f := by
  obtain ⟨t, ht, rfl⟩ := h'.exists_interior hx
  rw [map_pointOf q hq]
  exact fun e => (h.mem_range_iff t).mp e ht

/-- The open cells are homeomorphic. -/
noncomputable def cellIso : of (openCell f') ≅ of (openCell f) := by
  let g : openCell f' → openCell f := fun x => ⟨toTop.map q x, mapsTo_openCell h' h q hq x x.2⟩
  have cg : Continuous g :=
    ((toTop.map q).hom.continuous.comp continuous_subtype_val).subtype_mk _
  refine TopCat.isoOfHomeo (Equiv.toHomeomorphOfContinuousOpen (Equiv.ofBijective g ⟨?_, ?_⟩) cg ?_)
  · rintro ⟨x, hx⟩ ⟨x', hx'⟩ e
    obtain ⟨t, ht, rfl⟩ := h'.exists_interior hx
    obtain ⟨t', ht', rfl⟩ := h'.exists_interior hx'
    have e : toTop.map q (pointOf y' t) = toTop.map q (pointOf y' t') := congrArg Subtype.val e
    rw [map_pointOf q hq, map_pointOf q hq] at e
    exact Subtype.ext (congrArg (pointOf y') (h.eq_of_interior ht e))
  · rintro ⟨x, hx⟩
    obtain ⟨t, ht, rfl⟩ := h.exists_interior hx
    exact ⟨⟨pointOf y' t, fun e => (h'.mem_range_iff t).mp e ht⟩, Subtype.ext (map_pointOf q hq t)⟩
  · intro W hW
    have hW' : IsOpen (Subtype.val '' W) := h'.isOpen_openCell.isOpenMap_subtype_val W hW
    have : g '' W = Subtype.val ⁻¹' (toTop.map q '' (Subtype.val '' W)) := by
      ext z
      constructor
      · rintro ⟨x, hx, rfl⟩; exact ⟨x, ⟨x, hx, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨x, hx, rfl⟩, e⟩; exact ⟨x, hx, Subtype.ext e⟩
    change IsOpen (g '' W)
    rw [this]
    refine IsOpen.preimage continuous_subtype_val ?_
    rw [← h.isQuotientMap_total.isOpen_preimage, isOpen_sum_iff]
    constructor
    · convert isOpen_empty
      refine Set.eq_empty_of_forall_notMem fun a => ?_
      rintro ⟨_, ⟨x, hx, rfl⟩, e⟩
      exact mapsTo_openCell h' h q hq x x.2 ⟨a, e.symm⟩
    · convert hW'.preimage (charMap y').hom.continuous using 1
      ext t
      constructor
      · rintro ⟨_, ⟨⟨x, hx'⟩, hx, rfl⟩, e⟩
        obtain ⟨t', ht', rfl⟩ := h'.exists_interior hx'
        have e : toTop.map q (pointOf y' t') = pointOf y t := e
        rw [map_pointOf q hq] at e
        obtain rfl := h.eq_of_interior ht' e
        exact ⟨_, hx, rfl⟩
      · exact fun ht => ⟨_, ht, map_pointOf q hq t⟩

include h' h w hq in
theorem relIso_toTop :
    RelIso ((TopCat.chains k).map (toTop.map f')) ((TopCat.chains k).map (toTop.map f))
      ((TopCat.chains k).map (toTop.map p)) ((TopCat.chains k).map (toTop.map q))
      (by simp only [← Functor.map_comp, w]) := by
  have step {F K : SSet.{u}} {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y) :
      RelIso ((TopCat.chains k).map (toTop.map f)) ((TopCat.chains k).map (subι (punctured y)))
        ((TopCat.chains k).map h.toPunctured) (𝟙 _)
        (by rw [Category.comp_id, ← Functor.map_comp]; rfl) := by
    have := h.mono
    have := mono_chains (k := k) (toTop.map f) (toTop_map_injective f)
    have := mono_chains (k := k) (subι (punctured y)) Subtype.val_injective
    exact RelIso.of_quasiIso _ (h.quasiIso_toPunctured k) inferInstance
  have pp (x : toTop.obj K') (hx : x ∈ punctured y') : toTop.map q x ∈ punctured y := by
    intro e
    rcases h'.exists_point x with ⟨a, rfl⟩ | ⟨t, ht, rfl⟩
    · refine h.map_mem_punctured (toTop.map p a) (Eq.trans ?_ e)
      rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
        ← Functor.map_comp, w]
    · rw [map_pointOf q hq] at e
      exact hx (congrArg _ (h.eq_of_interior ht e))
  have M := relIso_of_iso (k := k) (toTop.map q) (isOpen_punctured y') h'.isOpen_openCell
    (isOpen_punctured y) h.isOpen_openCell h'.punctured_union h.punctured_union
    (ofHom ⟨fun x => ⟨toTop.map q x, pp x x.2⟩,
      ((toTop.map q).hom.continuous.comp continuous_subtype_val).subtype_mk _⟩) rfl
    (cellIso h' h q hq) rfl (fun x _ hx e => hx (by rw [e, map_pointOf q hq]))
  exact (step h).of_comp_right ((step h').comp M) (by rw [Category.comp_id, Category.id_comp])

end IsAttach

variable (k) in
/-- The comparison map from the chains of a simplicial set to the singular chains of its
realization. -/
noncomputable def compare (K : SSet.{u}) : (chains k).obj K ⟶ (TopCat.chains k).obj (toTop.obj K) :=
  (chains k).map (sSetTopAdj.unit.app K)

theorem compare_naturality (q : K' ⟶ K) :
    (chains k).map q ≫ compare k K = compare k K' ≫ (TopCat.chains k).map (toTop.map q) :=
  ((chains k).map_comp _ _).symm.trans
    ((congrArg (chains k).map (sSetTopAdj.unit.naturality q)).trans ((chains k).map_comp _ _))

/-- The attaching step. -/
theorem IsAttach.quasiIso_compare {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌}
    (h' : IsAttach f' y') (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f)
    (hq : q.app _ y' = y) (c₁ : QuasiIso (compare k F')) (c₂ : QuasiIso (compare k K'))
    (c₃ : QuasiIso (compare k F)) : QuasiIso (compare k K) := by
  have := h.mono
  have := h'.mono
  have := mono_chains_map (k := k) f h.app_injective
  have := mono_chains_map (k := k) f' h'.app_injective
  have := mono_chains (k := k) (toTop.map f) (toTop_map_injective f)
  have := mono_chains (k := k) (toTop.map f') (toTop_map_injective f')
  have S := relIso_chains (k := k) h' h p q w hq
  have T := relIso_toTop (k := k) h' h p q w hq
  have C := (RelIso.of_quasiIso (compare_naturality (k := k) f') c₁ c₂).comp T
  exact (S.of_comp_left (w' := compare_naturality (k := k) f) C
    (compare_naturality (k := k) q).symm).quasiIso c₃

end SSet

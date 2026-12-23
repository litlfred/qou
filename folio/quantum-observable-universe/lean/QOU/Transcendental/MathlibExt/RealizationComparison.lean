import QOU.Transcendental.MathlibExt.RealizationFinite

/-!
# A simplicial set and its realization have the same homology

* `SSet.quasiIso_compare`: for every simplicial set `K` and every ring `k`, the comparison map
  `C(K; k) ⟶ S(|K|; k)` is a quasi-isomorphism.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

theorem quasiIso_compare_closure {T : Set (Σ n, K _⦋n⦌)} (hT : T.Finite) :
    QuasiIso (compare k (closure T : SSet.{u})) :=
  have := finite_closure hT
  quasiIso_compare_of_finite

/-- A map that becomes continuous after an inducing map is continuous. -/
theorem _root_.Topology.IsInducing.lift_continuous {A B Z : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [TopologicalSpace Z] {i : A → B} (hi : Topology.IsInducing i) (s : C(Z, B))
    {g : Z → A} (hg : ∀ t, i (g t) = s t) : Continuous g :=
  hi.continuous_iff.mpr (s.continuous.congr fun t => (hg t).symm)

/-- A map from a compact space to the realization lifts to the realization of a finite
subcomplex. -/
theorem exists_finite_lift {Z : Type*} [TopologicalSpace Z] [CompactSpace Z]
    (s : C(Z, toTop.obj K)) : ∃ T : Set (Σ n, K _⦋n⦌), T.Finite ∧
      ∀ T', T ⊆ T' → ∃ s' : C(Z, toTop.obj (closure T' : SSet.{u})),
        ∀ z, toTop.map (closure T').ι (s' z) = s z := by
  refine ⟨cell '' Set.range s, finite_of_isCompact _ (isCompact_range s.continuous),
    fun T' hT' => ?_⟩
  have em := isClosedEmbedding_toTop_map (closure T').ι
  have ran (t) : ∃ p, toTop.map (closure T').ι p = s t := by
    obtain ⟨m, y, r, hy, hr, e⟩ := exists_normalForm (s t)
    have hm : (⟨m, y⟩ : Σ n, K _⦋n⦌) ∈ T' :=
      hT' ⟨s t, ⟨t, rfl⟩, by rw [← e, cell_pointOf hy hr]⟩
    exact ⟨pointOf ⟨y, mem_closure hm⟩ r, (toTop_map_pointOf _ _ _).trans e⟩
  choose g hg using ran
  exact ⟨⟨g, em.isInducing.lift_continuous s hg⟩, hg⟩

/-- A singular simplex of the realization lies in the realization of a finite subcomplex. -/
theorem exists_finite_singular (s : TopCat.simplex.{u} n ⟶ toTop.obj K) :
    ∃ T : Set (Σ n, K _⦋n⦌), T.Finite ∧
      ∀ T', T ⊆ T' → ∃ s' : TopCat.simplex.{u} n ⟶ toTop.obj (closure T' : SSet.{u}),
        s' ≫ toTop.map (closure T').ι = s := by
  obtain ⟨T, hT, h⟩ := exists_finite_lift s.hom
  refine ⟨T, hT, fun T' hT' => ?_⟩
  obtain ⟨s', hs'⟩ := h T' hT'
  exact ⟨TopCat.ofHom s', ConcreteCategory.hom_ext _ _ hs'⟩

theorem exists_finite_singularChain (z : ((TopCat.chains k).obj (toTop.obj K)).X n) :
    ∃ T : Set (Σ n, K _⦋n⦌), T.Finite ∧
    ∀ T', T ⊆ T' → ∃ z', ((TopCat.chains k).map (toTop.map (closure T').ι)).f n z' = z := by
  let S : Submodule k (((TopCat.chains k).obj (toTop.obj K)).X n) :=
    { carrier := {z | ∃ T : Set (Σ n, K _⦋n⦌), T.Finite ∧
        ∀ T', T ⊆ T' → ∃ z', ((TopCat.chains k).map (toTop.map (closure T').ι)).f n z' = z}
      zero_mem' := ⟨∅, Set.finite_empty, fun T' _ => ⟨0, map_zero _⟩⟩
      add_mem' := by
        rintro a b ⟨T, hT, h⟩ ⟨U, hU, h'⟩
        refine ⟨T ∪ U, hT.union hU, fun T' hT' => ?_⟩
        obtain ⟨a', rfl⟩ := h T' (Set.subset_union_left.trans hT')
        obtain ⟨b', rfl⟩ := h' T' (Set.subset_union_right.trans hT')
        exact ⟨a' + b', map_add _ _ _⟩
      smul_mem' := by
        rintro c a ⟨T, hT, h⟩
        refine ⟨T, hT, fun T' hT' => ?_⟩
        obtain ⟨a', rfl⟩ := h T' hT'
        exact ⟨c • a',
          map_smul (((TopCat.chains k).map (toTop.map (closure T').ι)).f n).hom _ _⟩ }
  refine mem_of_single (K := TopCat.toSSet.obj (toTop.obj K)) S (fun x => ?_) z
  obtain ⟨T, hT, h⟩ := exists_finite_singular (ofSing x)
  refine ⟨T, hT, fun T' hT' => ?_⟩
  obtain ⟨s', hs'⟩ := h T' hT'
  exact ⟨single (TopCat.toSing s'),
    (chains_map_single (TopCat.toSSet.map (toTop.map (closure T').ι)) _).trans
      (congrArg single (congrArg ULift.up hs'))⟩

/-- **A simplicial set and its realization have the same homology**, with any coefficients. -/
theorem quasiIso_compare (k : Type u) [Ring k] (K : SSet.{u}) : QuasiIso (compare k K) := by
  have nat (T : Set (Σ n, K _⦋n⦌)) (n : ℕ) (a) :
      (compare k K).f n (((chains k).map (closure T).ι).f n a) =
        ((TopCat.chains k).map (toTop.map (closure T).ι)).f n
          ((compare k (closure T : SSet.{u})).f n a) :=
    ConcreteCategory.congr_hom
      (HomologicalComplex.congr_hom (compare_naturality (k := k) (closure T).ι) n) a
  have inj (T : Set (Σ n, K _⦋n⦌)) : Mono ((chains k).map (closure T).ι) :=
    mono_chains_map _ fun n => Subtype.val_injective
  have inj' (T : Set (Σ n, K _⦋n⦌)) :
      Mono ((TopCat.chains k).map (toTop.map (closure T).ι)) :=
    TopCat.mono_chains _ (toTop_map_injective _)
  rw [quasiIso_iff_coneAcyclic]
  refine ⟨fun d => ?_, fun n c d hc e => ?_⟩
  · obtain ⟨T, hT, h⟩ := exists_finite_singularChain d
    obtain ⟨d', rfl⟩ := h T subset_rfl
    obtain ⟨c, w, rfl⟩ :=
      ((quasiIso_iff_coneAcyclic _).mp (quasiIso_compare_closure (k := k) hT)).zero d'
    exact ⟨((chains k).map (closure T).ι).f 0 c,
      ((TopCat.chains k).map (toTop.map (closure T).ι)).f 1 w, by
        rw [nat, comm_apply, map_add]⟩
  · obtain ⟨T, hT, h⟩ := exists_finite_singularChain d
    obtain ⟨U, hU, h'⟩ := exists_finite_chain c
    obtain ⟨d', rfl⟩ := h (T ∪ U) Set.subset_union_left
    obtain ⟨c', rfl⟩ := h' (T ∪ U) Set.subset_union_right
    obtain ⟨a, w, rfl, rfl⟩ := ((quasiIso_iff_coneAcyclic _).mp
      (quasiIso_compare_closure (k := k) (hT.union hU))).succ n c' d'
      (fun m => injective_of_mono ((chains k).map (closure (T ∪ U)).ι) m (by
        rw [← comm_apply, hc, map_zero]))
      (injective_of_mono ((TopCat.chains k).map (toTop.map (closure (T ∪ U)).ι)) n (by
        rw [← nat, e, comm_apply]))
    exact ⟨((chains k).map (closure (T ∪ U)).ι).f _ a,
      ((TopCat.chains k).map (toTop.map (closure (T ∪ U)).ι)).f _ w, by rw [comm_apply], by
        rw [nat, comm_apply, map_add]⟩

/-- The realization of a map that is an isomorphism on homology is an isomorphism on homology. -/
theorem quasiIso_toTop {k : Type u} [Ring k] {K L : SSet.{u}} (f : K ⟶ L)
    (hf : QuasiIso ((chains k).map f)) : QuasiIso ((TopCat.chains k).map (toTop.map f)) := by
  have a := quasiIso_compare k K
  have b := quasiIso_compare k L
  have c : QuasiIso (compare k K ≫ (TopCat.chains k).map (toTop.map f)) := by
    rw [← compare_naturality]; infer_instance
  exact quasiIso_of_comp_left (compare k K) _ (hφφ' := c)

end SSet

import MathlibExt.SimplicialChains

/-!
# Chains of a subcomplex

* `SSet.chainRange`: the chains of a simplicial set that lie in a subcomplex.
* `SSet.mono_chains_subcomplex`: the chains of a subcomplex inject.
* `SSet.exists_finite_chain_lift`: if every simplex lifts to a member of a directed family, up to a
  finite set of indices, then so does every chain.
* `SSet.map_mem_chainRange`: a map sends the span of a set of simplices to the chains of a
  subcomplex if it sends the simplices there.
-/

open CategoryTheory Opposite Simplicial

universe u

variable {k : Type u} [Ring k]

namespace SSet

variable {K : SSet.{u}} {n : ℕ}

variable (k) in
/-- The chains that lie in a subcomplex, as a submodule. -/
noncomputable def chainRange (A : K.Subcomplex) (n : ℕ) : Submodule k (((chains k).obj K).X n) :=
  LinearMap.range (((chains k).map A.ι).f n).hom

/-- A simplex of a subcomplex is a chain of the subcomplex. -/
theorem single_mem_chainRange {A : K.Subcomplex} {x : K _⦋n⦌} (hx : x ∈ A.obj (op ⦋n⦌)) :
    single (k := k) x ∈ chainRange k A n :=
  ⟨single (K := A.toSSet) ⟨x, hx⟩, chains_map_single A.ι _⟩

/-- A map sends the span of a set of simplices to the chains of a subcomplex if it sends the
simplices there. -/
theorem map_mem_chainRange {L : SSet.{u}} (f : K ⟶ L) {A : L.Subcomplex} {S : Set (K _⦋n⦌)}
    (h : ∀ x ∈ S, f.app (op ⦋n⦌) x ∈ A.obj (op ⦋n⦌)) {z : ((chains k).obj K).X n}
    (hz : z ∈ Submodule.span k (single '' S)) : ((chains k).map f).f n z ∈ chainRange k A n := by
  refine (Submodule.span_le (p := (chainRange k A n).comap (((chains k).map f).f n).hom)).mpr ?_ hz
  rintro _ ⟨x, hx, rfl⟩
  have := single_mem_chainRange (k := k) (h x hx)
  rw [← chains_map_single f x] at this
  exact this

/-- The chains of a subcomplex inject. -/
theorem mono_chains_subcomplex (A : K.Subcomplex) : Mono ((chains k).map A.ι) := by
  refine HomologicalComplex.mono_of_mono_f _ fun i => ?_
  rw [ModuleCat.mono_iff_injective]
  exact Finsupp.mapDomain_injective Subtype.val_injective

/-- If every simplex lifts along the maps `f T'` for all `T'` that contain a finite set, then so does
every chain. -/
theorem exists_finite_chain_lift {ι : Type*} {L : Set ι → SSet.{u}} (f : ∀ T, L T ⟶ K)
    (h : ∀ x : K _⦋n⦌, ∃ T : Set ι, T.Finite ∧ ∀ T', T ⊆ T' → ∃ s, (f T').app (op ⦋n⦌) s = x)
    (z : ((chains k).obj K).X n) :
    ∃ T : Set ι, T.Finite ∧ ∀ T', T ⊆ T' → ∃ z', ((chains k).map (f T')).f n z' = z := by
  let S : Submodule k (((chains k).obj K).X n) :=
    { carrier := {z | ∃ T : Set ι, T.Finite ∧
        ∀ T', T ⊆ T' → ∃ z', ((chains k).map (f T')).f n z' = z}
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
        exact ⟨c • a', map_smul (((chains k).map (f T')).f n).hom _ _⟩ }
  refine mem_of_single S (fun x => ?_) z
  obtain ⟨T, hT, h⟩ := h x
  refine ⟨T, hT, fun T' hT' => ?_⟩
  obtain ⟨s', hs'⟩ := h T' hT'
  exact ⟨single s', (chains_map_single (f T') _).trans (congrArg single hs')⟩

end SSet

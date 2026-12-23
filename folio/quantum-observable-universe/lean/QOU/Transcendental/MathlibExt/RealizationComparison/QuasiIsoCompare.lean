import QOU.MathlibExt.RealizationComparison.ExistsFiniteLift

/-!
# RealizationComparison: `quasiIso_compare`

* `quasiIso_compare`: **A simplicial set and its realization have the same homology**, with any
  coefficients.

Archimedean step: T3 `quasiIso_compare`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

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

end SSet

import QOU.Transcendental.MathlibExt.RealizationComparison.LiftContinuous

/-!
# RealizationComparison: `exists_finite_lift`

* `exists_finite_lift`: a map from a compact space to the realization lifts to the realization of
  a finite subcomplex.
* `exists_finite_singular`: a singular simplex of the realization lies in the realization of a
  finite subcomplex.
* `exists_finite_singularChain`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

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
    ∀ T', T ⊆ T' → ∃ z', ((TopCat.chains k).map (toTop.map (closure T').ι)).f n z' = z :=
  exists_finite_chain_lift (fun T => TopCat.toSSet.map (toTop.map (closure T).ι)) (fun x => by
    obtain ⟨T, hT, h⟩ := exists_finite_singular (ofSing x)
    refine ⟨T, hT, fun T' hT' => ?_⟩
    obtain ⟨s', hs'⟩ := h T' hT'
    exact ⟨TopCat.toSing s', congrArg ULift.up hs'⟩) z

end SSet

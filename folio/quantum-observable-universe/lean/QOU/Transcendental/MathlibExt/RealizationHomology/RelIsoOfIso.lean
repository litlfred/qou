import QOU.MathlibExt.RealizationHomology.QuasiIsoChainsOfHomotopic

/-!
# RealizationHomology: `relIso_of_iso`

* `relIso_of_iso`: if `q` maps the open set `U'` homeomorphically to `U`, and `V'`, `V` are open
  sets with `V' ∪ U' = X'` and `V ∪ U = X`, then `(X', V') ⟶ (X, V)` is an isomorphism on relative
  homology.

Archimedean step: T3 `relIso_of_iso`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X' X : TopCat.{u}}

/-- If `q` maps the open set `U'` homeomorphically to `U`, and `V'`, `V` are open sets with
`V' ∪ U' = X'` and `V ∪ U = X`, then `(X', V') ⟶ (X, V)` is an isomorphism on relative homology. -/
theorem relIso_of_iso (q : X' ⟶ X) {V' U' : Set X'} {V U : Set X} (hV' : IsOpen V')
    (hU' : IsOpen U') (hV : IsOpen V) (hU : IsOpen U) (c' : V' ∪ U' = Set.univ)
    (c : V ∪ U = Set.univ) (r : of V' ⟶ of V) (hr : subι V' ≫ q = r ≫ subι V)
    (e : of U' ≅ of U) (he : e.hom ≫ subι U = subι U' ≫ q) (pre : ∀ x ∈ U', q x ∈ V → x ∈ V') :
    RelIso ((chains k).map (subι V')) ((chains k).map (subι V)) ((chains k).map r)
      ((chains k).map q) (by rw [← Functor.map_comp, hr, Functor.map_comp]) := by
  have he' (x : U') : (e.hom x : X) = q x := by
    exact ConcreteCategory.congr_hom he x
  have hr' (x : V') : q x = r x := by
    exact ConcreteCategory.congr_hom hr x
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

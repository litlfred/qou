import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.TupleClassEq

/-!
# ConeCoverSimplyConnected: `exists_paths`

* `exists_paths`: the points of the covering of `BP` can be joined to a base point in the covering
  of the mapping cone, compatibly with all paths.

Archimedean step: T3 `exists_paths`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The points of the covering of `BP` can be joined to a base point in the covering of the mapping
cone, compatibly with all paths. -/
theorem exists_paths (hπ : Function.Surjective π) (ha : π.ker = a.range) :
    ∃ (b : FundamentalGroupoid (coneCover a h)) (W : ∀ y, b ⟶ ⟨incl a h y⟩),
      ∀ (y y') (γ : Path y y'), W y ≫ pathClass (γ.map (incl a h).hom.continuous) = W y' := by
  choose s hs using hπ
  let v₁ : (nerveCover π) _⦋0⦌ := tuple π fun _ => 1
  obtain ⟨W, -, hW⟩ := exists_extension (incl a h).hom (b := ⟨incl a h (vertexPoint v₁)⟩)
    (fun v => tupleClass a h 1 (s (v.1.2 0)) (v := v₁) rfl (hs _)) fun x => by
    obtain ⟨c, -, rfl⟩ := exists_tuple x (s (x.1.2 0)) (hs _)
    have e₄ : edgeClass (incl a h).hom (tuple π c) 0 1 rfl rfl = tupleClass a h (c 0) (c 1) rfl rfl :=
      edgeClass_tuple (incl a h).hom c (i := 0) (j := 1) (by decide) (d := c 0) (e := c 1)
        rfl rfl rfl rfl (vert_tuple_zero rfl) (vert_tuple_one rfl)
    refine (congrArg₂ (· ≫ ·) (tupleClass_eq a h ha 1 _ (c 0) rfl (hs _) rfl) e₄).trans ?_
    exact (tupleClass_comp a h 1 (c 0) (c 1) rfl rfl rfl).trans
      (tupleClass_eq a h ha 1 _ _ rfl rfl (hs _))
  exact ⟨_, W, hW⟩

end TopCat.coneCover

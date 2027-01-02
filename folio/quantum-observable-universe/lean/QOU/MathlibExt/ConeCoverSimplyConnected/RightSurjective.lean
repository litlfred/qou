import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.ExistsPaths

/-!
# ConeCoverSimplyConnected: `right_surjective`

* `right_surjective`
* `right_fiber`: two points over the same cone point are joined by a path over that point.
* `path_const`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

omit [Group Q] in
theorem right_surjective : Function.Surjective (right Q A) := by
  refine surjective_toTop_map fun n y => ⟨(y.1, nerveMk (op ⦋n⦌) (fun _ _ _ => 1)
    (fun _ => rfl) (fun _ _ _ _ _ => (one_mul 1).symm)), Prod.ext rfl ?_⟩
  refine stdSimplex.objEquiv.injective (SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _
    (funext fun i => ?_)))
  exact Subsingleton.elim (α := Fin 1) _ _

omit [Group Q] in
/-- Two points over the same cone point are joined by a path over that point. -/
theorem right_fiber (x x' : toTop.obj (copies Q (nerve (SingleObj A))))
    (e : right Q A x = right Q A x') : ∃ δ : Path x x', ∀ t, right Q A (δ t) = right Q A x := by
  have i : copies.index Q _ x = copies.index Q _ x' := by
    rw [← copies.index_map (toPoint _) x, ← copies.index_map (toPoint _) x']
    exact congrArg _ e
  obtain ⟨y, hy⟩ := copies.exists_incl x
  obtain ⟨y', hy'⟩ := copies.exists_incl x'
  rw [← i] at hy'
  have : PathConnectedSpace (toTop.obj (nerve (SingleObj A))) :=
    inferInstanceAs (PathConnectedSpace (classifyingSpace A))
  let δ := PathConnectedSpace.somePath y y'
  exact ⟨(δ.map (toTop.map (copies.incl (copies.index Q _ x) _)).hom.continuous).cast
    hy.symm hy'.symm, fun t => (copies.map_toPoint_incl _ (δ t) y).trans (congrArg (right Q A) hy)⟩

theorem path_const {v v' : toTop.obj (copies Q (Δ[0] : SSet.{u}))} (γ : Path v v') (t : I) :
    γ t = v :=
  ((copies.isCoveringMap_proj Q (Δ[0] : SSet.{u})).const_of_comp γ.continuous
    (fun _ _ => subsingleton_toTop_point.elim _ _) t 0).trans γ.source

end TopCat.coneCover

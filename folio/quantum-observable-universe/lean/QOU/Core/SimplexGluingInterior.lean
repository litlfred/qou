import QOU.Core.SimplexGluing

/-!
# Interior points of glued simplices

A point of a simplex whose coordinates are all nonzero is glued only to itself.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing.Glue

variable {T I R : Type*} [Fintype I] [DecidableEq I] [CommRing R] [LinearOrder R] {c : ℕ}
  {G : Glue T I} {x y : T × Point I R c}

/-- **An interior point is glued only to itself.** -/
theorem Rel.eq_of_interior (h : Rel G x y) (hx : ∀ i, x.2.coord i ≠ 0) : x = y := by
  have key : (∀ i, x.2.coord i ≠ 0) ∨ (∀ i, y.2.coord i ≠ 0) → x = y := by
    clear hx
    induction h with
    | rel x y h =>
      obtain @⟨t, t', k, σ, p, -, hk⟩ := h
      exact fun h => (h.elim (fun h => h k hk) fun h => h (σ k) ((p.map_coord σ k).trans hk)).elim
    | refl => exact fun _ => rfl
    | symm _ _ _ ih => exact fun h => (ih h.symm).symm
    | trans x y z _ _ ih ih' =>
      rintro (h | h)
      · obtain rfl := ih (.inl h)
        exact ih' (.inl h)
      · obtain rfl := ih' (.inr h)
        exact ih (.inr h)
  exact key (.inl hx)

end QOU.Core.SimplexGluing.Glue

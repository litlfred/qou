import QOU.Core.CrushedGluing

/-!
# QOU.Core.EdgeCrushing — crushing a set of edges of a gluing

Let `K` be a set of edges of a gluing of ideal tetrahedra: `K t a b` says that the edge `{a, b}`
of the tetrahedron `t` is to be crushed. `K` must respect the gluing (`invariant`). The
tetrahedra with no crushed edge are kept, and a face survives if it has no crushed edge.

A crushed tetrahedron with exactly one crushed edge `{a, b}` identifies its faces opposite `a`
and `b`. One with several crushed edges must have no surviving face: this is the condition
`EdgeCrush.single`, that a tetrahedron with a surviving face has at most one crushed edge.
Under it, `EdgeCrush.toCrushing` is a `Crushing`, so the kept tetrahedra form a well-formed
gluing by `Crushing.glue_wellFormed`. Finite combinatorics; no ring and no field.
-/

set_option autoImplicit false

namespace QOU.Core.CrushedGluing

open QOU.Core.IdealGluingCombinatorics

/-- **A set of edges to crush**, respecting the gluing. -/
structure EdgeCrush {n : ℕ} (G : Gluing n) where
  /-- The edge `{a, b}` of the tetrahedron `t` is crushed. -/
  K : Fin n → Fin 4 → Fin 4 → Prop
  symm : ∀ t a b, K t a b → K t b a
  ne : ∀ t a b, K t a b → a ≠ b
  invariant : ∀ t k a b, a ≠ k → b ≠ k → K t a b →
    K (G.partner t k).1 (G.perm t k a) (G.perm t k b)
  /-- A tetrahedron with a surviving face has at most one crushed edge. -/
  single : ∀ t k, (∀ a b, K t a b → a = k ∨ b = k) → ∀ a b a' b', K t a b → K t a' b' →
    a = a' ∧ b = b' ∨ a = b' ∧ b = a'

namespace EdgeCrush

variable {n : ℕ} {G : Gluing n} (E : EdgeCrush G)

/-- A face survives if it has no crushed edge: every crushed edge contains the opposite
vertex. -/
def Survives (x : Fin n × Fin 4) : Prop := ∀ a b, E.K x.1 a b → a = x.2 ∨ b = x.2

/-- The tetrahedron has a crushed edge. -/
def Crushed (t : Fin n) : Prop := ∃ a b, E.K t a b

variable [∀ t a b, Decidable (E.K t a b)]

instance : DecidablePred E.Crushed := fun t =>
  inferInstanceAs (Decidable (∃ a b, E.K t a b))

/-- The first crushed edge of a tetrahedron, if there is one. -/
def firstEdge (t : Fin n) : Option (Fin 4 × Fin 4) :=
  [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)].find? fun p => decide (E.K t p.1 p.2)

/-- The transposition of a crushed tetrahedron. -/
def fold (t : Fin n) : Equiv.Perm (Fin 4) :=
  (E.firstEdge t).elim 1 fun p => Equiv.swap p.1 p.2

theorem fold_eq {t : Fin n} (h : E.Crushed t) :
    ∃ a b, E.K t a b ∧ E.fold t = Equiv.swap a b := by
  cases hf : E.firstEdge t with
  | some p =>
    exact ⟨p.1, p.2, of_decide_eq_true (List.find?_some (p := fun p : Fin 4 × Fin 4 =>
      decide (E.K t p.1 p.2)) hf), by rw [fold, hf]; rfl⟩
  | none =>
    obtain ⟨a, b, hK⟩ := h
    have hall := List.find?_eq_none.1 hf
    have key : ∀ a b : Fin 4, a ≠ b →
        (a, b) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)] ∨
        (b, a) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)] := by
      decide
    rcases key a b (E.ne t a b hK) with hm | hm
    · exact absurd (decide_eq_true hK) (hall _ hm)
    · exact absurd (decide_eq_true (E.symm t a b hK)) (hall _ hm)

theorem fold_eq_one {t : Fin n} (h : ¬ E.Crushed t) : E.fold t = 1 := by
  have hf : E.firstEdge t = none :=
    List.find?_eq_none.2 fun p _ hp => h ⟨p.1, p.2, of_decide_eq_true hp⟩
  rw [fold, hf]; rfl

/-- **Crushing a set of edges.** -/
def toCrushing (hG : G.WellFormed) : Crushing G where
  kept t := decide (¬ E.Crushed t)
  fold := E.fold
  good := E.Survives
  fold_kept t h := E.fold_eq_one (of_decide_eq_true h)
  fold_swap t h := by
    obtain ⟨a, b, hK, hs⟩ := E.fold_eq (Decidable.not_not.1 (of_decide_eq_false h))
    exact ⟨a, b, E.ne t a b hK, hs⟩
  good_kept t k h a b hK := absurd ⟨a, b, hK⟩ (of_decide_eq_true h)
  good_partner t k h a b hK := by
    by_contra hne
    obtain ⟨ha, hb⟩ := not_or.1 hne
    have hinv := E.invariant _ (G.partner t k).2 a b ha hb hK
    have hinj : Function.Injective (G.perm (G.partner t k).1 (G.partner t k).2) :=
      Function.LeftInverse.injective (hG.2.2.2.1 _ _)
    have hopp : G.perm (G.partner t k).1 (G.partner t k).2 (G.partner t k).2 = k := by
      rw [hG.2.2.1, hG.2.1]
    rw [hG.2.1] at hinv
    rcases h _ _ hinv with h1 | h1
    · exact ha (hinj (h1.trans hopp.symm))
    · exact hb (hinj (h1.trans hopp.symm))
  good_fold t k h := by
    by_cases hc : E.Crushed t
    · obtain ⟨a, b, hK, hs⟩ := E.fold_eq hc
      intro a' b' hK'
      have h1 := E.single t k h a b a' b' hK hK'
      rw [show (t, E.fold t k).2 = E.fold t k from rfl, hs]
      rcases h a b hK with ha | hb
      · subst ha; rw [Equiv.swap_apply_left]
        rcases h1 with ⟨-, h2⟩ | ⟨-, h2⟩
        · exact Or.inr h2.symm
        · exact Or.inl h2.symm
      · subst hb; rw [Equiv.swap_apply_right]
        rcases h1 with ⟨h2, -⟩ | ⟨h2, -⟩
        · exact Or.inl h2.symm
        · exact Or.inr h2.symm
    · rw [show E.fold t = 1 from E.fold_eq_one hc]; exact h
  fold_ne t k h hg := by
    obtain ⟨a, b, hK, hs⟩ := E.fold_eq (Decidable.not_not.1 (of_decide_eq_false h))
    have hab := E.ne t a b hK
    rw [hs]
    rcases hg a b hK with ha | hb
    · subst ha; rw [Equiv.swap_apply_left]; exact hab.symm
    · subst hb; rw [Equiv.swap_apply_right]; exact hab

end EdgeCrush

end QOU.Core.CrushedGluing

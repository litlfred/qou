import MathlibExt.MaximalChains.RelativePosition

/-!
# Changing a maximal chain at one place

Two maximal chains of length `n+1` are neighbours at the place `i` when they agree except possibly at
`i+1` (`Nbr i`). In a modular lattice, given `c`, exactly one neighbour `m` of `d` at `i` has a
position `w` relative to `c` with `w i < w (i+1)`, and all the others have the position `w sᵢ`, where
`sᵢ` exchanges `i` and `i+1` (`exists_pos_gate`).
-/

namespace MaximalChains

open Equiv

variable {Λ : Type*} [Lattice Λ] [BoundedOrder Λ] {n : ℕ}

namespace Chain

/-- The chains `c` and `d` agree except possibly at `i+1`. -/
def Nbr (i : Fin n) (c d : Chain Λ (n + 1)) : Prop := ∀ j, j ≠ (i : ℕ) + 1 → c j = d j

theorem Nbr.refl (i : Fin n) (c : Chain Λ (n + 1)) : Nbr i c c := fun _ _ => rfl
theorem Nbr.symm {i : Fin n} {c d : Chain Λ (n + 1)} (h : Nbr i c d) : Nbr i d c := fun j hj => (h j hj).symm
theorem Nbr.trans {i : Fin n} {c d e : Chain Λ (n + 1)} (h : Nbr i c d) (h' : Nbr i d e) : Nbr i c e :=
  fun j hj => (h j hj).trans (h' j hj)

theorem Nbr.eq {i : Fin n} {c d : Chain Λ (n + 1)} (h : Nbr i c d) (h1 : c (i + 1) = d (i + 1)) : c = d :=
  Chain.ext fun j => by
    by_cases hj : j = (i : ℕ) + 1
    · rw [hj, h1]
    · exact h j hj

theorem covBy_left (d : Chain Λ (n + 1)) (i : Fin n) : d i ⋖ d (i + 1) := d.covBy (i.2.trans n.lt_succ_self)
theorem covBy_right (d : Chain Λ (n + 1)) (i : Fin n) : d (i + 1) ⋖ d (i + 2) := d.covBy (Nat.succ_lt_succ i.2)

/-- The chain `d` with `x` in the place `i+1`. -/
def replace (d : Chain Λ (n + 1)) (i : Fin n) (x : Λ) (h : d i ⋖ x) (h' : x ⋖ d (i + 2)) : Chain Λ (n + 1) where
  at' j := if j = (i : ℕ) + 1 then x else d j
  zero' := by rw [if_neg (by omega), d.zero]
  covBy' j hj := by
    by_cases h1 : j = (i : ℕ)
    · subst h1; rw [if_neg (by omega), if_pos rfl]; exact h
    · by_cases h2 : j = (i : ℕ) + 1
      · subst h2; rw [if_pos rfl, if_neg (by omega)]; exact h'
      · rw [if_neg h2, if_neg (by omega)]; exact d.covBy hj
  top' j hj := by rw [if_neg (by have := i.2; omega), d.top hj]

theorem replace_at (d : Chain Λ (n + 1)) (i : Fin n) {x : Λ} (h : d i ⋖ x) (h' : x ⋖ d (i + 2)) :
    d.replace i x h h' (i + 1) = x := if_pos rfl

theorem nbr_replace (d : Chain Λ (n + 1)) (i : Fin n) {x : Λ} (h : d i ⋖ x) (h' : x ⋖ d (i + 2)) :
    Nbr i d (d.replace i x h h') := fun _ hj => (if_neg hj).symm

theorem Nbr.covBy {i : Fin n} {d e : Chain Λ (n + 1)} (h : Nbr i d e) :
    d i ⋖ e (i + 1) ∧ e (i + 1) ⋖ d (i + 2) := by
  have h1 := e.covBy_left i
  have h2 := e.covBy_right i
  rw [← h i (by omega)] at h1
  rw [← h (i + 2) (by omega)] at h2
  exact ⟨h1, h2⟩

/-- The neighbours of `d` at `i` are the elements between `d i` and `d (i+2)`. -/
def nbrEquiv (d : Chain Λ (n + 1)) (i : Fin n) :
    {e : Chain Λ (n + 1) // Nbr i d e} ≃ {x : Λ // d i ⋖ x ∧ x ⋖ d (i + 2)} where
  toFun e := ⟨e.1 (i + 1), e.2.covBy⟩
  invFun x := ⟨d.replace i x.1 x.2.1 x.2.2, d.nbr_replace i x.2.1 x.2.2⟩
  left_inv e := Subtype.ext
    ((((d.nbr_replace i e.2.covBy.1 e.2.covBy.2).symm).trans e.2).eq (d.replace_at i e.2.covBy.1 e.2.covBy.2))
  right_inv x := Subtype.ext (d.replace_at i x.2.1 x.2.2)

variable [IsModularLattice Λ] (c d : Chain Λ (n + 1))

theorem pos_nbr_of_ne {i : Fin n} {e : Chain Λ (n + 1)} (h : Nbr i d e) (k : Fin (n + 1))
    (h1 : k ≠ i.castSucc) (h2 : k ≠ i.succ) : c.pos e k = c.pos d k := by
  have h1' : (k : ℕ) ≠ i := fun h => h1 (Fin.ext h)
  have h2' : (k : ℕ) ≠ i + 1 := fun h => h2 (Fin.ext h)
  refine Fin.ext ?_
  rw [pos_val, pos_val, h k h2', h (k + 1) (by omega)]

/-- **Changing a chain at one place.** There is one neighbour `m` of `d` at `i` whose position relative
to `c` increases at `i`; every other neighbour has the position of `m` composed with the exchange of
`i` and `i+1`. -/
theorem exists_pos_gate (i : Fin n) :
    ∃ m, Nbr i d m ∧ c.pos m i.castSucc < c.pos m i.succ ∧
      ∀ e, Nbr i d e → e ≠ m → c.pos e = c.pos m * swap i.castSucc i.succ := by
  obtain ⟨x, k₁, k₂, hx0, hx2, hk, h1, h2, h3⟩ := c.exists_gate (d.covBy_left i) (d.covBy_right i)
  have hm := d.nbr_replace i hx0 hx2
  have hval : ∀ e, Nbr i d e → ((c.pos e i.castSucc : ℕ) = c.jump (d i) (e (i + 1)) ∧
      (c.pos e i.succ : ℕ) = c.jump (e (i + 1)) (d (i + 2))) := fun e he => by
    rw [pos_val, pos_val, he (i + 2) (by omega), he i (by omega)]
    exact ⟨rfl, rfl⟩
  have hm1 := (hval _ hm).1
  have hm2 := (hval _ hm).2
  rw [d.replace_at i, h1] at hm1
  rw [d.replace_at i, h2] at hm2
  refine ⟨_, hm, Fin.lt_def.2 (by rw [hm1, hm2]; exact hk), fun e he hne => ?_⟩
  have hex : e (i + 1) ≠ x := fun h => hne ((he.symm.trans hm).eq (h.trans (d.replace_at i _ _).symm))
  obtain ⟨hc0, hc2⟩ := he.covBy
  obtain ⟨h4, h5⟩ := h3 _ hc0 hc2 hex
  refine Equiv.ext fun k => ?_
  rw [Perm.mul_apply]
  by_cases hk1 : k = i.castSucc
  · subst hk1; rw [swap_apply_left]; exact Fin.ext (by rw [(hval e he).1, h4, hm2])
  · by_cases hk2 : k = i.succ
    · subst hk2; rw [swap_apply_right]; exact Fin.ext (by rw [(hval e he).2, h5, hm1])
    · rw [swap_apply_of_ne_of_ne hk1 hk2, c.pos_nbr_of_ne d he k hk1 hk2, c.pos_nbr_of_ne d hm k hk1 hk2]

end Chain

end MaximalChains

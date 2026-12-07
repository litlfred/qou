import MathlibExt.LRSymmetry.Defs

/-!
# Bender–Knuth involutions on a reading suffix

`bk k x T` applies the Bender–Knuth involution `σ_k` (swap the free `k`s and
free `(k+1)`s in each row) to the cells of `T` read strictly after the cell `x`
in the reverse reading order (rows top to bottom, each row right to left), or to
every cell when `x = none`. Freeness is measured in the whole of `T`: an entry
`k` is free if the cell directly below does not hold `k+1`; an entry `k+1` is
free if the cell directly above does not hold `k`.

Ref: Bender–Knuth (1972); Stembridge (2002), N5.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ} {nu la : YoungDiagram}

/-- Cell `d` is read strictly after `x` (every cell when `x = none`). -/
def After (x : Option (ℕ × ℕ)) (d : ℕ × ℕ) : Prop := ∀ y, x = some y → ¬ readLE d y

instance (x : Option (ℕ × ℕ)) (d : ℕ × ℕ) : Decidable (After x d) := by
  unfold After
  cases x with
  | none => exact isTrue (fun _ h => by cases h)
  | some y =>
    exact if h : readLE d y then isFalse (fun H => H y rfl h)
      else isTrue (fun y' hy => by cases hy; exact h)

/-- The hypotheses under which `bk k x T` is a semistandard involution swapping
    the weight of the suffix: `T` is semistandard; `x`, if given, is a cell of
    `T` holding `k+1`; and no cell after `x` holding `k+1` sits directly below a
    cell not after `x` holding `k`. -/
def BKAdmissible (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) : Prop :=
  k + 1 < n ∧ IsSSYT T ∧
  (∀ y, x = some y → ∃ c : SkewCell nu la, c.1 = y ∧ (T c : ℕ) = k + 1) ∧
  (∀ c d : SkewCell nu la, ¬ After x c.1 → After x d.1 → d.1 = (c.1.1 + 1, c.1.2) →
    (T c : ℕ) = k → (T d : ℕ) ≠ k + 1)

/-- The Bender–Knuth involution `σ_k` on the cells after `x`. -/
def bk (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) : Filling n nu la := sorry

theorem bk_isSSYT {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : IsSSYT (bk k x T) := sorry

theorem bk_eq_of_not_after {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (c : SkewCell nu la) (hc : ¬ After x c.1) : bk k x T c = T c := sorry

theorem bk_admissible {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : BKAdmissible k x (bk k x T) := sorry

theorem bk_bk {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : bk k x (bk k x T) = T := sorry

/-- On the suffix, `bk` swaps the number of `k`s and `(k+1)`s. -/
theorem bk_wt_after {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) (i : Fin n) :
    (univ.filter fun c : SkewCell nu la => After x c.1 ∧ bk k x T c = i).card =
      (univ.filter fun c : SkewCell nu la => After x c.1 ∧
        T c = Equiv.swap (⟨k, by have := h.1; omega⟩ : Fin n) ⟨k + 1, h.1⟩ i).card := sorry

/-- **Symmetry of the weight distribution**: the multiset of weights of the
    semistandard fillings of `ν / λ` is invariant under every permutation of the
    alphabet. (From `bk _ none` for adjacent transpositions, which generate
    `S_n`.) -/
theorem ssytSum_comp_perm {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram)
    (σ : Equiv.Perm (Fin n)) (f : (Fin n → ℕ) → R) :
    ssytSum n nu la (fun w => f (w ∘ σ)) = ssytSum n nu la f := sorry

end LittlewoodRichardson
